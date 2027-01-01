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
    if (weapon.SLPAmmoUnloadPending) then return true end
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

function I.LoadAmmoBox(boxItem, client)
    client = client or (boxItem and boxItem.player)
    if (!IsValid(client) or !client:GetCharacter()) then
        return false
    end

    local spec = boxItem.iwpAmmoSpec or I.AmmoBoxByItem[boxItem.uniqueID] or I.AmmoBoxMap[boxItem.ammo]
    local weapon = isfunction(I.GetLoadWeaponForAmmo)
        and I.GetLoadWeaponForAmmo(client, spec) or client:GetActiveWeapon()
    if (!IsValid(weapon)) then
        client:Notify("Нет экипированного совместимого оружия IWP для этой коробки.")
        return false
    end

    local info = I.WeaponInfo[weapon:GetClass()]
    local item = weapon.ixItem
    if (!item and isfunction(I.GetLoadWeaponForAmmo)) then
        -- Resolver binds the matching Helix item when a SWEP lost its ixItem pointer.
        I.GetLoadWeaponForAmmo(client, spec)
        item = weapon.ixItem
    end

    local specialFeed = info and info.feed or nil
    if (!info or info.kind != "firearm" or (info.launcher and !specialFeed) or !info.calibre
        or !item or !item.isIWP or item:GetData("equip", false) != true) then
        client:Notify("Это оружие не поддерживает загрузку данной коробки через систему IWP.")
        return false
    end

    if (!spec or spec.calibre != info.calibre or (spec.beltOnly and !info.beltFed)
        or spec.feed != specialFeed or ((spec.noAttachment == true) != (specialFeed != nil))) then
        client:Notify("Калибр или тип подачи коробки не соответствует оружию.")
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

    if (!spec.noAttachment and !SetAmmoAttachment(weapon, spec.attachmentID)) then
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
        if (isfunction(weapon.UpdateMagSize)) then weapon:UpdateMagSize() end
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
        if (isfunction(weapon.UpdateMagSize)) then weapon:UpdateMagSize() end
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
        if (isfunction(weapon.UpdateMagSize)) then weapon:UpdateMagSize() end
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

