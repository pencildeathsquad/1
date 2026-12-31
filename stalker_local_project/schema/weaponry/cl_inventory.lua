-- S.T.A.L.K.E.R. the Local Project
-- Full-screen inventory composition based on INVENTAR.jpg.
-- The artwork is only a background: all inventory items and actions remain native Helix panels.

if (!CLIENT) then return end

local DESIGN_SIZE = 1248
local MAT_INVENTORY = Material("stalker_local_project/inventory_background.jpg", "smooth")

local COLORS = {
    text = Color(224, 221, 204),
    muted = Color(151, 148, 135),
    accent = Color(184, 105, 54),
    accentBright = Color(218, 139, 77),
    locked = Color(135, 136, 121),
    lockedDark = Color(25, 28, 24),
    outline = Color(184, 105, 54, 170)
}

local FACTION_BADGES = {
    singles = "01_singles",
    bandits = "02_bandits",
    renegades = "03_renegades",
    monolith = "04_monolith",
    oksoop = "05_oksoop",
    dolg = "06_dolg",
    freedom = "07_freedom",
    clear_sky = "09_clear_sky",
    dark_sky = "10_dark_sky",
    sin = "11_sin",
    mercenaries = "12_mercenaries",
    unknown = "13_unknown"
}

surface.CreateFont("SLP_InventoryHeaderName", {
    font = "Roboto Condensed",
    size = 31,
    weight = 900,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventoryHeaderMeta", {
    font = "Roboto Condensed",
    size = 19,
    weight = 800,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventorySmall", {
    font = "Roboto Condensed",
    size = 14,
    weight = 700,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventoryArtifact", {
    font = "Arial",
    size = 31,
    weight = 800,
    antialias = true,
    extended = true
})

local function Scale(value, scale)
    return math.floor(value * scale + 0.5)
end

local function GetCharacterInfo(client)
    local character = IsValid(client) and client:GetCharacter()
    if (!character) then
        return "Неизвестный сталкер", "Без группировки", "Новичок", COLORS.accent, "unknown", 0
    end

    local name = character:GetName() or client:Name()
    local faction = ix.faction.indices and ix.faction.indices[character:GetFaction()] or nil
    local factionName = faction and faction.name or "Неизвестная группировка"
    local factionColor = faction and IsColor(faction.color) and faction.color or COLORS.accent
    local factionID = faction and faction.uniqueID or "unknown"
    local rankName = "Новичок"

    if (SLP and SLP.Ranks and isfunction(SLP.Ranks.GetPlayerRank)) then
        local rank = SLP.Ranks.GetPlayerRank(client)
        if (istable(rank) and isstring(rank.name)) then
            rankName = rank.name
        elseif (isstring(rank)) then
            rankName = rank
        end
    end

    local money = isfunction(character.GetMoney) and tonumber(character:GetMoney()) or 0
    return name, factionName, rankName, factionColor, factionID, money or 0
end

local function AddTransparentPanel(parent, x, y, w, h, scale, tooltip)
    local panel = parent:Add("DPanel")
    panel:SetPos(Scale(x, scale), Scale(y, scale))
    panel:SetSize(Scale(w, scale), Scale(h, scale))
    panel:SetBackgroundColor(Color(0, 0, 0, 0))
    if (tooltip) then
        panel:SetTooltip(tooltip)
    end
    return panel
end

