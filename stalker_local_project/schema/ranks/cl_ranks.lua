-- S.T.A.L.K.E.R. the Local Project - private rank change notification.
if not CLIENT then return end

net.Receive("SLP_RankUp", function()
    local rankName = net.ReadString()
    local promoted = net.ReadBool()

    sound.PlayFile("sound/PDA/pda_quest.mp3", "noplay", function(channel, errorCode, errorText)
        if IsValid(channel) then
            channel:SetVolume(0.85)
            channel:Play()
        else
            ErrorNoHalt("[SLP Ranks] Не удалось воспроизвести звук уведомления: " .. tostring(errorText or errorCode) .. "\\n")
            surface.PlaySound("PDA/pda_quest.mp3")
        end
    end)

    local status = promoted and "РАНГ ПОВЫШЕН" or "РАНГ ПОНИЖЕН"
    chat.AddText(
        Color(190, 112, 43), "[Единая сталкерская сеть] ",
        Color(166, 190, 105), "[Уведомление: " .. status .. "]"
    )
    chat.AddText(
        Color(220, 224, 207), "Ваш новый ранг: ",
        Color(218, 139, 77), string.upper(rankName)
    )
end)
