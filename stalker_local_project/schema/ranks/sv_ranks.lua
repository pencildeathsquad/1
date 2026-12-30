-- S.T.A.L.K.E.R. the Local Project - Rank system (server).
if not SERVER then return end
SLP = SLP or {}
local R = SLP.Ranks
if not R then return end

util.AddNetworkString("SLP_RankUp")

-- Transfer the notification audio to clients in local sessions.
resource.AddFile("sound/PDA/pda_quest.mp3")

local function Sync(client, character)
    if not IsValid(client) or not character then return end
    local xp = R.GetXP(character)
    client:SetNW2Float("SLP_RankXP", xp)
    client:SetNW2String("SLP_RankID", R.GetRank(xp).id)
end

local function NotifyRankChange(client, rank, promoted)
    if not IsValid(client) then return end
    net.Start("SLP_RankUp")
        net.WriteString(rank.name)
        net.WriteBool(promoted == true)
    net.Send(client)
end

function R.SetXP(client, value, reason, silent)
    if not IsValid(client) or not client:IsPlayer() then return false, "Игрок не найден." end
    local character = client:GetCharacter()
    if not character then return false, "У игрока нет активного персонажа." end

    local oldXP = R.GetXP(character)
    local oldIndex = R.GetRankIndex(oldXP)
    local newXP = R.ClampXP(value)
    local newIndex = R.GetRankIndex(newXP)

    character:SetData(R.DataKey, newXP)
    Sync(client, character)

    if newIndex ~= oldIndex and not silent then
        NotifyRankChange(client, R.Ranks[newIndex], newIndex > oldIndex)
    end

    hook.Run("SLP_RankXPChanged", client, character, oldXP, newXP, reason or "Изменение опыта")
    return true, oldXP, newXP, R.Ranks[newIndex]
end

function R.AddXP(client, amount, reason)
    local character = IsValid(client) and client:GetCharacter()
    if not character then return false end
    return R.SetXP(client, R.GetXP(character) + (tonumber(amount) or 0), reason, false)
end

function R.SetRank(client, rankIndex, reason)
    rankIndex = math.Clamp(math.floor(tonumber(rankIndex) or 1), 1, #R.Ranks)
    return R.SetXP(client, R.Ranks[rankIndex].xp, reason or "Администратор изменил ранг", false)
end

hook.Add("CharacterLoaded", "SLP_Ranks_SyncCharacter", function(character)
    if not character or not character.GetPlayer then return end
    local client = character:GetPlayer()
    if IsValid(client) then Sync(client, character) end
end)

hook.Add("PlayerDisconnected", "SLP_Ranks_ClearNW", function(client)
    if IsValid(client) then
        client:SetNW2Float("SLP_RankXP", 0)
        client:SetNW2String("SLP_RankID", "")
    end
end)

local function FindTarget(client, name)
    local target = ix.command.FindPlayer(client, name)
    if not IsValid(target) or not target:GetCharacter() then
        client:Notify("Игрок не найден или у него нет активного персонажа.")
        return nil
    end
    return target
end

local function RankIndexFromName(value)
    value = string.Trim(string.lower(tostring(value or "")))
    for i, rank in ipairs(R.Ranks) do
        if value == string.lower(rank.id) or value == string.lower(rank.name) then return i end
    end
    local numeric = tonumber(value)
    if numeric then return math.Clamp(math.floor(numeric), 1, #R.Ranks) end
end

ix.command.Add("SLPSetXP", {
    description = "Установить игроку точное количество опыта ранга.",
    adminOnly = true,
    arguments = {ix.type.player, ix.type.number},
    OnRun = function(self, client, target, amount)
        local ok, oldXP, newXP, rank = R.SetXP(target, amount, "Администратор установил опыт", false)
        if ok then client:Notify(string.format("Опыт %s: %.1f → %.1f. Ранг: %s.", target:Name(), oldXP, newXP, rank.name)) end
    end
})

ix.command.Add("SLPAddXP", {
    description = "Прибавить или отнять игроку опыт ранга (отрицательное число — отнять).",
    adminOnly = true,
    arguments = {ix.type.player, ix.type.number},
    OnRun = function(self, client, target, amount)
        local character = target:GetCharacter()
        local oldXP = R.GetXP(character)
        local ok, _, newXP, rank = R.SetXP(target, oldXP + amount, "Администратор изменил опыт", false)
        if ok then client:Notify(string.format("Опыт %s: %.1f → %.1f. Ранг: %s.", target:Name(), oldXP, newXP, rank.name)) end
    end
})

ix.command.Add("SLPSetRank", {
    description = "Установить игроку ранг по названию или номеру ступени (1–8).",
    adminOnly = true,
    arguments = {ix.type.player, ix.type.string},
    OnRun = function(self, client, target, value)
        local index = RankIndexFromName(value)
        if not index then
            client:Notify("Неизвестный ранг. Используй: Новичок, Стажёр, Опытный, Профессионал, Ветеран, Эксперт, Мастер или Легенда.")
            return
        end
        local ok, oldXP, newXP, rank = R.SetRank(target, index, "Администратор установил ранг")
        if ok then client:Notify(string.format("Ранг %s установлен игроку %s (%d → %d XP).", rank.name, target:Name(), oldXP, newXP)) end
    end
})

ix.command.Add("SLPAdjustRank", {
    description = "Повысить или понизить игроку ранг на указанное число ступеней.",
    adminOnly = true,
    arguments = {ix.type.player, ix.type.number},
    OnRun = function(self, client, target, steps)
        local current = R.GetRankIndex(R.GetXP(target:GetCharacter()))
        local wanted = math.Clamp(current + math.floor(steps), 1, #R.Ranks)
        local ok, oldXP, newXP, rank = R.SetRank(target, wanted, "Администратор скорректировал ранг")
        if ok then client:Notify(string.format("Ранг %s: %s → %s.", target:Name(), R.Ranks[current].name, rank.name)) end
    end
})
