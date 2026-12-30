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

surface.CreateFont("SLP_R1_HERO", {font = "Roboto Condensed", size = 62, weight = 900, extended = true})
surface.CreateFont("SLP_R1_SUB", {font = "Roboto Condensed", size = 29, weight = 800, extended = true})
surface.CreateFont("SLP_R1_ACTION", {font = "Roboto Condensed", size = 30, weight = 900, extended = true})
surface.CreateFont("SLP_R1_META", {font = "Roboto Mono", size = 14, weight = 700, extended = true})
surface.CreateFont("SLP_R1_BODY", {font = "Roboto", size = 18, weight = 600, extended = true})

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
    button:SetTall(66)
    button:Dock(TOP)
    button:DockMargin(0, 0, 0, 9)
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
for i = 1, 200 do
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
    actions:SetSize(math.min(660, ScrW() - 40), 420)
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
        local titleWidth = math.min(760, ScrW() * 0.56)
        local titleHeight = titleWidth * 0.34
        if not MAT_MENU_TITLE:IsError() and MAT_MENU_TITLE:Width() > 0 then
            titleHeight = titleWidth * MAT_MENU_TITLE:Height() / MAT_MENU_TITLE:Width()
        end

        local titleY = math.max(28, ScrH() * 0.105)
        local actionsY = titleY + titleHeight + math.max(18, ScrH() * 0.025)
        local actionsHeight = actions:GetTall()
        local maxActionsY = ScrH() - actionsHeight - 36
        if actionsY > maxActionsY then
            actionsY = math.max(24, maxActionsY)
        end

        actions:SetWide(math.min(660, ScrW() - 40))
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
            local pulse = 0.22 + 0.78 * math.abs(math.sin(now * 0.72 + p.phase))
            surface.SetDrawColor(116, 255, 105, 28 + pulse * 92)
            surface.DrawRect(x, y, p.size + (i % 6 == 0 and 2 or 0), p.size + (i % 6 == 0 and 2 or 0))
            if i % 8 == 0 then
                surface.SetDrawColor(155, 255, 145, 22 + pulse * 35)
                surface.DrawLine(x - 10, y, x + 10, y)
            end
        end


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

