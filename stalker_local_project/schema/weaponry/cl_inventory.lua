-- S.T.A.L.K.E.R. the Local Project
-- Stalker-style two-column inventory composition.
-- Keeps Helix's native ixInventory grid, item icons, drag/drop, context actions and bag windows.

if (!CLIENT) then return end

-- Replace only the stock inventory tab registration. The ixInventory panel itself
-- remains native and is embedded unchanged inside this layout.
hook.Remove("CreateMenuButtons", "ixInventory")

local COLORS = {
    background = Color(12, 14, 12, 245),
    panel = Color(24, 27, 23, 245),
    panelAlt = Color(18, 21, 18, 245),
    border = Color(105, 103, 83, 150),
    borderSoft = Color(105, 103, 83, 75),
    text = Color(224, 221, 204),
    muted = Color(151, 151, 132),
    accent = Color(184, 105, 54),
    accentBright = Color(218, 139, 77),
    locked = Color(118, 119, 105),
    lockedDark = Color(55, 59, 51)
}

surface.CreateFont("SLP_InventorySection", {
    font = "Roboto Condensed",
    size = 21,
    weight = 900,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventorySlotTitle", {
    font = "Roboto Condensed",
    size = 17,
    weight = 800,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventorySlotStatus", {
    font = "Roboto",
    size = 12,
    weight = 600,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventoryName", {
    font = "Roboto Condensed",
    size = 29,
    weight = 900,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventoryDetails", {
    font = "Roboto Condensed",
    size = 18,
    weight = 700,
    antialias = true,
    extended = true
})

surface.CreateFont("SLP_InventoryLock", {
    font = "Arial",
    size = 30,
    weight = 700,
    antialias = true,
    extended = true
})

local function DrawPanel(w, h, fill, border)
    surface.SetDrawColor(fill)
    surface.DrawRect(0, 0, w, h)

    surface.SetDrawColor(border or COLORS.border)
    surface.DrawOutlinedRect(0, 0, w, h, 1)
end

local function GetCharacterInfo(client)
    local character = IsValid(client) and client:GetCharacter()
    if (!character) then
        return "Неизвестный сталкер", "Без группировки", "Новичок", COLORS.accent
    end

    local name = character:GetName() or client:Name()
    local faction = ix.faction.indices and ix.faction.indices[character:GetFaction()] or nil
    local factionName = faction and faction.name or "Неизвестная группировка"
    local factionColor = faction and IsColor(faction.color) and faction.color or COLORS.accent
    local rankName = "Новичок"

    if (SLP and SLP.Ranks and isfunction(SLP.Ranks.GetPlayerRank)) then
        local rank = SLP.Ranks.GetPlayerRank(client)
        if (istable(rank) and isstring(rank.name)) then
            rankName = rank.name
        end
    end

    return name, factionName, rankName, factionColor
end

local function CreatePlayerPortrait(parent, client, size)
    local frame = parent:Add("DPanel")
    frame:SetSize(size, size)
    frame.Paint = function(_, w, h)
        DrawPanel(w, h, COLORS.panelAlt, COLORS.border)
        surface.SetDrawColor(COLORS.accent.r, COLORS.accent.g, COLORS.accent.b, 100)
        surface.DrawRect(0, h - 3, w, 3)
    end

    local model = frame:Add("DModelPanel")
    model:SetPos(4, 4)
    model:SetSize(size - 8, size - 8)
    model:SetFOV(27)
    model:SetLookAt(Vector(0, 0, 39))
    model:SetCamPos(Vector(53, 0, 40))
    model:SetModel(IsValid(client) and client:GetModel() or "models/player/kleiner.mdl")
    model.LayoutEntity = function(_, entity)
        entity:SetAngles(Angle(0, 35, 0))
    end

    local entity = model:GetEntity()
    if (IsValid(entity) and IsValid(client)) then
        entity:SetSkin(client:GetSkin() or 0)

        for i = 0, client:GetNumBodyGroups() - 1 do
            entity:SetBodygroup(i, client:GetBodygroup(i))
        end
    end

    return frame
end

