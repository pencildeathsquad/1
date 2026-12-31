-- S.T.A.L.K.E.R. the Local Project
-- Lightweight weight display attached to Helix's native inventory panel.
-- This does not replace or restructure the inventory UI.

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

local function EnsureWeightPanel(inventoryPanel)
    if (!IsValid(inventoryPanel) or !inventoryPanel.gridH or !inventoryPanel.iconSize) then
        return
    end

    local status = inventoryPanel.slpWeightPanel

    if (!IsValid(status)) then
        status = inventoryPanel:Add("DPanel")
        inventoryPanel.slpWeightPanel = status
        status:SetMouseInputEnabled(false)
        status:SetKeyboardInputEnabled(false)

        status.Paint = function(panel, width, height)
            local client = LocalPlayer()
            local grams = IsValid(client) and tonumber(client.slpCarryWeightGrams) or 0
            local limit = IsValid(client) and tonumber(client.slpCarryLimitGrams) or CARRY_LIMIT_GRAMS
            grams = math.max(0, grams or 0)
            limit = math.max(1, limit or CARRY_LIMIT_GRAMS)

            local ratio = math.Clamp(grams / limit, 0, 1)
            local over = grams > limit
            local free = math.max(0, limit - grams)

            surface.SetDrawColor(22, 24, 21, 245)
            surface.DrawRect(0, 0, width, height)

            surface.SetDrawColor(112, 103, 87, 130)
            surface.DrawOutlinedRect(0, 0, width, height, 1)

            draw.SimpleText(
                "ВЕС",
                "DermaDefaultBold",
                9, 7,
                Color(184, 105, 54),
                TEXT_ALIGN_LEFT,
                TEXT_ALIGN_TOP
            )

            draw.SimpleText(
                FormatWeight(grams) .. " / " .. FormatWeight(limit) .. " кг",
                "DermaDefaultBold",
                width - 9, 6,
                over and Color(225, 105, 75) or Color(224, 220, 207),
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_TOP
            )

            local barX, barY = 9, 25
            local barW, barH = math.max(20, width - 18), 7

            surface.SetDrawColor(8, 9, 8, 230)
            surface.DrawRect(barX, barY, barW, barH)

            if (ratio > 0) then
                surface.SetDrawColor(over and Color(190, 65, 48) or Color(184, 105, 54))
                surface.DrawRect(barX, barY, math.max(1, barW * ratio), barH)
            end

            local footer = over and ("Перегруз: +" .. FormatWeight(grams - limit) .. " кг")
                or ("Свободно: " .. FormatWeight(free) .. " кг")

            draw.SimpleText(
                footer,
                "DermaDefault",
                width - 9, height - 2,
                over and Color(225, 125, 95) or Color(151, 148, 135),
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_BOTTOM
            )
        end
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
