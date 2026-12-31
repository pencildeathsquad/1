-- S.T.A.L.K.E.R. the Local Project
-- Helix IC/y voice phrase interception and recipient-scoped audio distribution.
if (!SERVER) then return end

local V = Schema.voices
util.AddNetworkString("SLP_Voices_PlaySequence")

-- Ensure every voice asset is sent to clients when they join the listen server.
resource.AddFile("sound/voices/monolith/001.mp3")
resource.AddFile("sound/voices/monolith/002.mp3")
resource.AddFile("sound/voices/monolith/003.mp3")
resource.AddFile("sound/voices/monolith/004.mp3")
resource.AddFile("sound/voices/monolith/005.mp3")
resource.AddFile("sound/voices/monolith/006.mp3")
resource.AddFile("sound/voices/monolith/007.mp3")
resource.AddFile("sound/voices/monolith/008.mp3")
resource.AddFile("sound/voices/monolith/009.mp3")
resource.AddFile("sound/voices/monolith/010.mp3")
resource.AddFile("sound/voices/monolith/011.mp3")
resource.AddFile("sound/voices/monolith/012.mp3")
resource.AddFile("sound/voices/monolith/013.mp3")
resource.AddFile("sound/voices/monolith/014.mp3")
resource.AddFile("sound/voices/monolith/015.mp3")
resource.AddFile("sound/voices/monolith/016.mp3")
resource.AddFile("sound/voices/monolith/017.mp3")
resource.AddFile("sound/voices/monolith/018.mp3")
resource.AddFile("sound/voices/monolith/019.mp3")
resource.AddFile("sound/voices/monolith/020.mp3")
resource.AddFile("sound/voices/monolith/021.mp3")
resource.AddFile("sound/voices/monolith/022.mp3")
resource.AddFile("sound/voices/monolith/023.mp3")
resource.AddFile("sound/voices/monolith/024.mp3")
resource.AddFile("sound/voices/monolith/025.mp3")
resource.AddFile("sound/voices/monolith/026.mp3")
resource.AddFile("sound/voices/monolith/027.mp3")
resource.AddFile("sound/voices/monolith/028.mp3")
resource.AddFile("sound/voices/monolith/029.mp3")
resource.AddFile("sound/voices/monolith/030.mp3")
resource.AddFile("sound/voices/monolith/031.mp3")
resource.AddFile("sound/voices/monolith/032.mp3")
resource.AddFile("sound/voices/monolith/033.mp3")
resource.AddFile("sound/voices/monolith/034.mp3")
resource.AddFile("sound/voices/monolith/035.mp3")
resource.AddFile("sound/voices/monolith/036.mp3")
resource.AddFile("sound/voices/monolith/037.mp3")
resource.AddFile("sound/voices/monolith/038.mp3")
resource.AddFile("sound/voices/monolith/039.mp3")
resource.AddFile("sound/voices/monolith/040.mp3")
resource.AddFile("sound/voices/monolith/041.mp3")
resource.AddFile("sound/voices/monolith/042.mp3")
resource.AddFile("sound/voices/monolith/043.mp3")
resource.AddFile("sound/voices/monolith/044.mp3")
resource.AddFile("sound/voices/monolith/045.mp3")
resource.AddFile("sound/voices/monolith/046.mp3")
resource.AddFile("sound/voices/monolith/047.mp3")
resource.AddFile("sound/voices/monolith/048.mp3")
resource.AddFile("sound/voices/monolith/049.mp3")
resource.AddFile("sound/voices/monolith/050.mp3")
resource.AddFile("sound/voices/monolith/051.mp3")
resource.AddFile("sound/voices/monolith/052.mp3")
resource.AddFile("sound/voices/monolith/053.mp3")
resource.AddFile("sound/voices/monolith/054.mp3")
resource.AddFile("sound/voices/monolith/055.mp3")
resource.AddFile("sound/voices/monolith/056.mp3")
resource.AddFile("sound/voices/monolith/057.mp3")
resource.AddFile("sound/voices/monolith/058.mp3")
resource.AddFile("sound/voices/monolith/059.mp3")
resource.AddFile("sound/voices/monolith/060.mp3")
resource.AddFile("sound/voices/monolith/061.mp3")
resource.AddFile("sound/voices/monolith/062.mp3")
resource.AddFile("sound/voices/monolith/063.mp3")
resource.AddFile("sound/voices/monolith/064.mp3")
resource.AddFile("sound/voices/monolith/065.mp3")
resource.AddFile("sound/voices/monolith/066.mp3")
resource.AddFile("sound/voices/monolith/067.mp3")
resource.AddFile("sound/voices/monolith/068.mp3")
resource.AddFile("sound/voices/monolith/069.mp3")
resource.AddFile("sound/voices/monolith/070.mp3")
resource.AddFile("sound/voices/monolith/071.mp3")
resource.AddFile("sound/voices/monolith/072.mp3")
resource.AddFile("sound/voices/monolith/073.mp3")
resource.AddFile("sound/voices/monolith/074.mp3")
resource.AddFile("sound/voices/monolith/075.mp3")
resource.AddFile("sound/voices/monolith/076.mp3")
resource.AddFile("sound/voices/monolith/077.mp3")
resource.AddFile("sound/voices/monolith/078.mp3")
resource.AddFile("sound/voices/monolith/079.mp3")
resource.AddFile("sound/voices/monolith/080.mp3")
resource.AddFile("sound/voices/monolith/081.mp3")
resource.AddFile("sound/voices/monolith/082.mp3")
resource.AddFile("sound/voices/monolith/083.mp3")
resource.AddFile("sound/voices/monolith/084.mp3")
resource.AddFile("sound/voices/monolith/085.mp3")
resource.AddFile("sound/voices/monolith/086.mp3")
resource.AddFile("sound/voices/monolith/087.mp3")
resource.AddFile("sound/voices/monolith/088.mp3")
resource.AddFile("sound/voices/monolith/089.mp3")
resource.AddFile("sound/voices/monolith/090.mp3")
resource.AddFile("sound/voices/monolith/091.mp3")
resource.AddFile("sound/voices/monolith/092.mp3")
resource.AddFile("sound/voices/monolith/093.mp3")
resource.AddFile("sound/voices/monolith/094.mp3")
resource.AddFile("sound/voices/monolith/095.mp3")
resource.AddFile("sound/voices/monolith/096.mp3")
resource.AddFile("sound/voices/monolith/097.mp3")
resource.AddFile("sound/voices/monolith/098.mp3")
resource.AddFile("sound/voices/monolith/099.mp3")

