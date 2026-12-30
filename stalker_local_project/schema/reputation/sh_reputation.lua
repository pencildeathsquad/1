-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.1: shared reputation definitions.

SLP = SLP or {}
SLP.Reputation = SLP.Reputation or {}

local REP = SLP.Reputation
REP.DATA_KEY = "slpReputation"
REP.MIN = -1000
REP.MAX = 1000

REP.STATUS = {
    {min = -1000, max = -600, name = "Заклятый враг"},
    {min = -599, max = -250, name = "Враждебный"},
    {min = -249, max = 249, name = "Нейтральный"},
    {min = 250, max = 599, name = "Уважаемый"},
    {min = 600, max = 1000, name = "Свой"}
}

-- Keys are Helix faction uniqueIDs (filename without sh_ prefix).
-- Ordinary factions begin neutral toward other ordinary factions in 09.1.
-- Their canonical relations are defined separately in stage 09.2.
REP.FACTION_IDS = {
    "singles", "bandits", "renegades", "monolith", "oksoop",
    "dolg", "freedom", "clear_sky", "dark_sky", "sin",
    "mercenaries", "unknown"
}

REP.ABSOLUTE_FACTIONS = {
    monolith = true,
    sin = true
}

-- Helix derives faction uniqueIDs from schema filenames, which may carry
-- numeric ordering prefixes (for example "04_monolith"). Reputation and
-- relation tables use stable canonical IDs without those prefixes.
function REP.NormalizeFactionID(factionID)
    if (!isstring(factionID)) then return nil end

    local normalized = string.gsub(factionID, "^%d+_", "")
    for _, id in ipairs(REP.FACTION_IDS) do
        if (id == normalized) then return id end
    end

    return nil
end

function REP.IsFactionID(factionID)
    return REP.NormalizeFactionID(factionID) != nil
end

function REP.Clamp(value)
    return math.Clamp(math.floor(tonumber(value) or 0), REP.MIN, REP.MAX)
end

function REP.GetStatus(value)
    value = REP.Clamp(value)

    for _, status in ipairs(REP.STATUS) do
        if (value >= status.min and value <= status.max) then
            return status.name
        end
    end

    return "Нейтральный"
end

function REP.CreateStartingProfile(ownFactionID)
    ownFactionID = REP.NormalizeFactionID(ownFactionID)
    if (!ownFactionID) then return nil end

    local profile = {}

    for _, factionID in ipairs(REP.FACTION_IDS) do
        if (factionID == ownFactionID) then
            -- Monolith and Sin start at absolute maximum with their own faction.
            profile[factionID] = REP.ABSOLUTE_FACTIONS[ownFactionID] and 1000 or 600
        elseif (REP.ABSOLUTE_FACTIONS[ownFactionID] or REP.ABSOLUTE_FACTIONS[factionID]) then
            profile[factionID] = -1000
        else
            profile[factionID] = 0
        end
    end

    return profile
end
