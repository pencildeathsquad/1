-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.1: owner-only reputation cache.

if (!CLIENT) then return end

SLP = SLP or {}
SLP.Reputation = SLP.Reputation or {}
SLP.Reputation.Cache = SLP.Reputation.Cache or {}

net.Receive("SLP_Reputation_Sync", function()
    local characterID = net.ReadUInt(32)
    local profile = net.ReadTable()

    if (!istable(profile)) then return end

    local normalized = {}
    for factionID, value in pairs(profile) do
        if (SLP.Reputation.IsFactionID(factionID) and isnumber(value)) then
            normalized[factionID] = math.Clamp(math.floor(value), -1000, 1000)
        end
    end

    SLP.Reputation.Cache[characterID] = normalized

    local character = ix.char.loaded[characterID]
    if (character) then
        character.vars[SLP.Reputation.DATA_KEY] = normalized
    end
end)

function SLP.Reputation.GetClientReputation(character, factionID)
    if (!character or !SLP.Reputation.IsFactionID(factionID)) then return nil end

    local profile = SLP.Reputation.Cache[character:GetID()]
    return profile and profile[factionID] or nil
end
