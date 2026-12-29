-- S.T.A.L.K.E.R. the Local Project — Field PDA interface (v8)
-- All character/network actions remain owned by Helix.
if not CLIENT then return end

local metalTexture = Material("stalker_local_project/pda_brushed_olive_metal", "smooth")
local rubberTexture = Material("stalker_local_project/pda_rubber_grain", "smooth")

local C = {
    bg = Color(9, 13, 11, 252),
    panel = Color(19, 27, 22, 250),
    panel2 = Color(28, 38, 30, 248),
    panelHover = Color(48, 65, 43, 252),
    line = Color(91, 112, 73, 235),
    text = Color(218, 222, 203),
    muted = Color(145, 158, 127),
    accent = Color(166, 190, 105),
    green = Color(119, 190, 87),
    black = Color(4, 7, 5, 245),
    light = Color(235, 232, 210)
}

surface.CreateFont("slpTitle", {font = "Roboto Condensed", size = 38, weight = 900, extended = true})
surface.CreateFont("slpSubtitle", {font = "Roboto Condensed", size = 19, weight = 700, extended = true})
surface.CreateFont("slpButton", {font = "Roboto Condensed", size = 21, weight = 800, extended = true})
surface.CreateFont("slpBody", {font = "Roboto", size = 16, weight = 500, extended = true})
surface.CreateFont("slpSmall", {font = "Roboto Mono", size = 12, weight = 600, extended = true})

