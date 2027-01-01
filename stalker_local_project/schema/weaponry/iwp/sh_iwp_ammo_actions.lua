-- Shared IWP ammo item actions.
-- The Anomaly interaction layer provides a legacy GiveAmmo action; this file
-- replaces only its visible "Зарядить" entry when an IWP weapon is in hand.
if (!ix or !ix.item or !Schema or !Schema.IWP) then return end

local I = Schema.IWP

local function GetAmmoAttachment(weapon)
    if (!IsValid(weapon) or !isfunction(weapon.GetAttData)) then return nil end
    for token in string.gmatch(weapon:GetAttData() or "", "[^;]+") do
        local slot, id = string.match(token, "^([%w_]+)=([%w_]+)$")
        if (slot == "ammo") then return id end
    end
end

local function FindVariant(calibre, variant)
    if (!isstring(calibre) or !isstring(variant)) then return nil end
    for _, spec in pairs(I.AmmoVariants or {}) do
        if (spec.calibre == calibre and spec.variant == variant) then return spec end
    end
end

local function GetWeaponAmmoSpec(item, weapon, info)
    local attachmentID = GetAmmoAttachment(weapon)
    if (attachmentID) then
        local attachedSpec = I.AmmoVariants[attachmentID]
        if (attachedSpec and (attachedSpec.noAttachment or (attachedSpec.beltOnly and !info.beltFed))) then return nil end
        return attachedSpec
    end

    local savedVariant = item:GetData("iwpAmmoVariant")
    if (isstring(savedVariant) and savedVariant != "") then
        local savedSpec = FindVariant(info.calibre, savedVariant)
        if (savedSpec and (!savedSpec.beltOnly or info.beltFed)
        and (!savedSpec.noAttachment or info.feed == "single_launcher")) then return savedSpec end
    end

    local defaultVariant = I.DefaultAmmoVariantByCalibre and I.DefaultAmmoVariantByCalibre[info.calibre]
    local defaultSpec = defaultVariant and FindVariant(info.calibre, defaultVariant)
    if (defaultSpec and defaultSpec.noAttachment and info.feed != "single_launcher") then return nil end
    return defaultSpec
end

local function IsBusy(weapon)
    if (!IsValid(weapon)) then return true end
    if (weapon.SLPAmmoUnloadPending) then return true end
    if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return true end
    if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return true end
    if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return true end
    if (isfunction(weapon.IsUsing) and weapon:IsUsing()) then return true end
    return false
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

local function IsIWPWeapon(weapon)
    return IsValid(weapon) and string.StartWith(weapon:GetClass(), "weapon_iwp_")
end

local function ResolveEquippedItem(client, weapon)
    if (!IsValid(client) or !IsValid(weapon) or !IsIWPWeapon(weapon)) then return nil end
    local item = weapon.ixItem
    if (item and item.isIWP and item:GetData("equip", false) == true) then return item end

    -- Recover the exact equipped Helix item when a Sandstorm weapon switch
    -- drops the ixItem reference from the live SWEP.
    local character = client:GetCharacter()
    local inventory = character and character:GetInventory()
    if (!inventory) then return nil end
    for _, entry in pairs(inventory:GetItems() or {}) do
        local candidate = istable(entry) and entry or ix.item.instances[tonumber(entry)]
        if (candidate and candidate.isIWP and candidate.class == weapon:GetClass()
            and candidate:GetData("equip", false) == true) then
            weapon.ixItem = candidate
            return candidate
        end
    end
end

