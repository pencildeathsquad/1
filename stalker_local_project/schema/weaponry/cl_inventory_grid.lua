-- S.T.A.L.K.E.R. the Local Project
-- SLP Inventory: custom Derma presentation over the native Helix inventory data/actions.
-- The logical inventory remains 11x16; visual cell geometry is fully independent.

if (!CLIENT) then return end

local DESIGN_W, DESIGN_H = 1360, 1160
local GRID = {
    x = 420, y = 170,
    columns = 11, rows = 16,
    cellW = 48, cellH = 48,
    gapX = 3, gapY = 3
}

local C = {
    bg = Color(10, 12, 11, 250),
    panel = Color(22, 24, 21, 248),
    panel2 = Color(31, 34, 29, 248),
    edge = Color(105, 99, 78, 255),
    edgeSoft = Color(62, 65, 56, 255),
    text = Color(232, 228, 211),
    muted = Color(174, 169, 148),
    orange = Color(205, 126, 65),
    orangeDim = Color(126, 80, 46),
    green = Color(126, 158, 101),
    red = Color(190, 75, 58),
    slot = Color(8, 10, 9, 245),
    slotHover = Color(205, 126, 65, 42)
}

surface.CreateFont("SLPGridTitle", {font="Roboto Condensed", size=30, weight=900, antialias=true, extended=true})
surface.CreateFont("SLPGridText", {font="Roboto Condensed", size=22, weight=800, antialias=true, extended=true})
surface.CreateFont("SLPGridSmall", {font="Roboto Condensed", size=18, weight=700, antialias=true, extended=true})
surface.CreateFont("SLPGridBig", {font="Roboto Condensed", size=36, weight=900, antialias=true, extended=true})

local function S(v, scale) return math.floor(v * scale + 0.5) end
local function Box(x, y, w, h, color) draw.RoundedBox(2, x, y, w, h, color) end

local function AddPanel(parent, x, y, w, h, scale)
    local p = parent:Add("DPanel")
    p:SetPos(S(x, scale), S(y, scale))
    p:SetSize(S(w, scale), S(h, scale))
    p.Paint = function() end
    return p
end

