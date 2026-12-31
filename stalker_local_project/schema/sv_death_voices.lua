-- S.T.A.L.K.E.R. the Local Project
-- One randomized, faction-specific spatial death voice per player death.
if (!SERVER) then return end

util.AddNetworkString("SLP_DeathVoice_Play")

-- Register all death voice assets for clients.
for i = 1, 3 do
    resource.AddFile(string.format("sound/deathvoices/dolg/%03d.ogg", i))
end

for i = 1, 7 do
    resource.AddFile(string.format("sound/deathvoices/monolith/%03d.mp3", i))
end

for i = 1, 7 do
    resource.AddFile(string.format("sound/deathvoices/mercenaries/%03d.ogg", i))
end

for i = 1, 5 do
    resource.AddFile(string.format("sound/deathvoices/oksoop/%03d.ogg", i))
end

for i = 1, 9 do
    resource.AddFile(string.format("sound/deathvoices/stalker_shared/%03d.ogg", i))
end

for i = 1, 15 do
    resource.AddFile(string.format("sound/deathvoices/bandits_renegades/%03d.ogg", i))
end

for i = 1, 8 do
    resource.AddFile(string.format("sound/deathvoices/freedom/%03d.ogg", i))
end

local deathPacks = {
    ["dolg"] = {folder = "dolg", count = 3, extension = "ogg"},
    ["monolith"] = {folder = "monolith", count = 7, extension = "mp3"},
    ["mercenaries"] = {folder = "mercenaries", count = 7, extension = "ogg"},
    ["oksoop"] = {folder = "oksoop", count = 5, extension = "ogg"},
    ["singles"] = {folder = "stalker_shared", count = 9, extension = "ogg"},
    ["clear_sky"] = {folder = "stalker_shared", count = 9, extension = "ogg"},
    ["dark_sky"] = {folder = "stalker_shared", count = 9, extension = "ogg"},
    ["bandits"] = {folder = "bandits_renegades", count = 15, extension = "ogg"},
    ["renegades"] = {folder = "bandits_renegades", count = 15, extension = "ogg"},
    ["freedom"] = {folder = "freedom", count = 8, extension = "ogg"}
}

local function GetCharacterFactionID(client)
    local character = client:GetCharacter()
    if (!character) then return nil end

    local factionIndex = character:GetFaction()
    local faction = ix.faction and ix.faction.indices and ix.faction.indices[factionIndex]

    if (!faction and ix.faction and ix.faction.teams) then
        faction = ix.faction.teams[factionIndex]
    end

    local factionID = faction and faction.uniqueID
    if (!isstring(factionID) or factionID == "") then return nil end

    return string.gsub(factionID, "^%d+_", "")
end

hook.Add("PlayerDeath", "SLP_DeathVoice_PlayerDeath", function(client)
    if (!IsValid(client) or client.slpDeathVoicePlayed) then return end

    local factionID = GetCharacterFactionID(client)
    local pack = factionID and deathPacks[factionID]
    if (!pack or pack.count < 1) then return end

    -- Guard against duplicate death callbacks before sending the sound.
    client.slpDeathVoicePlayed = true

    local number = math.random(1, pack.count)
    local path = string.format("deathvoices/%s/%03d.%s", pack.folder, number, pack.extension)
    local position = client:GetPos()

    net.Start("SLP_DeathVoice_Play")
        net.WriteVector(position)
        net.WriteString(path)
    net.SendPVS(position)
end)

hook.Add("PlayerSpawn", "SLP_DeathVoice_Reset", function(client)
    if (IsValid(client)) then
        client.slpDeathVoicePlayed = nil
    end
end)

print("[SLP DeathVoice] Faction death voice system loaded.")
