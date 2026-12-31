-- S.T.A.L.K.E.R. the Local Project
-- 3D playback at the exact position where the player died.
if (!CLIENT) then return end

net.Receive("SLP_DeathVoice_Play", function()
    local position = net.ReadVector()
    local path = net.ReadString()

    if (!isvector(position) or !isstring(path) or path == "") then return end

    sound.PlayFile("sound/" .. path, "3d", function(channel, errorCode, errorText)
        if (!IsValid(channel)) then
            ErrorNoHalt("[SLP DeathVoice] Playback failed for " .. tostring(path) .. ": " .. tostring(errorText or errorCode) .. "\\n")
            return
        end

        channel:SetPos(position)
        channel:SetVolume(1)
        channel:Set3DFadeDistance(80, 1400)
        channel:Play()
    end)
end)