local function SLP_PaintAtmosphere(panel, w, h, title, subtitle)
    local now = RealTime()
    local zoom = 1.035
    local span = 1 / zoom
    local u1 = (1 - span) * 0.5 + math.sin(now * 0.12) * 0.004
    local v1 = (1 - span) * 0.5 + math.cos(now * 0.10) * 0.004

    if not MAT_MENU_BACKGROUND:IsError() then
        surface.SetMaterial(MAT_MENU_BACKGROUND)
        surface.SetDrawColor(255, 255, 255, 255)
        surface.DrawTexturedRectUV(0, 0, w, h, u1, v1, u1 + span, v1 + span)
    else
        surface.SetDrawColor(8, 12, 12, 255)
        surface.DrawRect(0, 0, w, h)
    end

    surface.SetDrawColor(0, 0, 0, 92)
    surface.DrawRect(0, 0, w, h)

    -- Larger, softer particles and occasional bright motes for a more cinematic atmosphere.
    for i = 1, #MENU_PARTICLES do
        local p = MENU_PARTICLES[i]
        local x = p.x * w + math.sin(now * 0.22 + p.phase) * 22
        local y = (p.y * h - now * (p.speed * 1.35)) % h
        local pulse = 0.25 + 0.75 * math.abs(math.sin(now * 0.72 + p.phase))
        local size = p.size + (i % 5 == 0 and 2 or 0)
        surface.SetDrawColor(116, 255, 82, 25 + pulse * (i % 5 == 0 and 100 or 62))
        surface.DrawRect(x, y, size, size)
        if i % 7 == 0 then
            surface.SetDrawColor(116, 255, 82, 18 + pulse * 26)
            surface.DrawOutlinedRect(x - 3, y - 3, size + 6, size + 6, 1)
        end
    end


    -- Soft vignette strips keep text and character preview readable.
    surface.SetDrawColor(0, 0, 0, 70)
    surface.DrawRect(0, 0, w, 82)
    surface.DrawRect(0, h - 58, w, 58)

    draw.SimpleText(title or "", "SLP_R1_HERO", 44, 42, color_white, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    if subtitle and subtitle ~= "" then
        draw.SimpleText(subtitle, "SLP_R1_META", 48, 76, Color(220, 230, 215, 210), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
end

local function SLP_FactionColor(faction)
    if not faction then return Color(235, 238, 230) end
    local name = tostring(faction.name or "")
    if name == "Грех" or name == "Тёмное Небо" or name == "Темное Небо" then
        return Color(248, 248, 242)
    end
    return faction.color or Color(235, 238, 230)
end

local function SLP_StyleTree(root)
    if not IsValid(root) then return end

    for _, child in ipairs(root:GetChildren()) do
        if not IsValid(child) then continue end

        local class = child:GetClassName()
        if class == "ixMenuButton" or class == "ixMenuSelectionButton" or class == "DButton" then
            if not child.SLPStyled then
                child.SLPStyled = true
                child:SetTall(math.max(child:GetTall(), 50))
                if child.SetFont then child:SetFont("SLP_R1_ACTION") end
                child:SetTextColor(Color(248, 248, 242))
                child.Paint = function(self, w, h)
                    local hover = self:IsHovered() and self:IsEnabled()
                    local selected = self.GetSelected and self:GetSelected()
                    local faction = self.faction and ix.faction.indices[self.faction] or nil
                    local tint = faction and SLP_FactionColor(faction) or Color(230, 235, 226)
                    local alpha = not self:IsEnabled() and 100 or (hover and 255 or (selected and 255 or 225))
                    local text = self:GetText() or ""
                    draw.SimpleText(text, "SLP_R1_ACTION", 16, h * 0.5 + 1, Color(0, 0, 0, 210), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                    draw.SimpleText(text, "SLP_R1_ACTION", 16, h * 0.5, Color(tint.r, tint.g, tint.b, alpha), TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                    if hover or selected then
                        surface.SetDrawColor(tint.r, tint.g, tint.b, selected and 210 or 135)
                        surface.DrawRect(14, h - 3, math.max(32, w * 0.48), 2)
                    end
                end
            end
        elseif class == "DLabel" then
            child:SetTextColor(Color(248, 248, 242))
            child:SetExpensiveShadow(1, Color(0, 0, 0, 245))
            if child.SetFont then
                local targetFont = child:GetTall() >= 44 and "SLP_R1_HERO" or (child:GetTall() >= 28 and "SLP_R1_SUB" or "SLP_R1_BODY")
                if child:GetFont() ~= targetFont then child:SetFont(targetFont) end
            end
        elseif (class == "ixTextEntry" or class == "DTextEntry") and not child.SLPStyled then
            child.SLPStyled = true
            child:SetTextColor(Color(250, 250, 245))
            child:SetCursorColor(Color(180, 255, 145))
            child:SetFont("SLP_R1_BODY")
            child.Paint = function(self, w, h)
                surface.SetDrawColor(5, 9, 8, 205)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(115, 160, 95, 160)
                surface.DrawRect(0, h - 2, w, 2)
                self:DrawTextEntryText(Color(248, 248, 242), Color(180, 255, 145), Color(248, 248, 242))
            end
        elseif class == "DModelPanel" or class == "ixModelPanel" then
            if not child.SLPModelStyled then
                child.SLPModelStyled = true
                child:SetAmbientLight(Color(205, 205, 195))
                child:SetDirectionalLight(BOX_TOP, Color(245, 240, 225))
                child:SetDirectionalLight(BOX_FRONT, Color(225, 220, 205))
                child:SetColor(Color(255, 255, 255))
                child:SetFOV(48)
                if child.Entity and IsValid(child.Entity) then child.Entity:SetColor(Color(255, 255, 255)) end
                if child.brightness then child.brightness = 1.12 end
            end
        end

        SLP_StyleTree(child)
    end
end

local function SLP_StyleSubpanelTitles(root)
    if not IsValid(root) then return end
    if istable(root.subpanels) then
        for _, subpanel in ipairs(root.subpanels) do
            if IsValid(subpanel) and IsValid(subpanel.title) then
                subpanel.title:SetFont("SLP_R1_SUB")
                subpanel.title:SetTextColor(Color(242, 242, 235))
                subpanel.title:SetExpensiveShadow(1, Color(0, 0, 0, 235))
            end
        end
    end
end

local function SLP_SetLabelTree(root)
    if not IsValid(root) then return end
    SLP_StyleSubpanelTitles(root)
    for _, child in ipairs(root:GetChildren()) do
        if not IsValid(child) then continue end
        local class = child:GetClassName()
        if class == "DLabel" then
            child:SetTextColor(Color(242, 242, 235))
            child:SetExpensiveShadow(1, Color(0, 0, 0, 235))
            local current = string.lower(tostring(child:GetText() or ""))
            if current == "загрузить персонажа" or current == "load character" or current == "выберите фракцию"
                or current == "опиши свою личность" or current == "навыки" then
                child:SetFont("SLP_R1_SUB")
            end
        elseif (class == "ixTextEntry" or class == "DTextEntry") and not child.SLPNeutralEntry then
            child.SLPNeutralEntry = true
            child:SetTextColor(Color(245, 245, 238))
            child:SetCursorColor(Color(220, 225, 215))
            child.Paint = function(self, w, h)
                surface.SetDrawColor(8, 10, 10, 220)
                surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(175, 180, 170, 170)
                surface.DrawRect(0, h - 2, w, 2)
                self:DrawTextEntryText(Color(245, 245, 238), Color(220, 225, 215), Color(245, 245, 238))
            end
        elseif (class == "ixModelPanel" or class == "DModelPanel") and not child.SLPNeutralModel then
            child.SLPNeutralModel = true
            child:SetFOV(55)
        end
        SLP_SetLabelTree(child)
    end
end

-- Selection is left to Helix. We only change the background and label colors:
-- no Dock/SetPos/SetSize overrides on its list, carousel or action buttons.
local function StyleSelectionScreen(menu)
    if not IsValid(menu) or not IsValid(menu.loadCharacterPanel) then return end
    local panel = menu.loadCharacterPanel
    menu.Paint = function() end
    panel.Paint = function(self, w, h)
        SLP_PaintAtmosphere(self, w, h, "ИДЕНТИФИКАЦИЯ", "АРХИВ ПЕРСОНАЛА  //  ВЫБЕРИТЕ ЛИЧНОСТЬ")
    end
    panel.Think = function(self)
        SLP_SetLabelTree(self)
    end
    SLP_SetLabelTree(panel)
end

local function StyleCreationScreen(menu)
    if not IsValid(menu) or not IsValid(menu.newCharacterPanel) then return end
    local panel = menu.newCharacterPanel
    menu.Paint = function() end
    panel.Paint = function(self, w, h)
        SLP_PaintAtmosphere(self, w, h, "СОЗДАНИЕ ЛИЧНОСТИ", "РЕГИСТРАЦИЯ НОВОГО СТАЛКЕРА  //  ВЫБОР ПУТИ В ЗОНЕ")
    end

    local factionDetails, factionTitle, factionTag, factionDesc, factionScroll
    local currentFactionIndex
    SLP_StyleSubpanelTitles(panel)
    for _, subpanelName in ipairs({"faction", "description", "attributes"}) do
        local subpanel = panel[subpanelName]
        if IsValid(subpanel) and IsValid(subpanel.title) then
            subpanel.title:SetFont("SLP_R1_SUB")
            subpanel.title:SetTextColor(Color(242, 242, 235))
            subpanel.title:SetExpensiveShadow(1, Color(0, 0, 0, 235))
        end
    end

    local function EnsureFactionDetails()
        local factionPanel = panel.factionPanel
        if not IsValid(factionPanel) then return end
        if IsValid(factionPanel.SLPDetailsPanel) then
            factionDetails = factionPanel.SLPDetailsPanel
            factionTitle = factionDetails.SLPTitle
            factionTag = factionDetails.SLPTag
            factionScroll = factionDetails.SLPScroll
            factionDesc = factionDetails.SLPDescription
            return
        end

        factionDetails = factionPanel:Add("DPanel")
        factionPanel.SLPDetailsPanel = factionDetails
        factionDetails:SetMouseInputEnabled(true)

        factionTitle = factionDetails:Add("DLabel")
        factionDetails.SLPTitle = factionTitle
        factionTitle:SetFont("SLP_R1_SUB")
        factionTitle:SetPos(22, 24)
        factionTitle:SetSize(400, 40)
        factionTitle:SetTextColor(color_white)
        factionTitle:SetExpensiveShadow(1, Color(0, 0, 0, 245))

        factionTag = factionDetails:Add("DLabel")
        factionDetails.SLPTag = factionTag
        factionTag:SetFont("SLP_R1_META")
        factionTag:SetPos(24, 66)
        factionTag:SetSize(400, 28)
        factionTag:SetTextColor(Color(215, 220, 210))

        factionScroll = factionDetails:Add("DScrollPanel")
        factionDetails.SLPScroll = factionScroll
        factionScroll:SetPos(22, 106)
        factionScroll:SetSize(400, 260)
        local bar = factionScroll:GetVBar()
        bar:SetWide(6)
        bar:SetHideButtons(true)
        bar.Paint = function(_, w, h)
            surface.SetDrawColor(0, 0, 0, 100)
            surface.DrawRect(0, 0, w, h)
        end
        bar.btnGrip.Paint = function(_, w, h)
            surface.SetDrawColor(165, 175, 155, 190)
            surface.DrawRect(1, 0, w - 2, h)
        end

        factionDesc = factionScroll:Add("DLabel")
        factionDetails.SLPDescription = factionDesc
        factionDesc:Dock(TOP)
        factionDesc:SetFont("SLP_R1_BODY")
        factionDesc:SetTextColor(Color(238, 240, 232))
        factionDesc:SetWrap(true)
        factionDesc:SetAutoStretchVertical(true)
        factionDesc:SetContentAlignment(7)
        factionDesc:SetText("Выберите группировку, чтобы ознакомиться с её историей и принципами.")

        factionDetails.Paint = function(self, w, h)
            local faction = currentFactionIndex and ix.faction.indices[currentFactionIndex]
            local tint = SLP_FactionColor(faction)
            surface.SetDrawColor(5, 8, 8, 172)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(tint.r, tint.g, tint.b, 170)
            surface.DrawRect(0, 0, 3, h)
            surface.SetDrawColor(tint.r, tint.g, tint.b, 32)
            surface.DrawRect(3, 0, w - 3, 2)
        end
    end

    local function FindSelectedFaction()
        local selectedButton
        for _, button in ipairs(panel.factionButtons or {}) do
            if IsValid(button) and button.GetSelected and button:GetSelected() then
                selectedButton = button
                break
            end
        end

        local factionIndex = IsValid(selectedButton) and selectedButton.faction
            or (istable(panel.payload) and panel.payload.faction)
        if not factionIndex then return nil end
        return factionIndex, ix.faction.indices[factionIndex]
    end

    local function UpdateFactionInfo()
        if not IsValid(panel.factionPanel) then return end
        local factionIndex, selected = FindSelectedFaction()
        if not selected then return end

        currentFactionIndex = factionIndex
        local tint = SLP_FactionColor(selected)
        if IsValid(factionTitle) then
            local factionName = selected.name or "ГРУППИРОВКА"
            factionTitle:SetText(string.upper(tostring(L(factionName) or factionName)))
            factionTitle:SetTextColor(tint)
        end
        if IsValid(factionTag) then
            factionTag:SetText(selected.stalkerTagline or "ДАННЫЕ ГРУППИРОВКИ")
            factionTag:SetTextColor(tint)
        end
        if IsValid(factionDesc) then
            factionDesc:SetText(selected.description or "Информация о группировке отсутствует.")
            factionDesc:InvalidateLayout(true)
            if IsValid(factionScroll) then factionScroll:InvalidateLayout(true) end
        end
    end

    local function AlignAction(button, targetY, side)
        if not IsValid(button) then return end
        local parent = button:GetParent()
        if not IsValid(parent) then return end
        -- Align by the buttons' bottom edge, not their top edge. Helix puts
        -- "return" and "proceed" under different parents, so convert one shared
        -- panel-space baseline into each button parent's local coordinates.
        button:Dock(NODOCK)
        button:SetSize(220, 48)
        local _, screenBaseline = panel:LocalToScreen(0, targetY)
        local _, localBaseline = parent:ScreenToLocal(0, screenBaseline)
        local x = side == "right" and (parent:GetWide() - 234) or 18
        button:SetPos(x, localBaseline - button:GetTall())
    end

    local function AlignFooter(root, targetY)
        if not IsValid(root) then return end
        for _, child in ipairs(root:GetChildren()) do
            if not IsValid(child) then continue end
            if child.GetText and child.DoClick then
                local label = string.lower(tostring(child:GetText() or ""))
                if string.find(label, "вернуться", 1, true) or string.find(label, "назад", 1, true) or string.find(label, "back", 1, true) or label == "return" then
                    AlignAction(child, targetY, "left")
                elseif string.find(label, "продолжить", 1, true) or string.find(label, "continue", 1, true) or string.find(label, "proceed", 1, true) or label == "proceed" then
                    AlignAction(child, targetY, "right")
                end
            end
            AlignFooter(child, targetY)
        end
    end

    local function StyleFactionButtons()
        for _, button in ipairs(panel.factionButtons or {}) do
            if IsValid(button) and not button.SLPFactionStyled then
                button.SLPFactionStyled = true
                button:SetTall(50)
                button:SetFont("SLP_R1_ACTION")
                button:SetTextColor(Color(245, 245, 238))
                button.Paint = function(self, w, h)
                    local selected = self.GetSelected and self:GetSelected()
                    local hovered = self:IsHovered()
                    local alpha = selected and 230 or (hovered and 150 or 85)
                    if selected or hovered then
                        surface.SetDrawColor(210, 215, 205, alpha)
                        surface.DrawRect(0, h - 2, w * 0.72, 2)
                    end
                end
            end
        end
    end

    local function Layout()
        if not IsValid(panel) then return end
        local factionPanel = panel.factionPanel
        if IsValid(factionPanel) then
            EnsureFactionDetails()
            local w, h = factionPanel:GetWide(), factionPanel:GetTall()
            local top = 122
            local contentH = math.max(210, h - top - 86)
            local buttonW = math.Clamp(w * 0.22, 220, 310)
            local modelW = math.Clamp(w * 0.32, 300, 440)
            local gap = 14

            if IsValid(panel.factionButtonsPanel) then
                panel.factionButtonsPanel:Dock(NODOCK)
                panel.factionButtonsPanel:SetPos(28, top)
                panel.factionButtonsPanel:SetSize(buttonW, contentH)
            end

            local modelList = IsValid(panel.factionModel) and panel.factionModel:GetParent()
            if IsValid(modelList) then
                modelList:Dock(NODOCK)
                modelList:SetPos(28 + buttonW + gap, top)
                modelList:SetSize(modelW, contentH)
                if IsValid(panel.factionModel) then
                    panel.factionModel:Dock(NODOCK)
                    panel.factionModel:SetPos(0, 0)
                    panel.factionModel:SetSize(modelW, contentH - 52)
                    panel.factionModel:SetFOV(55)
                end
            end

            if IsValid(factionDetails) then
                local x = 28 + buttonW + gap + modelW + gap
                factionDetails:SetPos(x, top)
                factionDetails:SetSize(math.max(220, w - x - 28), contentH)
                if IsValid(factionTitle) then factionTitle:SetWide(factionDetails:GetWide() - 44) end
                if IsValid(factionTag) then factionTag:SetWide(factionDetails:GetWide() - 48) end
                if IsValid(factionScroll) then
                    factionScroll:SetSize(factionDetails:GetWide() - 44, contentH - 128)
                    if IsValid(factionDesc) then factionDesc:SetWide(factionScroll:GetWide() - 12) end
                end
            end

            StyleFactionButtons()
            AlignFooter(factionPanel, h - 58)
        end

        if IsValid(panel.description) then AlignFooter(panel.description, panel.description:GetTall() - 58) end
        if IsValid(panel.attributes) then AlignFooter(panel.attributes, panel.attributes:GetTall() - 58) end
        SLP_SetLabelTree(panel)
        UpdateFactionInfo()
    end

    panel.Think = Layout
    Layout()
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
