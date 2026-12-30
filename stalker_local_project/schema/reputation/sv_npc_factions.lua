-- S.T.A.L.K.E.R. the Local Project
-- Stage 09.3: server-authoritative NPC faction assignment and AI bridge.

if (!SERVER) then return end

local NF = SLP.NPCFactions
local REP = SLP.Reputation
util.AddNetworkString("SLP_NPCFaction_ToolAction")

sql.Query([[
    CREATE TABLE IF NOT EXISTS slp_npc_class_factions (
        class TEXT PRIMARY KEY NOT NULL,
        faction TEXT NOT NULL
    )
]])

NF.ClassAssignments = NF.ClassAssignments or {}
local rows = sql.Query("SELECT class, faction FROM slp_npc_class_factions")
if (istable(rows)) then
    for _, row in ipairs(rows) do
        if (isstring(row.class) and NF.IsFactionID(row.faction)) then
            NF.ClassAssignments[row.class] = row.faction
        end
    end
end

function NF.GetEffectiveFaction(ent)
    if (!IsValid(ent) or (!ent:IsNPC() and !ent:IsNextBot())) then return nil end
    if (NF.IsFactionID(ent.SLPFactionID)) then return ent.SLPFactionID end
    local class = ent:GetClass()
    return NF.ClassAssignments[class]
end

local function IsSupportedAI(ent)
    if (ent:IsNPC()) then return isfunction(ent.AddEntityRelationship) end
    return isfunction(ent.SLP_SetFactionRelationship)
        or isfunction(ent.SetFactionRelationship)
end

function NF.ApplyRelationship(ent, client)
    if (!IsValid(ent) or !IsValid(client) or !client:IsPlayer()) then return false end
    local factionID = NF.GetEffectiveFaction(ent)
    if (!factionID) then return false end

    local attitude = NF.GetDispositionForPlayer(factionID, client)
    if (ent:IsNPC() and isfunction(ent.AddEntityRelationship)) then
        local dispositions = {
            ALLY = D_LI, FRIENDLY = D_LI, NEUTRAL = D_NU,
            HOSTILE = D_HT, ENEMY = D_HT
        }
        local engineDisposition = dispositions[attitude] or D_NU
        ent:AddEntityRelationship(client, engineDisposition, 99)

        -- Changing disposition does not always make an NPC abandon an
        -- already selected enemy. Explicitly drop this player as target
        -- whenever the resolved attitude is non-hostile.
        if (engineDisposition == D_LI or engineDisposition == D_NU) then
            if (isfunction(ent.GetEnemy) and isfunction(ent.SetEnemy)) then
                local enemy = ent:GetEnemy()
                if (enemy == client) then
                    ent:SetEnemy(NULL)
                end
            end
        end

        return true
    end

    local adapter = ent.SLP_SetFactionRelationship or ent.SetFactionRelationship
    if (isfunction(adapter)) then
        adapter(ent, client, attitude)
        return true
    end

    return false
end

local function SetEntityRelation(source, target, relation)
    if (!IsValid(source) or !IsValid(target) or source == target) then return false end

    if (source:IsNPC() and isfunction(source.AddEntityRelationship)) then
        local dispositions = {
            ALLY = D_LI, FRIENDLY = D_LI, NEUTRAL = D_NU,
            HOSTILE = D_HT, ENEMY = D_HT
        }
        source:AddEntityRelationship(target, dispositions[relation] or D_NU, 99)
        return true
    end

    local adapter = source.SLP_SetFactionRelationship or source.SetFactionRelationship
    if (isfunction(adapter)) then
        adapter(source, target, relation)
        return true
    end

    return false
end

