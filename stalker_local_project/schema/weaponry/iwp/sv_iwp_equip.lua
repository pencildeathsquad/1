-- SLP IWP Framework — Helix equip/unequip lifecycle.
if (!SERVER) then return end
Schema = Schema or {}
Schema.IWP = Schema.IWP or {}
local I = Schema.IWP

local function IsWeaponBusy(weapon)
    if (!IsValid(weapon)) then return false end
    if (weapon.SLPAmmoUnloadPending) then return true end
    if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return true end
    if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return true end
    if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return true end
    if (isfunction(weapon.IsUsing) and weapon:IsUsing()) then return true end
    if (isfunction(weapon.GetSwingEnd) and weapon:GetSwingEnd() > CurTime()) then return true end
    return false
end

local function FindWeapon(client, item)
    if (!IsValid(client)) then return end
    if (client.carryWeapons and IsValid(client.carryWeapons[item.weaponCategory])) then
        local candidate = client.carryWeapons[item.weaponCategory]
        if (candidate.ixItem == item) then return candidate end
    end
    local candidate = client:GetWeapon(item.class)
    if (IsValid(candidate) and candidate.ixItem == item) then return candidate end
end

function I.UnequipItem(item, client, playSound)
    if (!item or !IsValid(client)) then return false end
    local weapon = FindWeapon(client, item)

    if (IsValid(weapon) and IsWeaponBusy(weapon)) then
        client:Notify("Нельзя убрать предмет во время перезарядки или использования.")
        return false
    end

    if (IsValid(weapon)) then
        local ok, err = I.SaveItemState(item, weapon)
        if (!ok) then
            ErrorNoHalt("[SLP IWP] Refusing to strip " .. tostring(item.class) .. ": " .. tostring(err) .. "\n")
            return false
        end
        weapon.ixItem = nil
        client:StripWeapon(item.class)
    end

    client.carryWeapons = client.carryWeapons or {}
    client.carryWeapons[item.weaponCategory] = nil
    item:SetData("equip", nil)

    if (playSound) then client:EmitSound(item.useSound or "items/ammo_pickup.wav", 80) end
    return true
end

