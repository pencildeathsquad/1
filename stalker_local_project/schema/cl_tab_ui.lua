-- S.T.A.L.K.E.R. the Local Project
-- SAFE Tab-only styling. Character creation/selection UI is deliberately untouched.
if not CLIENT then return end

local C = {
    panel = Color(22, 24, 21, 238),
    hover = Color(48, 40, 31, 242),
    line = Color(112, 103, 87, 100),
    lineSoft = Color(112, 103, 87, 45),
    text = Color(224, 220, 207),
    muted = Color(151, 148, 135),
    accent = Color(184, 105, 54),
    accentBright = Color(218, 139, 77),
    black = Color(8, 9, 8, 220)
}

-- Resolve the same title material as the character menu lazily. This avoids
-- caching an error material before client content has finished mounting.
local MAT_TAB_LOGO
local function GetTabLogoMaterial()
    if not MAT_TAB_LOGO or MAT_TAB_LOGO:IsError() then
        MAT_TAB_LOGO = Material("stalker_local_project/menu_title.png", "smooth")
    end
    return MAT_TAB_LOGO
end

surface.CreateFont("SLP_TabMenuText", {
    font = "Roboto Condensed", size = 21, weight = 800, antialias = true, extended = true
})
surface.CreateFont("SLP_TabFactionTitle", {
    font = "Roboto Condensed", size = 19, weight = 800, antialias = true, extended = true
})
surface.CreateFont("SLP_TabPlayerName", {
    font = "Roboto Condensed", size = 21, weight = 800, antialias = true, extended = true
})
surface.CreateFont("SLP_TabPlayerDescription", {
    font = "Roboto", size = 15, weight = 500, antialias = true, extended = true
})

-- Remove only the menu registration. The business plugin itself remains intact.
hook.Remove("CreateMenuButtons", "ixBusiness")

local function IsInsideTabMenu(panel)
    local current = panel
    while IsValid(current) do
        if current.SLP_TabContextMenu or current:GetClassName() == "ixMenu" then return true end
        current = current:GetParent()
    end
    return false
end

local function PatchMenuButton()
    local button = vgui.GetControlTable("ixMenuButton")
    if not button or button.SLP_TabSafePatch then return end
    button.SLP_TabSafePatch = true

    local originalPaint = button.Paint
    local originalPaintBackground = button.PaintBackground

    function button:PaintBackground(w, h)
        if not IsInsideTabMenu(self) then
            return originalPaintBackground(self, w, h)
        end

        local alpha = math.Clamp(self.currentBackgroundAlpha or 0, 0, 255)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        if alpha > 0 then
            surface.SetDrawColor(C.hover.r, C.hover.g, C.hover.b, alpha)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, alpha > 0 and 225 or 70)
        surface.DrawRect(0, 0, 2, h)
    end

    function button:Paint(w, h)
        if not IsInsideTabMenu(self) then
            return originalPaint(self, w, h)
        end

        self:PaintBackground(w, h)
        local color = C.text
        if self:GetDisabled() then
            color = Color(115, 113, 105, 150)
        elseif self:IsHovered() or self:IsDown() then
            color = C.accentBright
        end

        draw.SimpleText(self:GetText() or "", self:GetFont() or "ixMenuButtonFont",
            18, h * 0.5, color, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end
end

local function PatchSelectionButton()
    local button = vgui.GetControlTable("ixMenuSelectionButton")
    if not button or button.SLP_TabSafePatch then return end
    button.SLP_TabSafePatch = true

    local originalPaintBackground = button.PaintBackground
    function button:PaintBackground(w, h)
        if not IsInsideTabMenu(self) then
            return originalPaintBackground(self, w, h)
        end

        local active = self.selected == true
        local hovered = self:IsHovered()
        local alpha = active and 255 or (hovered and 120 or math.Clamp(self.currentBackgroundAlpha or 0, 0, 120))

        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        if alpha > 0 then
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, active and 42 or 22)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)

        if active then
            surface.SetDrawColor(C.accentBright)
            surface.DrawRect(0, 2, 3, h - 4)
        elseif hovered then
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 155)
            surface.DrawRect(0, 7, 2, h - 14)
        end
    end
end

