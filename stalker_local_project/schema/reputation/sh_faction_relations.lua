-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.2: canonical faction relationship matrix.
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

-- Directed lookup table. Unspecified ordinary-faction pairs are NEUTRAL
-- until their canonical relationship is explicitly approved and entered.
REP.FACTION_RELATIONS = {}

local function SetPair(firstID, secondID, relation)
    REP.FACTION_RELATIONS[firstID] = REP.FACTION_RELATIONS[firstID] or {}
    REP.FACTION_RELATIONS[firstID][secondID] = relation

    REP.FACTION_RELATIONS[secondID] = REP.FACTION_RELATIONS[secondID] or {}
    REP.FACTION_RELATIONS[secondID][firstID] = relation
end

for _, factionID in ipairs(REP.FACTION_IDS) do
    SetPair(factionID, factionID, REP.RELATION.ALLY)
end

-- Absolute hostility: Monolith and Sin are hostile to every other faction,
-- including each other. Personal reputation cannot override this rule.
for _, absoluteID in ipairs({"monolith", "sin"}) do
    for _, otherID in ipairs(REP.FACTION_IDS) do
        if (absoluteID != otherID) then
            SetPair(absoluteID, otherID, REP.RELATION.ENEMY)
        end
    end
end

function REP.GetFactionRelation(firstID, secondID)
    if (!REP.IsFactionID(firstID) or !REP.IsFactionID(secondID)) then
        return nil
    end

    local row = REP.FACTION_RELATIONS[firstID]
    return (row and row[secondID]) or REP.RELATION.NEUTRAL
end

function REP.AreFactionsHostile(firstID, secondID)
    local relation = REP.GetFactionRelation(firstID, secondID)

    return relation == REP.RELATION.HOSTILE
        or relation == REP.RELATION.ENEMY
end

function REP.CanPersonalReputationOverride(firstID, secondID)
    if (!REP.IsFactionID(firstID) or !REP.IsFactionID(secondID)) then
        return false
    end

    -- Absolute factions never become friendly through personal reputation.
    if (REP.ABSOLUTE_FACTIONS[firstID] or REP.ABSOLUTE_FACTIONS[secondID]) then
        return false
    end

    return true
end
