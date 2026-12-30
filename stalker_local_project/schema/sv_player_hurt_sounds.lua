-- S.T.A.L.K.E.R. the Local Project
-- Spatial, faction-specific player pain reactions.
if (!SERVER) then return end

local COOLDOWN = 2
local NETWORK_RADIUS = 1100
local cooldowns = setmetatable({}, {__mode = "k"})

-- One sound pack may serve more than one faction. Sin and Unknown deliberately
-- have no registered pack and therefore produce no custom pain reaction.
local FACTION_PACKS = {
    singles = {folder = "singles", count = 6, extension = "ogg"},
    freedom = {folder = "freedom", count = 10, extension = "ogg"},
    dolg = {folder = "dolg", count = 10, extension = "ogg"},
    clear_sky = {folder = "clear_sky_dark_sky", count = 6, extension = "ogg"},
    dark_sky = {folder = "clear_sky_dark_sky", count = 6, extension = "ogg"},
    bandits = {folder = "bandits_renegades", count = 12, extension = "ogg"},
    renegades = {folder = "bandits_renegades", count = 12, extension = "ogg"},
    oksoop = {folder = "oksoop", count = 6, extension = "ogg"},
    mercenaries = {folder = "mercenaries", count = 8, extension = "ogg"},
    monolith = {folder = "monolith", count = 5, extension = "mp3"}
}

util.AddNetworkString("SLP_PlayerHurtSound")

-- Register every file with the resource system so multiplayer clients download it.
for _, pack in pairs(FACTION_PACKS) do
    for i = 1, pack.count do
        resource.AddFile(string.format(
            "sound/hurt/%s/%03d.%s",
            pack.folder,
            i,
            pack.extension
        ))
    end
end

-- Suppress the stock HL2 player pain grunts. Custom faction reactions use
-- sound.PlayFile and do not pass through this hook.
local function IsDefaultPlayerPainSound(data)
    if (!istable(data) or !IsValid(data.Entity) or !data.Entity:IsPlayer()) then
        return false
    end

    local soundName = string.lower(tostring(data.OriginalSoundName or data.SoundName or ""))
    return string.find(soundName, "pain", 1, true) != nil
        or string.find(soundName, "drown", 1, true) != nil
        or string.find(soundName, "burn", 1, true) != nil
end

hook.Add("EntityEmitSound", "SLP_SuppressStockPlayerPainSounds", function(data)
    if (IsDefaultPlayerPainSound(data)) then
        return false
    end
end)

-- The base gamemode has a separate default reaction for explosion damage.
hook.Add("OnDamagedByExplosion", "SLP_SuppressStockExplosionPain", function(client, damageInfo)
    return true
end)

local function GetCanonicalFactionID(client)
    if (!IsValid(client)) then return nil end

    local character = client:GetCharacter()
    if (!character) then return nil end

    local factionIndex = character:GetFaction()
    local faction = ix.faction and ix.faction.indices and ix.faction.indices[factionIndex]
    if (!faction) then return nil end

    return string.gsub(faction.uniqueID or "", "^%d+_", "")
end

local function GetPainPack(client)
    local factionID = GetCanonicalFactionID(client)
    return factionID and FACTION_PACKS[factionID] or nil
end

local function SendPainSound(victim, pack)
    local soundIndex = math.random(1, pack.count)
    local soundPath = string.format(
        "hurt/%s/%03d.%s",
        pack.folder,
        soundIndex,
        pack.extension
    )
    local origin = victim:GetPos()
    local radiusSqr = NETWORK_RADIUS * NETWORK_RADIUS
    local recipients = {}
    local includedVictim = false

    -- The victim always hears their own reaction; nearby players receive it
    -- and the client-side 3D channel provides positional attenuation.
    for _, client in ipairs(player.GetAll()) do
        if (client == victim) then
            includedVictim = true
            recipients[#recipients + 1] = client
        elseif (client:GetPos():DistToSqr(origin) <= radiusSqr) then
            recipients[#recipients + 1] = client
        end
    end

    if (!includedVictim) then
        recipients[#recipients + 1] = victim
    end

    if (#recipients == 0) then return end

    net.Start("SLP_PlayerHurtSound")
        net.WriteEntity(victim)
        net.WriteString(soundPath)
    net.Send(recipients)
end

hook.Add("PlayerHurt", "SLP_FactionPainReactions", function(victim, attacker, healthRemaining, damageTaken)
    if (!IsValid(victim) or !victim:IsPlayer()) then return end

    local pack = GetPainPack(victim)
    if (!pack) then return end

    local now = CurTime()
    if (now < (cooldowns[victim] or 0)) then return end

    -- Start cooldown immediately; hits during it are discarded, not queued.
    cooldowns[victim] = now + COOLDOWN
    SendPainSound(victim, pack)
end)

hook.Add("PlayerDisconnected", "SLP_ClearPainSoundCooldown", function(client)
    cooldowns[client] = nil
end)

print("[SLP Pain] Faction-specific spatial damage reactions loaded.");
