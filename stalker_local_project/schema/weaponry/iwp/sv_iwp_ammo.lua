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

    local slots = weapon.AttachmentSlots or {}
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
    local spec = boxItem.iwpAmmoSpec or I.AmmoBoxMap[boxItem.ammo]

    if (!info or info.kind != "firearm" or info.launcher or !info.calibre
        or !item or !item.isIWP or item:GetData("equip", false) != true) then
        client:Notify("Это оружие не поддерживает загрузку данной коробки через систему IWP.")
        return false
    end

    if (!spec or spec.calibre != info.calibre) then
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
        weapon:SetAttData(oldAttData)
        ErrorNoHalt("[SLP IWP Ammo] AddSpareRounds failed for " .. weapon:GetClass() .. ": " .. tostring(accepted) .. "\n")
        client:Notify("Ошибка загрузки. Коробка и оружие не изменены.")
        return false
    end

    accepted = math.max(0, math.min(rounds, math.floor(tonumber(accepted) or 0)))
    if (accepted <= 0) then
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

            return "Проверка сопоставления IWP/Anomaly завершена."
        end
    })
end
