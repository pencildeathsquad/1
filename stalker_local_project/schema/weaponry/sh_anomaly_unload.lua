-- S.T.A.L.K.E.R. the Local Project
-- Safe magazine unloading into caliber-matched Helix ammunition boxes.
-- This is an additive layer: it does not replace weapon registration,
-- equip/drop handlers, ground interactions, or the existing weapon base.

if (!ix or !ix.item or !Schema or !Schema.AnomalyArsenal) then return end

local A = Schema.AnomalyArsenal

local function GetLiveClip(item, client)
    if (item:GetData("equip", false) == true) then
        local weapon = IsValid(client) and client:GetWeapon(item.class)

        if (IsValid(weapon) and weapon.ixItem == item) then
            return math.max(0, math.floor(tonumber(weapon:Clip1()) or 0)), weapon
        end
    end

    return math.max(0, math.floor(tonumber(item:GetData("ammo", 0)) or 0)), nil
end

local function GetTargetInventories(inventory)
    local result = {inventory}
    local seen = {[inventory:GetID()] = true}

    -- Helix bags are separate inventories attached to the character inventory.
    -- Include them in the capacity check so unloading can use available bag slots.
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

                    if (#slots >= amount) then
                        return slots
                    end
                end
            end
        end
    end

    return nil
end

local function BuildBoxPlan(ammoItem, rounds)
    local maxRounds = math.max(1, math.floor(tonumber(ammoItem.ammoAmount) or 1))
    local plan = {}
    local remaining = rounds

    while (remaining > 0) do
        local boxRounds = math.min(maxRounds, remaining)
        plan[#plan + 1] = boxRounds
        remaining = remaining - boxRounds
    end

    return plan
end

for _, uniqueID in pairs(A.Weapons or {}) do
    local item = ix.item.list[uniqueID]

    if (item and item.slpAnomaly == true and item.isWeapon) then
        item.functions = item.functions or {}
        item.functions.SLP_UnloadMagazine = {
            name = "Разрядить",
            tip = "Извлечь патроны из магазина в коробки инвентаря",
            icon = "icon16/arrow_down.png",

            OnCanRun = function(self)
                if (IsValid(self.entity) or !IsValid(self.player) or !self.player:GetCharacter()) then
                    return false
                end

                if (!isstring(self.ammoType) or !A.Ammo or !A.Ammo[self.ammoType]) then
                    return false
                end

                -- While equipped, the live clip exists on the player's weapon entity.
                -- The item's saved "ammo" value is normally zero/stale until unequip,
                -- and the client cannot reliably inspect weapon.ixItem. Show the action
                -- for equipped items; OnRun performs the authoritative live-clip check.
                if (self:GetData("equip", false) == true) then
                    return true
                end

                local rounds = math.max(0, math.floor(tonumber(self:GetData("ammo", 0)) or 0))
                return rounds > 0
            end,

            OnRun = function(self)
                local client = self.player
                local character = IsValid(client) and client:GetCharacter()
                local inventory = character and character:GetInventory()

                if (!inventory) then
                    return false
                end

                local ammoUniqueID = A.Ammo and A.Ammo[self.ammoType]
                local ammoItem = ammoUniqueID and ix.item.list[ammoUniqueID]

                if (!ammoItem) then
                    client:Notify("Не найден предмет коробки для этого типа боеприпасов.")
                    return false
                end

                local rounds, liveWeapon = GetLiveClip(self, client)

                if (rounds <= 0) then
                    client:Notify("Магазин оружия пуст.")
                    return false
                end

                local boxPlan = BuildBoxPlan(ammoItem, rounds)
                local freeSlots = FindFreeAmmoSlots(inventory, #boxPlan)

                -- Preflight all slots before changing the weapon. No partial unloads.
                if (!freeSlots or #freeSlots < #boxPlan) then
                    client:Notify("Недостаточно места в инвентаре для всех коробок с патронами.")
                    return false
                end

                -- Add each exact package size. A final package may be incomplete.
                local insertedRounds = 0

                for index, boxRounds in ipairs(boxPlan) do
                    local slot = freeSlots[index]
                    local addedX, addedY = slot.inventory:Add(
                        ammoUniqueID,
                        1,
                        {rounds = boxRounds},
                        slot.x,
                        slot.y
                    )

                    if (!addedX or !addedY) then
                        -- If a transfer hook unexpectedly rejects a later box,
                        -- subtract only the rounds already placed into inventory.
                        -- This preserves every round and prevents duplication.
                        local remainingRounds = rounds - insertedRounds

                        if (IsValid(liveWeapon)) then
                            liveWeapon:SetClip1(remainingRounds)
                        end

                        self:SetData("ammo", remainingRounds)
                        client:Notify("Разрядка остановлена: в коробки перенесено " ..
                            insertedRounds .. " патронов, " .. remainingRounds ..
                            " осталось в магазине. Ничего не потеряно.")
                        return false
                    end

                    insertedRounds = insertedRounds + boxRounds
                end

                -- Clear only the loaded magazine. Reserve ammunition is untouched.
                if (IsValid(liveWeapon)) then
                    liveWeapon:SetClip1(0)
                end

                self:SetData("ammo", 0)
                client:EmitSound("items/ammo_pickup.wav", 75, 100, 0.8)
                client:Notify("Оружие разряжено: извлечено " .. rounds .. " патронов в " .. #boxPlan .. " коробок.")

                return false
            end
        }
    end
end

if (SERVER) then
    print("[SLP Arsenal] Safe magazine unloading actions loaded.")
end
