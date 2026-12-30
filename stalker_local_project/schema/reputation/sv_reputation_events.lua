-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.4: server-authoritative reputation events.

if (!SERVER) then return end

local REP = SLP.Reputation
local NF = SLP.NPCFactions

REP.KILL_PENALTY = REP.KILL_PENALTY or 25
REP.KILL_CLASS_COOLDOWN = REP.KILL_CLASS_COOLDOWN or 10
REP.QUEST_DATA_KEY = "slpCompletedReputationQuests"

-- Weak keys ensure removed entities do not remain in the death ledger.
local processedVictims = setmetatable({}, {__mode = "k"})
local recentClassKills = {}

local function IsCharacter(character)
    return istable(character) and isfunction(character.GetData)
        and isfunction(character.SetData) and isfunction(character.GetFaction)
end

local function ResolvePlayerAttacker(attacker, inflictor)
    if (IsValid(attacker) and attacker:IsPlayer()) then
        return attacker
    end

    -- Credit player-owned projectiles and vehicles, but never NPC/world damage.
    if (IsValid(inflictor)) then
        if (isfunction(inflictor.GetDriver)) then
            local driver = inflictor:GetDriver()
            if (IsValid(driver) and driver:IsPlayer()) then return driver end
        end

        if (isfunction(inflictor.GetOwner)) then
            local owner = inflictor:GetOwner()
            if (IsValid(owner) and owner:IsPlayer()) then return owner end
        end
    end

    if (IsValid(attacker) and isfunction(attacker.GetDriver)) then
        local driver = attacker:GetDriver()
        if (IsValid(driver) and driver:IsPlayer()) then return driver end
    end

    return nil
end

local function GetCharacterFactionID(character)
    local factionIndex = character:GetFaction()
    local faction = ix.faction.indices[factionIndex]
    return faction and REP.NormalizeFactionID(faction.uniqueID) or nil
end

local function CanApplyKillPenalty(character, victimFactionID)
    local playerFactionID = GetCharacterFactionID(character)
    if (!playerFactionID) then return false, "invalid_player_faction" end

    -- Never penalize the character's current faction.
    if (playerFactionID == victimFactionID) then return false, "own_faction" end

    local relation = REP.GetFactionRelation(playerFactionID, victimFactionID)
    if (relation == REP.RELATION.HOSTILE or relation == REP.RELATION.ENEMY) then
        return false, "canonical_enemy"
    end

    return true, relation
end

local function GetClassKillKey(character, victimFactionID, class)
    return tostring(character:GetID()) .. "|" .. victimFactionID .. "|" .. class
end

-- Public server API for NPC/NextBot death adapters.
-- Call this once from a custom NextBot's confirmed death callback.
function REP.ProcessFactionKill(victim, attacker, inflictor)
    if (!IsValid(victim) or (!victim:IsNPC() and !victim:IsNextBot())) then
        return false, "invalid_victim"
    end

    if (processedVictims[victim]) then return false, "already_processed" end
    processedVictims[victim] = true

    local victimFactionID = NF.GetEffectiveFaction(victim)
    if (!victimFactionID) then return false, "no_faction" end

    local client = ResolvePlayerAttacker(attacker, inflictor)
    if (!IsValid(client)) then return false, "no_player_killer" end

    local character = client:GetCharacter()
    if (!IsCharacter(character)) then return false, "no_character" end

    local canPenalize, relationOrReason = CanApplyKillPenalty(character, victimFactionID)
    if (!canPenalize) then return false, relationOrReason end

    local class = victim:GetClass()
    local cooldown = math.max(0, tonumber(REP.KILL_CLASS_COOLDOWN) or 10)
    local key = GetClassKillKey(character, victimFactionID, class)
    local now = CurTime()
    local nextAllowed = recentClassKills[key] or 0

    -- Recreating/spawning the same class repeatedly cannot generate an
    -- unlimited stream of reputation events for the same character/faction.
    if (now < nextAllowed) then return false, "class_kill_cooldown" end

    recentClassKills[key] = now + cooldown
    local penalty = math.abs(math.floor(tonumber(REP.KILL_PENALTY) or 25))
    if (penalty <= 0) then return false, "invalid_penalty" end

    local ok = REP.AddReputation(character, victimFactionID, -penalty,
        "npc_kill:" .. class)

    if (!ok) then return false, "reputation_update_failed" end

    hook.Run("SLP_ReputationKillProcessed", client, character, victim,
        victimFactionID, -penalty, relationOrReason)

    return true, -penalty
end

-- Standard GMod NPC death event. NextBots must call REP.ProcessFactionKill
-- from their own confirmed death callback; there is no universal NextBot
-- death hook shared by all scripted AI bases.
hook.Add("OnNPCKilled", "SLP_ReputationEvents_NPCKilled", function(victim, attacker, inflictor)
    REP.ProcessFactionKill(victim, attacker, inflictor)
end)

-- Quest systems call this only after the server has confirmed completion.
-- questID is an idempotency key; the same quest reward cannot be claimed twice
-- for one character. Repeatable quests should use a unique completion ID.
function REP.CompleteQuest(character, factionID, amount, questID, reason)
    factionID = REP.NormalizeFactionID(factionID)

    if (!IsCharacter(character) or !factionID) then return false, "invalid_arguments" end
    if (!isnumber(amount) or amount != math.floor(amount) or amount <= 0) then
        return false, "invalid_reward"
    end
    if (!isstring(questID) or questID == "" or #questID > 128) then
        return false, "invalid_quest_id"
    end

    local completed = character:GetData(REP.QUEST_DATA_KEY, {})
    if (!istable(completed)) then completed = {} end

    local completionKey = factionID .. ":" .. questID
    if (completed[completionKey]) then return false, "already_claimed" end

    -- Mark only after a successful reputation update.
    local ok = REP.AddReputation(character, factionID, amount,
        reason or ("quest:" .. questID))
    if (!ok) then return false, "reputation_update_failed" end

    completed[completionKey] = os.time()
    character:SetData(REP.QUEST_DATA_KEY, completed)

    hook.Run("SLP_ReputationQuestRewarded", character, factionID, amount, questID)
    return true, REP.GetReputation(character, factionID)
end

print("[SLP Reputation] Stage 09.4 reputation events loaded.")