local function DrawFrame(w, h, title)
    surface.SetDrawColor(C.bg); surface.DrawRect(0, 0, w, h)
    surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0, 0, w, h, 2)
    surface.SetDrawColor(7, 11, 8, 255); surface.DrawRect(5, 5, w - 10, 29)
    draw.SimpleText(title or "FIELD TERMINAL // LOCAL PROJECT", "slpSmall", 14, 19, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    draw.SimpleText("● LINK ACTIVE", "slpSmall", w - 14, 19, C.green, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    surface.SetDrawColor(C.line.r, C.line.g, C.line.b, 75)
    for x = 12, w - 12, 8 do surface.DrawRect(x, h - 8, 3, 1) end
    -- Hardware heartbeat: the status lamp breathes and briefly brightens.
    local pulse = 0.5 + 0.5 * math.sin(RealTime() * 3.2)
    local blink = (math.sin(RealTime() * 5.4) > 0.35) and 255 or 70
    surface.SetDrawColor(85, 220, 105, blink)
    surface.DrawRect(w - 112, 14, 5, 5)
    surface.SetDrawColor(85, 220, 105, 18 + pulse * 34)
    surface.DrawOutlinedRect(w - 116, 10, 13, 13, 1)
    surface.SetDrawColor(105, 150, 88, 55 + pulse * 70)
    surface.DrawRect(12, 34, math.floor((w - 24) * (0.25 + pulse * 0.72)), 1)
end

local function StyleButton(btn, faction)
    if not IsValid(btn) then return end
    btn:SetTall(math.max(btn:GetTall(), 40))
    btn:SetFont("slpButton")
    local darkFaction = faction and (faction.name == "Тёмное Небо" or faction.name == "Грех")
    btn:SetTextColor(darkFaction and C.light or C.text)
    btn:SetContentAlignment(4)
    btn:SetTextInset(faction and 52 or 16, 0)
    btn.Paint = function(pnl, w, h)
        local selected = pnl.GetSelected and pnl:GetSelected()
        surface.SetDrawColor((selected or pnl:IsHovered()) and C.panelHover or C.panel2)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(faction and faction.color or C.line)
        surface.DrawRect(0, 0, 4, h)
        surface.SetDrawColor(0, 0, 0, 150); surface.DrawOutlinedRect(0, 0, w, h, 1)
        if faction and faction.icon then
            local iconMat = Material(faction.icon, "smooth")
            if not iconMat:IsError() then
                surface.SetMaterial(iconMat)
                surface.SetDrawColor(255, 255, 255, 235)
                surface.DrawTexturedRect(12, (h - 28) * 0.5, 28, 28)
            end
        end
        draw.SimpleText(pnl:GetText(), pnl:GetFont(), faction and 50 or 16, h / 2, darkFaction and C.light or C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
end

-- Keep Helix's title labels readable while replacing its bright default accent.
local function StyleCreationLabels(root)
    if not IsValid(root) then return end
    for _, child in ipairs(root:GetChildren()) do
        if not IsValid(child) then continue end
        if child.GetText and child.SetTextColor then
            local value = tostring(child:GetText() or "")
            if value ~= "" then
                child:SetTextColor(C.accent)
                child:SetExpensiveShadow(1, Color(0, 0, 0, 230))
            end
        end
        StyleCreationLabels(child)
    end
end

-- Faction panel: readable database card, kept clear of the character silhouette.
local originalNew = vgui.GetControlTable("ixCharMenuNew")
if originalNew and originalNew.Init and originalNew.Populate then
    local PANEL = {}
    for k, v in pairs(originalNew) do PANEL[k] = v end
    local oldInit, oldPopulate, oldSlide = originalNew.Init, originalNew.Populate, originalNew.OnSlideUp

    local function GetFaction(index) return ix.faction.indices[index] end

    function PANEL:Init()
        oldInit(self)
        StyleCreationLabels(self)
        -- Remove Helix's bright stock panel/header paint without touching its controls.
        self.Paint = function(_, w, h)
            surface.SetDrawColor(C.bg); surface.DrawRect(0, 0, w, h)
        end
        local host = IsValid(self.factionModel) and self.factionModel:GetParent() or self
        if not IsValid(host) then host = self end
        local card = host:Add("DPanel")
        card:SetSize(390, 246)
        card:SetPos(math.max(8, host:GetWide() - 406), 12)
        card:SetZPos(20)
        card.Think = function(pnl)
            local x = math.max(8, host:GetWide() - pnl:GetWide() - 12)
            if pnl.x ~= x then pnl:SetPos(x, 12) end
        end
        card.Paint = function(_, w, h) DrawFrame(w, h, "PDA // FACTION DATABASE") end
        card.PaintOver = function(_, w, h)
            -- Small animated targeting brackets and a moving scan beam make the database feel like hardware.
            local pulse = 0.5 + 0.5 * math.sin(RealTime() * 3.8)
            local y = 42 + ((RealTime() * 24) % math.max(h - 50, 1))
            surface.SetDrawColor(120, 185, 91, 13 + pulse * 12)
            surface.DrawRect(8, y, w - 16, 1)
            surface.SetDrawColor(135, 174, 98, 80 + pulse * 70)
            surface.DrawOutlinedRect(7, 7, w - 14, h - 14, 1)
            surface.DrawRect(7, 7, 18, 2); surface.DrawRect(7, 7, 2, 18)
            surface.DrawRect(w - 25, h - 9, 18, 2); surface.DrawRect(w - 9, h - 25, 2, 18)
        end
        self.stalkerFactionInfo = card

        local emblem = card:Add("DImage")
        emblem:SetPos(15, 49); emblem:SetSize(64, 64)
        self.stalkerFactionEmblem = emblem

        self.stalkerFactionTitle = card:Add("DLabel")
        self.stalkerFactionTitle:SetPos(91, 47); self.stalkerFactionTitle:SetSize(282, 27)
        self.stalkerFactionTitle:SetFont("slpSubtitle"); self.stalkerFactionTitle:SetTextColor(C.text)
        self.stalkerFactionTitle:SetContentAlignment(4)

        self.stalkerFactionTag = card:Add("DLabel")
        self.stalkerFactionTag:SetPos(91, 77); self.stalkerFactionTag:SetSize(282, 24)
        self.stalkerFactionTag:SetFont("slpSmall"); self.stalkerFactionTag:SetTextColor(C.accent)
        self.stalkerFactionTag:SetContentAlignment(4)

        self.stalkerFactionDescScroll = card:Add("DScrollPanel")
        self.stalkerFactionDescScroll:SetPos(14, 125)
        self.stalkerFactionDescScroll:SetSize(362, 108)
        local vbar = self.stalkerFactionDescScroll:GetVBar()
        vbar:SetWide(5)
        vbar:SetHideButtons(true)
        vbar.Paint = function(_, w, h)
            surface.SetDrawColor(7, 11, 8, 180); surface.DrawRect(0, 0, w, h)
        end
        vbar.btnGrip.Paint = function(_, w, h)
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 190); surface.DrawRect(0, 0, w, h)
        end
        self.stalkerFactionDesc = self.stalkerFactionDescScroll:Add("DLabel")
        self.stalkerFactionDesc:Dock(TOP)
        self.stalkerFactionDesc:SetWide(345)
        self.stalkerFactionDesc:SetFont("slpBody"); self.stalkerFactionDesc:SetTextColor(C.text)
        self.stalkerFactionDesc:SetWrap(true); self.stalkerFactionDesc:SetAutoStretchVertical(true)
        self.stalkerFactionDesc:SetContentAlignment(7)
        self.stalkerFactionDesc.PerformLayout = function(label, w, h)
            label:SetWide(math.max(100, self.stalkerFactionDescScroll:GetWide() - 18))
            label:SizeToContentsY()
        end
    end

    function PANEL:UpdateStalkerFactionInfo(index)
        local faction = GetFaction(index)
        if not faction or not IsValid(self.stalkerFactionInfo) then return end
        local dark = faction.name == "Тёмное Небо" or faction.name == "Грех"
        self.stalkerFactionTitle:SetText(string.upper(faction.name or "UNKNOWN"))
        self.stalkerFactionTitle:SetTextColor(dark and C.light or faction.color or C.text)
        self.stalkerFactionTag:SetText(faction.stalkerTagline or "ДАННЫЕ ГРУППИРОВКИ")
        self.stalkerFactionDesc:SetText(faction.description or "Информация отсутствует.")
        local mat = faction.stalkerEmblem and Material(faction.stalkerEmblem, "smooth") or nil
        if mat and not mat:IsError() then
            self.stalkerFactionEmblem:SetMaterial(mat); self.stalkerFactionEmblem:SetVisible(true)
        else
            self.stalkerFactionEmblem:SetVisible(false)
        end
        self.stalkerFactionDesc:InvalidateLayout(true)
        self.stalkerFactionDescScroll:InvalidateLayout(true)
        self.stalkerFactionInfo:InvalidateLayout(true)
    end

    function PANEL:Populate()
        oldPopulate(self)
        StyleCreationLabels(self)
        if IsValid(self.factionPanel) then
            self.factionPanel.Paint = function(_, w, h)
                surface.SetDrawColor(C.bg); surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0, 0, w, h, 1)
            end
        end
        if self.factionButtons then
            for _, button in ipairs(self.factionButtons) do
                if IsValid(button) and not button.stalkerWrapped then
                    button.stalkerWrapped = true
                    local oldSelected = button.OnSelected
                    button.OnSelected = function(panel)
                        if oldSelected then oldSelected(panel) end
                        self:UpdateStalkerFactionInfo(panel.faction)
                    end
                    local faction = GetFaction(button.faction)
                    StyleButton(button, faction)
                    if faction then button:SetText(string.upper(faction.name or "UNKNOWN"), true) end
                end
            end
        end
        if self.payload and self.payload.faction then
            self:UpdateStalkerFactionInfo(self.payload.faction)
        elseif self.factionButtons then
            for _, button in ipairs(self.factionButtons) do
                if IsValid(button) and button.GetSelected and button:GetSelected() then
                    self:UpdateStalkerFactionInfo(button.faction); break
                end
            end
        end
    end

    function PANEL:OnSlideUp()
        if oldSlide then oldSlide(self) end
        self:Populate()
    end
    vgui.Register("ixCharMenuNew", PANEL, "ixCharMenuPanel")
end

-- Main menu v6: detach Helix actions from its Dock-managed scroll canvas.
-- The original buttons and their DoClick handlers are preserved; only their parent/layout changes.
local originalMain = vgui.GetControlTable("ixCharMenuMain")
if originalMain and originalMain.Init then
    local MAIN = {}
    for k, v in pairs(originalMain) do MAIN[k] = v end
    local oldInit = originalMain.Init

    local function PaintHardwareCard(_, w, h)
        surface.SetDrawColor(7, 11, 8, 248); surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(83, 106, 69, 245); surface.DrawOutlinedRect(0, 0, w, h, 2)
        surface.SetDrawColor(29, 42, 30, 255); surface.DrawOutlinedRect(5, 5, w - 10, h - 10, 1)
        surface.SetDrawColor(17, 26, 19, 255); surface.DrawRect(8, 8, w - 16, 29)
        draw.SimpleText("FIELD TERMINAL  //  COMMAND MENU", "slpSmall", 17, 22, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        local pulse = 0.5 + 0.5 * math.sin(RealTime() * 3.1)
        local blink = math.sin(RealTime() * 5.2) > 0.1 and 245 or 45
        surface.SetDrawColor(92, 224, 105, blink); surface.DrawRect(w - 26, 19, 6, 6)
        surface.SetDrawColor(92, 224, 105, 25 + pulse * 55); surface.DrawOutlinedRect(w - 30, 15, 14, 14, 1)
        surface.SetDrawColor(95, 137, 77, 65); surface.DrawRect(12, 42, w - 24, 1)
        -- Animated scan beam and segmented telemetry marks.
        local scanY = 44 + ((RealTime() * 34) % math.max(h - 55, 1))
        surface.SetDrawColor(120, 185, 91, 18); surface.DrawRect(10, scanY, w - 20, 2)
        for i = 0, 17 do
            local x = 14 + i * ((w - 30) / 18)
            surface.SetDrawColor(100, 145, 78, 40 + pulse * 35)
            surface.DrawRect(x, h - 9, 3, 2)
        end
        surface.SetDrawColor(95, 140, 80, 90); surface.DrawRect(12, h - 28, w - 24, 1)
        draw.SimpleText("LOCAL NETWORK  //  READY", "slpSmall", 15, h - 17, C.green, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    function MAIN:Init()
        oldInit(self)
        self.Paint = function(_, w, h)
            surface.SetDrawColor(C.bg); surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.line); surface.DrawOutlinedRect(14, 14, w - 28, h - 28, 2)
            -- Left-side instrument housing; action card is a separate child panel above it.
            local panelW = math.min(450, math.max(360, math.floor(w * 0.34)))
            surface.SetDrawColor(11, 17, 13, 238); surface.DrawRect(22, 22, panelW, h - 44)
            surface.SetDrawColor(C.accent); surface.DrawRect(22, 22, 3, h - 44)
            draw.SimpleText("S.T.A.L.K.E.R.", "slpTitle", 48, 69, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText("THE LOCAL PROJECT", "slpSubtitle", 50, 105, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            local t = RealTime() * 2.0
            local lastX, lastY = 50, 134
            for i = 1, 18 do
                local x = 50 + i * 15
                local y = 134 + math.sin(t - i * 0.72) * (i % 3 == 0 and 8 or 3)
                surface.SetDrawColor(80, 215, 95, 220)
                surface.DrawLine(lastX, lastY, x, y)
                lastX, lastY = x, y
            end
            draw.SimpleText("ZONE NETWORK // LOCAL SESSION", "slpSmall", 50, 158, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            -- Faint perspective grid creates depth without obscuring interactive controls.
            local horizon = math.floor(h * 0.57)
            surface.SetDrawColor(91, 128, 72, 22)
            for i = 0, 8 do
                local y = horizon + i * i * 2
                if y < h - 42 then surface.DrawLine(28, y, panelW + 12, y) end
            end
            for i = 0, 10 do
                local x = 28 + i * (panelW / 10)
                surface.DrawLine(panelW * 0.5 + 22, horizon, x, h - 42)
            end
            local pulse = 0.5 + 0.5 * math.sin(RealTime() * 3.5)
            local blink = math.sin(RealTime() * 5.4) > 0.2 and 250 or 55
            surface.SetDrawColor(90, 225, 105, blink); surface.DrawRect(50, h - 76, 7, 7)
            surface.SetDrawColor(90, 225, 105, 22 + pulse * 55); surface.DrawOutlinedRect(46, h - 80, 15, 15, 1)
            draw.SimpleText("TERMINAL STATUS: READY", "slpSmall", 72, h - 72, C.green, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText("BY DENTSONNES  //  LOCAL LINK", "slpSmall", 50, h - 48, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end

        local nativeList = self.mainButtonList
        if IsValid(nativeList) then
            nativeList:SetVisible(false)
            nativeList:SetMouseInputEnabled(false)
            nativeList:SetKeyboardInputEnabled(false)
        end

        -- Independent controls: never reparent Helix's dock-managed buttons.
        -- This guarantees that labels are painted by our own DButtons.
        local parent = self:GetParent()
        local action = self:Add("DPanel")
        action:SetSize(438, 330)
        action:SetPos(42, ScrH() - 378)
        action:SetZPos(250)
        action.Paint = function(_, w, h)
            surface.SetDrawColor(5, 8, 7, 250); surface.DrawRect(0, 0, w, h)
            if not metalTexture:IsError() then
                surface.SetMaterial(metalTexture); surface.SetDrawColor(175, 190, 160, 38); surface.DrawTexturedRect(0, 0, w, h)
            end
            surface.SetDrawColor(115, 128, 104, 255); surface.DrawOutlinedRect(0, 0, w, h, 2)
            surface.SetDrawColor(37, 46, 38, 255); surface.DrawOutlinedRect(5, 5, w - 10, h - 10, 1)
            surface.SetDrawColor(18, 25, 20, 255); surface.DrawRect(9, 9, w - 18, 34)
            if not rubberTexture:IsError() then
                surface.SetMaterial(rubberTexture); surface.SetDrawColor(120, 140, 115, 35); surface.DrawTexturedRect(9, 9, w - 18, 34)
            end
            draw.SimpleText("FIELD PDA  //  CONTROL MODULE", "slpSmall", 19, 26, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            local pulse = .5 + .5 * math.sin(RealTime() * 2.8)
            surface.SetDrawColor(95, 220, 105, 80 + pulse * 150); surface.DrawRect(w - 27, 23, 6, 6)
            surface.SetDrawColor(80, 105, 78, 180); surface.DrawRect(12, 49, w - 24, 1)
            draw.SimpleText("LOCAL NETWORK  /  ENCRYPTED LINK", "slpSmall", 16, h - 18, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            local scan = 55 + ((RealTime() * 30) % math.max(h - 85, 1))
            surface.SetDrawColor(120, 185, 91, 10); surface.DrawRect(10, scan, w - 20, 1)
        end
        action:SetMouseInputEnabled(true)
        action:SetKeyboardInputEnabled(true)
        self.stalkerActionPanel = action

        local buttonCount = 0
        local function AddHardwareButton(label, sublabel, callback, disabled)
            buttonCount = buttonCount + 1
            local button = action:Add("DButton")
            button:SetText("")
            button:SetTall(49)
            button:SetWide(400)
            button:SetPos(18, 59 + (buttonCount - 1) * 55)
            button:SetEnabled(not disabled)
            button:SetZPos(20 + #action:GetChildren())
            button.DoClick = callback
            button.Paint = function(btn, w, h)
                local hover = btn:IsHovered() and btn:IsEnabled()
                local down = btn:IsDown() and btn:IsEnabled()
                local base = disabled and Color(18, 23, 19, 230) or (down and Color(15, 25, 17, 255) or (hover and Color(56, 73, 48, 255) or Color(29, 39, 31, 250)))
                surface.SetDrawColor(0, 0, 0, 180); surface.DrawRect(2, 4, w - 4, h - 2)
                surface.SetDrawColor(base); surface.DrawRect(0, down and 2 or 0, w, h - 3)
                surface.SetDrawColor(100, 125, 82, hover and 255 or 190); surface.DrawOutlinedRect(0, down and 2 or 0, w, h - 3, 1)
                surface.SetDrawColor(145, 183, 96, disabled and 55 or (hover and 255 or 205)); surface.DrawRect(0, down and 2 or 0, 4, h - 3)
                draw.SimpleText(label, "slpButton", 17, down and 26 or 24, disabled and C.muted or C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText(sublabel, "slpSmall", w - 15, down and 27 or 25, disabled and C.muted or C.accent, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
                if hover then
                    surface.SetDrawColor(170, 205, 120, 45)
                    surface.DrawOutlinedRect(4, 4, w - 8, h - 11, 1)
                end
            end
            return button
        end

        AddHardwareButton("СОЗДАТЬ ПЕРСОНАЖА", "NEW ID  /  F1", function()
            local maximum = hook.Run("GetMaxPlayerCharacter", LocalPlayer()) or ix.config.Get("maxCharacters", 5)
            if (#ix.characters >= maximum) then
                parent:ShowNotice(3, L("maxCharacters"))
                return
            end
            self:Dim()
            parent.newCharacterPanel:SetActiveSubpanel("faction", 0)
            parent.newCharacterPanel:SlideUp()
        end, false)

        AddHardwareButton("ВЫБРАТЬ ПЕРСОНАЖА", "IDENTITY  /  F2", function()
            if (#ix.characters == 0) then return end
            self:Dim()
            parent.loadCharacterPanel:SlideUp()
        end, #ix.characters == 0)

        AddHardwareButton("НАСТРОЙКИ", "SYSTEM  /  F3", function()
            RunConsoleCommand("gamemenucommand", "openoptionsdialog")
        end, false)

        if ix.config.Get("communityURL", "") ~= "" then
            AddHardwareButton("СООБЩЕСТВО", "UPLINK  /  WEB", function()
                gui.OpenURL(ix.config.Get("communityURL", ""))
            end, false)
        end

        AddHardwareButton(self.bUsingCharacter and "ВОЗВРАТ В ИГРУ" or "ВЫХОД ИЗ СЕССИИ", "SESSION  /  ESC", function()
            if self.bUsingCharacter then parent:Close() else RunConsoleCommand("disconnect") end
        end, false)

        action:SetTall(65 + buttonCount * 55 + 28)
        action:SetPos(42, math.max(155, ScrH() - action:GetTall() - 42))
        action:MoveToFront()
        action.Think = function(panel)
            local _, ph = panel:GetParent():GetSize()
            local y = math.max(155, ph - panel:GetTall() - 42)
            if panel.y ~= y then panel:SetPos(42, y) end
            panel:MoveToFront()
        end

    end

    -- Do not override Helix UpdateReturnButton/PerformLayout: vgui.Register may
    -- reuse the control table, making calls back into the original methods recursive.
    -- Keep positioning local to the custom panel instead of entering Helix layout.

    vgui.Register("ixCharMenuMain", MAIN, "ixCharMenuPanel")
end

-- Replace the stock blue faction heading with a dark instrument header.
hook.Add("OnCharacterMenuCreated", "LocalProject_PDA_CharacterMenuV6", function(menu)
    if not IsValid(menu) then return end
    timer.Simple(0, function()
        if not IsValid(menu) then return end
        local creation = menu.newCharacterPanel
        if not IsValid(creation) then return end
        local function skinTitles(panel)
            if not IsValid(panel) then return end
            for _, child in ipairs(panel:GetChildren()) do
                if IsValid(child) then
                    if child.GetText and child.SetTextColor then
                        local txt = tostring(child:GetText() or "")
                        if txt ~= "" then
                            child:SetTextColor(C.accent)
                            child:SetExpensiveShadow(1, Color(0, 0, 0, 235))
                        end
                    end
                    if child.SetTextColor and child.GetTextColor then
                        local col = child:GetTextColor()
                        if col and col.b > col.g * 1.25 and col.b > col.r * 1.25 then child:SetTextColor(C.accent) end
                    end
                    skinTitles(child)
                end
            end
        end
        skinTitles(creation)
        creation.Paint = function(_, w, h)
            surface.SetDrawColor(8, 13, 10, 248); surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0, 0, w, h, 1)
            local scan = (RealTime() * 28) % math.max(h, 1)
            surface.SetDrawColor(105, 165, 82, 16); surface.DrawRect(0, scan, w, 2)
        end
        if IsValid(creation.factionPanel) then
            creation.factionPanel.Paint = function(_, w, h)
                surface.SetDrawColor(8, 13, 10, 248); surface.DrawRect(0, 0, w, h)
                surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0, 0, w, h, 1)
                draw.SimpleText("PDA // ДОСТУПНЫЕ ГРУППИРОВКИ", "slpSmall", 18, 18, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            end
        end
    end)
end)

