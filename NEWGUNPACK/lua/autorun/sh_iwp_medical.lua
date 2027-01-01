AddCSLuaFile()

IWPMedical = IWPMedical or {}

local TICK = 0.25
local MELEE = bit.bor(DMG_CLUB, DMG_SLASH)

hook.Add("SetupMove", "IWP_Medical", function(ply, mv)
    if ply:GetNW2Float("IWPSpeedEnd") <= CurTime() then return end

    local scale = ply:GetNW2Float("IWPSpeed", 1)
    mv:SetMaxClientSpeed(mv:GetMaxClientSpeed() * scale)
    mv:SetMaxSpeed(mv:GetMaxSpeed() * scale)
end)

if CLIENT then return end

local function HealName(ply, class)
    return "IWPHeal_" .. ply:EntIndex() .. "_" .. class
end

local function Clear(ply)
    for class in pairs(ply.IWPHeals or {}) do
        timer.Remove(HealName(ply, class))
    end

    ply.IWPHeals, ply.IWPProtect = nil, nil
    ply.IWPMeleeEnd = 0
    ply:SetNW2Float("IWPSpeedEnd", 0)
end

local function Heal(ply, class, amount, length)
    local steps = math.max(math.floor(length / TICK), 1)
    local name, saved = HealName(ply, class), 0
    ply.IWPHeals = ply.IWPHeals or {}
    ply.IWPHeals[class] = true

    timer.Create(name, TICK, steps, function()
        if not IsValid(ply) or not ply:Alive() then
            timer.Remove(name)
            return
        end

        saved = saved + amount / steps
        local whole = math.floor(saved + 0.001)
        saved = saved - whole
        if whole > 0 and ply:Health() < ply:GetMaxHealth() then
            ply:SetHealth(math.min(ply:Health() + whole, ply:GetMaxHealth()))
        end
    end)
end

function IWPMedical.Apply(ply, class, effect)
    local now = CurTime()
    if effect.Heal then Heal(ply, class, effect.Heal, effect.HealTime) end

    if effect.Protect then
        ply.IWPProtect = ply.IWPProtect or {}
        ply.IWPProtect[class] = { Types = effect.Protect, Scale = effect.ProtectScale, Until = now + effect.ProtectTime }
    end

    if effect.Speed then
        ply:SetNW2Float("IWPSpeed", effect.Speed)
        ply:SetNW2Float("IWPSpeedEnd", now + effect.SpeedTime)
    end

    if effect.Melee then
        ply.IWPMelee, ply.IWPMeleeEnd = effect.Melee, now + effect.MeleeTime
    end

    if effect.Blackout then ply:ScreenFade(SCREENFADE.IN, color_black, effect.Blackout, 1) end
end

hook.Add("EntityTakeDamage", "IWP_Medical", function(ent, dmg)
    local attacker = dmg:GetAttacker()
    if IsValid(attacker) and (attacker.IWPMeleeEnd or 0) > CurTime() and dmg:IsDamageType(MELEE) then
        dmg:ScaleDamage(attacker.IWPMelee)
    end

    if not ent:IsPlayer() or not ent.IWPProtect then return end

    local scale = 1
    for _, shield in pairs(ent.IWPProtect) do
        local covered = shield.Types == -1 or bit.band(dmg:GetDamageType(), shield.Types) ~= 0
        if covered and shield.Until > CurTime() then scale = math.min(scale, shield.Scale) end
    end

    if scale <= 0 then return true end
    if scale < 1 then dmg:ScaleDamage(scale) end
end)

hook.Add("PlayerCanPickupWeapon", "IWP_Medical", function(ply, wep)
    if not wep.IsIWPMedical then return end

    local mine = ply:GetWeapon(wep:GetClass())
    if not IsValid(mine) or mine == wep then return end

    local room = mine.Primary.ClipSize - mine:Clip1()
    if room > 0 and wep:Clip1() > 0 and not wep.IWPTaken then
        local taken = math.min(room, wep:Clip1())
        mine:SetClip1(mine:Clip1() + taken)
        wep:SetClip1(wep:Clip1() - taken)
        ply:EmitSound(wep.PickupSound)
        if wep:Clip1() <= 0 then
            wep.IWPTaken = true
            wep:Remove()
        end
    end

    return false
end)

hook.Add("PlayerSpawn", "IWP_Medical", Clear)
hook.Add("PostPlayerDeath", "IWP_Medical", Clear)
hook.Add("PlayerDisconnected", "IWP_Medical", Clear)
