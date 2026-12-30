-- S.T.A.L.K.E.R. the Local Project
-- Spatial, faction-specific player pain reactions.
if (!SERVER) then return end

local SOUND_COUNT = 5
local COOLDOWN = 2
local NETWORK_RADIUS = 1100
local cooldowns = setmetatable({}, {__mode = "k"})

util.AddNetworkString("SLP_PlayerHurtSound")

for i = 1, SOUND_COUNT do
    resource.AddFile(string.format("sound/hurt/monolith/%03d.mp3", i))
end

-- Suppress the stock HL2 player pain grunts. The custom faction reactions
-- are played through sound.PlayFile and do not pass through this hook.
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

local function SendPainSound(victim)
    local soundIndex = math.random(1, SOUND_COUNT)
    local soundPath = string.format("hurt/monolith/%03d.mp3", soundIndex)
    local origin = victim:GetPos()
    local radiusSqr = NETWORK_RADIUS * NETWORK_RADIUS
    local recipients = {}
    local includedVictim = false

    -- Only send the file event to nearby clients. The client-side 3D channel
    -- supplies the actual distance attenuation and positional audio.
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

hook.Add("PlayerHurt", "SLP_MonolithPainReactions", function(victim, attacker, healthRemaining, damageTaken)
    if (!IsValid(victim) or !victim:IsPlayer()) then return end

    -- This first pack belongs to Monolith. Other factions receive no sound
    -- until their own pain packs are registered.
    if (GetCanonicalFactionID(victim) != "monolith") then return end

    local now = CurTime()
    if (now < (cooldowns[victim] or 0)) then return end

    -- Start the cooldown immediately. Hits during it are discarded, not queued.
    cooldowns[victim] = now + COOLDOWN
    SendPainSound(victim)
end)

hook.Add("PlayerDisconnected", "SLP_ClearPainSoundCooldown", function(client)
    cooldowns[client] = nil
end)

print("[SLP Pain] Monolith spatial damage reactions loaded.");
