-- S.T.A.L.K.E.R. the Local Project
-- Field-terminal theme for the Helix Tab menu. Native navigation and callbacks are preserved.
if not CLIENT then return end

local C = {
    bg = Color(13, 15, 13, 248),
    panel = Color(23, 25, 22, 242),
    panelHover = Color(45, 39, 30, 245),
    line = Color(112, 103, 87, 115),
    lineSoft = Color(112, 103, 87, 55),
    text = Color(224, 220, 207),
    muted = Color(151, 148, 135),
    accent = Color(184, 105, 54),
    accentBright = Color(218, 139, 77),
    black = Color(8, 9, 8, 225),
    factionFallback = Color(184, 105, 54)
}

local MAT_TAB_LOGO = Material("stalker_local_project/menu_title.png", "smooth")

surface.CreateFont("SLP_TabHeading", {
    font = "Roboto Condensed", size = 21, weight = 900, antialias = true, extended = true
})
surface.CreateFont("SLP_TabSmall", {
    font = "Roboto Mono", size = 10, weight = 600, antialias = true, extended = true
})
surface.CreateFont("SLP_TabFaction", {
    font = "Roboto Condensed", size = 19, weight = 800, antialias = true, extended = true
})
surface.CreateFont("SLP_TabPing", {
    font = "Roboto Mono", size = 9, weight = 600, antialias = true, extended = true
})

-- Business is intentionally absent from the in-game menu.
hook.Remove("CreateMenuButtons", "ixBusiness")

local function PatchMenuButton()
    local button = vgui.GetControlTable("ixMenuButton")
    if not button or button.SLP_StalkerPatched then return end
    button.SLP_StalkerPatched = true

    function button:PaintBackground(w, h)
        local alpha = math.Clamp(self.currentBackgroundAlpha or 0, 0, 255)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        if alpha > 0 then
            surface.SetDrawColor(C.panelHover.r, C.panelHover.g, C.panelHover.b, alpha)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, alpha > 0 and 230 or 75)
        surface.DrawRect(0, 0, 2, h)
    end

    -- Draw the caption ourselves: DButton's skin/FGColor path was reintroducing Helix blue.
    function button:Paint(w, h)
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

    function button:OnCursorEntered()
        if self:GetDisabled() then return end
        self:CreateAnimation(0.14, {
            target = {currentBackgroundAlpha = 105}, easing = "outQuad"
        })
        if IsValid(LocalPlayer()) then LocalPlayer():EmitSound("Helix.Rollover") end
    end

    function button:OnCursorExited()
        if self:GetDisabled() then return end
        self:CreateAnimation(0.16, {
            target = {currentBackgroundAlpha = 0}, easing = "outQuad"
        })
    end

    function button:OnMousePressed(code)
        if self:GetDisabled() then return end
        if IsValid(LocalPlayer()) then LocalPlayer():EmitSound("Helix.Press") end
        if code == MOUSE_LEFT and self.DoClick then
            self:DoClick(self)
        elseif code == MOUSE_RIGHT and self.DoRightClick then
            self:DoRightClick(self)
        end
    end

    function button:OnMouseReleased()
        -- Intentionally no SetTextColor here; the custom Paint owns the text color.
    end
end

local function PatchSelectionButton()
    local button = vgui.GetControlTable("ixMenuSelectionButton")
    if not button or button.SLP_StalkerPatched then return end
    button.SLP_StalkerPatched = true

    function button:PaintBackground(w, h)
        local active = self.selected == true
        local hovered = self:IsHovered()
        local alpha = active and 255 or (hovered and 130 or math.Clamp(self.currentBackgroundAlpha or 0, 0, 130))

        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        if alpha > 0 then
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, active and 48 or 24)
            surface.DrawRect(0, 0, w, h)
        end
        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)

        if active then
            surface.SetDrawColor(C.accentBright)
            surface.DrawRect(0, 2, 3, h - 4)
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 28)
            surface.DrawRect(3, 0, w - 3, h)
        elseif hovered then
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 165)
            surface.DrawRect(0, 7, 2, h - 14)
        end
    end
end