local function ApplyNPCRelationship(ent, other)
    if (!IsValid(ent) or !IsValid(other) or ent == other) then return false end
    local firstFaction = NF.GetEffectiveFaction(ent)
    local secondFaction = NF.GetEffectiveFaction(other)
    if (!firstFaction or !secondFaction) then return false end

    -- Relationship APIs are directional. Apply the matrix in both directions
    -- so both NPCs immediately receive their own attitude toward the other.
    local forward = REP.GetFactionRelation(firstFaction, secondFaction)
    local reverse = REP.GetFactionRelation(secondFaction, firstFaction)

    local firstApplied = SetEntityRelation(ent, other, forward)
    local secondApplied = SetEntityRelation(other, ent, reverse)
    return firstApplied or secondApplied
end

function NF.RecalculateEntity(ent)
    if (!IsValid(ent) or !NF.GetEffectiveFaction(ent)) then return end
    if (!IsSupportedAI(ent)) then
        if (!ent.SLPUnsupportedWarned) then
            ent.SLPUnsupportedWarned = true
            ErrorNoHalt("[SLP NPC Factions] Unsupported AI adapter for " .. ent:GetClass() .. ". Faction stored, AI unchanged.\\n")
        end
        return
    end

    for _, client in ipairs(player.GetAll()) do
        NF.ApplyRelationship(ent, client)
    end

    -- Apply faction relations between assigned NPCs/NextBots as well.
    for _, other in ipairs(ents.GetAll()) do
        if (IsValid(other) and other != ent and (other:IsNPC() or other:IsNextBot())) then
            ApplyNPCRelationship(ent, other)
        end
    end
end

function NF.RecalculateAll()
    for _, ent in ipairs(ents.GetAll()) do
        if (IsValid(ent) and (ent:IsNPC() or ent:IsNextBot())) then
            NF.RecalculateEntity(ent)
        end
    end
end

function NF.AssignEntity(ent, factionID)
    if (!IsValid(ent) or (!ent:IsNPC() and !ent:IsNextBot())) then return false, "target_not_ai" end
    if (factionID != nil and !NF.IsFactionID(factionID)) then return false, "invalid_faction" end
    ent.SLPFactionID = factionID
    ent.SLPUnsupportedWarned = nil
    NF.RecalculateEntity(ent)
    return true
end

