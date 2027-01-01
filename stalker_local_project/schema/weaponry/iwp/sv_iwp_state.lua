-- SLP IWP Framework — per-instance Sandstorm state persistence.
-- Server-authoritative. Does not use GMod reserve ammo as a second source of truth.
if (!SERVER) then return end

Schema = Schema or {}
Schema.IWP = Schema.IWP or {}
local I = Schema.IWP

I.STATE_VERSION = 1

local EXTRA_VARS = {
    "Durability", "Malfunction", "HeatMilli", "OtherTube", "FedShots",
    "GLMode", "GLGiven", "LaserOn", "LightOn", "FireModeIndex",
    "LastFireModeIndex", "SightIndex", "BipodDeployed", "BipodCrouched",
    "NeedsCycle", "TubeSwapped", "InsertStop", "EjectLive",
    "HeatTick", "MalfKnown", "RechamberQueued", "ReloadFrom", "PullShots",
    "StabPhase", "ScreenFolded", "UseEnd", "EffectAt", "ExoArm",
    "SwingEnd", "StrikeAt", "HeavySwing"
}

local function SafeCall(entity, method)
    if (!IsValid(entity) or !isfunction(entity[method])) then return nil end
    local ok, value = pcall(entity[method], entity)
    if (ok and (isnumber(value) or isstring(value) or isbool(value))) then
        return value
    end
end

function I.CaptureWeapon(weapon)
    if (!IsValid(weapon) or !isfunction(weapon.GetMags) or !isfunction(weapon.SetMags)
        or !isfunction(weapon.GetAttData)) then return nil, "not_sandswep" end

    local state = {
        version = I.STATE_VERSION,
        class = weapon:GetClass(),
        clip1 = weapon:Clip1(),
        clip2 = weapon:Clip2(),
        capturedAt = os.time()
    }

    if (isfunction(weapon.GetMags)) then
        local ok, mags = pcall(weapon.GetMags, weapon)
        if (ok and istable(mags)) then
            state.mags = table.Copy(mags)
            state.pooled = isfunction(weapon.PoolsAmmo) and weapon:PoolsAmmo() or false
        if (isfunction(weapon.GetMagData)) then
            local okData, rawData = pcall(weapon.GetMagData, weapon)
            if (okData and isstring(rawData)) then state.magData = rawData end
        end
        end
    end

    if (isfunction(weapon.GetAttData)) then
        local ok, value = pcall(weapon.GetAttData, weapon)
        if (ok and isstring(value)) then state.attachments = value end
    end

    state.attachmentSkins = SafeCall(weapon, "GetAttSkins")

    state.extra = {}
    for _, name in ipairs(EXTRA_VARS) do
        local value = SafeCall(weapon, "Get" .. name)
        if (value != nil) then state.extra[name] = value end
    end

    return state
end

function I.RestoreWeapon(weapon, state)
    if (!IsValid(weapon) or !isfunction(weapon.SetMags) or !isfunction(weapon.SetAttData) or !istable(state)) then
        return false, "invalid_weapon_or_state"
    end

    if (state.version != I.STATE_VERSION or state.class != weapon:GetClass()) then
        return false, "state_version_or_class_mismatch"
    end

    -- Attachments must be restored before magazine data because they can
    -- change the effective magazine capacity and ammo variant.
    if (isstring(state.attachments) and isfunction(weapon.SetAttData)) then
        weapon:SetAttData(state.attachments)
    end

    if (isstring(state.attachmentSkins) and isfunction(weapon.SetAttSkins)) then
        weapon:SetAttSkins(state.attachmentSkins)
    end

    local pooledNow = isfunction(weapon.PoolsAmmo) and weapon:PoolsAmmo() or false
    if (isstring(state.magData) and state.pooled == pooledNow and isfunction(weapon.SetMagData)) then
        weapon:SetMagData(state.magData)
    elseif (istable(state.mags) and isfunction(weapon.SetMags)) then
        weapon:SetMags(table.Copy(state.mags))
    end

    if (isnumber(state.clip1)) then weapon:SetClip1(state.clip1) end
    if (isnumber(state.clip2)) then weapon:SetClip2(state.clip2) end

    if (istable(state.extra)) then
        for _, name in ipairs(EXTRA_VARS) do
            local value = state.extra[name]
            local setter = "Set" .. name
            if (value != nil and isfunction(weapon[setter])) then
                pcall(weapon[setter], weapon, value)
            end
        end
    end

    return true
end

function I.SaveItemState(item, weapon)
    if (!item or !IsValid(weapon) or weapon.ixItem != item) then
        return false, "weapon_item_link_mismatch"
    end

    local state, err = I.CaptureWeapon(weapon)
    if (!state) then return false, err end

    item:SetData("iwpState", state)
    return true
end

function I.RestoreItemState(item, weapon)
    local state = item:GetData("iwpState")
    if (!istable(state)) then
        -- SLP policy: a newly acquired firearm is empty. Sandstorm StartingMags
        -- and DefaultClip are initialization defaults, not free player ammo.
        -- Medical SWEPs keep their own use-count semantics.
        if (item.iwpKind == "firearm") then
            if (isfunction(weapon.SetMags)) then weapon:SetMags({}) end
            if (weapon:GetMaxClip1() >= 0) then weapon:SetClip1(0) end
            if (weapon:GetMaxClip2() >= 0) then weapon:SetClip2(0) end
        end

        local fresh, err = I.CaptureWeapon(weapon)
        if (!fresh) then return false, err end
        item:SetData("iwpState", fresh)
        return true, "initialized"
    end

    return I.RestoreWeapon(weapon, state)
end

print("[SLP IWP] Server-side Sandstorm item-state adapter loaded.")