local function GetLoadWeapon(client, spec)
    if (!IsValid(client) or !spec) then return nil end
    local candidates, seen = {}, {}
    local function consider(weapon)
        if (!IsValid(weapon) or seen[weapon] or !IsIWPWeapon(weapon)) then return end
        seen[weapon] = true
        local item = ResolveEquippedItem(client, weapon)
        local info = I.WeaponInfo[weapon:GetClass()]
        if (!item or !info or info.kind != "firearm" or IsBusy(weapon)) then return end
        local feed = isfunction(I.GetUnderbarrelFeed) and I.GetUnderbarrelFeed(weapon) or nil
        local compatible = false
        if (feed and (spec.feed == "underbarrel_m433" or (istable(spec.feeds) and spec.feeds.underbarrel_vog25))) then
            compatible = I.SupportsAmmoFeed(spec, feed) and !(isfunction(weapon.GetGLMode) and weapon:GetGLMode())
        elseif (spec.feed != nil) then
            compatible = info.calibre == spec.calibre and info.feed == spec.feed and spec.noAttachment == true
        else
            compatible = info.calibre == spec.calibre and !info.launcher and spec.feed == nil
                and spec.noAttachment != true and (!spec.beltOnly or info.beltFed)
        end
        if (compatible) then candidates[#candidates + 1] = weapon end
    end
    consider(client:GetActiveWeapon())
    if (#candidates > 0) then return candidates[1] end
    for _, weapon in pairs(client.carryWeapons or {}) do consider(weapon) end
    if (#candidates == 1) then return candidates[1] end
    return nil
end

I.GetLoadWeaponForAmmo = GetLoadWeapon

local function CanLoadIWP(boxItem, client, spec)
    if (!IsValid(client) or !client:GetCharacter() or !spec) then return false end

    local weapon = GetLoadWeapon(client, spec)
    if (!IsValid(weapon)) then return false end

    local info = I.WeaponInfo[weapon:GetClass()]
    local item = ResolveEquippedItem(client, weapon)
    if (!info or info.kind != "firearm" or !item
        or item:GetData("equip", false) != true or IsBusy(weapon)) then return false end

    local rounds = math.max(0, math.floor(tonumber(boxItem:GetData("rounds", boxItem.ammoAmount)) or 0))
    if (rounds <= 0) then return false end

    -- Underbarrel feeds are distinct from the host rifle's primary calibre.
    local underbarrelFeed = isfunction(I.GetUnderbarrelFeed) and I.GetUnderbarrelFeed(weapon) or nil
    if (underbarrelFeed and (spec.feed == "underbarrel_m433" or (istable(spec.feeds) and spec.feeds.underbarrel_vog25))) then
        return underbarrelFeed != nil and isfunction(I.SupportsAmmoFeed)
            and I.SupportsAmmoFeed(spec, underbarrelFeed)
            and !(isfunction(weapon.GetGLMode) and weapon:GetGLMode())
    end

    -- Standalone launchers (M320, RG-6/RGM-40, RPG-7) have explicit feeds.
    if (spec.feed != nil) then
        return info.calibre == spec.calibre and info.feed == spec.feed
            and spec.noAttachment == true
    end

    return info.kind == "firearm" and !info.launcher and info.calibre == spec.calibre
        and spec.feed == nil and spec.noAttachment != true
        and (!spec.beltOnly or info.beltFed)
end

-- Preserve the original Anomaly reserve-ammo action for non-IWP weapons.
for uniqueID, spec in pairs(I.AmmoBoxByItem or {}) do
    local item = ix.item.list[uniqueID]
    if (item) then
        item.functions = item.functions or {}
        local legacyAction = item.functions.SLP_2_Load

        item.functions.SLP_2_Load = {
            name = "Зарядить",
            tip = "Загрузить коробку в совместимое оружие",
            icon = "icon16/add.png",
            OnRun = function(self)
                local client = self.player
                if (!IsValid(client) or !client:GetCharacter()) then return false end

                local weapon = GetLoadWeapon(client, spec)
                if (!IsValid(weapon)) then
                    if (legacyAction and isfunction(legacyAction.OnRun)) then
                        return legacyAction.OnRun(self)
                    end
                    client:Notify("Нет совместимого оружия для этой коробки.")
                    return false
                end

                if (IsValid(self.entity)) then
                    local inventory = client:GetCharacter():GetInventory()
                    local itemID = self.id
                    local success, err = self:Transfer(inventory:GetID(), nil, nil, client)
                    if (!success) then
                        client:NotifyLocalized(err or "unknownError")
                        return false
                    end

                    -- Transfer is synchronous in stock Helix, but several forks
                    -- finish world-entity teardown / inventory registration on the
                    -- next tick. Retry briefly instead of silently losing the load.
                    local attempts = 0
                    local function FinishGroundLoad()
                        if (!IsValid(client) or !client:GetCharacter()) then return end
                        attempts = attempts + 1

                        local box = ix.item.instances[itemID]
                        if (!box) then
                            if (attempts < 10) then timer.Simple(0.05, FinishGroundLoad) end
                            return
                        end

                        box.entity = nil
                        box.player = client

                        local inventory = ix.item.inventories[box.invID]
                        if (!inventory or tonumber(box.invID) != tonumber(inventory:GetID())) then
                            if (attempts < 10) then
                                timer.Simple(0.05, FinishGroundLoad)
                            else
                                box.player = nil
                                client:Notify("Коробка перемещена, но Helix не подтвердил её в инвентаре. Зарядка отменена.")
                            end
                            return
                        end

                        local consumed = I.LoadAmmoBox(box, client)
                        if (consumed == true) then
                            inventory:Remove(itemID)
                        end
                        box.player = nil
                    end
                    timer.Simple(0.05, FinishGroundLoad)
                    return true
                end

                if (!CanLoadIWP(self, client, spec)) then
                    client:Notify("Эта коробка не подходит к оружию в руках.")
                    return false
                end

                return I.LoadAmmoBox(self, client)
            end,
            OnCanRun = function(self)
                local client = self.player
                if (!IsValid(client) or !client:GetCharacter()) then return false end

                local weapon = GetLoadWeapon(client, spec)
                if (IsValid(weapon)) then
                    return CanLoadIWP(self, client, spec)
                end

                -- Do not fall through to Anomaly's generic GiveAmmo action
                -- while any IWP firearm is equipped in a carried weapon slot.
                local hasEquippedIWP = IsIWPWeapon(client:GetActiveWeapon())
                if (!hasEquippedIWP) then
                    for _, carried in pairs(client.carryWeapons or {}) do
                        if (IsIWPWeapon(carried)) then hasEquippedIWP = true break end
                    end
                end
                if (hasEquippedIWP) then return false end

                if (legacyAction and isfunction(legacyAction.OnCanRun)) then
                    return legacyAction.OnCanRun(self)
                end

                return false
            end
        }
    end
end

for className, uniqueID in pairs(I.Weapons or {}) do
    local weaponClass = className
    local info = I.WeaponInfo[weaponClass]
    local weaponInfo = info
    local item = ix.item.list[uniqueID]

    if (item and info and info.kind == "firearm"
        and (!info.launcher or info.feed == "single_launcher")
        and isstring(info.calibre) and I.CalibreVariants[info.calibre]) then
        item.functions = item.functions or {}
        item.functions.UnloadIWP = {
            name = "Разрядить",
            tip = "Извлечь все патроны из оружия в коробки инвентаря",
            icon = "icon16/arrow_down.png",
            OnRun = function(self)
                if (Schema.IWP and isfunction(Schema.IWP.UnloadWeaponAmmo)) then
                    return Schema.IWP.UnloadWeaponAmmo(self)
                end
                if (IsValid(self.player)) then
                    self.player:Notify("Система разрядки IWP пока недоступна.")
                end
                return false
            end,
            OnCanRun = function(self)
                local client = self.player
                if (!IsValid(client) or !client:GetCharacter() or IsValid(self.entity)
                    or self:GetData("equip", false) != true) then return false end

                local weapon = client:GetWeapon(self.class)
                if (!IsValid(weapon) or weapon:GetClass() != weaponClass or IsBusy(weapon)
                    or HasSecondaryAmmo(weapon)) then return false end

                if (GetWeaponAmmoSpec(self, weapon, weaponInfo) == nil) then return false end

                local clip = math.max(0, math.floor(tonumber(weapon:Clip1()) or 0))
                local spare = isfunction(weapon.GetSpareRounds)
                    and math.max(0, math.floor(tonumber(weapon:GetSpareRounds()) or 0)) or 0

                return clip + spare > 0
            end
        }
    end
end

print("[SLP IWP Ammo] Shared IWP ammunition actions loaded.")
