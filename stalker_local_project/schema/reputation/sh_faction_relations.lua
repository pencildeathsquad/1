-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.2: canonical baseline faction relationship matrix.
-- This matrix is independent from personal character reputation.

SLP = SLP or {}
SLP.Reputation = SLP.Reputation or {}

local REP = SLP.Reputation

REP.RELATION = {
    ALLY = "ALLY",
    FRIENDLY = "FRIENDLY",
    NEUTRAL = "NEUTRAL",
    HOSTILE = "HOSTILE",
    ENEMY = "ENEMY"
}

REP.FACTION_RELATIONS = {}

local function SetPair(firstID, secondID, relation)
    REP.FACTION_RELATIONS[firstID] = REP.FACTION_RELATIONS[firstID] or {}
    REP.FACTION_RELATIONS[firstID][secondID] = relation

    REP.FACTION_RELATIONS[secondID] = REP.FACTION_RELATIONS[secondID] or {}
    REP.FACTION_RELATIONS[secondID][firstID] = relation
end

-- Every faction is allied with itself.
for _, factionID in ipairs(REP.FACTION_IDS) do
    SetPair(factionID, factionID, REP.RELATION.ALLY)
end

-- Monolith and Sin are absolute enemies of every other faction,
-- including each other. Personal reputation cannot override this.
for _, absoluteID in ipairs({"monolith", "sin"}) do
    for _, otherID in ipairs(REP.FACTION_IDS) do
        if (absoluteID != otherID) then
            SetPair(absoluteID, otherID, REP.RELATION.ENEMY)
        end
    end
end

-- Canonical long-term faction conflicts seen across the original games.
SetPair("singles", "bandits", REP.RELATION.ENEMY)
SetPair("dolg", "freedom", REP.RELATION.ENEMY)
SetPair("clear_sky", "renegades", REP.RELATION.ENEMY)

-- Recurring hostile relations. These are hostile, but not treated as
-- absolute/irreversible enmity by the personal-reputation rules.
SetPair("dolg", "bandits", REP.RELATION.HOSTILE)
SetPair("freedom", "bandits", REP.RELATION.HOSTILE)

-- OKSOP represents the Zone's military structure. Canonically, military
-- units oppose unauthorized stalkers and are in conflict with Freedom,
-- Duty and independent stalkers. Do not infer a military alliance with Duty.
for _, factionID in ipairs({
    "singles", "bandits", "renegades", "dolg", "freedom", "mercenaries"
}) do
    SetPair("oksoop", factionID, REP.RELATION.HOSTILE)
end

-- All other ordinary faction pairs remain NEUTRAL as a conservative baseline.
-- This avoids inventing permanent alliances from temporary story situations.
function REP.GetFactionRelation(firstID, secondID)
    firstID = REP.NormalizeFactionID(firstID)
    secondID = REP.NormalizeFactionID(secondID)
    if (!firstID or !secondID) then return nil end

    local row = REP.FACTION_RELATIONS[firstID]
    return (row and row[secondID]) or REP.RELATION.NEUTRAL
end

function REP.AreFactionsHostile(firstID, secondID)
    local relation = REP.GetFactionRelation(firstID, secondID)

    return relation == REP.RELATION.HOSTILE
        or relation == REP.RELATION.ENEMY
end

function REP.CanPersonalReputationOverride(firstID, secondID)
    firstID = REP.NormalizeFactionID(firstID)
    secondID = REP.NormalizeFactionID(secondID)
    if (!firstID or !secondID) then return false end

    -- Absolute factions never become friendly through personal reputation.
    if (REP.ABSOLUTE_FACTIONS[firstID] or REP.ABSOLUTE_FACTIONS[secondID]) then
        return false
    end

    return true
end
