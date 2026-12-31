-- S.T.A.L.K.E.R. the Local Project
-- Weight display integrated into the INVENTAR.jpg background.

if (!CLIENT) then return end

local CARRY_LIMIT_GRAMS = 40000
local BAR_HEIGHT = 42

net.Receive("SLP_WeightSync", function()
    local grams = net.ReadUInt(32)
    local limit = net.ReadUInt(32)
    local client = LocalPlayer()

    if (!IsValid(client)) then return end

    client.slpCarryWeightGrams = grams
    client.slpCarryLimitGrams = limit > 0 and limit or CARRY_LIMIT_GRAMS
end)

local function FormatWeight(grams)
    return string.format("%.2f", math.max(0, tonumber(grams) or 0) / 1000)
end

local function PaintWeightPanel(panel, width, height)
    local client = LocalPlayer()
    local grams = IsValid(client) and tonumber(client.slpCarryWeightGrams) or 0
    local limit = IsValid(client) and tonumber(client.slpCarryLimitGrams) or CARRY_LIMIT_GRAMS
    grams = math.max(0, grams or 0)
    limit = math.max(1, limit or CARRY_LIMIT_GRAMS)

    local ratio = math.Clamp(grams / limit, 0, 1)
    local over = grams > limit
    local free = math.max(0, limit - grams)

    -- Paint only inside the dedicated lower-right metal frame, below the grid.
    surface.SetDrawColor(8, 9, 8, 250)
    surface.DrawRect(0, 0, width, height)

    draw.SimpleText("ОБЩИЙ ВЕС", "DermaDefaultBold",
        8, 5, Color(184, 105, 54), TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    draw.SimpleText(FormatWeight(grams) .. " / " .. FormatWeight(limit) .. " кг",
        "DermaDefaultBold", width - 8, 5,
        over and Color(225, 105, 75) or Color(224, 220, 207),
        TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)

    local barX, barY = 8, 22
    local barW, barH = math.max(20, width - 16), 5

    surface.SetDrawColor(26, 28, 24, 245)
    surface.DrawRect(barX, barY, barW, barH)

    if (ratio > 0) then
        surface.SetDrawColor(over and Color(190, 65, 48) or Color(184, 105, 54))
        surface.DrawRect(barX, barY, math.max(1, barW * ratio), barH)
    end

    local footer = over and ("Перегруз: +" .. FormatWeight(grams - limit) .. " кг")
        or ("Свободно: " .. FormatWeight(free) .. " кг")

    draw.SimpleText(footer, "DermaDefault",
        width - 8, height - 3,
        over and Color(225, 125, 95) or Color(151, 148, 135),
        TEXT_ALIGN_RIGHT, TEXT_ALIGN_BOTTOM)
end

local function EnsureWeightPanel(inventoryPanel)
    if (!IsValid(inventoryPanel) or !inventoryPanel.gridH or !inventoryPanel.iconSize) then
        return
    end

    if (inventoryPanel.SLPBackgroundMode) then
        local root = ix.gui and ix.gui.slpInventoryRoot
        if (!IsValid(root)) then return end
        -- The new SLP interface paints its own weight panel in a reserved area.
        if (IsValid(root.SLPWeightPanel)) then return end

        local status = inventoryPanel.slpWeightPanel
        if (!IsValid(status)) then
            status = root:Add("DPanel")
            inventoryPanel.slpWeightPanel = status
            status:SetMouseInputEnabled(false)
            status:SetKeyboardInputEnabled(false)
            status.Paint = PaintWeightPanel
        end

        local scale = root.SLPScale or 1
        status:SetPos(math.floor(900 * scale), math.floor(1175 * scale))
        status:SetSize(math.floor(335 * scale), math.floor(52 * scale))
        return
    end

    local status = inventoryPanel.slpWeightPanel

    if (!IsValid(status)) then
        status = inventoryPanel:Add("DPanel")
        inventoryPanel.slpWeightPanel = status
        status:SetMouseInputEnabled(false)
        status:SetKeyboardInputEnabled(false)
        status.Paint = PaintWeightPanel
    end

    local y = inventoryPanel:GetPadding(2) + inventoryPanel.gridH * inventoryPanel.iconSize + 5
    local width = math.max(80, inventoryPanel:GetWide() - 8)

    status:SetPos(4, y)
    status:SetSize(width, BAR_HEIGHT)

    local requiredHeight = y + BAR_HEIGHT + 5
    if (inventoryPanel:GetTall() != requiredHeight) then
        inventoryPanel:SetTall(requiredHeight)
    end
end

hook.Add("PostDrawInventory", "SLP_WeightInventoryDisplay", function(inventoryPanel)
    EnsureWeightPanel(inventoryPanel)
end)

print("[SLP Weight] Inventory weight display loaded.")
