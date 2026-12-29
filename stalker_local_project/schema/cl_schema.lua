-- S.T.A.L.K.E.R. the Local Project — complete UI rebuild
-- Helix remains responsible for character networking, persistence and validation.
if not CLIENT then return end

local C = {
    bg = Color(9, 13, 11, 250),
    panel = Color(20, 27, 21, 248),
    panel2 = Color(29, 38, 29, 252),
    line = Color(111, 133, 87, 235),
    text = Color(226, 228, 213),
    muted = Color(147, 158, 133),
    accent = Color(177, 198, 126),
    green = Color(112, 199, 101),
    red = Color(151, 67, 55)
}

surface.CreateFont("slpUI_Title", {font = "Roboto Condensed", size = 40, weight = 900, extended = true})
surface.CreateFont("slpUI_Heading", {font = "Roboto Condensed", size = 23, weight = 800, extended = true})
surface.CreateFont("slpUI_Button", {font = "Roboto Condensed", size = 20, weight = 800, extended = true})
surface.CreateFont("slpUI_Mono", {font = "Roboto Mono", size = 12, weight = 600, extended = true})
surface.CreateFont("slpUI_Body", {font = "Roboto", size = 16, weight = 500, extended = true})

local function PaintButton(button, w, h)
    local hover = button:IsHovered()
    local down = button:IsDown()
    surface.SetDrawColor(0, 0, 0, 180)
    surface.DrawRect(2, 4, w - 4, h - 2)
    surface.SetDrawColor(down and Color(13, 20, 14) or (hover and Color(49, 64, 46) or C.panel2))
    surface.DrawRect(0, 0, w, h - 3)
    surface.SetDrawColor(hover and C.accent or C.line)
    surface.DrawOutlinedRect(0, 0, w, h - 3, 1)
    surface.SetDrawColor(C.accent)
    surface.DrawRect(0, 0, 4, h - 3)
    draw.SimpleText(button.slpLabel or "", "slpUI_Button", 17, (h - 3) * .5, button:GetEnabled() and C.text or C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    draw.SimpleText(button.slpHint or "", "slpUI_Mono", w - 14, (h - 3) * .5, C.accent, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
end

local function AddAction(parent, y, label, hint, callback, disabled)
    local button = parent:Add("DButton")
    button:SetText("")
    button:SetPos(18, y)
    button:SetSize(370, 48)
    button:SetEnabled(not disabled)
    button.slpLabel = label
    button.slpHint = hint
    button.Paint = PaintButton
    button.DoClick = callback
    return button
end

local function BuildMainMenu(menu)
    if not IsValid(menu) or menu.slpRebuilt then return end
    menu.slpRebuilt = true

    local main = menu.mainPanel
    if not IsValid(main) then return end

    -- Do not hide, reparent or mutate Helix controls. Our controls are independent,
    -- explicitly painted and placed above the original panel.
    local overlay = main:Add("DPanel")
    overlay:SetSize(410, 390)
    overlay:SetPos(math.max(24, main:GetWide() - 438), math.max(90, math.floor((main:GetTall() - 390) * .5)))
    overlay:SetZPos(32760)
    overlay:SetMouseInputEnabled(true)
    overlay:SetKeyboardInputEnabled(true)
    overlay.Paint = function(_, w, h)
        surface.SetDrawColor(5, 8, 6, 248)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(101, 123, 80, 255)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        surface.SetDrawColor(34, 45, 34, 255)
        surface.DrawOutlinedRect(6, 6, w - 12, h - 12, 1)
        surface.SetDrawColor(13, 19, 14, 255)
        surface.DrawRect(10, 10, w - 20, 54)
        draw.SimpleText("FIELD TERMINAL", "slpUI_Heading", 22, 29, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("LOCAL PROJECT // COMMAND", "slpUI_Mono", 22, 49, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        local pulse = .5 + .5 * math.sin(RealTime() * 3)
        surface.SetDrawColor(95, 220, 105, 70 + pulse * 160)
        surface.DrawRect(w - 29, 29, 7, 7)
        surface.SetDrawColor(85, 120, 74, 120)
        surface.DrawRect(16, 75, w - 32, 1)
        local scanY = 78 + ((RealTime() * 27) % math.max(h - 100, 1))
        surface.SetDrawColor(110, 170, 85, 12)
        surface.DrawRect(10, scanY, w - 20, 2)
        draw.SimpleText("CONNECTION: LOCAL SESSION", "slpUI_Mono", 18, h - 23, C.green, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("DENTSONNES", "slpUI_Mono", w - 18, h - 23, C.muted, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end

    local function ShowNotice(kind, key)
        if IsValid(menu) and menu.ShowNotice then menu:ShowNotice(kind, key) end
    end

    AddAction(overlay, 88, "СОЗДАТЬ ПЕРСОНАЖА", "NEW ID", function()
        local maximum = hook.Run("GetMaxPlayerCharacter", LocalPlayer()) or ix.config.Get("maxCharacters", 5)
        if #ix.characters >= maximum then
            ShowNotice(3, L("maxCharacters"))
            return
        end
        if not IsValid(menu.newCharacterPanel) then return end
        main:Dim()
        menu.newCharacterPanel:SetActiveSubpanel("faction", 0)
        menu.newCharacterPanel:SlideUp()
    end, false)

    AddAction(overlay, 145, "ВЫБРАТЬ ПЕРСОНАЖА", "IDENTITY", function()
        if #ix.characters == 0 or not IsValid(menu.loadCharacterPanel) then return end
        main:Dim()
        menu.loadCharacterPanel:SlideUp()
    end, #ix.characters == 0)

    AddAction(overlay, 202, "НАСТРОЙКИ", "SYSTEM", function()
        RunConsoleCommand("gamemenucommand", "openoptionsdialog")
    end, false)

    AddAction(overlay, 259, "ЗАКРЫТЬ МЕНЮ", "RETURN", function()
        if IsValid(menu) then menu:Close() end
    end, false)

    overlay.Think = function(panel)
        if not IsValid(main) then panel:Remove() return end
        local w, h = main:GetSize()
        local x = math.max(24, w - panel:GetWide() - 28)
        local y = math.max(90, math.floor((h - panel:GetTall()) * .5))
        if panel.x ~= x or panel.y ~= y then panel:SetPos(x, y) end
        panel:MoveToFront()
    end
end

hook.Add("OnCharacterMenuCreated", "SLP_TotalRework_MainActions", function(menu)
    timer.Simple(0, function()
        if IsValid(menu) then BuildMainMenu(menu) end
    end)
end)

-- Keep faction selection legible while leaving Helix's original selection logic intact.
hook.Add("OnCharacterMenuCreated", "SLP_TotalRework_FactionContrast", function(menu)
    timer.Simple(0, function()
        if not IsValid(menu) or not IsValid(menu.newCharacterPanel) then return end
        local creation = menu.newCharacterPanel
        local function walk(panel)
            if not IsValid(panel) then return end
            for _, child in ipairs(panel:GetChildren()) do
                if IsValid(child) then
                    if child.GetText and child.SetTextColor then
                        local text = tostring(child:GetText() or "")
                        if text ~= "" then
                            child:SetTextColor(C.accent)
                            child:SetExpensiveShadow(1, Color(0, 0, 0, 245))
                        end
                    end
                    walk(child)
                end
            end
        end
        walk(creation)
    end)
end)

-- Standalone PDA access command; character menu buttons remain the primary entry point.
concommand.Add("slp_pda", function()
    if IsValid(ix.gui.slpPDA) then ix.gui.slpPDA:Remove() end
    if isfunction(OpenPDA) then OpenPDA() end
end)