local function PatchMenuShell()
    local menu = vgui.GetControlTable("ixMenu")
    if not menu or menu.SLP_StalkerPatched then return end
    menu.SLP_StalkerPatched = true

    local oldPaint = menu.Paint
    local oldInit = menu.Init

    function menu:Init()
        oldInit(self)
        if not IsValid(self.buttons) or IsValid(self.slpHeader) then return end

        local header = self.buttons:Add("Panel")
        self.slpHeader = header
        header:SetTall(112)
        header:Dock(TOP)
        header:SetZPos(-100)
        header:DockMargin(0, 0, 0, 10)
        header.Paint = function(_, w, h)
            surface.SetDrawColor(C.bg)
            surface.DrawRect(0, 0, w, h)

            -- Reuse the exact title artwork from the character entry menu.
            if not MAT_TAB_LOGO:IsError() then
                surface.SetMaterial(MAT_TAB_LOGO)
                surface.SetDrawColor(255, 255, 255, 245)
                surface.DrawTexturedRect(15, 8, math.min(w - 30, 225), 56)
            else
                draw.SimpleText("S.T.A.L.K.E.R.", "SLP_TabHeading", 17, 29, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText("THE LOCAL PROJECT", "SLP_TabSmall", 19, 48, C.accentBright, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            end

            draw.SimpleText("ZONE FIELD INTERFACE", "SLP_TabSmall", 18, 78, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
            draw.SimpleText(string.upper(game.GetMap() or "UNKNOWN"), "SLP_TabSmall",
                w - 17, 78, C.accentBright, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)

            surface.SetDrawColor(C.line)
            surface.DrawRect(16, h - 2, w - 32, 1)
            surface.SetDrawColor(C.accent)
            surface.DrawRect(16, h - 2, math.min(62, w * 0.24), 2)

            -- A slow signal sweep gives the terminal a little life without distracting from play.
            local sweep = (CurTime() * 34) % math.max(w - 32, 1)
            surface.SetDrawColor(C.accentBright.r, C.accentBright.g, C.accentBright.b, 24)
            surface.DrawRect(16 + sweep, h - 5, 18, 2)
        end
    end

    function menu:Paint(w, h)
        oldPaint(self, w, h)
        if IsValid(self.buttons) then
            local x = self.buttons:GetWide() + self:GetPadding()
            surface.SetDrawColor(C.line)
            surface.DrawRect(x, self:GetPadding(), 1, h - self:GetPadding() * 2)
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 90)
            surface.DrawRect(x, self:GetPadding() + 8, 2, math.min(54, h * 0.08))
        end
        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(self:GetPadding(), h - self:GetPadding() - 1, w - self:GetPadding() * 2, 1)
    end
end

local function PatchScoreboard()
    local faction = vgui.GetControlTable("ixScoreboardFaction")
    if faction and not faction.SLP_StalkerPatched then
        faction.SLP_StalkerPatched = true
        local oldInit = faction.Init
        local oldSetFaction = faction.SetFaction
        local oldPerformLayout = faction.PerformLayout

        function faction:Init()
            oldInit(self)
            self:SetTall(40)
        end

        function faction:SetFaction(data)
            oldSetFaction(self, data)
            self.SLP_FactionColor = data and data.color or C.factionFallback
            self:SetTall(40)
            self:InvalidateLayout(true)
        end

        function faction:PerformLayout(w, h)
            if oldPerformLayout then oldPerformLayout(self, w, h) end
            -- Keep the category caption in its own full-width header row.
            for _, child in ipairs(self:GetChildren()) do
                if IsValid(child) and child.GetText and child.SetTextColor then
                    child:SetPos(14, 0)
                    child:SetSize(math.max(w - 24, 1), h)
                    child:SetFont("SLP_TabFaction")
                    child:SetTextColor(C.text)
                    child:SetContentAlignment(4)
                    child:SetZPos(20)
                end
            end
        end

        function faction:Paint(w, h)
            surface.SetDrawColor(C.panel)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.line)
            surface.DrawRect(0, h - 1, w, 1)

            local fc = self.SLP_FactionColor or C.factionFallback
            surface.SetDrawColor(fc.r, fc.g, fc.b, 220)
            surface.DrawRect(0, 0, 3, h)
            surface.SetDrawColor(fc.r, fc.g, fc.b, 24)
            surface.DrawRect(3, 0, w - 3, h)
        end
    end

    local row = vgui.GetControlTable("ixScoreboardRow")
    if row and not row.SLP_StalkerPatched then
        row.SLP_StalkerPatched = true
        local oldRowInit = row.Init

        function row:Init()
            oldRowInit(self)
            if IsValid(self.icon) then
                self.icon:DockMargin(5, 4, 9, 4)
                self.icon:SetSize(56, 56)
            end
            if IsValid(self.name) then
                self.name:SetFont("SLP_TabFaction")
                self.name:SetTextColor(C.text)
            end
            if IsValid(self.description) then
                self.description:SetFont("ixSmallFont")
                self.description:SetTextColor(C.muted)
            end
        end

        function row:Paint(w, h)
            local hovered = self:IsHovered()
            surface.SetDrawColor(hovered and C.panelHover or C.black)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.lineSoft)
            surface.DrawRect(0, h - 1, w, 1)
            if hovered then
                surface.SetDrawColor(C.accent)
                surface.DrawRect(0, 0, 2, h)
            end

            if IsValid(self.player) then
                local ping = math.max(self.player:Ping(), 0)
                local pingColor = ping > 180 and C.accentBright or C.muted
                draw.SimpleText("PING " .. ping .. " MS", "SLP_TabPing", w - 12, h - 10,
                    pingColor, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
            end
        end
    end
end

local function ApplyTheme()
    PatchMenuButton()
    PatchSelectionButton()
    PatchMenuShell()
    PatchScoreboard()
end

ApplyTheme()
hook.Add("InitPostEntity", "SLP_StalkerTabMenu_Apply", ApplyTheme)
hook.Add("OnReloaded", "SLP_StalkerTabMenu_Reload", ApplyTheme)

print("[SLP] STALKER Tab terminal theme loaded; Business tab disabled.")