local function PatchMenuShell()
    local menu = vgui.GetControlTable("ixMenu")
    if not menu or menu.SLP_TabSafePatch then return end
    menu.SLP_TabSafePatch = true

    local originalPaint = menu.Paint
    local originalInit = menu.Init
    local originalSetupTab = menu.SetupTab
    local originalSetCharacterOverview = menu.SetCharacterOverview

    -- Keep Helix's overview lighting, but replace faction-colored blue light
    -- with the warm, desaturated field-terminal tone used by this theme.
    if originalSetCharacterOverview then
        function menu:SetCharacterOverview(bValue, length)
            originalSetCharacterOverview(self, bValue, length)

            if IsValid(self.projectedTexture) then
                self.projectedTexture:SetColor(C.accentBright)
            end
        end
    end

    -- Helix assigns ix.config.color (blue by default) during SetupTab.
    -- Replace that source color after button creation; preserve native layout.
    if originalSetupTab then
        function menu:SetupTab(name, info, sectionParent)
            -- Skip the Business tab at its source, regardless of plugin hook order.
            if not sectionParent and string.lower(tostring(name)) == "business" then
                return false, nil, nil
            end

            local isDefault, button, subpanel = originalSetupTab(self, name, info, sectionParent)
            if IsValid(button) and button.SetBackgroundColor then
                button:SetBackgroundColor(C.panel)
            end
            return isDefault, button, subpanel
        end
    end

    function menu:Init()
        originalInit(self)
        if not IsValid(self.buttons) or IsValid(self.slpLogoHeader) then return end

        local header = self.buttons:Add("Panel")
        self.slpLogoHeader = header
        header:SetTall(86)
        header:Dock(TOP)
        header:SetZPos(-100)
        header:DockMargin(0, 0, 0, 8)
        header.Paint = function(_, w, h)
            local logoMaterial = GetTabLogoMaterial()
            if logoMaterial and not logoMaterial:IsError() then
                surface.SetMaterial(logoMaterial)
                surface.SetDrawColor(255, 255, 255, 255)
                -- Preserve the source aspect ratio and transparent pixels.
                local mw, mh = logoMaterial:Width(), logoMaterial:Height()
                if mw > 0 and mh > 0 then
                    local drawW = math.min(w - 24, 228)
                    local drawH = drawW * mh / mw
                    if drawH > h - 8 then
                        drawH = h - 8
                        drawW = drawH * mw / mh
                    end
                    surface.DrawTexturedRect(12, (h - drawH) * 0.5, drawW, drawH)
                end
            end
            surface.SetDrawColor(C.line)
            surface.DrawRect(12, h - 1, w - 24, 1)
            surface.SetDrawColor(C.accent)
            surface.DrawRect(12, h - 1, math.min(48, w * 0.2), 2)
        end
    end

    function menu:Paint(w, h)
        originalPaint(self, w, h)
        if IsValid(self.buttons) then
            local x = self.buttons:GetWide() + self:GetPadding()
            surface.SetDrawColor(C.line)
            surface.DrawRect(x, self:GetPadding(), 1, h - self:GetPadding() * 2)
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 75)
            surface.DrawRect(x, self:GetPadding() + 8, 2, math.min(48, h * 0.07))
        end
    end
end

