AddCSLuaFile()

IWPExo = IWPExo or {}

local HANDS = "models/arty/stalker/gunslinger mod/hands/hand_exo.mdl"
local ARM_COMPUTER = "gunslinger mod/hands/hand_exo"
local CLASS = "ent_iwp_exoskeleton"

function IWPExo.HasArmComputer(ply)
    local hands = IsValid(ply) and ply:IsPlayer() and ply:GetHands()
    if not IsValid(hands) then return false end

    return string.find(string.lower(hands:GetModel() or ""), ARM_COMPUTER, 1, true) ~= nil
end

if CLIENT then return end

local HANDS_INTERVAL = 0.25
local DROP_DISTANCE = 60
local PROTECTION = {
    { Types = bit.bor(DMG_BULLET, DMG_BUCKSHOT, DMG_SNIPER, DMG_AIRBOAT), Scale = 0.3, Wear = 0.03 },
    { Types = DMG_BLAST, Scale = 0.38, Wear = 0.04 },
    { Types = DMG_SLASH, Scale = 0.38, Wear = 0.025 },
    { Types = bit.bor(DMG_CLUB, DMG_CRUSH, DMG_FALL), Scale = 0.38, Wear = 0.02 },
    { Types = bit.bor(DMG_SONIC, DMG_ENERGYBEAM, DMG_DISSOLVE), Scale = 0.5, Wear = 0 },
    { Types = DMG_SHOCK, Scale = 0.73, Wear = 0.07 },
    { Types = bit.bor(DMG_ACID, DMG_POISON, DMG_NERVEGAS), Scale = 0.73, Wear = 0.05 },
    { Types = bit.bor(DMG_BURN, DMG_SLOWBURN), Scale = 0.73, Wear = 0.04 },
    { Types = DMG_RADIATION, Scale = 0.73, Wear = 0 },
}

local function SetWear(ply, wear)
    ply.IWPExoWear = math.Clamp(wear, 0, 1)
    ply:SetNWInt("IWPExoStage", math.Clamp(math.ceil(ply.IWPExoWear * 10), 1, 10))
end

local function Clear(ply)
    ply.IWPExoWorn = nil
    ply:SetNWInt("IWPExoStage", 0)
end

function IWPExo.PutOn(ply, wear)
    ply.IWPExoWorn = true
    SetWear(ply, wear or 0)
end

function IWPExo.TakeOff(ply)
    if not ply.IWPExoWorn then return end

    Clear(ply)
    ply:SetupHands()
end

function IWPExo.Drop(ply)
    if not ply.IWPExoWorn then return end

    local start = ply:EyePos()
    local tr = util.TraceLine({ start = start, endpos = start + ply:GetAimVector() * DROP_DISTANCE, filter = ply })
    local suit = ents.Create(CLASS)
    if not IsValid(suit) then return end

    suit:SetPos(tr.HitPos - vector_up * 20)
    suit:SetAngles(Angle(0, ply:EyeAngles().y, 0))
    suit:Spawn()
    suit.Wear = ply.IWPExoWear
    IWPExo.TakeOff(ply)
end

timer.Create("IWP_ExoHands", HANDS_INTERVAL, 0, function()
    if not util.IsValidModel(HANDS) then return end

    for _, ply in player.Iterator() do
        local hands = ply.IWPExoWorn and ply:GetHands()
        if IsValid(hands) and not IWPExo.HasArmComputer(ply) then
            hands:SetModel(HANDS)
            hands:SetSkin(0)
        end
    end
end)

hook.Add("EntityTakeDamage", "IWP_Exo", function(ent, dmg)
    if not ent:IsPlayer() or not ent.IWPExoWorn then return end

    for _, shield in ipairs(PROTECTION) do
        if dmg:IsDamageType(shield.Types) then
            SetWear(ent, ent.IWPExoWear + dmg:GetDamage() / 100 * shield.Wear)
            dmg:ScaleDamage(shield.Scale)
            return
        end
    end
end)

hook.Add("PostPlayerDeath", "IWP_Exo", Clear)

concommand.Add("iwp_exoskeleton_drop", function(ply)
    if IsValid(ply) and ply:Alive() then IWPExo.Drop(ply) end
end)