function I.EquipItem(item, client, noSelect, noSound)
    if (!item or !IsValid(client) or !client:GetCharacter()) then return false end

    client.carryWeapons = client.carryWeapons or {}

    -- Helix Inventory:Iter() yields numeric item IDs in this build, not
    -- item objects. Resolve each entry through ix.item.instances before
    -- reading item fields; tolerate builds that yield item tables instead.
    local inventory = client:GetCharacter():GetInventory()
    local inventoryItems = inventory and inventory:GetItems() or {}
    for _, inventoryEntry in pairs(inventoryItems) do
        local invItem = istable(inventoryEntry) and inventoryEntry
            or ix.item.instances[tonumber(inventoryEntry)]

        if (invItem and invItem.id != item.id and invItem.isIWP
            and invItem.weaponCategory == item.weaponCategory
            and invItem:GetData("equip", false)) then
            client:Notify("Этот экземпляр оружия уже занят другим предметом.")
            return false
        end
    end

    if (IsValid(client.carryWeapons[item.weaponCategory])) then
        local oldItem = client.carryWeapons[item.weaponCategory].ixItem
        if (oldItem and oldItem != item) then
            if (!I.UnequipItem(oldItem, client, false)) then return false end
        end
    end

    local existing = client:GetWeapon(item.class)
    if (IsValid(existing) and existing.ixItem == item) then
        client.carryWeapons[item.weaponCategory] = existing
        return true
    end

    if (IsValid(existing) and existing.ixItem != item) then
        -- Never strip a weapon that belongs to another item instance: first
        -- resolve that item and serialize it, otherwise abort safely.
        local otherItem = existing.ixItem
        if (!otherItem or !I.UnequipItem(otherItem, client, false)) then
            client:Notify("Не удалось безопасно заменить экземпляр оружия.")
            return false
        end
    end

    -- SandSwep:Equip absorbs the owner's ordinary GMod reserve ammo into
    -- its private magazine pool. Temporarily isolate that shared ammo bucket
    -- so one calibre's IWP SWEP cannot consume another weapon's reserve.
    local definition = weapons.GetStored(item.class)
    local reserveBuckets = {}
    local function IsolateAmmo(ammoName)
        if (!isstring(ammoName) or ammoName == "none") then return end
        local ammoID = game.GetAmmoID(ammoName)
        if (ammoID == nil or ammoID < 0 or reserveBuckets[ammoID] != nil) then return end
        reserveBuckets[ammoID] = client:GetAmmoCount(ammoID)
        if (reserveBuckets[ammoID] > 0) then client:SetAmmo(0, ammoID) end
    end
    IsolateAmmo(definition and definition.Primary and definition.Primary.Ammo)
    IsolateAmmo(definition and definition.Secondary and definition.Secondary.Ammo)

    local weapon = client:Give(item.class, true)
    for ammoID, amount in pairs(reserveBuckets) do
        if (amount > 0) then client:SetAmmo(amount, ammoID) end
    end
    if (!IsValid(weapon)) then
        ErrorNoHalt("[SLP IWP] Give failed for " .. tostring(item.class) .. "\n")
        return false
    end

    weapon.ixItem = item
    local restored, reason = I.RestoreItemState(item, weapon)
    if (!restored) then
        weapon.ixItem = nil
        client:StripWeapon(item.class)
        ErrorNoHalt("[SLP IWP] State restore failed for " .. tostring(item.class) .. ": " .. tostring(reason) .. "\n")
        return false
    end

    item:SetData("equip", true)
    client.carryWeapons[item.weaponCategory] = weapon

    if (!noSelect) then
        client:SelectWeapon(item.class)

        -- Rarely the engine leaves the player on Helix hands immediately
        -- after giving the physical PDA. Retry only that failed hands switch;
        -- never override a deliberate switch to another weapon.
        if (item.class == "weapon_iwp_pda") then
            timer.Simple(0.05, function()
                if (!IsValid(client) or !IsValid(weapon) or weapon.ixItem != item) then return end
                local active = client:GetActiveWeapon()
                if (IsValid(active) and (active:GetClass() == "ix_hands" or active:GetClass() == "weapon_fists")) then
                    client:SelectWeapon(item.class)
                end
            end)
        end
    end
    if (!noSound) then client:EmitSound(item.useSound or "items/ammo_pickup.wav", 80) end
    return true
end

print("[SLP IWP] Helix equip lifecycle loaded.")


-- Helix's stock weapon death hook clears the equip flag for every item with
-- isWeapon=true. Save Sandstorm's full state before stripping our SWEPs so
-- the item remains recoverable in the character inventory after respawn.
hook.Add("PlayerDeath", "SLP_IWP_SaveAndStrip", function(client)
    if (!IsValid(client) or !client:GetCharacter()) then return end
    local inventory = client:GetCharacter():GetInventory()
    if (!inventory) then return end

    for item in inventory:Iter() do
        if (item.isIWP) then
            local weapon = client:GetWeapon(item.class)
            if (IsValid(weapon) and weapon.ixItem == item) then
                -- Death cancels active medical use and melee wind-up, but staged
                -- reload data is deliberately preserved by the state serializer.
                for _, setterName in ipairs({"SetUseEnd", "SetEffectAt", "SetSwingEnd", "SetStrikeAt"}) do
                    if (isfunction(weapon[setterName])) then
                        weapon[setterName](weapon, 0)
                    end
                end
                if (isfunction(weapon.SetHeavySwing)) then weapon:SetHeavySwing(false) end

                local ok, err = I.SaveItemState(item, weapon)
                if (!ok) then
                    ErrorNoHalt("[SLP IWP] Death save failed for " .. tostring(item.class) .. ": " .. tostring(err) .. "\n")
                end
                weapon.ixItem = nil
                client:StripWeapon(item.class)
            end
            item:SetData("equip", nil)
            if (client.carryWeapons) then client.carryWeapons[item.weaponCategory] = nil end
        end
    end
end)