local function GetWeaponAmmoSpec(item, weapon, calibre, beltFed, feed)
    local attachmentID = GetAmmoAttachment(weapon)
    if (attachmentID) then
        local attachedSpec = I.AmmoVariants[attachmentID]
        if (attachedSpec and attachedSpec.beltOnly and !beltFed) then return nil end
        if (attachedSpec and attachedSpec.noAttachment) then return nil end
        return attachedSpec
    end

    local savedVariant = item:GetData("iwpAmmoVariant")
    if (isstring(savedVariant) and savedVariant != "") then
        local savedSpec = FindVariantSpec(calibre, savedVariant)
        if (savedSpec and (!savedSpec.beltOnly or beltFed)
            and savedSpec.feed == feed
            and ((savedSpec.noAttachment == true) == (feed != nil))) then return savedSpec end
    end

    local defaultVariant = I.DefaultAmmoVariantByCalibre and I.DefaultAmmoVariantByCalibre[calibre]
    local defaultSpec = defaultVariant and FindVariantSpec(calibre, defaultVariant)
    if (defaultSpec and (defaultSpec.feed != feed
        or (defaultSpec.noAttachment == true) != (feed != nil))) then return nil end
    return defaultSpec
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
    if (isfunction(weapon.GetGLMode) and weapon:GetGLMode()) then return true end

    local owner = weapon:GetOwner()
    local ammoType = isfunction(weapon.GetSecondaryAmmoType) and weapon:GetSecondaryAmmoType() or -1
    if (IsValid(owner) and owner:IsPlayer() and isnumber(ammoType) and ammoType >= 0
        and owner:GetAmmoCount(ammoType) > 0) then
        return true
    end

    return false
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
        or (info.launcher and !info.feed) or !info.calibre) then
        client:Notify("Не удалось найти экипированное оружие IWP.")
        return false
    end

    if (IsWeaponBusy(weapon) or HasSecondaryAmmo(weapon)) then
        client:Notify("Сначала завершите перезарядку и разрядите вторичный гранатомёт.")
        return false
    end

    local spec = GetWeaponAmmoSpec(item, weapon, info.calibre, info.beltFed, info.feed)
    if (!spec or spec.calibre != info.calibre) then
        client:Notify("Не удалось определить точный тип патронов. Разрядка отменена во избежание подмены.")
        return false
    end

    local ammoItem = spec.itemUniqueID and ix.item.list[spec.itemUniqueID]
    if (!ammoItem) then
        client:Notify("Не найден предмет коробки для этого типа патронов.")
        return false
    end

    if (ammoItem.width != 1 or ammoItem.height != 1) then
        client:Notify("Автоматическая разрядка поддерживает только коробки размером 1×1.")
        return false
    end

    local clip = math.max(0, math.floor(tonumber(weapon:Clip1()) or 0))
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

    if (weapon.SLPAmmoUnloadPending) then
        client:Notify("Разрядка уже выполняется.")
        return false
    end

    -- Helix's Inventory:Add returns slot coordinates immediately, while the
    -- actual item instance is created asynchronously by ix.item.Instance.
    -- Create boxes sequentially so a failed insert can roll back all earlier
    -- boxes before the weapon state is committed.
    local reservedSlots = {}
    for _, slot in ipairs(freeSlots) do
        local target = slot.inventory
        target.slots[slot.x] = target.slots[slot.x] or {}
        if (target.slots[slot.x][slot.y] != nil) then
            for _, reserved in ipairs(reservedSlots) do
                reserved.inventory.slots[reserved.x][reserved.y] = nil
            end
            client:Notify("Инвентарь изменился. Повторите разрядку.")
            return false
        end
        target.slots[slot.x][slot.y] = true
        reservedSlots[#reservedSlots + 1] = slot
    end

    local transaction = {
        created = {},
        nextIndex = 1,
        finished = false
    }
    local oldVariant = item:GetData("iwpAmmoVariant")

    weapon.SLPAmmoUnloadPending = true

    local function ReleaseUnusedReservations()
        for _, slot in ipairs(reservedSlots) do
            local target = slot.inventory
            if (target.slots[slot.x] and target.slots[slot.x][slot.y] == true) then
                target.slots[slot.x][slot.y] = nil
            end
        end
    end

    local function RollbackCreated()
        for index = #transaction.created, 1, -1 do
            local entry = transaction.created[index]
            if (entry.item and entry.inventory) then
                entry.inventory:Remove(entry.item:GetID())
            end
        end
        transaction.created = {}
    end

    local function RestoreOriginalWeapon()
        if (IsValid(weapon) and weapon.ixItem == item) then
            local restored, restoreError = I.RestoreWeapon(weapon, beforeState)
            item:SetData("iwpAmmoVariant", oldVariant)
            if (restored) then
                I.SaveItemState(item, weapon)
            else
                item:SetData("iwpState", beforeState)
                ErrorNoHalt("[SLP IWP Ammo] Weapon rollback failed: " .. tostring(restoreError) .. "\n")
            end
        else
            item:SetData("iwpState", beforeState)
            item:SetData("iwpAmmoVariant", oldVariant)
        end
    end

    local function AbortTransaction(reason)
        if (transaction.finished) then return end
        transaction.finished = true
        ReleaseUnusedReservations()
        RollbackCreated()
        RestoreOriginalWeapon()
        if (IsValid(weapon)) then weapon.SLPAmmoUnloadPending = nil end
        if (IsValid(client)) then
            client:Notify("Разрядка отменена: " .. tostring(reason) .. ". Состояние оружия восстановлено.")
        end
        ErrorNoHalt("[SLP IWP Ammo] Unload transaction aborted: " .. tostring(reason) .. "\n")
    end

    local function CommitTransaction()
        if (transaction.finished) then return end
        if (!IsValid(client) or !IsValid(weapon) or weapon.ixItem != item
            or item:GetData("equip", false) != true) then
            AbortTransaction("оружие или владелец больше недоступны")
            return
        end

        weapon:SetClip1(0)
        weapon:SetMags({})
        ClearAmmoAttachment(weapon)
        item:SetData("iwpAmmoVariant", nil)

        local saved, saveError = I.SaveItemState(item, weapon)
        if (!saved) then
            AbortTransaction("не удалось сохранить пустое состояние оружия: " .. tostring(saveError))
            return
        end

        transaction.finished = true
        weapon.SLPAmmoUnloadPending = nil
        client:EmitSound("items/ammo_pickup.wav", 75, 100, 0.8)
        client:Notify("Извлечено " .. total .. " патронов в " .. #boxPlan .. " коробок.")
    end

    local function CreateNextBox()
        if (transaction.finished) then return end

        local index = transaction.nextIndex
        if (index > #boxPlan) then
            CommitTransaction()
            return
        end

        local slot = reservedSlots[index]
        local boxRounds = boxPlan[index]
        local target = slot.inventory
        local targetID = target:GetID()
        local x, y = slot.x, slot.y
        transaction.nextIndex = index + 1

        local function OnBoxCreated(newItem)
            if (transaction.finished) then
                if (newItem and isfunction(newItem.Remove)) then
                    -- ix.item.Instance has created the DB instance, but this
                    -- transaction may already have timed out. Give Remove the
                    -- expected grid coordinates so Helix can safely delete it.
                    newItem.gridX = x
                    newItem.gridY = y
                    newItem:Remove()
                end
                return
            end

            if (!newItem) then
                AbortTransaction("Helix не создал предмет коробки")
                return
            end

            newItem.gridX = x
            newItem.gridY = y
            for xOffset = 0, newItem.width - 1 do
                local gridX = x + xOffset
                target.slots[gridX] = target.slots[gridX] or {}
                for yOffset = 0, newItem.height - 1 do
                    target.slots[gridX][y + yOffset] = newItem
                end
            end

            target:SendSlot(x, y, newItem)
            hook.Run("InventoryItemAdded", nil, target, newItem)
            transaction.created[#transaction.created + 1] = {
                inventory = target,
                item = newItem
            }

            CreateNextBox()
        end

        local ok, err = pcall(ix.item.Instance,
            targetID,
            spec.itemUniqueID,
            {rounds = boxRounds},
            x,
            y,
            OnBoxCreated,
            character:GetID(),
            client:SteamID64()
        )

        if (!ok) then
            AbortTransaction("ошибка создания коробки: " .. tostring(err))
        end
    end

    CreateNextBox()
    timer.Simple(20, function()
        if (!transaction.finished) then
            AbortTransaction("тайм-аут сохранения коробки")
        end
    end)
    return false
end

local function PrintAuditList(client, prefix, values, maxLength)
    maxLength = maxLength or 185
    local line = prefix
    local hasValue = false

    for _, value in ipairs(values or {}) do
        value = tostring(value or "")
        if (value != "") then
            local candidate = hasValue and (line .. ", " .. value) or (line .. value)

            if (#candidate > maxLength and hasValue) then
                client:ChatPrint(line)
                line = prefix .. value
                hasValue = true
            else
                line = candidate
                hasValue = true
            end
        end
    end

    if (hasValue) then
        client:ChatPrint(line)
    end
end

if (ix.command) then
    ix.command.Add("SLPIWPAmmoAudit", {
        description = "Проверить сопоставление коробок Anomaly и калибров IWP.",
        adminOnly = true,
        OnRun = function(self, client)
            local audit = I.AmmoAudit or {}
            client:ChatPrint("[SLP IWP Ammo] Коробок: " .. tostring(audit.mappedBoxes or 0)
                .. "; отсутствует: " .. tostring(audit.missingBoxes and #audit.missingBoxes or 0)
                .. "; классов: " .. tostring(audit.weaponClasses or 0)
                .. "; совместимых: " .. tostring(audit.compatibleWeapons or 0))

            if (audit.missingBoxes and #audit.missingBoxes > 0) then
                PrintAuditList(client, "Не найдены ammo items: ", audit.missingBoxes)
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
                PrintAuditList(client, calibre .. ": ", classes)
            end

            for calibre, classes in SortedPairs(audit.unsupportedCalibres or {}) do
                table.sort(classes)
                PrintAuditList(client, "НЕТ КОРОБОК ДЛЯ " .. calibre .. ": ", classes)
            end

            if (audit.noCalibreClasses and #audit.noCalibreClasses > 0) then
                table.sort(audit.noCalibreClasses)
                PrintAuditList(client, "НЕТ ЯВНОГО CALIBRE — НУЖЕН АДАПТЕР: ", audit.noCalibreClasses)
            end

            return "Проверка сопоставления IWP/Anomaly завершена."
        end
    })
end
