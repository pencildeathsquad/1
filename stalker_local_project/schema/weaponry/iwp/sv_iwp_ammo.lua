-- SLP IWP ammunition loading.
-- Only this adapter writes to Sandstorm's private magazine pool; it never
-- calls GiveAmmo and never consumes more rounds than AddSpareRounds accepted.
if (!SERVER or !Schema or !Schema.IWP) then return end

local I = Schema.IWP

local function GetAmmoAttachment(weapon)
    if (!IsValid(weapon) or !isfunction(weapon.GetAttData)) then return nil end
    local data = weapon:GetAttData() or ""
    for token in string.gmatch(data, "[^;]+") do
        local slot, id = string.match(token, "^([%w_]+)=([%w_]+)$")
        if (slot == "ammo") then return id end
    end
end

local function SetAmmoAttachment(weapon, attachmentID)
    if (!IsValid(weapon) or !isfunction(weapon.SetAttData)) then return false end

    local slots = isfunction(weapon.GetAttachmentSlots) and weapon:GetAttachmentSlots() or weapon.AttachmentSlots or {}
    if (!istable(slots) or !istable(slots.ammo)) then
        local stored = weapons.GetStored(weapon:GetClass())
        if (istable(stored) and istable(stored.AttachmentSlots)) then
            slots = stored.AttachmentSlots
        end
    end
    local ammoSlot = slots.ammo
    if (!istable(ammoSlot)) then return false end

    local allowed = false
    for _, id in ipairs(ammoSlot.Attachments or {}) do
        if (id == attachmentID) then
            allowed = true
            break
        end
    end
    if (!allowed) then return false end

    local tokens = {}
    local current = weapon:GetAttData() or ""
    for token in string.gmatch(current, "[^;]+") do
        local slot = string.match(token, "^([%w_]+)=")
        if (slot != "ammo") then
            tokens[#tokens + 1] = token
        end
    end

    tokens[#tokens + 1] = "ammo=" .. attachmentID
    weapon:SetAttData(table.concat(tokens, ";"))

    if (isfunction(weapon.UpdateMagSize)) then
        weapon:UpdateMagSize()
    end

    return true
end

local function IsWeaponBusy(weapon)
    if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return true end
    if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return true end
    if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return true end
    if (isfunction(weapon.IsUsing) and weapon:IsUsing()) then return true end
    return false
end

local function GetCurrentVariant(weapon, item, calibre)
    local attachmentID = GetAmmoAttachment(weapon)
    local spec = attachmentID and I.AmmoVariants[attachmentID]
    if (spec) then return spec.variant end
    if (attachmentID == "iwp_ammo_slug") then return "slug" end
    if (attachmentID) then return "external" end

    local saved = item and item:GetData("iwpAmmoVariant")
    if (isstring(saved) and saved != "") then return saved end

    return I.DefaultAmmoVariantByCalibre and I.DefaultAmmoVariantByCalibre[calibre] or nil
end

function I.LoadAmmoBox(boxItem)
    local client = boxItem and boxItem.player
    if (!IsValid(client) or !client:GetCharacter() or IsValid(boxItem.entity)) then
        return false
    end

    local weapon = client:GetActiveWeapon()
    if (!IsValid(weapon)) then
        client:Notify("Возьмите в руки совместимое оружие IWP.")
        return false
    end

    local info = I.WeaponInfo[weapon:GetClass()]
    local item = weapon.ixItem
    local spec = boxItem.iwpAmmoSpec or I.AmmoBoxByItem[boxItem.uniqueID] or I.AmmoBoxMap[boxItem.ammo]

    if (!info or info.kind != "firearm" or info.launcher or !info.calibre
        or !item or !item.isIWP or item:GetData("equip", false) != true) then
        client:Notify("Это оружие не поддерживает загрузку данной коробки через систему IWP.")
        return false
    end

    if (!spec or spec.calibre != info.calibre or (spec.beltOnly and !info.beltFed)) then
        client:Notify("Калибр коробки не соответствует оружию.")
        return false
    end

    if (IsWeaponBusy(weapon)) then
        client:Notify("Нельзя заряжать оружие во время перезарядки или использования.")
        return false
    end

    local rounds = math.max(0, math.floor(tonumber(boxItem:GetData("rounds", boxItem.ammoAmount)) or 0))
    if (rounds <= 0) then
        client:Notify("В коробке не осталось патронов.")
        return false
    end

    local oldClip = math.max(0, math.floor(tonumber(weapon:Clip1()) or 0))
    local oldMags = table.Copy(weapon:GetMags())
    local oldMagData = isfunction(weapon.GetMagData) and weapon:GetMagData() or nil
    local oldAttData = weapon:GetAttData() or ""
    local oldItemVariant = item:GetData("iwpAmmoVariant")
    local spare = math.max(0, math.floor(tonumber(weapon:GetSpareRounds()) or 0))
    local totalLoaded = oldClip + spare
    local currentVariant = GetCurrentVariant(weapon, item, info.calibre)

    if (totalLoaded > 0 and currentVariant != spec.variant) then
        client:Notify("В оружии уже есть патроны другого типа. Сначала полностью разрядите его.")
        return false
    end

    if (!SetAmmoAttachment(weapon, spec.attachmentID)) then
        client:Notify("Не удалось установить тип боеприпаса для этого оружия.")
        return false
    end

    local ok, accepted = pcall(weapon.AddSpareRounds, weapon, rounds)
    if (!ok) then
        if (isstring(oldMagData) and isfunction(weapon.SetMagData)) then
            weapon:SetMagData(oldMagData)
        else
            weapon:SetMags(oldMags)
        end
        weapon:SetClip1(oldClip)
        weapon:SetAttData(oldAttData)
        ErrorNoHalt("[SLP IWP Ammo] AddSpareRounds failed for " .. weapon:GetClass() .. ": " .. tostring(accepted) .. "\n")
        client:Notify("Ошибка загрузки. Коробка и оружие не изменены.")
        return false
    end

    accepted = math.max(0, math.min(rounds, math.floor(tonumber(accepted) or 0)))
    if (accepted <= 0) then
        if (isstring(oldMagData) and isfunction(weapon.SetMagData)) then
            weapon:SetMagData(oldMagData)
        else
            weapon:SetMags(oldMags)
        end
        weapon:SetClip1(oldClip)
        weapon:SetAttData(oldAttData)
        client:Notify("В оружии нет свободного места для дополнительных патронов.")
        return false
    end

    item:SetData("iwpAmmoVariant", spec.variant)
    local saved, saveError = I.SaveItemState(item, weapon)
    if (!saved) then
        if (isstring(oldMagData) and isfunction(weapon.SetMagData)) then
            weapon:SetMagData(oldMagData)
        else
            weapon:SetMags(oldMags)
        end
        weapon:SetClip1(oldClip)
        weapon:SetAttData(oldAttData)
        item:SetData("iwpAmmoVariant", oldItemVariant)
        ErrorNoHalt("[SLP IWP Ammo] State save failed; loading rolled back: " .. tostring(saveError) .. "\n")
        client:Notify("Не удалось сохранить состояние оружия. Загрузка отменена.")
        return false
    end

    local remaining = rounds - accepted
    boxItem:SetData("rounds", remaining)
    client:EmitSound("items/ammo_pickup.wav", 75, 100, 0.8)

    if (remaining > 0) then
        client:Notify("Загружено " .. accepted .. " патронов. В коробке осталось: " .. remaining .. ".")
        return false
    end

    client:Notify("Загружено " .. accepted .. " патронов. Коробка израсходована.")
    return true
end

print("[SLP IWP Ammo] Server-side Sandstorm ammo-box loader loaded.")


local function FindVariantSpec(calibre, variant)
    if (!isstring(calibre) or !isstring(variant)) then return nil end
    for _, spec in pairs(I.AmmoVariants or {}) do
        if (spec.calibre == calibre and spec.variant == variant) then return spec end
    end
end

local function GetWeaponAmmoSpec(item, weapon, calibre, beltFed)
    local attachmentID = GetAmmoAttachment(weapon)
    if (attachmentID) then
        local attachedSpec = I.AmmoVariants[attachmentID]
        if (attachedSpec and attachedSpec.beltOnly and !beltFed) then return nil end
        return attachedSpec
    end

    local savedVariant = item:GetData("iwpAmmoVariant")
    if (isstring(savedVariant) and savedVariant != "") then
        local savedSpec = FindVariantSpec(calibre, savedVariant)
        if (savedSpec and (!savedSpec.beltOnly or beltFed)) then return savedSpec end
    end

    local defaultVariant = I.DefaultAmmoVariantByCalibre and I.DefaultAmmoVariantByCalibre[calibre]
    return defaultVariant and FindVariantSpec(calibre, defaultVariant) or nil
end

local function ClearAmmoAttachment(weapon)
    local tokens = {}
    local current = weapon:GetAttData() or ""

    for token in string.gmatch(current, "[^;]+") do
        local slot = string.match(token, "^([%w_]+)=")
        if (slot != "ammo") then
            tokens[#tokens + 1] = token
        end
    end

    weapon:SetAttData(table.concat(tokens, ";"))
    if (isfunction(weapon.UpdateMagSize)) then weapon:UpdateMagSize() end
end

local function GetTargetInventories(inventory)
    local result = {inventory}
    local seen = {[inventory:GetID()] = true}

    for _, bagID in ipairs(inventory:GetBags()) do
        if (!seen[bagID]) then
            local bag = ix.item.inventories[bagID]
            if (bag) then
                seen[bagID] = true
                result[#result + 1] = bag
            end
        end
    end

    return result
end

local function FindFreeAmmoSlots(inventory, amount)
    local slots = {}
    for _, target in ipairs(GetTargetInventories(inventory)) do
        for y = 1, target.h do
            for x = 1, target.w do
                if (!target:GetItemAt(x, y)) then
                    slots[#slots + 1] = {inventory = target, x = x, y = y}
                    if (#slots >= amount) then return slots end
                end
            end
        end
    end
end

local function BuildBoxPlan(ammoItem, rounds)
    local capacity = math.max(1, math.floor(tonumber(ammoItem.ammoAmount) or 1))
    local plan, remaining = {}, rounds

    while (remaining > 0) do
        local count = math.min(capacity, remaining)
        plan[#plan + 1] = count
        remaining = remaining - count
    end

    return plan
end

local function HasSecondaryAmmo(weapon)
    if (weapon:Clip2() > 0) then return true end
    return isfunction(weapon.GetGLMode) and weapon:GetGLMode()
end

function I.UnloadWeaponAmmo(item)
    local client = item and item.player
    local character = IsValid(client) and client:GetCharacter()
    local inventory = character and character:GetInventory()

    if (!inventory or !item or item:GetData("equip", false) != true) then
        return false
    end

    local weapon = client:GetWeapon(item.class)
    local info = I.WeaponInfo[item.class]

    if (!IsValid(weapon) or weapon.ixItem != item or !info or info.kind != "firearm"
        or info.launcher or !info.calibre) then
        client:Notify("Не удалось найти экипированное оружие IWP.")
        return false
    end

    if (IsWeaponBusy(weapon) or HasSecondaryAmmo(weapon)) then
        client:Notify("Сначала завершите перезарядку и разрядите вторичный гранатомёт.")
        return false
    end

    local spec = GetWeaponAmmoSpec(item, weapon, info.calibre, info.beltFed)
    if (!spec or spec.calibre != info.calibre) then
        client:Notify("Не удалось определить точный тип патронов. Разрядка отменена во избежание подмены.")
        return false
    end

    local ammoItem = spec.itemUniqueID and ix.item.list[spec.itemUniqueID]
    if (!ammoItem) then
        client:Notify("Не найден предмет коробки для этого типа патронов.")
        return false
    end

    local clip = math.max(0, math.floor(tonumber(weapon:Clip1()) or 0))
    local oldMags = table.Copy(weapon:GetMags())
    local spare = math.max(0, math.floor(tonumber(weapon:GetSpareRounds()) or 0))
    local total = clip + spare

    if (total <= 0) then
        client:Notify("Оружие пусто.")
        return false
    end

    local boxPlan = BuildBoxPlan(ammoItem, total)
    local freeSlots = FindFreeAmmoSlots(inventory, #boxPlan)
    if (!freeSlots or #freeSlots < #boxPlan) then
        client:Notify("Недостаточно места в инвентаре для всех коробок с патронами.")
        return false
    end

    local beforeState, captureError = I.CaptureWeapon(weapon)
    if (!beforeState) then
        client:Notify("Не удалось сохранить состояние оружия. Разрядка отменена.")
        ErrorNoHalt("[SLP IWP Ammo] Pre-unload capture failed: " .. tostring(captureError) .. "\n")
        return false
    end

    local insertedRounds = 0
    for index, boxRounds in ipairs(boxPlan) do
        local slot = freeSlots[index]
        local addedX, addedY = slot.inventory:Add(
            spec.itemUniqueID,
            1,
            {rounds = boxRounds},
            slot.x,
            slot.y
        )

        if (!addedX or !addedY) then
            -- Preserve the exact remaining count if a later inventory insertion
            -- is rejected after earlier boxes have already been created.
            local removeFromSpare = math.min(insertedRounds, spare)
            local removeFromClip = insertedRounds - removeFromSpare
            local remainingClip = math.max(0, clip - removeFromClip)
            local leftToRemove = removeFromSpare
            local remainingMags = {}

            for indexMag = #oldMags, 1, -1 do
                local magRounds = oldMags[indexMag]
                local remove = math.min(magRounds, leftToRemove)
                local left = magRounds - remove
                if (left > 0) then remainingMags[#remainingMags + 1] = left end
                leftToRemove = leftToRemove - remove
            end

            weapon:SetClip1(remainingClip)
            weapon:SetMags(remainingMags)
            item:SetData("iwpAmmoVariant", spec.variant)
            I.SaveItemState(item, weapon)

            local remaining = total - insertedRounds
            client:Notify("Разрядка остановлена: в коробки перенесено " .. insertedRounds
                .. " патронов; " .. remaining .. " осталось в оружии. Потери и дублирование исключены.")
            return false
        end

        insertedRounds = insertedRounds + boxRounds
    end

    weapon:SetClip1(0)
    weapon:SetMags({})
    ClearAmmoAttachment(weapon)
    item:SetData("iwpAmmoVariant", nil)

    local saved, saveError = I.SaveItemState(item, weapon)
    if (!saved) then
        -- The live weapon is already empty and the boxes have been created.
        -- Keep this state visible and report the persistence error for diagnosis.
        ErrorNoHalt("[SLP IWP Ammo] Unload state save failed: " .. tostring(saveError) .. "\n")
        client:Notify("Патроны извлечены, но не удалось записать состояние предмета. Сообщите администратору.")
        return false
    end

    client:EmitSound("items/ammo_pickup.wav", 75, 100, 0.8)
    client:Notify("Извлечено " .. total .. " патронов в " .. #boxPlan .. " коробок.")
    return false
end

if (ix.command) then
    ix.command.Add("SLPIWPAmmoAudit", {
        description = "Проверить сопоставление коробок Anomaly и калибров IWP.",
        adminOnly = true,
        OnRun = function(self, client)
            local audit = I.AmmoAudit or {}
            client:ChatPrint("[SLP IWP Ammo] Коробок сопоставлено: " .. tostring(audit.mappedBoxes or 0)
                .. "; отсутствует: " .. tostring(audit.missingBoxes and #audit.missingBoxes or 0)
                .. "; классов IWP: " .. tostring(audit.weaponClasses or 0)
                .. "; совместимых: " .. tostring(audit.compatibleWeapons or 0))

            if (audit.missingBoxes and #audit.missingBoxes > 0) then
                client:ChatPrint("Не найдены ammo items: " .. table.concat(audit.missingBoxes, ", "))
            end

            local byCalibre = {}
            for className, info in pairs(I.WeaponInfo or {}) do
                if (isstring(info.calibre) and I.CalibreVariants[info.calibre]) then
                    byCalibre[info.calibre] = byCalibre[info.calibre] or {}
                    byCalibre[info.calibre][#byCalibre[info.calibre] + 1] = className
                end
            end

            for calibre, classes in SortedPairs(byCalibre) do
                table.sort(classes)
                client:ChatPrint(calibre .. ": " .. table.concat(classes, ", "))
            end

            for calibre, classes in SortedPairs(audit.unsupportedCalibres or {}) do
                client:ChatPrint("НЕТ КОРОБОК ДЛЯ " .. calibre .. ": " .. table.concat(classes, ", "))
            end

            if (audit.noCalibreClasses and #audit.noCalibreClasses > 0) then
                client:ChatPrint("НЕТ ЯВНОГО CALIBRE — НУЖЕН ОТДЕЛЬНЫЙ АДАПТЕР: "
                    .. table.concat(audit.noCalibreClasses, ", "))
            end

            return "Проверка сопоставления IWP/Anomaly завершена."
        end
    })
end