local function PaintFrame(panel, w, h, title, scale)
    Box(0, 0, w, h, C.panel)
    surface.SetDrawColor(C.edge)
    surface.DrawOutlinedRect(0, 0, w, h, 1)
    surface.SetDrawColor(C.edgeSoft)
    surface.DrawOutlinedRect(4, 4, w - 8, h - 8, 1)
    if (title) then
        draw.SimpleText(title, "SLPGridText", 12, 8, C.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        surface.SetDrawColor(C.edgeSoft)
        surface.DrawRect(10, S(34, scale), w - 20, 1)
    end
end

local function GetCharacterData(client)
    local character = IsValid(client) and client:GetCharacter()
    if (!character) then return "Неизвестный сталкер", "Без группировки", "НОВИЧОК", C.orange, 0 end
    local faction = ix.faction.indices and ix.faction.indices[character:GetFaction()] or nil
    local rankName = "Новичок"
    if (SLP and SLP.Ranks and isfunction(SLP.Ranks.GetPlayerRank)) then
        local rank = SLP.Ranks.GetPlayerRank(client)
        if (istable(rank) and isstring(rank.name)) then rankName = rank.name
        elseif (isstring(rank)) then rankName = rank end
    end
    return character:GetName() or client:Name(),
        faction and faction.name or "Неизвестная группировка",
        string.upper(rankName),
        faction and IsColor(faction.color) and faction.color or C.orange,
        math.max(0, math.floor(tonumber(character:GetMoney()) or 0))
end

-- Grid geometry: all drawing, hit-testing, preview and item movement use these methods.
local SLP_INVENTORY = {}

-- Native bag icons can be dropped back into this custom grid. Route those
-- moves through the destination grid geometry; all stock-to-stock moves stay native.
local ITEM_ICON = vgui.GetControlTable("ixItemIcon")
if (ITEM_ICON and !ITEM_ICON.SLPOriginalMove) then
    ITEM_ICON.SLPOriginalMove = ITEM_ICON.Move
    ITEM_ICON.Move = function(itemPanel, newX, newY, targetInventory, noSend)
        if (!IsValid(targetInventory) or !isfunction(targetInventory.GetItemRect)) then
            return ITEM_ICON.SLPOriginalMove(itemPanel, newX, newY, targetInventory, noSend)
        end
        local oldX, oldY = itemPanel.gridX, itemPanel.gridY
        local oldParent = itemPanel:GetParent()
        if (targetInventory:OnTransfer(oldX, oldY, newX, newY, oldParent, noSend) == false) then return end
        local itemWidth, itemHeight = itemPanel.gridW, itemPanel.gridH
        itemPanel.gridX, itemPanel.gridY = newX, newY
        itemPanel:SetParent(targetInventory)
        local nx, ny, nw, nh = targetInventory:GetItemRect(newX, newY, itemWidth, itemHeight)
        if (!nx) then return end
        itemPanel:SetPos(nx, ny)
        itemPanel:SetSize(nw, nh)
        if (itemPanel.slots) then
            for _, slot in ipairs(itemPanel.slots) do
                if (IsValid(slot) and slot.item == itemPanel) then slot.item = nil end
            end
        end
        itemPanel.slots = {}
        for cx = 0, itemWidth - 1 do
            for cy = 0, itemHeight - 1 do
                local slot = targetInventory.slots[newX + cx] and targetInventory.slots[newX + cx][newY + cy]
                if (IsValid(slot)) then
                    slot.item = itemPanel
                    itemPanel.slots[#itemPanel.slots + 1] = slot
                end
            end
        end
    end
end

function SLP_INVENTORY:GetColumnWidth(x)
    return (self.columnWidths and self.columnWidths[x]) or self.cellW
end

function SLP_INVENTORY:GetRowHeight(y)
    return (self.rowHeights and self.rowHeights[y]) or self.cellH
end

function SLP_INVENTORY:GetCellRect(x, y)
    if (x < 1 or y < 1 or x > self.gridW or y > self.gridH) then return end
    local gx, gy = 0, 0
    for i = 1, x - 1 do gx = gx + self:GetColumnWidth(i) + self.gapX end
    for i = 1, y - 1 do gy = gy + self:GetRowHeight(i) + self.gapY end
    return gx, gy, self:GetColumnWidth(x), self:GetRowHeight(y)
end

function SLP_INVENTORY:GetItemRect(x, y, w, h)
    local px, py = self:GetCellRect(x, y)
    if (!px or x + w - 1 > self.gridW or y + h - 1 > self.gridH) then return end
    local width, height = math.max(0, w - 1) * self.gapX, math.max(0, h - 1) * self.gapY
    for i = x, x + w - 1 do width = width + self:GetColumnWidth(i) end
    for i = y, y + h - 1 do height = height + self:GetRowHeight(i) end
    return px, py, width, height
end

function SLP_INVENTORY:PixelToCell(px, py)
    local x, y, cursor = nil, nil, 0
    for i = 1, self.gridW do
        local cellW = self:GetColumnWidth(i)
        if (px >= cursor and px < cursor + cellW + self.gapX) then x = i break end
        cursor = cursor + cellW + self.gapX
    end
    cursor = 0
    for i = 1, self.gridH do
        local cellH = self:GetRowHeight(i)
        if (py >= cursor and py < cursor + cellH + self.gapY) then y = i break end
        cursor = cursor + cellH + self.gapY
    end
    return x, y
end

function SLP_INVENTORY:SetGridSize(w, h)
    self.gridW, self.gridH = w, h
    self.slots = {}
    local totalW, totalH = math.max(0, w - 1) * self.gapX, math.max(0, h - 1) * self.gapY
    for x = 1, w do totalW = totalW + self:GetColumnWidth(x) end
    for y = 1, h do totalH = totalH + self:GetRowHeight(y) end
    self:SetSize(totalW, totalH)
    self:SetMinWidth(totalW)
    self:SetMinHeight(totalH)

    for x = 1, w do
        self.slots[x] = {}
        for y = 1, h do
            local slot = self:Add("DPanel")
            slot:SetZPos(-999)
            slot.gridX, slot.gridY = x, y
            local px, py, cw, ch = self:GetCellRect(x, y)
            slot:SetPos(px, py)
            slot:SetSize(cw, ch)
            slot.Paint = function(p, sw, sh)
                Box(0, 0, sw, sh, p:IsHovered() and C.slotHover or C.slot)
                surface.SetDrawColor(C.edgeSoft)
                surface.DrawOutlinedRect(0, 0, sw, sh, 1)
            end
            self.slots[x][y] = slot
        end
    end
end

function SLP_INVENTORY:AddIcon(model, x, y, w, h, skin)
    local base = vgui.GetControlTable("ixInventory")
    local icon = base.AddIcon(self, model, x, y, w, h, skin)
    if (!IsValid(icon)) then return icon end

    local px, py, width, height = self:GetItemRect(x, y, w or 1, h or 1)
    if (px) then
        icon:SetPos(px, py)
        icon:SetSize(width, height)
    end

    -- ixItemIcon:Move normally assumes a single square iconSize. Replace only
    -- this instance's geometry step; the native OnTransfer/network path remains.
    icon.Move = function(itemPanel, newX, newY, targetInventory, noSend)
        local oldX, oldY = itemPanel.gridX, itemPanel.gridY
        local oldParent = itemPanel:GetParent()
        if (!isfunction(targetInventory.GetItemRect)) then
            local baseIcon = vgui.GetControlTable("ixItemIcon")
            if (baseIcon and baseIcon.SLPOriginalMove) then
                return baseIcon.SLPOriginalMove(itemPanel, newX, newY, targetInventory, noSend)
            end
        end
        if (targetInventory:OnTransfer(oldX, oldY, newX, newY, oldParent, noSend) == false) then return end

        local itemWidth, itemHeight = itemPanel.gridW, itemPanel.gridH
        itemPanel.gridX, itemPanel.gridY = newX, newY
        itemPanel:SetParent(targetInventory)
        local nx, ny, nw, nh = targetInventory:GetItemRect(newX, newY, itemWidth, itemHeight)
        if (!nx) then return end
        itemPanel:SetPos(nx, ny)
        itemPanel:SetSize(nw, nh)

        if (itemPanel.slots) then
            for _, slot in ipairs(itemPanel.slots) do
                if (IsValid(slot) and slot.item == itemPanel) then slot.item = nil end
            end
        end
        itemPanel.slots = {}
        for cx = 0, itemWidth - 1 do
            for cy = 0, itemHeight - 1 do
                local slot = targetInventory.slots[newX + cx] and targetInventory.slots[newX + cx][newY + cy]
                if (IsValid(slot)) then
                    slot.item = itemPanel
                    itemPanel.slots[#itemPanel.slots + 1] = slot
                end
            end
        end
    end

    return icon
end

function SLP_INVENTORY:RebuildItems()
    for x = 1, self.gridW do
        for y = 1, self.gridH do
            local slot = self.slots[x] and self.slots[x][y]
            if (IsValid(slot)) then
                local px, py, cw, ch = self:GetCellRect(x, y)
                slot:SetPos(px, py)
                slot:SetSize(cw, ch)
            end
        end
    end
    for _, icon in pairs(self.panels or {}) do
        if (IsValid(icon)) then
            local px, py, w, h = self:GetItemRect(icon.gridX, icon.gridY, icon.gridW, icon.gridH)
            if (px) then icon:SetPos(px, py) icon:SetSize(w, h) end
        end
    end
end

function SLP_INVENTORY:PaintDragPreview(width, height, mouseX, mouseY, itemPanel)
    local item = itemPanel:GetItemTable()
    if (!item) then return end

    local hovered = vgui.GetHoveredPanel()
    if (IsValid(hovered) and hovered != itemPanel and isfunction(hovered.GetItemTable)) then
        local other = hovered:GetItemTable()
        local combine = other and other.functions and other.functions.combine
        if (combine and combine.OnCanRun and combine.OnCanRun(other, {item.id}) != false) then
            self.combineItem = other
            surface.SetDrawColor(Color(95, 155, 205, 75))
            surface.DrawRect(hovered.x, hovered.y, hovered:GetWide(), hovered:GetTall())
            return
        end
    end
    self.combineItem = nil

    local offsetX = itemPanel.SLPDragOffsetX or itemPanel:GetWide() * 0.5
    local offsetY = itemPanel.SLPDragOffsetY or itemPanel:GetTall() * 0.5
    local dropX, dropY = self:PixelToCell(mouseX - offsetX, mouseY - offsetY)
    if (!dropX or !dropY) then return end

    local inventory = ix.item.inventories[self.invID]
    if (inventory) then
        local invW, invH = inventory:GetSize()
        if (dropX + itemPanel.gridW - 1 > invW or dropY + itemPanel.gridH - 1 > invH) then return end
    end

    local canPlace = self:IsAllEmpty(dropX, dropY, itemPanel.gridW, itemPanel.gridH, itemPanel)
    local px, py, w, h = self:GetItemRect(dropX, dropY, itemPanel.gridW, itemPanel.gridH)
    surface.SetDrawColor(canPlace and Color(116, 170, 104, 85) or Color(190, 65, 48, 85))
    surface.DrawRect(px, py, w, h)
    surface.SetDrawColor(canPlace and C.green or C.red)
    surface.DrawOutlinedRect(px, py, w, h, 2)
end

function SLP_INVENTORY:ReceiveDrop(panels, dropped, menuIndex, x, y)
    local icon = panels[1]
    if (!IsValid(icon)) then self.previewPanel = nil return end
    if (!dropped) then
        self.previewPanel, self.previewX, self.previewY = icon, x, y
        return
    end

    local offsetX = icon.SLPDragOffsetX or icon:GetWide() * 0.5
    local offsetY = icon.SLPDragOffsetY or icon:GetTall() * 0.5
    local dropX, dropY = self:PixelToCell(x - offsetX, y - offsetY)
    local inventory = ix.item.inventories[self.invID]
    if (inventory and dropX and dropY and icon.OnDrop) then
        icon:OnDrop(true, self, inventory, dropX, dropY)
    end
    self.previewPanel = nil
end

function SLP_INVENTORY:PaintOver()
    local icon = self.previewPanel
    if (IsValid(icon)) then
        self:PaintDragPreview(self:GetWide(), self:GetTall(), self.previewX, self.previewY, icon)
    end
    self.previewPanel = nil
end

vgui.Register("SLP_StalkerInventoryGrid", SLP_INVENTORY, "ixInventory")

local function AttachDragOffset(icon)
    if (!IsValid(icon) or icon.SLPDragOffsetHooked) then return end
    icon.SLPDragOffsetHooked = true
    local oldPressed = icon.OnMousePressed
    icon.OnMousePressed = function(self, code)
        if (code == MOUSE_LEFT and self:IsDraggable()) then
            local mx, my = input.GetCursorPos()
            local sx, sy = self:LocalToScreen(0, 0)
            self.SLPDragOffsetX, self.SLPDragOffsetY = mx - sx, my - sy
        end
        return oldPressed(self, code)
    end
end

local function CreateInventory(container)
    local client = LocalPlayer()
    local character = IsValid(client) and client:GetCharacter()
    if (!character) then return end
    local inventory = character:GetInventory()
    if (!inventory) then return end

    local availableW, availableH = container:GetSize()
    local scale = math.min(availableW / DESIGN_W, availableH / DESIGN_H, 1)
    local function F(base) return math.max(15, S(base, scale)) end

    surface.CreateFont("SLPGridTitle", {font="Roboto Condensed", size=F(30), weight=900, antialias=true, extended=true})
    surface.CreateFont("SLPGridText", {font="Roboto Condensed", size=F(22), weight=800, antialias=true, extended=true})
    surface.CreateFont("SLPGridSmall", {font="Roboto Condensed", size=F(18), weight=700, antialias=true, extended=true})
    surface.CreateFont("SLPGridBig", {font="Roboto Condensed", size=F(36), weight=900, antialias=true, extended=true})

    local root = container:Add("DPanel")
    root:SetSize(S(DESIGN_W, scale), S(DESIGN_H, scale))
    root:SetPos(math.floor((availableW - root:GetWide()) * 0.5), math.floor((availableH - root:GetTall()) * 0.5))
    root.SLPScale = scale
    root.Paint = function(_, w, h)
        Box(0, 0, w, h, C.bg)
        surface.SetDrawColor(C.edge)
        surface.DrawOutlinedRect(0, 0, w, h, 2)
        surface.SetDrawColor(C.edgeSoft)
        surface.DrawOutlinedRect(6, 6, w - 12, h - 12, 1)
        draw.SimpleText("S.T.A.L.K.E.R.  /  СНАРЯЖЕНИЕ", "SLPGridTitle", S(26, scale), S(15, scale), C.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("ПОЛЕВОЙ КОМПЛЕКТ", "SLPGridSmall", w - S(26, scale), S(23, scale), C.muted, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
    end
    ix.gui.slpInventoryRoot = root
    root.OnRemove = function()
        if (ix.gui.slpInventoryRoot == root) then ix.gui.slpInventoryRoot = nil end
        if (root.SLPInventoryPanel and ix.gui.inv1 == root.SLPInventoryPanel) then ix.gui.inv1 = nil end
        if (root.SLPInventoryCanvas and ix.gui.menuInventoryContainer == root.SLPInventoryCanvas) then ix.gui.menuInventoryContainer = nil end
    end

    -- Character status strip: readable, with money kept in its own framed field.
    local status = AddPanel(root, 28, 62, 1304, 58, scale)
    status.Paint = function(_, w, h)
        PaintFrame(status, w, h, nil, scale)
        local name, faction, rank, factionColor, money = GetCharacterData(client)
        draw.SimpleText(name, "SLPGridText", S(16, scale), h * 0.5, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(faction, "SLPGridSmall", S(340, scale), h * 0.5, factionColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText("РАНГ: " .. rank, "SLPGridSmall", S(720, scale), h * 0.5, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        surface.SetDrawColor(C.edgeSoft)
        surface.DrawRect(w - S(270, scale), S(8, scale), 1, h - S(16, scale))
        draw.SimpleText("ЛИЧНЫЕ СРЕДСТВА", "SLPGridSmall", w - S(250, scale), h * 0.5, C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        draw.SimpleText(string.Comma(money) .. " ₽", "SLPGridTitle", w - S(18, scale), h * 0.5, C.text, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    end

    -- Equipment panel. No separate vest/unload slot: only actual planned equipment positions.
    local equipment = AddPanel(root, 28, 132, 350, 850, scale)
    equipment.Paint = function(_, w, h) PaintFrame(equipment, w, h, "ЭКИПИРОВКА", scale) end

    local function EquipmentSlot(x, y, w, h, title, symbol)
        local slot = AddPanel(equipment, x, y, w, h, scale)
        slot:SetTooltip(title .. ". Слот экипировки.")
        slot.Paint = function(self, sw, sh)
            Box(0, 0, sw, sh, self:IsHovered() and C.panel2 or C.slot)
            surface.SetDrawColor(self:IsHovered() and C.orange or C.edgeSoft)
            surface.DrawOutlinedRect(0, 0, sw, sh, 1)
            draw.SimpleText(title, "SLPGridSmall", sw * 0.5, S(12, scale), C.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)
            draw.SimpleText(symbol, "SLPGridTitle", sw * 0.5, sh * 0.48, C.edge, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("ПУСТО", "SLPGridSmall", sw * 0.5, sh - S(12, scale), C.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
        end
    end

    EquipmentSlot(14, 48, 322, 190, "ГОЛОВА", "◈")
    EquipmentSlot(14, 250, 322, 300, "ЗАЩИТНЫЙ КОСТЮМ", "▥")
    EquipmentSlot(14, 562, 155, 260, "ОСНОВНОЕ ОРУЖИЕ", "╱")
    EquipmentSlot(181, 562, 155, 260, "ВТОРОЕ ОРУЖИЕ", "╲")

    -- Backpack frame and enlarged 11x16 grid.
    local gridFrame = AddPanel(root, 400, 132, 650, 852, scale)
    gridFrame.Paint = function(_, w, h) PaintFrame(gridFrame, w, h, "РЮКЗАК", scale) end

    local canvas = AddPanel(root, GRID.x, GRID.y, 0, 0, scale)
    local canvasW = math.max(0, GRID.columns - 1) * S(GRID.gapX, scale)
    local canvasH = math.max(0, GRID.rows - 1) * S(GRID.gapY, scale)
    for i = 1, GRID.columns do canvasW = canvasW + S(GRID.cellW, scale) end
    for i = 1, GRID.rows do canvasH = canvasH + S(GRID.cellH, scale) end
    canvas:SetSize(math.max(canvasW, S(590, scale)), math.max(canvasH, S(820, scale)))
    canvas:SetMouseInputEnabled(true)
    canvas:SetKeyboardInputEnabled(false)
    canvas.Paint = function() end
    ix.gui.menuInventoryContainer = canvas

    local panel = canvas:Add("SLP_StalkerInventoryGrid")
    panel:SetPos(0, 0)
    panel:SetTitle(nil)
    panel:SetDraggable(false)
    panel:SetSizable(false)
    panel.bNoBackgroundBlur = true
    panel.childPanels = {}
    panel.SLPBackgroundMode = true
    panel.cellW, panel.cellH = S(GRID.cellW, scale), S(GRID.cellH, scale)
    panel.gapX, panel.gapY = S(GRID.gapX, scale), S(GRID.gapY, scale)
    panel.columnWidths, panel.rowHeights = {}, {}
    for i = 1, GRID.columns do panel.columnWidths[i] = S(GRID.cellW, scale) end
    for i = 1, GRID.rows do panel.rowHeights[i] = S(GRID.cellH, scale) end
    panel.iconSize = panel.cellW
    ix.gui.inv1 = panel
    panel:SetInventory(inventory)

    for _, icon in pairs(panel.panels or {}) do AttachDragOffset(icon) end
    local originalAddIcon = panel.AddIcon
    panel.AddIcon = function(self, ...)
        local icon = originalAddIcon(self, ...)
        AttachDragOffset(icon)
        return icon
    end

    -- Bag inventories remain native Helix windows. Keep their positioning independent.
    local bagColumnX = panel:GetWide() + S(18, scale)
    local bagCursorY = S(8, scale)
    canvas.OnChildAdded = function(_, child)
        if (child == panel or !isfunction(child.SetInventory)) then return end
        local originalSetInventory = child.SetInventory
        child.SetInventory = function(bagPanel, bagInventory, ...)
            local result = originalSetInventory(bagPanel, bagInventory, ...)
            bagPanel:SetPos(bagColumnX, bagCursorY)
            bagPanel:SetZPos(1000)
            bagCursorY = bagCursorY + bagPanel:GetTall() + S(14, scale)
            if (bagCursorY + bagPanel:GetTall() > canvas:GetTall()) then
                bagCursorY = S(8, scale)
                bagColumnX = bagColumnX + bagPanel:GetWide() + S(14, scale)
            end
            return result
        end
    end

    if (ix.option.Get("openBags", true) and inventory.GetItems) then
        for _, item in pairs(inventory:GetItems()) do
            if (item.isBag and item.functions and item.functions.View
                and isfunction(item.functions.View.OnClick)) then
                item.functions.View.OnClick(item)
            end
        end
    end

    -- Weight is a dedicated strip inside the backpack frame, below the last grid row.
    local weight = AddPanel(root, 1070, 132, 262, 150, scale)
    weight:SetMouseInputEnabled(false)
    weight.Paint = function(_, w, h)
        local grams = math.max(0, tonumber(client.slpCarryWeightGrams) or 0)
        local limit = math.max(1, tonumber(client.slpCarryLimitGrams) or 40000)
        local ratio = math.Clamp(grams / limit, 0, 1)
        Box(0, 0, w, h, C.panel2)
        surface.SetDrawColor(C.edge)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        draw.SimpleText("НАГРУЗКА", "SLPGridText", S(12, scale), S(12, scale), C.orange, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText(string.format("%.2f / %.2f кг", grams / 1000, limit / 1000), "SLPGridTitle", S(12, scale), S(43, scale), C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        local barW = w - S(24, scale)
        Box(S(12, scale), S(91, scale), barW, S(9, scale), C.slot)
        if (ratio > 0) then Box(S(12, scale), S(91, scale), barW * ratio, S(9, scale), grams > limit and C.red or C.orange) end
        local footer = grams > limit and ("ПЕРЕГРУЗ +" .. string.format("%.2f кг", (grams - limit) / 1000)) or ("СВОБОДНО " .. string.format("%.2f кг", (limit - grams) / 1000))
        draw.SimpleText(footer, "SLPGridSmall", S(12, scale), S(112, scale), C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    -- Character model is deliberately OUTSIDE and directly BELOW the backpack frame.
    local portraitFrame = AddPanel(root, 400, 992, 650, 150, scale)
    portraitFrame.Paint = function(_, w, h)
        PaintFrame(portraitFrame, w, h, "ПЕРСОНАЖ", scale)
        local _, faction, rank, factionColor = GetCharacterData(client)
        draw.SimpleText(faction, "SLPGridText", S(180, scale), S(50, scale), factionColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.SimpleText("РАНГ: " .. rank, "SLPGridSmall", S(180, scale), S(88, scale), C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end
    local portrait = portraitFrame:Add("DModelPanel")
    portrait:SetPos(S(12, scale), S(28, scale))
    portrait:SetSize(S(150, scale), S(112, scale))
    portrait:SetModel(client:GetModel() or "models/player/kleiner.mdl")
    portrait:SetFOV(34)
    portrait:SetLookAt(Vector(0, 0, 64))
    portrait:SetCamPos(Vector(78, 0, 67))
    portrait:SetPaintBackgroundEnabled(false)
    portrait.LayoutEntity = function(_, ent) ent:SetAngles(Angle(0, 35, 0)) end
    local portraitEntity = portrait:GetEntity()
    if (IsValid(portraitEntity)) then
        portraitEntity:SetSkin(client:GetSkin() or 0)
        for i = 0, client:GetNumBodyGroups() - 1 do
            portraitEntity:SetBodygroup(i, client:GetBodygroup(i))
        end
    end

    -- Artifact belt is a separate lower-left block; it does not occupy backpack cells.
    local artifactFrame = AddPanel(root, 28, 992, 350, 150, scale)
    artifactFrame.Paint = function(_, w, h) PaintFrame(artifactFrame, w, h, "ПОЯС АРТЕФАКТОВ", scale) end
    for i = 1, 5 do
        local slot = AddPanel(artifactFrame, 12 + (i - 1) * 65, 48, 55, 82, scale)
        slot:SetTooltip("Ячейка артефакта. Будет подключена вместе с системой артефактов.")
        slot.Paint = function(self, w, h)
            Box(0, 0, w, h, self:IsHovered() and C.panel2 or C.slot)
            surface.SetDrawColor(C.edgeSoft)
            surface.DrawOutlinedRect(0, 0, w, h, 1)
            draw.SimpleText("☢", "SLPGridTitle", w * 0.5, h * 0.42, C.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
            draw.SimpleText("—", "SLPGridSmall", w * 0.5, h - S(8, scale), C.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_BOTTOM)
        end
    end

    root.SLPInventoryPanel = panel
    root.SLPInventoryCanvas = canvas
    root.SLPWeightPanel = weight
    print("[SLP Inventory] Reworked STALKER inventory loaded: enlarged 11x16 grid.")
end

hook.Remove("CreateMenuButtons", "ixInventory")
hook.Remove("CreateMenuButtons", "SLP_StalkerInventory")
hook.Add("CreateMenuButtons", "SLP_StalkerInventoryGrid", function(tabs)
    if (hook.Run("CanPlayerViewInventory") == false) then return end
    tabs["inv"] = {
        bDefault = true,
        Create = function(_, container) CreateInventory(container) end
    }
end)
