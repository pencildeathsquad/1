-- S.T.A.L.K.E.R. the Local Project
-- Read-only runtime diagnostics for the mounted TFA Anomaly pack and Helix inventory.
-- This file does not register, move, equip, spawn or modify any item.

if (!SERVER or !ix or !ix.command) then return end

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}
local A = Schema.AnomalyArsenal

local function Clean(value)
    return string.gsub(tostring(value or ""), "[%c]", " ")
end

local function WriteAudit(filename, lines)
    file.Write(filename, table.concat(lines, "\n") .. "\n")
end

ix.command.Add("SLPWeaponCatalogDump", {
    description = "Сформировать полный список оружия TFA Anomaly с именами, классами и массами.",
    adminOnly = true,
    OnRun = function(self, client)
        local classes = {}
        for className in pairs(A.Weapons or {}) do
            classes[#classes + 1] = className
        end
        table.sort(classes)

        local lines = {
            "SLP TFA ANOMALY WEAPON CATALOG AUDIT",
            "Generated: " .. os.date("%Y-%m-%d %H:%M:%S"),
            "Registered weapons: " .. tostring(#classes),
            "Format: class | PrintName | uniqueID | Slot | Ammo | WorldModel | grams | source | matched platform",
            ""
        }

        local missing = 0
        for _, className in ipairs(classes) do
            local uniqueID = A.Weapons[className]
            local item = ix.item.list[uniqueID]
            local swep = weapons.GetStored(className)
            local primary = istable(swep) and istable(swep.Primary) and swep.Primary or {}
            local grams, source, matchedKey = A.GetWeaponWeight(className, swep)
            grams = math.floor(tonumber(grams) or 0)

            if (!item or !istable(swep)) then
                missing = missing + 1
            end

            lines[#lines + 1] = table.concat({
                Clean(className),
                Clean(swep and swep.PrintName or "MISSING_SWEP"),
                Clean(uniqueID),
                Clean(swep and swep.Slot or ""),
                Clean(primary.Ammo or ""),
                Clean(swep and swep.WorldModel or ""),
                tostring(grams),
                Clean(source or "source_missing"),
                Clean(matchedKey or "")
            }, " | ")
        end

        lines[#lines + 1] = ""
        lines[#lines + 1] = "Missing definitions/items: " .. tostring(missing)
        WriteAudit("slp_weapon_catalog_audit.txt", lines)

        client:ChatPrint("[SLP Audit] Оружий в каталоге: " .. tostring(#classes) .. ".")
        client:ChatPrint("[SLP Audit] Отсутствующих SWEP/item: " .. tostring(missing) .. ".")
        client:ChatPrint("[SLP Audit] Полный список сохранён: data/slp_weapon_catalog_audit.txt")
        return false
    end
})

ix.command.Add("SLPWeightAudit", {
    description = "Сохранить подробную диагностику предметов и повторяющихся экземпляров инвентаря.",
    OnRun = function(self, client)
        local character = IsValid(client) and client:GetCharacter()
        local inventory = character and character:GetInventory()

        if (!inventory) then
            return "Инвентарь персонажа не найден."
        end

        local rows = {}
        local groups = {}
        local totalGrams = 0
        local instanceCount = 0

        for _, item in pairs(inventory:GetItems()) do
            if (item) then
                instanceCount = instanceCount + 1
                local grams = math.floor(tonumber(item.weightGrams) or 0)
                local stack = item.GetData and item:GetData("stack", 1) or 1
                local amount = item.GetData and item:GetData("amount", 1) or 1
                local equipped = item.GetData and item:GetData("equip", false) or false
                local className = tostring(item.class or "")
                local uniqueID = tostring(item.uniqueID or "")
                local key = className != "" and className or uniqueID
                totalGrams = totalGrams + math.max(grams, 0)

                groups[key] = groups[key] or {count = 0, grams = 0, ids = {}}
                groups[key].count = groups[key].count + 1
                groups[key].grams = groups[key].grams + math.max(grams, 0)
                groups[key].ids[#groups[key].ids + 1] = tostring(item.id or "?")

                rows[#rows + 1] = table.concat({
                    "INSTANCE",
                    "id=" .. Clean(item.id),
                    "name=" .. Clean(item.name),
                    "uniqueID=" .. Clean(uniqueID),
                    "class=" .. Clean(className),
                    "grams=" .. tostring(grams),
                    "stack=" .. Clean(stack),
                    "amount=" .. Clean(amount),
                    "equip=" .. tostring(equipped == true),
                    "invID=" .. Clean(item.invID)
                }, " | ")
            end
        end

        table.sort(rows)
        local lines = {
            "SLP CHARACTER INVENTORY WEIGHT AUDIT",
            "Generated: " .. os.date("%Y-%m-%d %H:%M:%S"),
            "Character ID: " .. tostring(character:GetID()),
            "Inventory ID: " .. tostring(inventory:GetID()),
            "Item instances: " .. tostring(instanceCount),
            "Total grams: " .. tostring(totalGrams),
            "",
            "ITEM INSTANCES"
        }

        for _, row in ipairs(rows) do
            lines[#lines + 1] = row
        end

        lines[#lines + 1] = ""
        lines[#lines + 1] = "GROUPED BY CLASS / UNIQUE ID"
        local groupKeys = {}
        for key in pairs(groups) do groupKeys[#groupKeys + 1] = key end
        table.sort(groupKeys)

        for _, key in ipairs(groupKeys) do
            local group = groups[key]
            table.sort(group.ids)
            lines[#lines + 1] = string.format(
                "%s | instances=%d | total=%.3f kg | itemIDs=%s",
                Clean(key), group.count, group.grams / 1000, table.concat(group.ids, ",")
            )
        end

        WriteAudit("slp_weight_inventory_audit.txt", lines)
        client:ChatPrint("[SLP Audit] Экземпляров предметов: " .. tostring(instanceCount) .. ".")
        client:ChatPrint("[SLP Audit] Вес по инвентарю: " .. string.format("%.3f кг.", totalGrams / 1000))
        client:ChatPrint("[SLP Audit] Диагностика сохранена: data/slp_weight_inventory_audit.txt")
        return false
    end
})

print("[SLP Audit] Runtime weapon catalog and inventory diagnostics loaded.")
