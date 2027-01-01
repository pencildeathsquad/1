AddCSLuaFile()

IWPKnives = IWPKnives or {}
IWPKnives.Default = "weapon_iwp_knife"
IWPKnives.Order = { "weapon_iwp_knife_km2000", "weapon_iwp_knife_extreme", "weapon_iwp_knife_ots04", "weapon_iwp_knife_m9", "weapon_iwp_knife" }

local HULL = Vector(6, 6, 6)
local FORCE = 9000
local FOLDER = "iwp/knife/"
local HIT_FOLDER = "iwp/material/knife/improwed_se/blunt_metal_weapon_"

local SURFACES = {
    [MAT_FLESH] = "flesh", [MAT_BLOODYFLESH] = "flesh", [MAT_ALIENFLESH] = "flesh", [MAT_ANTLION] = "flesh",
    [MAT_METAL] = "metal", [MAT_GRATE] = "metal", [MAT_VENT] = "metal", [MAT_COMPUTER] = "metal",
    [MAT_DIRT] = "dirt", [MAT_GRASS] = "dirt", [MAT_SAND] = "dirt", [MAT_SNOW] = "dirt",
    [MAT_WOOD] = "wood", [MAT_GLASS] = "glass", [MAT_PLASTIC] = "rubber", [MAT_FOLIAGE] = "leaves", [MAT_SLOSH] = "water",
}
local HIT_COUNTS = { concrete = 8, dirt = 8, flesh = 8, metal = 8, wood = 8, glass = 6, leaves = 4, rubber = 4, water = 3 }

local function AddSound(name, files, channel, level)
    sound.Add({ name = "IWP.knife." .. name, channel = channel, volume = 1, level = level, sound = files })
end

AddSound("draw", FOLDER .. "knife_draw.ogg", CHAN_ITEM, 65)
AddSound("holster", FOLDER .. "knife_holster.ogg", CHAN_ITEM, 65)
AddSound("light", FOLDER .. "knife_kick_1.ogg", CHAN_WEAPON, 70)
AddSound("heavy", FOLDER .. "knife_kick_2.ogg", CHAN_WEAPON, 70)

for name, count in pairs(HIT_COUNTS) do
    local files = {}
    for i = 1, count do files[i] = string.format("%s%s_hit_%02d.ogg", HIT_FOLDER, name, i) end
    AddSound("hit_" .. name, files, CHAN_BODY, 75)
end

function IWPKnives.Carried(ply)
    for _, class in ipairs(IWPKnives.Order) do
        if IsValid(ply:GetWeapon(class)) then return weapons.GetStored(class) end
    end

    return weapons.GetStored(IWPKnives.Default)
end

local function Trace(owner, reach)
    local start = owner:GetShootPos()
    local trace = { start = start, endpos = start + owner:GetAimVector() * reach, filter = owner, mask = MASK_SHOT_HULL }
    local tr = util.TraceLine(trace)
    if tr.Hit then return tr end

    trace.mins, trace.maxs = -HULL, HULL
    return util.TraceHull(trace)
end

function IWPKnives.Strike(wep, damage, reach)
    local owner = wep:GetOwner()
    if not IsValid(owner) or not owner:IsPlayer() then return end

    owner:LagCompensation(true)
    local tr = Trace(owner, reach)
    owner:LagCompensation(false)
    if not tr.Hit or tr.HitSky then return end

    local surface = SURFACES[tr.MatType] or "concrete"
    wep:EmitSound("IWP.knife.hit_" .. surface)
    if surface ~= "flesh" and IsFirstTimePredicted() then util.Decal("ManhackCut", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal, owner) end

    local ent = tr.Entity
    if CLIENT or not IsValid(ent) then return end

    local dir = owner:GetAimVector()
    local dmg = DamageInfo()
    dmg:SetDamage(damage)
    dmg:SetDamageType(DMG_SLASH)
    dmg:SetAttacker(owner)
    dmg:SetInflictor(wep)
    dmg:SetDamagePosition(tr.HitPos)
    dmg:SetDamageForce(dir * FORCE)
    ent:DispatchTraceAttack(dmg, tr, dir)
end
