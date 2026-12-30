-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.4: server-authoritative reputation events and diagnostics.

if (!SERVER) then return end

local REP = SLP.Reputation
local NF = SLP.NPCFactions

REP.KILL_PENALTY = REP.KILL_PENALTY or 25
REP.KILL_CLASS_COOLDOWN = REP.KILL_CLASS_COOLDOWN or 10
REP.QUEST_DATA_KEY = "slpCompletedReputationQuests"

util.AddNetworkString("SLP_Reputation_EventNotice")

local processedVictims = setmetatable({}, {__mode = "k"})
local recentClassKills = {}

local function IsCharacter(character)
    return istable(character) and isfunction(character.GetData)
        and isfunction(character.SetData) and isfunction(character.GetFaction)
end

local function Notify(client, message, success, factionID)
    if (!IsValid(client) or !client:IsPlayer()) then return end
    net.Start("SLP_Reputation_EventNotice")
        net.WriteString(message)
        net.WriteBool(success == true)
        net.WriteString(factionID or "")
    net.Send(client)
end

local function ResolvePlayerAttacker(attacker, inflictor)
    if (IsValid(attacker) and attacker:IsPlayer()) then return attacker end
    local function ResolveOwnedPlayer(ent)
        if (!IsValid(ent)) then return nil end
        if (isfunction(ent.GetDriver)) then
            local driver = ent:GetDriver()
            if (IsValid(driver) and driver:IsPlayer()) then return driver end
        end
        if (isfunction(ent.GetOwner)) then
            local owner = ent:GetOwner()
            if (IsValid(owner) and owner:IsPlayer()) then return owner end
        end
        return nil
    end
    return ResolveOwnedPlayer(attacker) or ResolveOwnedPlayer(inflictor)
end

local function GetCharacterFactionID(character)
    local factionIndex = character:GetFaction()
    local faction = ix.faction.indices[factionIndex]
    return faction and REP.NormalizeFactionID(faction.uniqueID) or nil
end

local function CanApplyKillPenalty(character, victimFactionID)
    local playerFactionID = GetCharacterFactionID(character)
    if (!playerFactionID) then return false, "Не удалось определить группировку персонажа." end
    if (playerFactionID == victimFactionID) then return false, "Это NPC твоей группировки: штрафа нет." end

    local relation = REP.GetFactionRelation(playerFactionID, victimFactionID)
    if (relation == REP.RELATION.HOSTILE or relation == REP.RELATION.ENEMY) then
        return false, "Канонический враг: штраф за убийство не применяется."
    end
    return true, relation
end

local function GetClassKillKey(character, victimFactionID, class)
    return tostring(character:GetID()) .. "|" .. victimFactionID .. "|" .. class
end

function REP.ProcessFactionKill(victim, attacker, inflictor)
    if (!IsValid(victim) or (!victim:IsNPC() and !victim:IsNextBot())) then
        return false, "invalid_victim"
    end
    if (processedVictims[victim]) then return false, "already_processed" end
    processedVictims[victim] = true

    local client = ResolvePlayerAttacker(attacker, inflictor)
    if (!IsValid(client)) then return false, "no_player_killer" end
    local character = client:GetCharacter()
    if (!IsCharacter(character)) then
        Notify(client, "Убийство не учтено: нет активного персонажа.", false)
        return false, "no_character"
    end

    local victimFactionID = NF.GetEffectiveFaction(victim)
    if (!victimFactionID) then
        Notify(client, "Репутация не изменена: у NPC не назначена группировка (NO_FACTION).", false)
        return false, "no_faction"
    end

    local canPenalize, relationOrReason = CanApplyKillPenalty(character, victimFactionID)
    if (!canPenalize) then
        Notify(client, "Репутация не изменена: " .. relationOrReason, false)
        return false, relationOrReason
    end

    local class = victim:GetClass()
    local cooldown = math.max(0, tonumber(REP.KILL_CLASS_COOLDOWN) or 10)
    local key = GetClassKillKey(character, victimFactionID, class)
    local now = CurTime()
    local nextAllowed = recentClassKills[key] or 0
    if (now < nextAllowed) then
        Notify(client, "Репутация не изменена: антифарм-интервал для этого класса ещё действует.", false)
        return false, "class_kill_cooldown"
    end

    local penalty = math.abs(math.floor(tonumber(REP.KILL_PENALTY) or 25))
    if (penalty <= 0) then return false, "invalid_penalty" end
    local oldValue = REP.GetReputation(character, victimFactionID) or 0
    local ok = REP.AddReputation(character, victimFactionID, -penalty, "npc_kill:" .. class)
    if (!ok) then
        Notify(client, "Репутация не изменена: сервер не смог сохранить изменение.", false)
        return false, "reputation_update_failed"
    end

    recentClassKills[key] = now + cooldown
    local newValue = REP.GetReputation(character, victimFactionID) or oldValue
    local factionName = victimFactionID
    for _, faction in pairs(ix.faction.teams or {}) do
        if (REP.NormalizeFactionID(faction.uniqueID) == victimFactionID) then
            factionName = faction.name or victimFactionID
            break
        end
    end
    Notify(client, string.format("Репутация с %s: %d → %d (%+d).", factionName, oldValue, newValue, newValue-oldValue), true, victimFactionID)

    hook.Run("SLP_ReputationKillProcessed", client, character, victim, victimFactionID, -penalty, relationOrReason)
    return true, -penalty
end

hook.Add("OnNPCKilled", "SLP_ReputationEvents_NPCKilled", function(victim, attacker, inflictor)
    REP.ProcessFactionKill(victim, attacker, inflictor)
end)

function REP.CompleteQuest(character, factionID, amount, questID, reason)
    factionID = REP.NormalizeFactionID(factionID)
    if (!IsCharacter(character) or !factionID) then return false, "invalid_arguments" end
    if (!isnumber(amount) or amount != math.floor(amount) or amount <= 0) then return false, "invalid_reward" end
    if (!isstring(questID) or questID == "" or #questID > 128) then return false, "invalid_quest_id" end

    local completed = character:GetData(REP.QUEST_DATA_KEY, {})
    if (!istable(completed)) then completed = {} end
    local completionKey = factionID .. ":" .. questID
    if (completed[completionKey]) then return false, "already_claimed" end

    local ok = REP.AddReputation(character, factionID, amount, reason or ("quest:" .. questID))
    if (!ok) then return false, "reputation_update_failed" end
    completed[completionKey] = os.time()
    character:SetData(REP.QUEST_DATA_KEY, completed)
    hook.Run("SLP_ReputationQuestRewarded", character, factionID, amount, questID)
    return true, REP.GetReputation(character, factionID)
end

print("[SLP Reputation] Stage 09.4 reputation events loaded.")
