-- S.T.A.L.K.E.R. the Local Project
-- 3D pain audio follows the injured player and never broadcasts globally.
if (!CLIENT) then return end

local activeBySpeaker = setmetatable({}, {__mode = "k"})
local activeChannels = {}

-- Some stock HL2 pain sounds are emitted clientside (notably local player
-- reactions), so suppress them here as well as on the server.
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

hook.Add("Think", "SLP_Pain_Update3DPositions", function()
    for channel, speaker in pairs(activeChannels) do
        if (!IsValid(channel)) then
            activeChannels[channel] = nil
        elseif (IsValid(speaker)) then
            channel:SetPos(speaker:GetPos())
        end
    end
end)

local function PlayPainSound(speaker, path)
    if (!IsValid(speaker) or !isstring(path) or path == "") then return end

    -- Server cooldown is authoritative; this local guard also prevents an
    -- unusually long MP3 from overlapping itself on a recipient's client.
    if (activeBySpeaker[speaker]) then return end

    local pending = {}
    activeBySpeaker[speaker] = pending

    sound.PlayFile("sound/" .. path, "3d", function(channel, errorCode, errorText)
        if (!IsValid(speaker)) then
            activeBySpeaker[speaker] = nil
            if (IsValid(channel)) then channel:Stop() end
            return
        end

        if (!IsValid(channel)) then
            if (activeBySpeaker[speaker] == pending) then
                activeBySpeaker[speaker] = nil
            end

            ErrorNoHalt("[SLP Pain] Could not play " .. tostring(path) .. ": " .. tostring(errorText or errorCode) .. "\n")
            return
        end

        if (activeBySpeaker[speaker] != pending) then
            channel:Stop()
            return
        end

        channel:SetVolume(0.95)
        channel:SetPos(speaker:GetPos())
        channel:Set3DFadeDistance(75, 900)
        activeBySpeaker[speaker] = channel
        activeChannels[channel] = speaker
        channel:Play()

        local function WaitForEnd()
            if (!IsValid(channel)) then
                activeChannels[channel] = nil
                if (activeBySpeaker[speaker] == channel) then
                    activeBySpeaker[speaker] = nil
                end
                return
            end

            if (channel:GetState() == GMOD_CHANNEL_STOPPED) then
                activeChannels[channel] = nil
                if (activeBySpeaker[speaker] == channel) then
                    activeBySpeaker[speaker] = nil
                end
                channel:Stop()
                return
            end

            timer.Simple(0.1, WaitForEnd)
        end

        timer.Simple(0.15, WaitForEnd)
    end)
end

net.Receive("SLP_PlayerHurtSound", function()
    local speaker = net.ReadEntity()
    local path = net.ReadString()
    PlayPainSound(speaker, path)
end)
