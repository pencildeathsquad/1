-- S.T.A.L.K.E.R. the Local Project
-- Server-authoritative carried-weight accounting.
-- Equipped weapons remain inventory items in Helix, so each item is counted once.
-- Magazine/reserve ammunition mass transfer is intentionally deferred.

if (!SERVER or !ix or !ix.item) then return end

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}
local A = Schema.AnomalyArsenal

util.AddNetworkString("SLP_WeightSync")

local CARRY_LIMIT_GRAMS = 40000
A.CarryLimitGrams = CARRY_LIMIT_GRAMS

function A.GetCharacterWeight(character)
    if (!character or !character.GetInventory) then
        return 0
    end

    local inventory = character:GetInventory()

    if (!inventory or !inventory.GetItems) then
        return 0
    end

    local total = 0

    for _, item in pairs(inventory:GetItems()) do
        if (item) then
            local grams = math.floor(tonumber(item.weightGrams) or 0)

            if (grams > 0) then
                total = total + grams
            end
        end
    end

    return total
end

local function SendWeight(client, force)
    if (!IsValid(client) or !client:IsPlayer()) then return end

    local character = client:GetCharacter()
    if (!character) then return end

    local grams = A.GetCharacterWeight(character)

    if (!force and client.slpWeightLastSent == grams) then
        return
    end

    client.slpWeightLastSent = grams

    net.Start("SLP_WeightSync")
        net.WriteUInt(grams, 32)
        net.WriteUInt(CARRY_LIMIT_GRAMS, 32)
    net.Send(client)
end

-- Polling is deliberate in this first pass: it also catches custom item actions
-- and weapon equip/drop callbacks without patching Helix or the working arsenal.
timer.Create("SLP_WeightSync", 0.5, 0, function()
    for _, client in ipairs(player.GetAll()) do
        SendWeight(client, false)
    end
end)

hook.Add("PlayerLoadedCharacter", "SLP_WeightInitialSync", function(client)
    client.slpWeightLastSent = nil
    timer.Simple(0.25, function()
        if (IsValid(client)) then
            SendWeight(client, true)
        end
    end)
end)

hook.Add("PlayerSpawn", "SLP_WeightSpawnSync", function(client)
    timer.Simple(1, function()
        if (IsValid(client)) then
            SendWeight(client, true)
        end
    end)
end)

if (ix.command) then
    ix.command.Add("SLPWeight", {
        description = "Показать текущий переносимый вес персонажа.",
        OnRun = function(self, client)
            local character = client:GetCharacter()

            if (!character) then
                return "Персонаж не найден."
            end

            local grams = A.GetCharacterWeight(character)
            local kilograms = grams / 1000
            local limit = CARRY_LIMIT_GRAMS / 1000

            return string.format("Переносимый вес: %.2f / %.2f кг (%d г).", kilograms, limit, grams)
        end
    })
end


    if (ix.command) then
        ix.command.Add("SLPWeightDetails", {
            description = "Показать подробный состав переносимого веса.",
            OnRun = function(self, client)
                local character = client:GetCharacter()
                local inventory = character and character:GetInventory()

                if (!inventory) then
                    return "Инвентарь персонажа не найден."
                end

                local lines = {}
                local total = 0
                local seen = {}

                for _, item in pairs(inventory:GetItems()) do
                    if (item) then
                        local grams = math.floor(tonumber(item.weightGrams) or 0)
                        total = total + math.max(grams, 0)
                        local id = tostring(item.id or "unknown")
                        local stack = item.GetData and tonumber(item:GetData("stack", 1)) or 1
                        local amount = item.GetData and tonumber(item:GetData("amount", 1)) or 1
                        local className = tostring(item.class or item.uniqueID or "unknown")
                        seen[id] = (seen[id] or 0) + 1
                        lines[#lines + 1] = string.format(
                            "%s [%s; %s] — %.2f кг (stack=%s; amount=%s)%s",
                            tostring(item.name or item.uniqueID or "Без названия"),
                            id,
                            className,
                            grams / 1000,
                            tostring(stack),
                            tostring(amount),
                            item.GetData and item:GetData("equip", false) and " (экипировано)" or ""
                        )
                    end
                end

                table.sort(lines)
                client:ChatPrint("[SLP Weight] Состав инвентаря:")
                for _, line in ipairs(lines) do
                    client:ChatPrint(line)
                end
                client:ChatPrint(string.format("[SLP Weight] Итого по предметам: %.2f кг; серверный подсчёт: %.2f кг.", total / 1000, A.GetCharacterWeight(character) / 1000))
                return false
            end
        })
    end

print("[SLP Weight] Server weight accounting loaded (40 kg carry reference).")

-- Admin audit for every dynamically registered TFA Anomaly weapon mass.
if (ix.command) then
    ix.command.Add("SLPWeaponMassAudit", {
        description = "Проверить назначенную массу всего оружия Anomaly.",
        adminOnly = true,
        OnRun = function(self, client)
            local rows = {}
            local fallbackCount, checked = 0, 0

            for className, uniqueID in pairs(A.Weapons or {}) do
                local item = ix.item.list[uniqueID]
                if (item) then
                    checked = checked + 1
                    local grams = math.floor(tonumber(item.weightGrams) or 0)
                    local source = tostring(item.weightSource or "source_missing")
                    local isZeroMassBolt = string.find(string.lower(className), "bolt", 1, true) != nil
                    if (string.StartWith(source, "estimated_") or source == "source_missing" or (grams <= 0 and !isZeroMassBolt)) then
                        fallbackCount = fallbackCount + 1
                        rows[#rows + 1] = string.format("%s — %.2f кг (%s)", className, grams / 1000, source)
                    end
                else
                    rows[#rows + 1] = className .. " — ITEM MISSING"
                end
            end

            table.sort(rows)
            client:ChatPrint(string.format("[SLP Weight] Проверено оружий: %d; требуют проверки: %d.", checked, fallbackCount))
            for _, line in ipairs(rows) do
                client:ChatPrint("[SLP Weight] " .. line)
            end
            if (#rows == 0) then
                client:ChatPrint("[SLP Weight] Все оружия используют именованные значения каталога масс.")
            end
            return false
        end
    })
end
