-- S.T.A.L.K.E.R. the Local Project — TOTAL UI REVAMP / phase 01
-- Rebuilds the character entry screen as a standalone interface. Helix still owns all character/network logic.
if not CLIENT then return end

local MAT_METAL = Material("stalker_local_project/pda_brushed_olive_metal", "smooth")
local MAT_RUBBER = Material("stalker_local_project/pda_rubber_grain", "smooth")
local MAT_LOGO = Material("stalker_local_project/logo.png", "smooth")
local MAT_MENU_BACKGROUND = Material("stalker_local_project/menu_phon.png", "smooth")
local MAT_MENU_TITLE = Material("stalker_local_project/menu_title.png", "smooth")

local C = {
    black = Color(5, 8, 7, 250),
    deep = Color(10, 15, 12, 248),
    plate = Color(17, 24, 19, 245),
    plate2 = Color(25, 34, 27, 250),
    edge = Color(100, 119, 88, 220),
    edgeDim = Color(62, 78, 59, 190),
    text = Color(220, 224, 207),
    soft = Color(145, 157, 132),
    olive = Color(166, 190, 105),
    lime = Color(133, 190, 91),
    red = Color(173, 91, 73)
}

surface.CreateFont("SLP_R1_HERO", {font = "Roboto Condensed", size = 48, weight = 900, extended = true})
surface.CreateFont("SLP_R1_SUB", {font = "Roboto Condensed", size = 22, weight = 700, extended = true})
surface.CreateFont("SLP_R1_ACTION", {font = "Roboto Condensed", size = 23, weight = 800, extended = true})
surface.CreateFont("SLP_R1_META", {font = "Roboto Mono", size = 12, weight = 600, extended = true})
surface.CreateFont("SLP_R1_BODY", {font = "Roboto", size = 16, weight = 500, extended = true})

local function DrawTexture(mat, x, y, w, h, tint)
    if mat and not mat:IsError() then
        surface.SetMaterial(mat)
        surface.SetDrawColor(tint or color_white)
        surface.DrawTexturedRect(x, y, w, h)
    end
end


-- Menu soundtrack: starts with the character menu and stops when the menu is removed.
local SLP_MenuMusicChannel
local function SLP_StopMenuMusic()
    if IsValid(SLP_MenuMusicChannel) then
        SLP_MenuMusicChannel:Stop()
    end
    SLP_MenuMusicChannel = nil
end

local function SLP_StartMenuMusic(menu)
    SLP_StopMenuMusic()
    sound.PlayFile("sound/PDA/menu.mp3", "noplay", function(channel, errorID, errorName)
        if not IsValid(channel) then
            ErrorNoHalt("[SLP] Не удалось загрузить музыку главного меню: " .. tostring(errorName or errorID or "unknown") .. "\\n")
            return
        end

        if not IsValid(menu) or menu:IsClosing() then
            channel:Stop()
            return
        end

        SLP_MenuMusicChannel = channel
        channel:SetVolume(0.35)
        channel:EnableLooping(true)
        channel:Play()
    end)
end

local function SLP_StopHelixMenuMusic(menu)
    if not IsValid(menu) then return end

    -- Helix starts its configured music before OnCharacterMenuCreated fires.
    -- Stop the channel it owns and disable future calls to its PlayMusic method.
    if IsValid(menu.channel) and menu.channel ~= SLP_MenuMusicChannel then
        menu.channel:Stop()
    end
    menu.channel = nil
    if not menu.SLP_HelixMusicDisabled then
        menu.SLP_HelixMusicDisabled = true
        menu.PlayMusic = function() end
    end
end

