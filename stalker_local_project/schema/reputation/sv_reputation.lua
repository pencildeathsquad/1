-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.1: server-authoritative character reputation core.

if (!SERVER) then return end

local REP = SLP.Reputation
util.AddNetworkString("SLP_Reputation_Sync")

local function IsCharacter(character)
    return istable(character) and isfunction(character.GetData)
        and isfunction(character.SetData) and isfunction(character.GetFaction)
end

local function NormalizeProfile(profile)
    if (!istable(profile)) then return nil end

    local normalized = {}
    for _, factionID in ipairs(REP.FACTION_IDS) do
        local value = profile[factionID]
        if (!isnumber(value) or value != math.floor(value)) then
            value = 0
        end
        normalized[factionID] = REP.Clamp(value)
    end

    return normalized
end

function REP.GetAllReputation(character)
    if (!IsCharacter(character)) then return nil end

    local profile = NormalizeProfile(character:GetData(REP.DATA_KEY, {}))
    return profile or {}
end

function REP.GetReputation(character, factionID)
    factionID = REP.NormalizeFactionID(factionID)
    if (!IsCharacter(character) or !factionID) then return nil end

    local profile = REP.GetAllReputation(character)
    return profile[factionID] or 0
end

local function SyncCharacter(character)
    if (!IsCharacter(character)) then return end

    local client = character:GetPlayer()
    if (!IsValid(client)) then return end

    net.Start("SLP_Reputation_Sync")
        net.WriteUInt(character:GetID(), 32)
        net.WriteTable(REP.GetAllReputation(character))
    net.Send(client)
end

function REP.SetReputation(character, factionID, value, reason)
    factionID = REP.NormalizeFactionID(factionID)
    if (!IsCharacter(character) or !factionID) then return false end
    if (!isnumber(value) or value != math.floor(value)) then return false end

    local profile = REP.GetAllReputation(character)
    local oldValue = profile[factionID] or 0
    local newValue = REP.Clamp(value)

    -- A character can never lose standing with their current faction.
    -- Enforce this centrally so kill events and any future gameplay systems
    -- cannot bypass the own-faction protection.
    local ownFactionIndex = character:GetFaction()
    local ownFaction = ix.faction.indices[ownFactionIndex]
    local ownFactionID = ownFaction and REP.NormalizeFactionID(ownFaction.uniqueID)
    if (ownFactionID == factionID) then
        newValue = math.max(oldValue, 600, newValue)
    end

    if (oldValue == newValue) then return true, oldValue, newValue end

    profile[factionID] = newValue
    character:SetData(REP.DATA_KEY, profile)

    SyncCharacter(character)
    hook.Run("SLP_ReputationChanged", character, factionID, oldValue, newValue, tostring(reason or "unspecified"))

    return true, oldValue, newValue
end

function REP.AddReputation(character, factionID, amount, reason)
    factionID = REP.NormalizeFactionID(factionID)
    if (!IsCharacter(character) or !factionID) then return false end
    if (!isnumber(amount) or amount != math.floor(amount)) then return false end

    local current = REP.GetReputation(character, factionID)
    if (current == nil) then return false end

    return REP.SetReputation(character, factionID, current + amount, reason)
end

-- New characters receive one profile at creation. Never replace existing data.
hook.Add("OnCharacterCreated", "SLP_Reputation_InitializeNewCharacter", function(client, character)
    if (!IsCharacter(character)) then return end
    if (istable(character:GetData(REP.DATA_KEY, nil))) then return end

    local factionIndex = character:GetFaction()
    local faction = ix.faction.indices[factionIndex]
    local factionID = faction and REP.NormalizeFactionID(faction.uniqueID)
    local profile = REP.CreateStartingProfile(factionID)
    if (!profile) then
        ErrorNoHalt("[SLP Reputation] Cannot initialize character: invalid faction '" .. tostring(factionID) .. "'.\n")
        return
    end

    character:SetData(REP.DATA_KEY, profile)
    SyncCharacter(character)
end)

hook.Add("CharacterLoaded", "SLP_Reputation_SyncOnCharacterLoad", function(character)
    if (!IsCharacter(character)) then return end

    local profile = character:GetData(REP.DATA_KEY, nil)
    if (istable(profile)) then
        SyncCharacter(character)
    end
end)
