-- S.T.A.L.K.E.R. the Local Project
-- Weapon-only movement burden layer.
-- Future armor/exoskeleton/backpack capacity bonuses are supported through
-- item.carryCapacityBonusGrams (equipped items) or SLPGetCarryCapacityBonus.
-- This module deliberately does not modify inventory, weapon, or interaction code.

if (!SERVER or !ix or !ix.item) then return end

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}
local A = Schema.AnomalyArsenal

local BASE_CAPACITY_GRAMS = 40000
local SOFT_LOAD_RATIO = 0.80
local CRITICAL_LOAD_RATIO = 1.25

A.BaseCarryLimitGrams = BASE_CAPACITY_GRAMS
A.SoftLoadRatio = SOFT_LOAD_RATIO
A.CriticalLoadRatio = CRITICAL_LOAD_RATIO

local function IsWeaponWeightItem(item)
    if (!item) then
        return false
    end

    if (item.slpAnomaly == true and item.isWeapon == true) then
        return true
    end

    local uniqueID = tostring(item.uniqueID or "")
    return string.StartWith(uniqueID, "slp_anomaly_weapon_")
end

-- Equipped weapons remain in the Helix inventory, so GetItems counts each
-- instance once regardless of occupied grid cells or equip state.
function A.GetWeaponMovementWeight(character)
    if (!character or !character.GetInventory) then
        return 0
    end

    local inventory = character:GetInventory()
    if (!inventory or !inventory.GetItems) then
        return 0
    end

    local total = 0

    for _, item in pairs(inventory:GetItems()) do
        if (IsWeaponWeightItem(item)) then
            total = total + math.max(math.floor(tonumber(item.weightGrams) or 0), 0)
        end
    end

    return total
end

-- Capacity modifiers are dormant until armor/exoskeleton items are introduced.
-- Equipped items may expose carryCapacityBonusGrams; other systems can provide
-- a bonus through the SLPGetCarryCapacityBonus hook.
function A.GetCarryCapacityBonusGrams(character, client)
    local bonus = 0

    if (character and character.GetInventory) then
        local inventory = character:GetInventory()

        if (inventory and inventory.GetItems) then
            for _, item in pairs(inventory:GetItems()) do
                if (item and item.GetData and item:GetData("equip", false) == true) then
                    bonus = bonus + math.max(math.floor(tonumber(item.carryCapacityBonusGrams) or 0), 0)
                end
            end
        end
    end

    local externalBonus = hook.Run("SLPGetCarryCapacityBonus", character, client)
    bonus = bonus + math.max(math.floor(tonumber(externalBonus) or 0), 0)

    return bonus
end

function A.GetWeaponMovementState(client)
    if (!IsValid(client) or !client:IsPlayer()) then
        return 0, BASE_CAPACITY_GRAMS, 0
    end

    local character = client:GetCharacter()
    if (!character) then
        return 0, BASE_CAPACITY_GRAMS, 0
    end

    local weaponGrams = A.GetWeaponMovementWeight(character)
    local capacity = BASE_CAPACITY_GRAMS + A.GetCarryCapacityBonusGrams(character, client)

    return weaponGrams, capacity, A.GetCarryCapacityBonusGrams(character, client)
end

local function GetLoadTier(client)
    local weaponGrams, capacity = A.GetWeaponMovementState(client)
    local softLimit = math.floor(capacity * SOFT_LOAD_RATIO)
    local criticalLimit = math.floor(capacity * CRITICAL_LOAD_RATIO)

    if (weaponGrams > criticalLimit) then
        return "immobile", weaponGrams, capacity
    elseif (weaponGrams > capacity) then
        return "overloaded", weaponGrams, capacity
    elseif (weaponGrams > softLimit) then
        return "strained", weaponGrams, capacity
    end

    return "normal", weaponGrams, capacity
end

-- Helix stamina plugin calls this hook before applying stamina changes.
-- Only stamina drain is multiplied; regeneration remains unchanged.
hook.Add("AdjustStaminaOffset", "SLP_WeaponWeightStamina", function(client, offset)
    if (!IsValid(client) or !client:IsPlayer() or !isnumber(offset) or offset >= 0) then
        return
    end

    local tier = GetLoadTier(client)

    if (tier == "strained") then
        return offset * 1.5
    elseif (tier == "overloaded") then
        return offset * 2.25
    end
end)

-- Movement restrictions are server-authoritative. The 40-50 kg tier is
-- limited to walking speed; above 50 kg movement is stopped completely.
hook.Add("SetupMove", "SLP_WeaponWeightMovement", function(client, moveData, command)
    if (!IsValid(client) or !client:IsPlayer() or !client:Alive()) then
        return
    end

    if (client:GetMoveType() != MOVETYPE_WALK or client:InVehicle()) then
        return
    end

    local tier = GetLoadTier(client)

    if (tier == "overloaded") then
        local walkSpeed = math.max(tonumber(client:GetWalkSpeed()) or 0, 1)
        moveData:SetMaxSpeed(walkSpeed)
        moveData:SetMaxClientSpeed(walkSpeed)
    elseif (tier == "immobile") then
        moveData:SetForwardSpeed(0)
        moveData:SetSideSpeed(0)
        moveData:SetUpSpeed(0)
        moveData:SetVelocity(vector_origin)
        moveData:SetMaxSpeed(0)
        moveData:SetMaxClientSpeed(0)
    end
end)

if (ix.command) then
    ix.command.Add("SLPWeaponLoad", {
        description = "Показать вес оружия, влияющий на передвижение.",
        OnRun = function(self, client)
            local tier, grams, capacity = GetLoadTier(client)
            local tierNames = {
                normal = "Норма",
                strained = "Повышенная нагрузка",
                overloaded = "Перегруз",
                immobile = "Критический перегруз"
            }

            return string.format(
                "Вес оружия: %.2f кг; пороги: %.2f / %.2f / %.2f кг; состояние: %s.",
                grams / 1000,
                capacity * SOFT_LOAD_RATIO / 1000,
                capacity / 1000,
                capacity * CRITICAL_LOAD_RATIO / 1000,
                tierNames[tier] or tier
            )
        end
    })
end

print("[SLP Weight] Weapon-only movement burden loaded (40 kg base capacity).")