function NF.AssignClass(class, factionID)
    if (!isstring(class) or class == "" or #class > 128) then return false, "invalid_class" end
    if (factionID != nil and !NF.IsFactionID(factionID)) then return false, "invalid_faction" end
    class = string.Trim(class)
    if (factionID) then
        sql.Query("REPLACE INTO slp_npc_class_factions (class, faction) VALUES (" .. sql.SQLStr(class) .. ", " .. sql.SQLStr(factionID) .. ")")
        NF.ClassAssignments[class] = factionID
    else
        sql.Query("DELETE FROM slp_npc_class_factions WHERE class = " .. sql.SQLStr(class))
        NF.ClassAssignments[class] = nil
    end
    for _, ent in ipairs(ents.FindByClass(class)) do NF.RecalculateEntity(ent) end
    return true
end

local function IsAdmin(client)
    return IsValid(client) and client:IsPlayer() and client:IsAdmin()
end

local function Notify(client, message)
    if (IsValid(client)) then client:ChatPrint("[SLP NPC] " .. message) end
end

local function GetAssignmentSource(ent)
    if (NF.IsFactionID(ent.SLPFactionID)) then return "entity" end
    if (NF.ClassAssignments[ent:GetClass()]) then return "class" end
    return "none"
end

net.Receive("SLP_NPCFaction_ToolAction", function(_, client)
    if (!IsAdmin(client)) then return end

    local action = net.ReadString()
    local mode = net.ReadString()
    local factionID = net.ReadString()
    local ent = net.ReadEntity()

    if (action != "assign" and action != "clear" and action != "inspect") then return end
    if (mode != "entity" and mode != "class") then return end
    if (!IsValid(ent) or (!ent:IsNPC() and !ent:IsNextBot())) then
        Notify(client, "Цель не является NPC или NextBot.")
        return
    end

    -- Prevent remote assignment by forged client messages.
    local aimed = client:GetEyeTrace().Entity
    if (aimed != ent or client:GetPos():DistToSqr(ent:GetPos()) > (300 * 300)) then
        Notify(client, "Нужно смотреть прямо на NPC в пределах досягаемости инструмента.")
        return
    end

    if (action == "inspect") then
        local faction = NF.GetEffectiveFaction(ent) or NF.NO_FACTION
        local source = GetAssignmentSource(ent)
        Notify(client, "Класс: " .. ent:GetClass() .. " | Фракция: " .. faction .. " | Источник: " .. source)
        return
    end

    if (action == "clear") then
        local ok, err
        if (mode == "class") then
            ok, err = NF.AssignClass(ent:GetClass(), nil)
        else
            ok, err = NF.AssignEntity(ent, nil)
        end
        if (!ok) then Notify(client, "Не удалось очистить назначение: " .. tostring(err)) return end
        Notify(client, mode == "class" and ("Назначение класса " .. ent:GetClass() .. " очищено.") or "Назначение этой сущности очищено.")
        return
    end

    if (!NF.IsFactionID(factionID)) then
        Notify(client, "Выбери корректную группировку в панели инструмента.")
        return
    end

    local ok, err
    if (mode == "class") then
        ok, err = NF.AssignClass(ent:GetClass(), factionID)
    else
        ok, err = NF.AssignEntity(ent, factionID)
    end
    if (!ok) then Notify(client, "Не удалось назначить фракцию: " .. tostring(err)) return end
    Notify(client, "Назначена фракция " .. factionID .. " (" .. mode .. ").")
end)

ix.command.Add("SLP_NPC_Faction", {
    description = "Назначить или посмотреть фракцию NPC/NextBot.",
    adminOnly = true,
    arguments = ix.type.text,
    OnRun = function(self, client, arguments)
        local input = string.Trim(table.concat(arguments, " "))
        local parts = string.Explode(" ", input)
        local action = string.lower(parts[1] or "")
        if (action == "inspect") then
            local ent = client:GetEyeTrace().Entity
            if (!IsValid(ent) or (!ent:IsNPC() and !ent:IsNextBot())) then
                return "Наведи прицел на NPC или NextBot."
            end
            return "Класс: " .. ent:GetClass() .. " | Фракция: " .. tostring(NF.GetEffectiveFaction(ent) or NF.NO_FACTION)
        end
        if (action == "entity" or action == "class") then
            local factionID = parts[2]
            if (factionID == "clear") then factionID = nil end
            if (factionID != nil and !NF.IsFactionID(factionID)) then
                return "Неизвестная фракция. Используй uniqueID фракции или clear."
            end
            local trEnt = client:GetEyeTrace().Entity
            if (!IsValid(trEnt) or (!trEnt:IsNPC() and !trEnt:IsNextBot())) then
                return "Наведи прицел на NPC или NextBot."
            end
            local ok, err
            if (action == "entity") then ok, err = NF.AssignEntity(trEnt, factionID)
            else ok, err = NF.AssignClass(trEnt:GetClass(), factionID) end
            return ok and "Назначение обновлено." or ("Ошибка: " .. tostring(err))
        end
        return "Использование: /slp_npc_faction inspect | entity <factionID|clear> | class <factionID|clear>"
    end
})

hook.Add("OnEntityCreated", "SLP_NPCFaction_ApplyClassOnSpawn", function(ent)
    timer.Simple(0, function()
        if (IsValid(ent) and NF.GetEffectiveFaction(ent)) then NF.RecalculateEntity(ent) end
    end)
end)

hook.Add("PlayerSpawn", "SLP_NPCFaction_RecalculateOnSpawn", function(client)
    timer.Simple(0, NF.RecalculateAll)
end)

hook.Add("SLP_ReputationChanged", "SLP_NPCFaction_RecalculateOnReputation", function()
    NF.RecalculateAll()
end)

hook.Add("CharacterLoaded", "SLP_NPCFaction_RecalculateOnCharacterLoad", function()
    timer.Simple(0, NF.RecalculateAll)
end)