local function CreateEquipmentSlot(root, scale, x, y, w, h, title, slotType, tooltip)
    local slot = AddTransparentPanel(root, x, y, w, h, scale, tooltip)

    slot.Paint = function(self, width, height)
        if (self:IsHovered()) then
            surface.SetDrawColor(184, 105, 54, 24)
            surface.DrawRect(2, 2, width - 4, height - 4)
            surface.SetDrawColor(COLORS.outline)
            surface.DrawOutlinedRect(2, 2, width - 4, height - 4, 2)
        end

        draw.SimpleText(title, "SLP_InventorySmall",
            width * 0.5, 7, COLORS.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

        local cx = width * 0.5
        local cy = height * 0.48

        if (slotType == "head") then
            local radius = math.max(13, math.floor(math.min(width, height) * 0.105))
            surface.SetDrawColor(155, 151, 132, 145)
            surface.DrawCircle(cx, cy - radius * 0.35, radius,
                155, 151, 132, 145)
            draw.RoundedBox(5, cx - radius * 0.95, cy + radius * 0.85,
                radius * 1.9, radius * 1.1, Color(90, 91, 77, 110))
        else
            local torsoW = math.min(width * 0.48, height * 0.58)
            local torsoH = math.min(height * 0.40, 100 * scale)
            draw.RoundedBox(7, cx - torsoW * 0.5, cy - torsoH * 0.25,
                torsoW, torsoH, Color(90, 91, 77, 105))
            draw.RoundedBox(5, cx - torsoW * 0.5 - torsoW * 0.23, cy - torsoH * 0.1,
                torsoW * 0.22, torsoH * 0.62, Color(90, 91, 77, 95))
            draw.RoundedBox(5, cx + torsoW * 0.5, cy - torsoH * 0.1,
                torsoW * 0.22, torsoH * 0.62, Color(90, 91, 77, 95))
        end

        draw.SimpleText("ПУСТО", "SLP_InventorySmall",
            cx, height - 20, COLORS.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    return slot
end

local function CreateArtifactSlot(root, scale, index, x, y, w, h)
    local tooltip = "Ячейка артефакта закрыта. Она откроется после появления костюмов или поясов с контейнерами для артефактов."
    local slot = AddTransparentPanel(root, x, y, w, h, scale, tooltip)

    slot.Paint = function(self, width, height)
        if (self:IsHovered()) then
            surface.SetDrawColor(184, 105, 54, 28)
            surface.DrawRect(2, 2, width - 4, height - 4)
            surface.SetDrawColor(COLORS.outline)
            surface.DrawOutlinedRect(2, 2, width - 4, height - 4, 2)
        end

        draw.SimpleText("☢", "SLP_InventoryArtifact",
            width * 0.5, height * 0.38, COLORS.locked, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        draw.SimpleText("ЗАКРЫТО", "SLP_InventorySmall",
            width * 0.5, height - 15, COLORS.locked, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    return slot
end

local function CreatePortrait(root, client, scale)
    -- The right-hand square in the STALKER template is the character portrait frame.
    local portrait = root:Add("DModelPanel")
    portrait:SetPos(Scale(1026, scale), Scale(16, scale))
    portrait:SetSize(Scale(210, scale), Scale(155, scale))
    portrait:SetModel(IsValid(client) and client:GetModel() or "models/player/kleiner.mdl")
    portrait:SetFOV(27)
    portrait:SetLookAt(Vector(0, 0, 63))
    portrait:SetCamPos(Vector(78, 0, 67))
    portrait:SetPaintBackgroundEnabled(false)
    portrait:SetAmbientLight(Color(190, 190, 190))
    portrait.LayoutEntity = function(_, entity)
        entity:SetAngles(Angle(0, 35, 0))
    end

    local entity = portrait:GetEntity()
    if (IsValid(entity) and IsValid(client)) then
        entity:SetSkin(client:GetSkin() or 0)
        for i = 0, client:GetNumBodyGroups() - 1 do
            entity:SetBodygroup(i, client:GetBodygroup(i))
        end
    end

    return portrait
end

local function CreateCharacterHeader(root, client, scale)
    local name, factionName, rankName, factionColor, factionID, money = GetCharacterInfo(client)

    CreatePortrait(root, client, scale)

    -- The long upper panel is reserved for the player's callsign, faction and rank.
    local info = AddTransparentPanel(root, 565, 22, 455, 95, scale)
    info.Paint = function(_, width, height)
        draw.SimpleText(name, "SLP_InventoryHeaderName",
            0, Scale(2, scale), COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(factionName, "SLP_InventoryHeaderMeta",
            2, Scale(43, scale), factionColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("РАНГ: " .. string.upper(rankName), "SLP_InventoryHeaderMeta",
            2, Scale(68, scale), COLORS.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    -- Replace the template's static deposit text with a clean live balance panel.
    -- The overlay stays inside the metal frame and never touches the inventory grid.
    local moneyPanel = AddTransparentPanel(root, 560, 125, 452, 36, scale)
    moneyPanel.Paint = function(_, width, height)
        local character = IsValid(client) and client:GetCharacter()
        local balance = character and isfunction(character.GetMoney)
            and math.max(0, math.floor(tonumber(character:GetMoney()) or 0)) or 0

        surface.SetDrawColor(10, 11, 10, 250)
        surface.DrawRect(0, 0, width, height)

        draw.SimpleText("ЛИЧНЫЕ СРЕДСТВА", "SLP_InventorySmall",
            10, height * 0.5, COLORS.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(string.Comma(balance) .. " ₽", "SLP_InventoryHeaderMeta",
            width - 10, height * 0.5, COLORS.text, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end
end

-- Helix's stock ixInventory drag math assumes 64px cells and subtracts a
-- hard-coded 32px per extra item column/row. Our grid scales with the artwork,
-- so use half of the live cell size instead. This keeps both preview and final
-- drop coordinates locked to the same background cells at every resolution.
local SLP_INVENTORY_PANEL = {}

function SLP_INVENTORY_PANEL:PaintDragPreview(width, height, mouseX, mouseY, itemPanel)
    local iconSize = self.iconSize
    local item = itemPanel:GetItemTable()

    if (!item) then return end

    local inventory = ix.item.inventories[self.invID]
    -- Use the exact point where the player grabbed the icon, not its center.
    -- This is stable for 1x1 through 4x1 weapons and every UI scale.
    local offsetX = itemPanel.SLPDragOffsetX or (itemPanel:GetWide() * 0.5)
    local offsetY = itemPanel.SLPDragOffsetY or (itemPanel:GetTall() * 0.5)
    local dropX = math.floor((mouseX - offsetX - 4) / iconSize) + 1
    local dropY = math.floor((mouseY - offsetY - self:GetPadding(2)) / iconSize) + 1

    local hoveredPanel = vgui.GetHoveredPanel()
    if (IsValid(hoveredPanel) and hoveredPanel != itemPanel and hoveredPanel.GetItemTable) then
        local hoveredItem = hoveredPanel:GetItemTable()
        if (hoveredItem) then
            local info = hoveredItem.functions.combine
            if (info and info.OnCanRun and info.OnCanRun(hoveredItem, {item.id}) != false) then
                surface.SetDrawColor(ColorAlpha(derma.GetColor("Info", self, Color(200, 0, 0)), 20))
                surface.DrawRect(hoveredPanel.x, hoveredPanel.y,
                    hoveredPanel:GetWide(), hoveredPanel:GetTall())
                self.combineItem = hoveredItem
                return
            end
        end
    end

    self.combineItem = nil

    if (inventory) then
        local invWidth, invHeight = inventory:GetSize()
        if (dropX < 1 or dropY < 1 or
            dropX + itemPanel.gridW - 1 > invWidth or
            dropY + itemPanel.gridH - 1 > invHeight) then
            return
        end
    end

    local empty = true
    for x = 0, itemPanel.gridW - 1 do
        for y = 0, itemPanel.gridH - 1 do
            if (!self:IsEmpty(dropX + x, dropY + y, itemPanel)) then
                empty = false
                break
            end
        end
        if (!empty) then break end
    end

    local previewColor = ColorAlpha(
        derma.GetColor(empty and "Success" or "Error", self, Color(200, 0, 0)), 20)
    surface.SetDrawColor(previewColor)
    surface.DrawRect(
        (dropX - 1) * iconSize + 4,
        (dropY - 1) * iconSize + self:GetPadding(2),
        itemPanel:GetWide(),
        itemPanel:GetTall()
    )
end

function SLP_INVENTORY_PANEL:ReceiveDrop(panels, dropped, menuIndex, x, y)
    local itemPanel = panels[1]
    if (!IsValid(itemPanel)) then
        self.previewPanel = nil
        return
    end

    if (dropped) then
        local inventory = ix.item.inventories[self.invID]
        if (inventory and itemPanel.OnDrop) then
            local iconSize = self.iconSize
            local offsetX = itemPanel.SLPDragOffsetX or (itemPanel:GetWide() * 0.5)
            local offsetY = itemPanel.SLPDragOffsetY or (itemPanel:GetTall() * 0.5)
            local dropX = math.floor((x - offsetX - 4) / iconSize) + 1
            local dropY = math.floor((y - offsetY - self:GetPadding(2)) / iconSize) + 1
            itemPanel:OnDrop(true, self, inventory, dropX, dropY)
        end
        self.previewPanel = nil
    else
        self.previewPanel = itemPanel
        self.previewX = x
        self.previewY = y
    end
end

vgui.Register("SLP_StalkerInventory", SLP_INVENTORY_PANEL, "ixInventory")

local function CreateInventoryLayout(container)
    local client = LocalPlayer()
    local character = IsValid(client) and client:GetCharacter()
    if (!character) then return end

    local availableW, availableH = container:GetSize()
    local size = math.floor(math.min(availableW, availableH) * 0.985)
    size = math.max(400, size)

    local root = container:Add("DPanel")
    root:SetSize(size, size)
    root:SetPos(math.floor((availableW - size) * 0.5), math.floor((availableH - size) * 0.5))
    root.SLPScale = size / DESIGN_SIZE
    root.Paint = function(_, width, height)
        if (!MAT_INVENTORY:IsError()) then
            surface.SetMaterial(MAT_INVENTORY)
            surface.SetDrawColor(255, 255, 255, 255)
            surface.DrawTexturedRect(0, 0, width, height)
        else
            surface.SetDrawColor(10, 12, 10, 255)
            surface.DrawRect(0, 0, width, height)
            draw.SimpleText("INVENTAR.jpg не загружен", "DermaDefaultBold",
                width * 0.5, height * 0.5, color_white, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
        end
    end

    ix.gui.slpInventoryRoot = root
    root.OnRemove = function()
        if (ix.gui.slpInventoryRoot == root) then
            ix.gui.slpInventoryRoot = nil
        end

        if (root.SLPInventoryPanel and ix.gui.inv1 == root.SLPInventoryPanel) then
            ix.gui.inv1 = nil
        end

        if (root.SLPInventoryCanvas and ix.gui.menuInventoryContainer == root.SLPInventoryCanvas) then
            ix.gui.menuInventoryContainer = nil
        end
    end

    local scale = root.SLPScale

    -- Scale typography with the artwork too; fixed-size fonts were taller than
    -- the header frame on smaller screens and pushed the rank line out of bounds.
    surface.CreateFont("SLP_InventoryHeaderName", {
        font = "Roboto Condensed", size = math.max(16, Scale(31, scale)),
        weight = 900, antialias = true, extended = true
    })
    surface.CreateFont("SLP_InventoryHeaderMeta", {
        font = "Roboto Condensed", size = math.max(12, Scale(19, scale)),
        weight = 800, antialias = true, extended = true
    })
    surface.CreateFont("SLP_InventorySmall", {
        font = "Roboto Condensed", size = math.max(10, Scale(14, scale)),
        weight = 700, antialias = true, extended = true
    })
    surface.CreateFont("SLP_InventoryArtifact", {
        font = "Arial", size = math.max(18, Scale(31, scale)),
        weight = 800, antialias = true, extended = true
    })

    -- The central head and torso cells are placeholders until the equipment/item
    -- system is introduced. Their hit areas and tooltips are already in place.
    CreateEquipmentSlot(root, scale, 185, 16, 173, 184, "ГОЛОВА", "head",
        "Слот головного убора. Система экипировки и бонусов будет подключена отдельным этапом.")
    CreateEquipmentSlot(root, scale, 185, 216, 173, 291, "ТОРС", "torso",
        "Слот костюма. Костюмы, характеристики и бонусы будут подключены отдельным этапом.")

    -- Five belt/artifact cells. They remain locked until a suitable suit or belt exists.
    local artifactXs = {29, 128, 227, 326, 425}
    for i = 1, 5 do
        CreateArtifactSlot(root, scale, i, artifactXs[i], 812, 90, 95)
    end

    CreateCharacterHeader(root, client, scale)

    local inventory = character:GetInventory()
    if (!inventory) then return end

    local invWidth, invHeight = inventory:GetSize()
    local gridX, gridY = 551, 184
    local gridW, gridH = 636, 926
    local iconSize = math.max(20, math.min(
        (Scale(gridW, scale) - 8) / math.max(invWidth, 1),
        (Scale(gridH, scale) - 10) / math.max(invHeight, 1)
    ))

    local canvas = root:Add("DTileLayout")
    canvas:SetPos(Scale(gridX, scale), Scale(gridY, scale))
    canvas:SetSize(Scale(gridW, scale), Scale(gridH, scale))
    canvas:SetBorder(0)
    canvas:SetSpaceX(0)
    canvas:SetSpaceY(0)
    canvas.Paint = function() end

    local oldLayout = canvas.PerformLayout
    canvas.PerformLayout = nil
    ix.gui.menuInventoryContainer = canvas

    local panel = canvas:Add("SLP_StalkerInventory")
    panel:SetPos(0, 0)
    panel:SetIconSize(iconSize)
    panel:SetDraggable(false)
    panel:SetSizable(false)
    panel:SetTitle(nil)
    panel.bNoBackgroundBlur = true
    panel.childPanels = {}
    panel.SLPBackgroundMode = true
    panel.Paint = function() end

    ix.gui.inv1 = panel
    panel:SetInventory(inventory)

    -- Record the exact mouse-to-icon grab offset for every current and future
    -- item icon. Helix's default receiver assumes a 64px icon center, which
    -- does not match this responsive STALKER grid.
    local function AttachDragOffset(icon)
        if (!IsValid(icon) or icon.SLPDragOffsetHooked) then return end
        icon.SLPDragOffsetHooked = true
        local oldMousePressed = icon.OnMousePressed
        icon.OnMousePressed = function(itemIcon, code)
            if (code == MOUSE_LEFT and itemIcon:IsDraggable()) then
                local mouseX, mouseY = input.GetCursorPos()
                local screenX, screenY = itemIcon:LocalToScreen(0, 0)
                itemIcon.SLPDragOffsetX = mouseX - screenX
                itemIcon.SLPDragOffsetY = mouseY - screenY
            end
            return oldMousePressed(itemIcon, code)
        end
    end

    for _, icon in pairs(panel.panels or {}) do
        AttachDragOffset(icon)
    end

    local originalAddIcon = panel.AddIcon
    panel.AddIcon = function(self, ...)
        local icon = originalAddIcon(self, ...)
        AttachDragOffset(icon)
        return icon
    end

    -- The template already contains the slot outlines. Keep the real Helix slot
    -- panels for hit-testing and drop targets, but let the artwork draw their borders.
    if (panel.slots) then
        for _, column in pairs(panel.slots) do
            for _, slot in pairs(column) do
                if (IsValid(slot)) then
                    slot.Paint = function() end
                end
            end
        end
    end

    -- Keep native bag/container windows working through Helix's original View action.
    if (ix.option.Get("openBags", true) and inventory.GetItems) then
        for _, item in pairs(inventory:GetItems()) do
            if (item.isBag and item.functions and item.functions.View
                and isfunction(item.functions.View.OnClick)) then
                item.functions.View.OnClick(item)
            end
        end
    end

    canvas.PerformLayout = oldLayout
    canvas:Layout()

    root.SLPInventoryPanel = panel
    root.SLPInventoryCanvas = canvas
end

hook.Remove("CreateMenuButtons", "ixInventory")
hook.Add("CreateMenuButtons", "SLP_StalkerInventory", function(tabs)
    if (hook.Run("CanPlayerViewInventory") == false) then
        return
    end

    tabs["inv"] = {
        bDefault = true,
        Create = function(_, container)
            CreateInventoryLayout(container)
        end
    }
end)

print("[SLP Inventory] INVENTAR.jpg interactive layout loaded.")