local function CreateEquipmentSlot(parent, title, slotType, x, y, w, h)
    local slot = parent:Add("DPanel")
    slot:SetPos(x, y)
    slot:SetSize(w, h)
    slot:SetTooltip(slotType == "head"
        and "Слот головного убора. Предметы и бонусы будут подключены после разработки системы экипировки."
        or "Слот костюма. Костюмы и их характеристики будут подключены после разработки системы предметов.")

    slot.Paint = function(_, width, height)
        DrawPanel(width, height, COLORS.panel, COLORS.border)
        surface.SetDrawColor(COLORS.accent.r, COLORS.accent.g, COLORS.accent.b, 65)
        surface.DrawRect(0, 0, width, 3)

        draw.SimpleText(title, "SLP_InventorySlotTitle",
            width * 0.5, 15, COLORS.text, TEXT_ALIGN_CENTER, TEXT_ALIGN_TOP)

        local centerX = width * 0.5
        local centerY = height * 0.49

        if (slotType == "head") then
            surface.SetDrawColor(COLORS.muted.r, COLORS.muted.g, COLORS.muted.b, 120)
            surface.DrawCircle(centerX, centerY - 12, math.max(15, math.min(width, height) * 0.12),
                COLORS.muted.r, COLORS.muted.g, COLORS.muted.b, COLORS.muted.a)
            draw.RoundedBox(4, centerX - 18, centerY + 9, 36, 15, COLORS.lockedDark)
        else
            draw.RoundedBox(8, centerX - 30, centerY - 22, 60, 72, COLORS.lockedDark)
            draw.RoundedBox(5, centerX - 45, centerY - 17, 18, 42, COLORS.lockedDark)
            draw.RoundedBox(5, centerX + 27, centerY - 17, 18, 42, COLORS.lockedDark)
        end

        draw.SimpleText("НЕ ЭКИПИРОВАНО", "SLP_InventorySlotStatus",
            centerX, height - 31, COLORS.muted, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
    end

    return slot
end

local function CreateArtifactSlot(parent, index, x, y, w, h)
    local slot = parent:Add("DPanel")
    slot:SetPos(x, y)
    slot:SetSize(w, h)
    slot:SetTooltip("Ячейка артефакта закрыта. Откроется при экипировке подходящего костюма или пояса с контейнером для артефактов.")

    slot.Paint = function(_, width, height)
        DrawPanel(width, height, Color(20, 23, 19, 245), COLORS.borderSoft)

        surface.SetDrawColor(COLORS.lockedDark)
        surface.DrawRect(3, 3, width - 6, height - 6)

        draw.SimpleText("☢", "SLP_InventoryLock",
            width * 0.5, height * 0.40, COLORS.locked, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText("ЗАКРЫТО", "SLP_InventorySlotStatus",
            width * 0.5, height - 17, COLORS.locked, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)

        draw.SimpleText(string.format("%02d", index), "DermaDefault",
            5, 4, COLORS.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    return slot
end

local function CreatePlayerHeader(parent, client, width)
    local header = parent:Add("DPanel")
    header:SetPos(0, 0)
    header:SetSize(width, 132)

    local name, factionName, rankName, factionColor = GetCharacterInfo(client)
    header.Paint = function(_, w, h)
        DrawPanel(w, h, COLORS.panel, COLORS.border)
        surface.SetDrawColor(factionColor)
        surface.DrawRect(0, 0, 4, h)
        surface.SetDrawColor(COLORS.borderSoft)
        surface.DrawRect(126, h - 1, w - 126, 1)

        draw.SimpleText("ЛИЧНОЕ ДЕЛО СТАЛКЕРА", "SLP_InventorySlotStatus",
            142, 17, COLORS.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.SimpleText(name, "SLP_InventoryName",
            140, 38, COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.SimpleText(factionName, "SLP_InventoryDetails",
            142, 82, factionColor, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

        draw.SimpleText("РАНГ: " .. string.upper(rankName), "SLP_InventoryDetails",
            142, 105, COLORS.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    CreatePlayerPortrait(header, client, 116):SetPos(8, 8)
    return header
end

local function CreateInventoryLayout(container)
    local client = LocalPlayer()
    local character = IsValid(client) and client:GetCharacter()
    if (!character) then return end

    local width, height = container:GetSize()
    local margin = 12
    local gap = 14
    local leftWidth = math.floor((width - margin * 2 - gap) * 0.31)
    local rightWidth = width - margin * 2 - gap - leftWidth
    local contentHeight = height - margin * 2

    local root = container:Add("DPanel")
    root:SetPos(0, 0)
    root:SetSize(width, height)
    root.Paint = function(_, w, h)
        surface.SetDrawColor(COLORS.background)
        surface.DrawRect(0, 0, w, h)
    end

    local left = root:Add("DPanel")
    left:SetPos(margin, margin)
    left:SetSize(leftWidth, contentHeight)
    left.Paint = function(_, w, h)
        DrawPanel(w, h, COLORS.panelAlt, COLORS.borderSoft)
        draw.SimpleText("ЭКИПИРОВКА", "SLP_InventorySection",
            14, 13, COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        surface.SetDrawColor(COLORS.accent)
        surface.DrawRect(14, 42, 74, 2)
    end

    local slotGap = 9
    local slotTop = 55
    local slotWidth = math.floor((leftWidth - 28 - slotGap) * 0.5)
    local slotHeight = math.min(245, math.floor(contentHeight * 0.29))

    CreateEquipmentSlot(left, "ГОЛОВА", "head", 14, slotTop, slotWidth, slotHeight)
    CreateEquipmentSlot(left, "ТОРС", "torso", 14 + slotWidth + slotGap, slotTop,
        slotWidth, slotHeight)

    local artifactTop = slotTop + slotHeight + 43
    local artifactGap = 5
    local artifactWidth = math.floor((leftWidth - 28 - artifactGap * 4) / 5)
    local artifactHeight = math.min(104, math.floor(contentHeight * 0.14))

    local artifactLabel = left:Add("DPanel")
    artifactLabel:SetPos(14, artifactTop - 29)
    artifactLabel:SetSize(leftWidth - 28, 22)
    artifactLabel.Paint = function(_, w, h)
        draw.SimpleText("АРТЕФАКТЫ / ПОЯС", "SLP_InventorySlotTitle",
            0, 0, COLORS.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
    end

    for i = 1, 5 do
        CreateArtifactSlot(left, i,
            14 + (i - 1) * (artifactWidth + artifactGap),
            artifactTop, artifactWidth, artifactHeight)
    end

    local noteY = artifactTop + artifactHeight + 18
    local note = left:Add("DPanel")
    note:SetPos(14, noteY)
    note:SetSize(leftWidth - 28, 62)
    note.Paint = function(_, w, h)
        surface.SetDrawColor(COLORS.borderSoft)
        surface.DrawRect(0, 0, w, 1)
        draw.SimpleText("ОТКРЫТИЕ ЯЧЕЕК", "SLP_InventorySlotStatus",
            0, 9, COLORS.accentBright, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)
        draw.DrawText("Костюм или пояс с контейнером для артефактов.",
            "SLP_InventorySlotStatus", 0, 28, COLORS.muted, TEXT_ALIGN_LEFT)
    end

    local right = root:Add("DPanel")
    right:SetPos(margin + leftWidth + gap, margin)
    right:SetSize(rightWidth, contentHeight)
    right.Paint = function(_, w, h)
        DrawPanel(w, h, COLORS.panelAlt, COLORS.borderSoft)
    end

    CreatePlayerHeader(right, client, rightWidth)

    local canvasTop = 144
    local canvasHeight = contentHeight - canvasTop - 8
    local canvas = right:Add("DTileLayout")
    canvas:SetPos(8, canvasTop)
    canvas:SetSize(rightWidth - 16, canvasHeight)
    canvas:SetBorder(0)
    canvas:SetSpaceX(10)
    canvas:SetSpaceY(10)

    -- Match Helix's native menu setup: defer layout until the main grid and
    -- its item icons have been populated.
    local canvasLayout = canvas.PerformLayout
    canvas.PerformLayout = nil
    ix.gui.menuInventoryContainer = canvas

    local inventory = character:GetInventory()
    if (!inventory) then
        canvas.PerformLayout = canvasLayout
        return
    end

    local inventoryWidth, inventoryHeight = inventory:GetSize()
    local availableWidth = canvas:GetWide() - 20
    local availableHeight = canvas:GetTall() - 58
    local iconSize = math.floor(math.min(
        availableWidth / math.max(inventoryWidth, 1),
        availableHeight / math.max(inventoryHeight, 1),
        96
    ))
    iconSize = math.max(40, iconSize)

    local panel = canvas:Add("ixInventory")
    panel:SetIconSize(iconSize)
    panel:SetDraggable(false)
    panel:SetSizable(false)
    panel:SetTitle(nil)
    panel.bNoBackgroundBlur = true
    panel.childPanels = {}
    panel.Paint = function(_, w, h)
        DrawPanel(w, h, COLORS.panel, COLORS.border)
    end

    ix.gui.inv1 = panel
    panel:SetInventory(inventory)

    -- Keep Helix bag inventories working in the same tile canvas.
    if (ix.option.Get("openBags", true) and inventory.GetItems) then
        for _, item in pairs(inventory:GetItems()) do
            if (item.isBag and item.functions and item.functions.View
                and isfunction(item.functions.View.OnClick)) then
                item.functions.View.OnClick(item)
            end
        end
    end

    canvas.PerformLayout = canvasLayout
    canvas:Layout()
end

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

print("[SLP Inventory] Stalker-style two-column inventory layout loaded.")
