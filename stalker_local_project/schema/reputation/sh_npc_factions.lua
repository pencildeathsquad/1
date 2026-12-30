-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.3: NPC faction definitions and relationship resolver.

SLP = SLP or {}
SLP.NPCFactions = SLP.NPCFactions or {}
local NF = SLP.NPCFactions
local REP = SLP.Reputation

NF.NO_FACTION = "NO_FACTION"
NF.ASSIGNMENT_ENTITY = "entity"
NF.ASSIGNMENT_CLASS = "class"

function NF.IsFactionID(id)
    return REP and REP.IsFactionID(id) or false
end

function NF.GetPlayerFactionID(client)
    if (!IsValid(client) or !client:IsPlayer()) then return nil end
    local character = client:GetCharacter()
    if (!character) then return nil end
    local faction = ix.faction.indices[character:GetFaction()]
    return faction and REP.NormalizeFactionID(faction.uniqueID) or nil
end

function NF.GetDispositionForPlayer(npcFactionID, client)
    local playerFactionID = NF.GetPlayerFactionID(client)
    if (!NF.IsFactionID(npcFactionID) or !playerFactionID) then
        return "NEUTRAL"
    end

    -- A faction member is always allied with NPCs assigned to that same
    -- faction. Check this before personal reputation so no stale or unusual
    -- reputation value can make an NPC attack its own faction member.
    if (npcFactionID == playerFactionID) then
        return "ALLY"
    end

    local base = REP.GetFactionRelation(npcFactionID, playerFactionID)
    if (REP.ABSOLUTE_FACTIONS[npcFactionID] or REP.ABSOLUTE_FACTIONS[playerFactionID]) then
        return (base == REP.RELATION.ALLY) and "ALLY" or "ENEMY"
    end

    local character = client:GetCharacter()
    local personal = REP.GetReputation(character, npcFactionID) or 0

    -- Personal standing can affect NPC attitude, but never changes PvP rules.
    if (personal >= 600) then return "ALLY" end
    if (personal >= 250) then return "FRIENDLY" end
    if (personal <= -600) then return "ENEMY" end
    if (personal <= -250) then return "HOSTILE" end

    if (base == REP.RELATION.ALLY) then return "ALLY" end
    if (base == REP.RELATION.FRIENDLY) then return "FRIENDLY" end
    if (base == REP.RELATION.HOSTILE) then return "HOSTILE" end
    if (base == REP.RELATION.ENEMY) then return "ENEMY" end
    return "NEUTRAL"
end