-- Additional faction voice packs (ASCII filenames for reliable GMod playback).
for i = 1, 100 do
    resource.AddFile(string.format("sound/voices/dolg/%03d.ogg", i))
end

for i = 1, 120 do
    resource.AddFile(string.format("sound/voices/stalker_shared/%03d.ogg", i))
end

for i = 1, 100 do
    resource.AddFile(string.format("sound/voices/freedom/%03d.ogg", i))
end

local function GetFactionVoiceSet(client)
    if (!IsValid(client)) then return nil end

    local character = client:GetCharacter()
    if (!character) then return nil end

    local factionValue = character:GetFaction()
    local faction

    if (ix.faction and ix.faction.indices) then
        faction = ix.faction.indices[factionValue]
    end

    if (!faction and ix.faction and ix.faction.teams) then
        faction = ix.faction.teams[factionValue]
    end

    if (!faction and ix.faction and ix.faction.indices) then
        for _, info in pairs(ix.faction.indices) do
            if (info.uniqueID == factionValue or info.index == factionValue) then
                faction = info
                break
            end
        end
    end

    local factionID = faction and faction.uniqueID or tostring(factionValue or "")
    return V.GetSet(factionID)
end

local function Normalize(text)
    text = string.Trim(tostring(text or ""))
    text = string.gsub(text, "%s+", " ")

    if (text.utf8lower) then
        return text:utf8lower()
    end

    return string.lower(text)
end

local function ParseVoiceMessage(set, rawText)
    rawText = tostring(rawText or "")
    if (rawText == "") then return nil end

    -- Exact phrase lookup comes first so voice filenames that intentionally
    -- contain semicolons (for example non-verbal cues) remain usable.
    local exactEntry = set.byPhrase[Normalize(rawText)]
    if (exactEntry) then
        return {exactEntry}, exactEntry.phrase
    end

    local entries = {}
    local display = {}

    -- Semicolon-separated phrases are accepted only when every segment is
    -- a complete registered phrase. Ordinary prose is never partially parsed.
    for token in string.gmatch(rawText .. ";", "(.-);") do
        token = string.Trim(token)
        if (token == "") then return nil end

        local entry = set.byPhrase[Normalize(token)]
        if (!entry) then return nil end

        entries[#entries + 1] = entry
        display[#display + 1] = entry.phrase
    end

    if (#entries == 0) then return nil end

    return entries, table.concat(display, " ; ")
end

hook.Add("PlayerMessageSend", "SLP_Voices_InterceptFactionPhrases", function(client, chatType, text, anonymous, receivers, rawText)
    -- Helix passes the original unformatted message as argument six.
    if (chatType != "ic" and chatType != "y") then return end

    local set = GetFactionVoiceSet(client)
    if (!set or !set.byPhrase) then return end

    local entries, displayText = ParseVoiceMessage(set, rawText or text)
    if (!entries) then return end

    if (!istable(receivers) or #receivers == 0) then
        print("[SLP Voices] Phrase matched, but Helix supplied no recipients.")
        return displayText
    end

    net.Start("SLP_Voices_PlaySequence")
        net.WriteEntity(client)
        net.WriteBool(chatType == "y")
        net.WriteUInt(#entries, 8)

        for _, entry in ipairs(entries) do
            net.WriteString(entry.sound)
        end
    net.Send(receivers)

    print("[SLP Voices] Matched " .. #entries .. " phrase(s) for " .. client:Nick() .. " (" .. chatType .. "), recipients: " .. #receivers .. ".")
    return displayText
end)

print("[SLP Voices] Faction voice phrase system loaded.")
