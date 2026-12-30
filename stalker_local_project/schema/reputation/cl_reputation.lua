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


-- Live feedback is sent separately from profile sync so initial character
-- loading never looks like a reputation gain or loss.
net.Receive("SLP_Reputation_EventNotice", function()
    local message = net.ReadString()
    local success = net.ReadBool()
    local factionID = net.ReadString()

    local prefix = "[РЕПУТАЦИЯ] "
    local messageColor = success and Color(119, 190, 87) or Color(190, 151, 83)
    if (factionID != "") then
        local normalizedID = SLP.Reputation.NormalizeFactionID(factionID)
        local factionName = normalizedID or factionID
        local factionColor = Color(220, 220, 220)

        for _, faction in pairs(ix.faction.teams or {}) do
            if (SLP.Reputation.NormalizeFactionID(faction.uniqueID) == normalizedID) then
                factionName = faction.name or factionName
                if (normalizedID == "sin" or normalizedID == "dark_sky") then
                    factionColor = Color(255, 255, 255)
                elseif (IsColor(faction.color)) then
                    factionColor = faction.color
                end
                break
            end
        end

        local factionPrefix = "Репутация с " .. factionName
        local startPos = string.find(message, factionPrefix, 1, true)
        if (startPos) then
            local before = string.sub(message, 1, startPos - 1)
            local after = string.sub(message, startPos + #factionPrefix)
            chat.AddText(Color(166, 190, 105), prefix, messageColor, before, factionColor, factionName, messageColor, after)
        else
            chat.AddText(Color(166, 190, 105), prefix, messageColor, message)
        end
    else
        chat.AddText(Color(166, 190, 105), prefix, messageColor, message)
    end
    if (notification and notification.AddLegacy) then
        notification.AddLegacy(message, success and NOTIFY_GENERIC or NOTIFY_HINT, 5)
    end
    surface.PlaySound(success and "buttons/button15.wav" or "buttons/button10.wav")
end)
