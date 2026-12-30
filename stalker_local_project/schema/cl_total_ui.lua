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

local function DrawPlate(w, h, title)
    surface.SetDrawColor(C.deep); surface.DrawRect(0, 0, w, h)
    DrawTexture(MAT_METAL, 0, 0, w, h, Color(185, 195, 170, 24))
    surface.SetDrawColor(C.edge); surface.DrawOutlinedRect(0, 0, w, h, 2)
    surface.SetDrawColor(Color(0, 0, 0, 220)); surface.DrawOutlinedRect(5, 5, w - 10, h - 10, 1)
    surface.SetDrawColor(20, 29, 22, 255); surface.DrawRect(9, 9, w - 18, 34)
    DrawTexture(MAT_RUBBER, 9, 9, w - 18, 34, Color(160, 170, 145, 24))
    draw.SimpleText(title, "SLP_R1_META", 19, 26, C.olive, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    local p = 0.5 + math.sin(RealTime() * 2.7) * 0.5
    surface.SetDrawColor(115, 210, 105, 75 + p * 150); surface.DrawRect(w - 26, 22, 6, 6)
    surface.SetDrawColor(115, 210, 105, 20 + p * 40); surface.DrawOutlinedRect(w - 30, 18, 14, 14, 1)
end

local function CreateAction(parent, y, title, code, accent, callback, disabled)
    local b = parent:Add("DButton")
    b:SetText("")
    b:SetTall(58)
    b:Dock(TOP)
    b:DockMargin(0, 0, 0, 8)
    b:SetEnabled(not disabled)
    b.DoClick = callback
    b.Paint = function(self, w, h)
        local hover = self:IsHovered() and self:IsEnabled()
        local down = self:IsDown() and self:IsEnabled()
        local bg = disabled and Color(13, 18, 15, 235) or (down and Color(10, 17, 12, 255) or (hover and Color(43, 58, 39, 255) or C.plate2))
        surface.SetDrawColor(0, 0, 0, 180); surface.DrawRect(2, 4, w - 4, h - 2)
        surface.SetDrawColor(bg); surface.DrawRect(0, down and 2 or 0, w, h - 4)
        surface.SetDrawColor(accent or C.edge); surface.DrawOutlinedRect(0, down and 2 or 0, w, h - 4, 1)
        surface.SetDrawColor(accent or C.olive); surface.DrawRect(0, 0, 4, h - 4)
        draw.SimpleText(title, "SLP_R1_ACTION", 19, 25, disabled and C.soft or C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(code, "SLP_R1_META", 19, 48, disabled and C.soft or accent or C.olive, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("›", "SLP_R1_HERO", w - 24, h * 0.5 - 2, disabled and C.soft or accent or C.olive, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        if hover then surface.SetDrawColor(190, 210, 155, 45); surface.DrawOutlinedRect(4, 4, w - 8, h - 12, 1) end
    end
    return b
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
    SLP_StartMenuMusic(menu)
    screen.OnRemove = function()
        SLP_StopMenuMusic()
    end

    -- The stock panel remains alive as the Helix transition/controller, but its stock presentation is not shown.
    main:SetVisible(false)
    local oldUndim = main.OnUndim
    main.OnUndim = function(self, ...)
        if oldUndim then oldUndim(self, ...) end
        if IsValid(screen) and IsValid(menu) and not menu:IsClosing() then
            screen:SetVisible(true)
            screen:MoveToFront()
        end
    end

    local left = screen:Add("DPanel")
    left:SetPos(0, 0)
    left:SetSize(math.floor(ScrW() * 0.43), ScrH())
    left.Paint = function(_, w, h)
        surface.SetDrawColor(5, 8, 7, 168); surface.DrawRect(0, 0, w, h)
        DrawTexture(MAT_METAL, 0, 0, w, h, Color(170, 185, 155, 14))
        surface.SetDrawColor(C.edgeDim); surface.DrawRect(w - 2, 0, 2, h)
        surface.SetDrawColor(25, 36, 27, 230); surface.DrawRect(42, 42, 4, h - 84)
        surface.SetDrawColor(C.olive); surface.DrawRect(42, 42, 4, 132)
        local titleW = math.min(w - 96, 720)
        local titleH = titleW * 0.41
        DrawTexture(MAT_MENU_TITLE, 48, 48, titleW, titleH, Color(255, 255, 255, 248))
        local infoY = 48 + titleH + 18
        surface.SetDrawColor(C.edgeDim); surface.DrawRect(52, infoY, math.min(w - 104, 650), 1)
        draw.SimpleText("ЛОКАЛЬНАЯ ЗОНА  /  ЛИЧНОЕ ДЕЛО", "SLP_R1_META", 52, infoY + 23, C.soft, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        local pulse = 0.5 + 0.5 * math.sin(RealTime() * 2.4)
        local waveW = math.min(w - 112, 610)
        local waveY = infoY + 78
        for i = 0, 46 do
            local x = 52 + i * (waveW / 46)
            local a = math.sin(RealTime() * 2.1 - i * 0.45) * (8 + 14 * math.abs(math.sin(i * 0.21)))
            surface.SetDrawColor(115, 190, 100, 100 + pulse * 90)
            surface.DrawRect(x, waveY + a, 2, 2)
        end
        surface.SetDrawColor(85, 110, 75, 90); surface.DrawRect(72, h - 105, w - 125, 1)
        surface.SetDrawColor(100, 220, 110, 180); surface.DrawRect(72, h - 78, 7, 7)
        draw.SimpleText("LOCAL SESSION // LINK STABLE", "SLP_R1_META", 91, h - 74, C.lime, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("BY DENTSONNES  •  FIELD INTERFACE", "SLP_R1_META", 72, h - 48, C.soft, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local rightW = math.min(540, math.max(390, ScrW() - left:GetWide() - 90))
    local module = screen:Add("DPanel")
    module:SetSize(rightW, 500)
    module:SetPos(ScrW() - rightW - 58, math.floor((ScrH() - 500) * 0.5))
    module.Paint = function(_, w, h)
        DrawPlate(w, h, "TERMINAL // IDENTITY MANAGEMENT")
        draw.SimpleText("ДОСТУП К СИСТЕМЕ", "SLP_R1_SUB", 22, 70, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("Выберите операцию для продолжения", "SLP_R1_BODY", 22, 98, C.soft, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        surface.SetDrawColor(C.edgeDim); surface.DrawRect(20, 120, w - 40, 1)
        draw.SimpleText("SESSION STATUS", "SLP_R1_META", 22, h - 18, C.soft, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("AUTHENTICATED / LOCAL", "SLP_R1_META", w - 22, h - 18, C.lime, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end

    local actions = module:Add("DPanel")
    actions:SetPos(22, 139)
    actions:SetSize(rightW - 44, 350)
    actions.Paint = nil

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

    CreateAction(actions, 0, "НОВАЯ ЛИЧНОСТЬ", "CREATE DOSSIER  /  01", C.olive, OpenCreation, false)
    CreateAction(actions, 0, "ИДЕНТИФИКАЦИЯ", "CHARACTER ARCHIVE  /  02", C.lime, OpenSelection, #ix.characters == 0)
    CreateAction(actions, 0, "ПАРАМЕТРЫ СИСТЕМЫ", "CONFIGURATION  /  03", C.soft, function()
        RunConsoleCommand("gamemenucommand", "openoptionsdialog")
    end, false)
    if ix.config.Get("communityURL", "") ~= "" then
        CreateAction(actions, 0, "РАДИОСВЯЗЬ", "EXTERNAL UPLINK  /  04", C.olive, function()
            gui.OpenURL(ix.config.Get("communityURL", ""))
        end, false)
    end
    CreateAction(actions, 0, LocalPlayer().GetCharacter and LocalPlayer():GetCharacter() and "ВЕРНУТЬСЯ В ЗОНУ" or "ЗАВЕРШИТЬ СЕАНС", "SESSION CONTROL  /  ESC", C.red, function()
        if LocalPlayer().GetCharacter and LocalPlayer():GetCharacter() then
            menu:Close()
        else
            RunConsoleCommand("disconnect")
        end
    end, false)

    screen.Paint = function(_, w, h)
        DrawTexture(MAT_MENU_BACKGROUND, 0, 0, w, h, color_white)
        surface.SetDrawColor(2, 4, 4, 118); surface.DrawRect(0, 0, w, h)
        -- restrained CRT grain / telemetry lines over the Zone artwork.
        for i = 0, math.floor(h / 5) do
            surface.SetDrawColor(120, 145, 105, 5)
            surface.DrawRect(0, i * 5, w, 1)
        end
        surface.SetDrawColor(80, 105, 74, 28); surface.DrawOutlinedRect(16, 16, w - 32, h - 32, 1)
        local sweep = (RealTime() * 35) % h
        surface.SetDrawColor(125, 180, 95, 10); surface.DrawRect(18, sweep, w - 36, 2)
    end

    screen.Think = function(self)
        if not IsValid(menu) or menu:IsClosing() then return end
        local lw = math.floor(ScrW() * 0.43)
        left:SetSize(lw, ScrH())
        module:SetSize(rightW, 470)
        module:SetPos(ScrW() - rightW - 58, math.floor((ScrH() - 470) * 0.5))
        if ScrW() < 1100 then
            left:SetWide(math.floor(ScrW() * 0.34))
            module:SetPos(ScrW() - rightW - 24, math.floor((ScrH() - 470) * 0.5))
        end
    end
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
