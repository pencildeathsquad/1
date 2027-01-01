-- Shared IWP ammo item actions. Server-side state changes live in sv_iwp_ammo.lua.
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
