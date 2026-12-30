-- S.T.A.L.K.E.R. the Local Project - private rank-up notification.
if not CLIENT then return end
net.Receive("SLP_RankUp", function()
    local rankName = net.ReadString()
    surface.PlaySound("PDA/pda_quest.mp3")
    chat.AddText(
        Color(190, 112, 43), "[Единая сталкерская сеть] ",
        Color(166, 190, 105), "[Уведомление: РАНГ ПОВЫШЕН] ",
        Color(220, 224, 207), "Ваш новый ранг: ",
        Color(218, 139, 77), string.upper(rankName)
    )
end)