local function CreateAction(parent, title, callback, disabled)
    local button = parent:Add("DButton")
    button:SetText("")
    button:SetTall(48)
    button:Dock(TOP)
    button:DockMargin(0, 0, 0, 5)
    button:SetEnabled(not disabled)
    button.DoClick = callback
    button.Paint = function(self, w, h)
        local hovered = self:IsHovered() and self:IsEnabled()
        local pressed = self:IsDown() and self:IsEnabled()
        local alpha = disabled and 90 or (pressed and 255 or (hovered and 255 or 220))
        local y = h * 0.5
        draw.SimpleText(title, "SLP_R1_ACTION", w * 0.5, y + 1, Color(0, 0, 0, disabled and 120 or 190), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText(title, "SLP_R1_ACTION", w * 0.5, y, Color(255, 255, 255, alpha), TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        -- A restrained text-only hover cue; no button plate, border or frame.
        if hovered then
            surface.SetFont("SLP_R1_ACTION")
            local tw = math.min(w - 40, surface.GetTextSize(title))
            surface.SetDrawColor(255, 255, 255, 105)
            surface.DrawRect((w - tw) * 0.5, h - 5, tw, 1)
        end
    end
    return button
end

local MENU_PARTICLES = {}
for i = 1, 42 do
    MENU_PARTICLES[i] = {
        x = (i * 0.61803398875) % 1,
        y = (i * 0.38196601125) % 1,
        speed = 5 + (i % 7) * 2.2,
        size = 1 + (i % 3),
        phase = i * 1.71
    }
end

local function BuildEntryScreen(menu)
    if not IsValid(menu) or not IsValid(menu.mainPanel) then return end
    if IsValid(menu.slpEntryScreen) then menu.slpEntryScreen:Remove() end

    local main = menu.mainPanel
    local screen = menu:Add("DPanel")
    screen:SetSize(ScrW(), ScrH())
    screen:SetPos(0, 0)
    screen:SetZPos(1000)
    screen:SetMouseInputEnabled(true)
    screen:SetKeyboardInputEnabled(true)
    menu.slpEntryScreen = screen

    SLP_StopHelixMenuMusic(menu)
    SLP_StartMenuMusic(menu)

    screen.OnRemove = function()
        SLP_StopMenuMusic()
    end

    -- Keep Helix's original panels as the character/network controller only.
    main:SetVisible(false)
    local oldUndim = main.OnUndim
    main.OnUndim = function(self, ...)
        if oldUndim then oldUndim(self, ...) end
        if IsValid(screen) and IsValid(menu) and not menu:IsClosing() then
            screen:SetVisible(true)
            screen:MoveToFront()
        end
    end

    local function OpenCreation()
        local maxChars = hook.Run("GetMaxPlayerCharacter", LocalPlayer()) or ix.config.Get("maxCharacters", 5)
        if #ix.characters >= maxChars then
            menu:ShowNotice(3, L("maxCharacters"))
            return
        end
        screen:SetVisible(false)
        main:SetVisible(true)
        main:Dim()
        menu.newCharacterPanel:SetActiveSubpanel("faction", 0)
        menu.newCharacterPanel:SlideUp()
    end

    local function OpenSelection()
        if #ix.characters == 0 then return end
        screen:SetVisible(false)
        main:SetVisible(true)
        main:Dim()
        menu.loadCharacterPanel:SlideUp()
    end

    -- The logo sits directly above the centered text menu, like the supplied reference.
    local actions = screen:Add("DPanel")
    actions:SetSize(math.min(520, ScrW() - 40), 300)
    actions.Paint = nil

    CreateAction(actions, "НОВАЯ ЛИЧНОСТЬ", OpenCreation, false)
    CreateAction(actions, "ИДЕНТИФИКАЦИЯ", OpenSelection, #ix.characters == 0)
    CreateAction(actions, "ПАРАМЕТРЫ СИСТЕМЫ", function()
        RunConsoleCommand("gamemenucommand", "openoptionsdialog")
    end, false)

    if ix.config.Get("communityURL", "") ~= "" then
        CreateAction(actions, "СООБЩЕСТВО", function()
            gui.OpenURL(ix.config.Get("communityURL", ""))
        end, false)
    end

    CreateAction(actions,
        LocalPlayer().GetCharacter and LocalPlayer():GetCharacter() and "ВЕРНУТЬСЯ В ЗОНУ" or "ЗАВЕРШИТЬ СЕАНС",
        function()
            if LocalPlayer().GetCharacter and LocalPlayer():GetCharacter() then
                menu:Close()
            else
                RunConsoleCommand("disconnect")
            end
        end,
        false
    )

    local function LayoutMenu()
        local titleWidth = math.min(540, ScrW() * 0.38)
        local titleHeight = titleWidth * 0.34
        if not MAT_MENU_TITLE:IsError() and MAT_MENU_TITLE:Width() > 0 then
            titleHeight = titleWidth * MAT_MENU_TITLE:Height() / MAT_MENU_TITLE:Width()
        end

        local titleY = math.max(38, ScrH() * 0.16)
        local actionsY = titleY + titleHeight + math.max(18, ScrH() * 0.025)
        local actionsHeight = actions:GetTall()
        local maxActionsY = ScrH() - actionsHeight - 36
        if actionsY > maxActionsY then
            actionsY = math.max(24, maxActionsY)
        end

        actions:SetWide(math.min(520, ScrW() - 40))
        actions:SetPos((ScrW() - actions:GetWide()) * 0.5, actionsY)
        screen.SLPTitleX = (ScrW() - titleWidth) * 0.5
        screen.SLPTitleY = titleY
        screen.SLPTitleW = titleWidth
        screen.SLPTitleH = titleHeight
    end

    screen.Paint = function(self, w, h)
        local now = RealTime()
        local zoom = 1.035
        local span = 1 / zoom
        local driftX = math.sin(now * 0.12) * 0.004
        local driftY = math.cos(now * 0.10) * 0.004
        local u1 = (1 - span) * 0.5 + driftX
        local v1 = (1 - span) * 0.5 + driftY

        if not MAT_MENU_BACKGROUND:IsError() then
            surface.SetMaterial(MAT_MENU_BACKGROUND)
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRectUV(0, 0, w, h, u1, v1, u1 + span, v1 + span)
        else
            surface.SetDrawColor(8, 12, 12, 255)
            surface.DrawRect(0, 0, w, h)
        end

        -- Keep the artwork readable while giving the static image a little life.
        surface.SetDrawColor(0, 0, 0, 34)
        surface.DrawRect(0, 0, w, h)

        -- Slow drifting motes, like dust and radioactive particles in the air.
        for i = 1, #MENU_PARTICLES do
            local p = MENU_PARTICLES[i]
            local x = (p.x * w) + math.sin(now * 0.22 + p.phase) * 13
            local y = ((p.y * h - now * p.speed) % h)
            local pulse = 0.35 + 0.65 * math.abs(math.sin(now * 0.8 + p.phase))
            surface.SetDrawColor(116, 255, 82, 18 + pulse * 48)
            surface.DrawRect(x, y, p.size, p.size)
        end

        -- A faint moving atmospheric glow passes across the image.
        local sweepY = (now * 13) % (h + 100) - 50
        surface.SetDrawColor(100, 255, 105, 10)
        surface.DrawRect(0, sweepY, w, 2)

        if self.SLPTitleX then
            if not MAT_MENU_TITLE:IsError() then
                DrawTexture(MAT_MENU_TITLE, self.SLPTitleX, self.SLPTitleY, self.SLPTitleW, self.SLPTitleH, color_white)
            else
                draw.SimpleText("S.T.A.L.K.E.R. THE LOCAL PROJECT", "SLP_R1_HERO",
                    w * 0.5, self.SLPTitleY + self.SLPTitleH * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            end
        end
    end

    screen.Think = function(self)
        if not IsValid(menu) or menu:IsClosing() then return end

        -- Helix's original music callback is asynchronous; catch and stop its channel
        -- even if it finishes loading after our menu hook has already run.
        SLP_StopHelixMenuMusic(menu)
        LayoutMenu()
    end

    LayoutMenu()
end

local function StyleSelectionScreen(menu)
    if not IsValid(menu) or not IsValid(menu.loadCharacterPanel) then return end
    local panel = menu.loadCharacterPanel
    panel.Paint = function(_, w, h)
        surface.SetDrawColor(5, 8, 7, 250); surface.DrawRect(0, 0, w, h)
        DrawTexture(MAT_METAL, 0, 0, w, h, Color(170, 185, 155, 16))
        surface.SetDrawColor(C.edge); surface.DrawOutlinedRect(14, 14, w - 28, h - 28, 1)
        draw.SimpleText("ИДЕНТИФИКАЦИЯ // АРХИВ ПЕРСОНАЛА", "SLP_R1_SUB", 34, 40, C.lime, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("Выберите зарегистрированную личность", "SLP_R1_META", 34, 66, C.soft, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
    local function StyleTree(root)
        if not IsValid(root) then return end
        for _, child in ipairs(root:GetChildren()) do
            if IsValid(child) then
                if child.GetText and child.SetTextColor then
                    local t = tostring(child:GetText() or "")
                    if t ~= "" then
                        if t == "loadTitle" then child:SetText("ИДЕНТИФИКАЦИЯ") end
                        child:SetTextColor(C.olive)
                        child:SetExpensiveShadow(1, Color(0, 0, 0, 230))
                    end
                end
                if child.GetText and child.SetText then
                    local t = tostring(child:GetText() or "")
                    if t == "loadTitle" then child:SetText("ИДЕНТИФИКАЦИЯ") end
                end
                StyleTree(child)
            end
        end
    end
    StyleTree(panel)
end

local function StyleCreationScreen(menu)
    if not IsValid(menu) or not IsValid(menu.newCharacterPanel) then return end
    local panel = menu.newCharacterPanel
    local function StyleTree(root)
        if not IsValid(root) then return end
        for _, child in ipairs(root:GetChildren()) do
            if IsValid(child) then
                if child.GetText and child.SetTextColor then
                    local t = tostring(child:GetText() or "")
                    if t ~= "" then
                        child:SetTextColor(C.olive)
                        child:SetExpensiveShadow(1, Color(0, 0, 0, 230))
                    end
                end
                StyleTree(child)
            end
        end
    end
    StyleTree(panel)
end

hook.Add("OnCharacterMenuCreated", "SLP_TotalRevamp_Phase01", function(menu)
    timer.Simple(0, function()
        if not IsValid(menu) then return end
        BuildEntryScreen(menu)
        StyleSelectionScreen(menu)
        StyleCreationScreen(menu)
        local load = menu.loadCharacterPanel
        local create = menu.newCharacterPanel
        if IsValid(load) then
            local oldSlide = load.OnSlideUp
            load.OnSlideUp = function(self, ...)
                if oldSlide then oldSlide(self, ...) end
                StyleSelectionScreen(menu)
            end
        end
        if IsValid(create) then
            local oldSlide = create.OnSlideUp
            create.OnSlideUp = function(self, ...)
                if oldSlide then oldSlide(self, ...) end
                StyleCreationScreen(menu)
            end
        end
    end)
end)
