-- S.T.A.L.K.E.R. the Local Project
-- Server-side rank XP for direct NPC kills. All anti-farm checks are silent.

if (!SERVER) then return end

local R = SLP.Ranks
local M = SLP.Mutants
if (!R or !M) then return end

-- One award per victim entity, even if multiple death hooks fire.
local processedVictims = setmetatable({}, {__mode = "k"})
-- Quiet per-character/per-NPC-class cooldown to prevent repeated spawn farming.
local recentClassKills = {}
local CLASS_KILL_COOLDOWN = 10

local function GetAward(victim)
    local mutantClass = M.GetMutantClass(victim)
    local info = M.GetClassInfo(mutantClass)
    return info and info.xp or M.BaseNPCXP
end

local function OnNPCKilled(victim, attacker, inflictor)
    if (!IsValid(victim) or !victim:IsNPC()) then return end
    if (processedVictims[victim]) then return end
    processedVictims[victim] = true

    -- Only the actual player attacker is credited. No owner, inflictor,
    -- assist, damage-contribution or environmental attribution.
    if (!IsValid(attacker) or !attacker:IsPlayer()) then return end

    local character = attacker:GetCharacter()
    if (!character or !character.GetID) then return end

    local class = victim:GetClass()
    local key = tostring(character:GetID()) .. "|" .. class
    local now = CurTime()
    if (now < (recentClassKills[key] or 0)) then return end

    local award = GetAward(victim)
    if (award <= 0) then return end

    recentClassKills[key] = now + CLASS_KILL_COOLDOWN
    R.AddXP(attacker, award, "npc_kill:" .. class)
end

hook.Add("OnNPCKilled", "SLP_Ranks_DirectNPCKillXP", OnNPCKilled)

print("[SLP Ranks] Direct NPC kill XP loaded.")