local function PatchScoreboard()
    -- The scoreboard icon panel is unique to Helix's player list, so this
    -- subtle frame cannot leak into character creation or inventory icons.
    local icon = vgui.GetControlTable("ixScoreboardIcon")
    if icon and not icon.SLP_TabSafePatch then
        icon.SLP_TabSafePatch = true
        local originalPaint = icon.Paint

        function icon:Paint(w, h)
            surface.SetDrawColor(C.black)
            surface.DrawRect(0, 0, w, h)

            if originalPaint then
                originalPaint(self, w, h)
            end

            surface.SetDrawColor(C.line)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 115)
            surface.DrawRect(0, h - 2, w, 2)
        end
    end

    local faction = vgui.GetControlTable("ixScoreboardFaction")
    if faction and not faction.SLP_TabSafePatch then
        faction.SLP_TabSafePatch = true
        -- Do not override ixCategoryPanel:Paint here. Helix uses the return
        -- values from PaintCategoryPanel to reserve the header area and lay
        -- out child rows underneath it. Drawing at h * 0.5 places the title
        -- in the middle of the entire faction group, directly over portraits.
        -- The scoped PaintCategoryPanel skin patch below already provides
        -- the dark S.T.A.L.K.E.R. header and faction title with correct layout.
    end

    local row = vgui.GetControlTable("ixScoreboardRow")
    if row and not row.SLP_TabSafePatch then
        row.SLP_TabSafePatch = true
        local originalInit = row.Init
        local originalUpdate = row.Update
        local originalSetPlayer = row.SetPlayer

        local function GetRankPrefix(client)
            if not IsValid(client) then return "[НОВИЧОК] " end

            local ranks = SLP and SLP.Ranks
            local xp = client:GetNW2Float("SLP_RankXP", 0)
            local rank = ranks and ranks.GetRank(xp)

            return "[" .. string.upper(rank and rank.name or "НОВИЧОК") .. "] "
        end

        local function ApplyRankName(self)
            if not IsValid(self.name) or not IsValid(self.player) then return end
            local nickname = self.player:Nick()
            self.name:SetText(GetRankPrefix(self.player) .. nickname)
            self.name:SizeToContents()
        end

        function row:Init()
            originalInit(self)

            if IsValid(self.name) then
                self.name:SetFont("SLP_TabPlayerName")
                self.name:SetTextColor(C.text)

                -- Helix rewrites the label text from Update() every half-second.
                -- Intercept that exact label setter so the prefix is reapplied
                -- even if another Helix/plugin hook refreshes the player name.
                if not self.name.SLP_RankTextPatch then
                    self.name.SLP_RankTextPatch = true
                    local originalSetText = self.name.SetText

                    self.name.SetText = function(label, value)
                        local parent = label:GetParent()
                        if IsValid(parent) and IsValid(parent.player) then
                            local prefix = GetRankPrefix(parent.player)
                            value = tostring(value or "")
                            if not string.StartWith(value, prefix) then
                                value = prefix .. value
                            end
                        end

                        return originalSetText(label, value)
                    end
                end
            end

            if IsValid(self.description) then
                self.description:SetFont("SLP_TabPlayerDescription")
                self.description:SetTextColor(C.muted)
            end
        end

        function row:Update()
            originalUpdate(self)
            ApplyRankName(self)
        end

        function row:SetPlayer(client)
            originalSetPlayer(self, client)
            ApplyRankName(self)
        end

            -- Helix creates the context menu from the portrait's right-click
            -- callback. Rebuild that callback with a locally tagged DMenu so
            -- the Helix skin wrappers can theme it without changing other menus.
            if IsValid(self.icon) then
                self.icon.DoRightClick = function()
                    local client = self.player
                    if not IsValid(client) then return end

                    local menu = DermaMenu()
                    menu.SLP_TabContextMenu = true
                    menu:SetMinimumWidth(190)

                    local profile = menu:AddOption(L("viewProfile"), function()
                        if IsValid(client) then client:ShowProfile() end
                    end)
                    local copyID = menu:AddOption(L("copySteamID"), function()
                        if IsValid(client) then
                            SetClipboardText(client:IsBot() and client:EntIndex() or client:SteamID())
                        end
                    end)

                    hook.Run("PopulateScoreboardPlayerMenu", client, menu)

                    for _, option in ipairs(menu:GetChildren()) do
                        if IsValid(option) and option.SetTextColor then
                            option:SetTextColor(C.text)
                            option:SetFont("SLP_TabPlayerDescription")
                        end
                    end

                    menu:Open()
                end
            end
        end

        function row:Paint(w, h)
            surface.SetDrawColor(self:IsHovered() and C.hover or C.black)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.lineSoft)
            surface.DrawRect(0, h - 1, w, 1)
            if self:IsHovered() then
                surface.SetDrawColor(C.accent)
                surface.DrawRect(0, 0, 2, h)
            end
            -- Preserve Helix's row paint callback, which may be set per player.
            if self.paintFunction then self.paintFunction(w, h) end
        end
    end
end

