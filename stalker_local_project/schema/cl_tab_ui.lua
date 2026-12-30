-- S.T.A.L.K.E.R. the Local Project
-- Helix Tab menu visual overhaul. Keeps native Helix navigation and callbacks intact.
if not CLIENT then return end

local C = {
    bg = Color(17, 18, 17, 245),
    panel = Color(25, 26, 24, 235),
    panelHover = Color(43, 38, 31, 245),
    line = Color(112, 103, 87, 100),
    lineSoft = Color(112, 103, 87, 45),
    text = Color(220, 216, 205),
    muted = Color(145, 143, 133),
    accent = Color(184, 105, 54),
    accentBright = Color(218, 139, 77),
    black = Color(8, 9, 8, 220)
}

surface.CreateFont("SLP_TabHeading", {
    font = "Roboto",
    size = 23,
    weight = 700,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_TabSmall", {
    font = "Roboto",
    size = 11,
    weight = 500,
    antialias = true,
    extended = true
})

-- Remove the Helix business tab completely. The rest of the business plugin is
-- left untouched so this does not interfere with unrelated item/economy code.
hook.Remove("CreateMenuButtons", "ixBusiness")

local function PatchMenuButton()
    local button = vgui.GetControlTable("ixMenuButton")
    if not button or button.SLP_StalkerPatched then return end

    button.SLP_StalkerPatched = true

    function button:PaintBackground(w, h)
        local alpha = math.Clamp(self.currentBackgroundAlpha or 0, 0, 255)
        surface.SetDrawColor(C.panel.r, C.panel.g, C.panel.b, 210)
        surface.DrawRect(0, 0, w, h)

        if alpha > 0 then
            surface.SetDrawColor(C.panelHover.r, C.panelHover.g, C.panelHover.b, alpha)
            surface.DrawRect(0, 0, w, h)
        end

        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)
        surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, alpha)
        surface.DrawRect(0, 0, 2, h)
    end

    function button:OnCursorEntered()
        if self:GetDisabled() then return end
        self:SetTextColor(C.accentBright)
        self:CreateAnimation(0.14, {
            target = {currentBackgroundAlpha = 105},
            easing = "outQuad"
        })
        if IsValid(LocalPlayer()) then
            LocalPlayer():EmitSound("Helix.Rollover")
        end
    end

    function button:OnCursorExited()
        if self:GetDisabled() then return end
        self:SetTextColor(C.text)
        self:CreateAnimation(0.16, {
            target = {currentBackgroundAlpha = 0},
            easing = "outQuad"
        })
    end

    function button:OnMousePressed(code)
        if self:GetDisabled() then return end
        self:SetTextColor(C.accentBright)
        if IsValid(LocalPlayer()) then
            LocalPlayer():EmitSound("Helix.Press")
        end

        if code == MOUSE_LEFT and self.DoClick then
            self:DoClick(self)
        elseif code == MOUSE_RIGHT and self.DoRightClick then
            self:DoRightClick(self)
        end
    end

    function button:OnMouseReleased()
        if not self:GetDisabled() then
            self:SetTextColor(C.text)
        end
    end
end

local function PatchSelectionButton()
    local button = vgui.GetControlTable("ixMenuSelectionButton")
    if not button or button.SLP_StalkerPatched then return end

    button.SLP_StalkerPatched = true

    function button:PaintBackground(w, h)
        local active = self.selected == true
        local hovered = self:IsHovered()
        local alpha = active and 230 or (hovered and 120 or math.Clamp(self.currentBackgroundAlpha or 0, 0, 130))

        surface.SetDrawColor(C.panel.r, C.panel.g, C.panel.b, 215)
        surface.DrawRect(0, 0, w, h)

        if alpha > 0 then
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, active and 38 or 22)
            surface.DrawRect(0, 0, w, h)
        end

        surface.SetDrawColor(C.lineSoft)
        surface.DrawRect(0, h - 1, w, 1)

        if active then
            surface.SetDrawColor(C.accentBright)
            surface.DrawRect(0, 3, 3, h - 6)
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 35)
            surface.DrawRect(3, 0, w - 3, h)
        elseif hovered then
            surface.SetDrawColor(C.accent.r, C.accent.g, C.accent.b, 150)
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

        if IsValid(self.buttons) and not IsValid(self.slpHeader) then
            local header = self.buttons:Add("Panel")
            self.slpHeader = header
            header:SetTall(92)
            header:Dock(TOP)
            header:SetZPos(-100)
            header:DockMargin(0, 0, 0, 8)
            header.Paint = function(_, w, h)
                draw.SimpleText("S.T.A.L.K.E.R.", "SLP_TabHeading", 18, 19, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText("THE LOCAL PROJECT", "SLP_TabSmall", 20, 43, C.accentBright, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
                draw.SimpleText("ZONE INTERFACE  //  FIELD TERMINAL", "SLP_TabSmall", 20, 64, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)

                surface.SetDrawColor(C.line)
                surface.DrawRect(18, h - 1, w - 36, 1)
                surface.SetDrawColor(C.accent)
                surface.DrawRect(18, h - 1, math.min(58, w * 0.22), 2)
            end

            if IsValid(self.tabs) then
                self.tabs:DockMargin(0, 6, 0, 0)
            end
        end
    end

    function menu:Paint(w, h)
        oldPaint(self, w, h)

        -- restrained technical edge treatment; native blur and transitions remain.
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
        function faction:Paint(w, h)
            surface.SetDrawColor(C.panel.r, C.panel.g, C.panel.b, 220)
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(C.line)
            surface.DrawRect(0, h - 1, w, 1)

            local factionColor = self.color or C.accent
            surface.SetDrawColor(factionColor.r, factionColor.g, factionColor.b, 210)
            surface.DrawRect(0, 0, 3, h)

            draw.SimpleText(string.upper(self.text or ""), "ixMediumFont", 12, h * 0.5,
                C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
    end

    local row = vgui.GetControlTable("ixScoreboardRow")
    if row and not row.SLP_StalkerPatched then
        row.SLP_StalkerPatched = true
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
        end
    end
end

-- Helix loads its VGUI controls before the schema. Patch immediately and once
-- more after initialization to cover reloads where a control was registered late.
PatchMenuButton()
PatchSelectionButton()
PatchMenuShell()
PatchScoreboard()

hook.Add("InitPostEntity", "SLP_StalkerTabMenu_Apply", function()
    PatchMenuButton()
    PatchSelectionButton()
    PatchMenuShell()
    PatchScoreboard()
end)

hook.Add("OnReloaded", "SLP_StalkerTabMenu_Reload", function()
    PatchMenuButton()
    PatchSelectionButton()
    PatchMenuShell()
    PatchScoreboard()
end)

print("[SLP] STALKER Tab menu theme loaded; Helix Business tab disabled.")
