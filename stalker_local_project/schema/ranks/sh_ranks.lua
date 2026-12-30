-- S.T.A.L.K.E.R. the Local Project - Rank system (shared).
SLP = SLP or {}
SLP.Ranks = SLP.Ranks or {}
local R = SLP.Ranks

R.MaxXP = 20000
R.DataKey = "slp_rank_xp"
R.Ranks = {
    {id = "novice", name = "Новичок", xp = 0},
    {id = "trainee", name = "Стажёр", xp = 500},
    {id = "experienced", name = "Опытный", xp = 1000},
    {id = "professional", name = "Профессионал", xp = 1500},
    {id = "veteran", name = "Ветеран", xp = 2000},
    {id = "expert", name = "Эксперт", xp = 2500},
    {id = "master", name = "Мастер", xp = 5000},
    {id = "legend", name = "Легенда", xp = 20000}
}

function R.ClampXP(value)
    return math.Clamp(math.floor((tonumber(value) or 0) * 10 + 0.5) / 10, 0, R.MaxXP)
end

function R.GetRankIndex(xp)
    xp = R.ClampXP(xp)
    local index = 1
    for i, rank in ipairs(R.Ranks) do
        if xp >= rank.xp then index = i else break end
    end
    return index
end

function R.GetRank(xp)
    return R.Ranks[R.GetRankIndex(xp)]
end

function R.GetXP(character)
    if not character then return 0 end
    return R.ClampXP(character:GetData(R.DataKey, 0))
end

function R.GetPlayerXP(client)
    if not IsValid(client) then return 0 end
    return R.ClampXP(client:GetNW2Float("SLP_RankXP", 0))
end

function R.GetPlayerRank(client)
    return R.GetRank(R.GetPlayerXP(client))
end