-- Patch Helix's own skin functions, but only when the painted panel belongs
-- to ixMenu. This is safer than changing the active Derma skin globally.
local function PatchHelixSkin()
    local skin = derma.SkinList and derma.SkinList.helix
    if not skin or skin.SLP_TabSafePatch then return end
    skin.SLP_TabSafePatch = true

    local function wrap(name, paint)
        local original = skin[name]
        if not isfunction(original) then return end

        skin[name] = function(self, panel, ...)
            if IsInsideTabMenu(panel) then
                return paint(self, panel, ...)
            end

            return original(self, panel, ...)
        end
    end

    wrap("PaintFrame", function(self, panel)
        local w, h = panel:GetSize()
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.accent)
        surface.DrawRect(0, 0, w, 2)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)

        if panel.GetTitle and panel:GetTitle() ~= "" then
            draw.SimpleText(panel:GetTitle(), "SLP_TabMenuText", 12, 12,
                C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end)

    wrap("PaintBaseFrame", function(self, panel, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 125)
        surface.DrawRect(0, 0, 2, h)
    end)

    wrap("PaintCategoryPanel", function(self, panel, text)
        text = text or ""
        local w, h = panel:GetSize()
        surface.SetFont("SLP_TabFactionTitle")
        local _, textHeight = surface.GetTextSize(text)
        textHeight = textHeight + 10

        surface.SetDrawColor(C.black)
        surface.DrawRect(0, textHeight, w, h - textHeight)

        surface.SetDrawColor(C.hover)
        surface.DrawRect(0, 0, w, textHeight)
        surface.SetDrawColor(C.accent)
        surface.DrawRect(0, 0, 3, textHeight)
        surface.SetDrawColor(C.line)
        surface.DrawRect(0, textHeight - 1, w, 1)

        draw.SimpleText(text, "SLP_TabFactionTitle", 12, textHeight * 0.5,
            C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

        return 1, textHeight, 1, 1
    end)

    wrap("PaintButton", function(self, panel)
        if not panel.m_bBackground then return end
        local w, h = panel:GetSize()
        local hovered = panel:IsHovered()
        local disabled = panel.GetDisabled and panel:GetDisabled()

        surface.SetDrawColor(disabled and C.black or (hovered and C.hover or C.panel))
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.lineSoft)
        surface.DrawOutlinedRect(0, 0, w, h, 1)

        if hovered then
            surface.SetDrawColor(C.accent)
            surface.DrawRect(0, 0, 2, h)
        end
    end)

    wrap("PaintSettingsRowBackground", function(self, panel, w, h)
        if panel.GetBackgroundIndex and panel:GetBackgroundIndex() == 0 then
            surface.SetDrawColor(255, 255, 255, 5)
            surface.DrawRect(0, 0, w, h)
        end

        if panel.GetShowReset and panel:GetShowReset() then
            surface.SetDrawColor(C.accent)
            surface.DrawRect(0, 0, 2, h)
        end
    end)

    wrap("PaintScrollBarGrip", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 185)
        surface.DrawRect(2, 2, math.max(w - 4, 1), math.max(h - 4, 1))
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(1, 1, w - 2, h - 2, 1)
    end)

    wrap("PaintComboDownArrow", function(self, panel, w, h)
        surface.SetFont("ixIconsSmall")
        local tw, th = surface.GetTextSize("r")
        local active = panel.ComboBox and (panel.ComboBox:IsMenuOpen() or panel.ComboBox:IsHovered())
        local color = active and C.accentBright or C.muted
        draw.SimpleText("r", "ixIconsSmall", w * 0.5, h * 0.5, color,
            TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end)

    wrap("PaintHelixSlider", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)

        local fraction = panel.GetVisualFraction and panel:GetVisualFraction() or 0
        surface.SetDrawColor(C.accent)
        surface.DrawRect(1, 1, math.Clamp(fraction, 0, 1) * math.max(w - 2, 0), h - 2)
    end)

    wrap("PaintListRow", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)
    end)

    wrap("PaintInfoBar", function(self, panel, w, h)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 210)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(255, 255, 255, 8)
        surface.DrawRect(0, 0, w, 1)
    end)

    wrap("PaintInfoBarBackground", function(self, panel, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        if IsValid(panel.bar) then panel.bar:PaintManual() end
        DisableClipping(true)
            if IsValid(panel.label) then panel.label:PaintManual() end
        DisableClipping(false)
    end)

    wrap("PaintPanel", function(self, panel)
        if not panel.m_bBackground then return end
        local w, h = panel:GetSize()
        surface.SetDrawColor(panel.m_bgColor or C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.lineSoft)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end)

    wrap("PaintAreaEntry", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end)

    wrap("PaintVScrollBar", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
    end)

    wrap("PaintHScrollBar", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
    end)

    for _, name in ipairs({"PaintButtonUp", "PaintButtonDown", "PaintButtonLeft", "PaintButtonRight"}) do
        wrap(name, function(self, panel, w, h)
            local active = panel:IsHovered() or panel.Depressed
            surface.SetDrawColor(active and C.hover or C.panel)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.lineSoft)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            draw.SimpleText(name == "PaintButtonUp" and "▲" or
                name == "PaintButtonDown" and "▼" or
                name == "PaintButtonLeft" and "◀" or "▶",
                "SLP_TabMenuText", w * 0.5, h * 0.5,
                active and C.accentBright or C.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end)
    end

    wrap("PaintComboBox", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(panel:IsHovered() and C.accent or C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end)

    wrap("PaintMenuBackground", function(self, panel, w, h, alpha)
        alpha = math.Clamp(alpha or 1, 0, 1)
        ix.util.DrawBlur(panel, alpha * 15, nil, 200)
        surface.SetDrawColor(C.black.r, C.black.g, C.black.b, 205 * alpha)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 18 * alpha)
        surface.DrawRect(0, 0, w, h)
    end)

    wrap("PaintMenu", function(self, panel, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        surface.SetDrawColor(C.accent)
        surface.DrawRect(0, 0, w, 2)
    end)

    wrap("PaintMenuOption", function(self, panel, w, h)
        if panel.m_bBackground and (panel.Hovered or panel.Highlight) then
            surface.SetDrawColor(C.hover)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.accent)
            surface.DrawRect(0, 0, 2, h)
        end
    end)

    wrap("PaintTooltipBackground", function(self, panel, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end)

    wrap("PaintEntityInfoBackground", function(self, panel, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end)

    wrap("PaintSegmentedProgress", function(self, panel, w, h)
        local fraction = math.Clamp(panel:GetFraction() or 0, 0, 1)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.accent)
        surface.DrawRect(0, 0, fraction * w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        local segments = panel:GetSegments() or {}
        for i, label in ipairs(segments) do
            draw.SimpleText(label, panel:GetFont() or "SLP_TabMenuText",
                ((i - 0.5) / math.max(#segments, 1)) * w, h * 0.5,
                C.text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end)

    wrap("PaintPlaceholderPanel", function(self, panel, w, h)
        surface.SetDrawColor(C.black)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.lineSoft)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 35)
        surface.DrawRect(0, 0, 3, h)
    end)
end

local TintTabAccentLabels

TintTabAccentLabels = function(root)
    if not IsValid(root) then return end
    local configured = ix.config and ix.config.Get and ix.config.Get("color")
    if not IsColor(configured) then return end

    local function visit(panel)
        if not IsValid(panel) then return end

        if panel.GetTextColor and panel.SetTextColor then
            local color = panel:GetTextColor()
            if IsColor(color) and color.r == configured.r and
                color.g == configured.g and color.b == configured.b then
                panel:SetTextColor(C.accentBright)
            end
        end

        for _, child in ipairs(panel:GetChildren()) do
            visit(child)
        end
    end

    visit(root)
end

hook.Add("MenuSubpanelCreated", "SLP_TabTintAccentLabels", function(_, panel)
    if IsValid(panel) then
        TintTabAccentLabels(panel)
    end
end)

local function PatchHelpMenu()
    local help = vgui.GetControlTable("ixHelpMenu")
    if not help or help.SLP_TabSafePatch then return end
    help.SLP_TabSafePatch = true

    local originalInit = help.Init
    if originalInit then
        function help:Init()
            originalInit(self)
            if IsValid(self.idlePanel) then
                self.idlePanel.Paint = function(_, w, h)
                    surface.SetDrawColor(C.black)
                    surface.DrawRect(0, 0, w, h)
                    surface.SetDrawColor(C.line)
                    surface.DrawOutlinedRect(0, 0, w, h, 1)
                    surface.SetDrawColor(C.accent)
                    surface.DrawRect(0, 0, 3, h)
                    draw.SimpleText("S.T.A.L.K.E.R. // FIELD MANUAL", "SLP_TabMenuText",
                        w * 0.5, h * 0.5 - 16, C.text, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                    draw.SimpleText("ВЫБЕРИТЕ РАЗДЕЛ СПРАВКИ", "ixSmallFont",
                        w * 0.5, h * 0.5 + 16, C.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
                end
            end
        end
    end

    local originalSelect = help.OnCategorySelected
    if originalSelect then
        function help:OnCategorySelected(name)
            originalSelect(self, name)
            local panel = self.categorySubpanels and self.categorySubpanels[name]
            if IsValid(panel) then TintTabAccentLabels(panel) end
        end
    end
end

local function ApplyTabTheme()
    PatchHelixSkin()
    PatchHelpMenu()
    PatchMenuButton()
    PatchSelectionButton()
    PatchMenuShell()
    PatchScoreboard()
end

ApplyTabTheme()
hook.Add("InitPostEntity", "SLP_TabSafeTheme_Apply", ApplyTabTheme)
hook.Add("OnReloaded", "SLP_TabSafeTheme_Reload", ApplyTabTheme)

-- Some Helix installations register the scoreboard VGUI class after the schema
-- client files have loaded. Retry briefly so the rank prefix is never missed.
timer.Create("SLP_TabScoreboardPatchRetry", 1, 15, function()
    PatchScoreboard()
    local row = vgui.GetControlTable("ixScoreboardRow")
    if row and row.SLP_TabSafePatch then
        timer.Remove("SLP_TabScoreboardPatchRetry")
    end
end)

print("[SLP] Safe Tab-only theme loaded; character UI controls remain native.")
