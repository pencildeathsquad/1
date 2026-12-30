-- S.T.A.L.K.E.R. the Local Project
-- Server-persistent mutant class metadata.

if (!SERVER) then return end

local M = SLP.Mutants
if (!M) then return end

M.ClassAssignments = M.ClassAssignments or {}

sql.Query([[
    CREATE TABLE IF NOT EXISTS slp_mutant_class_assignments (
        class TEXT PRIMARY KEY NOT NULL,
        mutant_class TEXT NOT NULL
    )
]])

local rows = sql.Query("SELECT class, mutant_class FROM slp_mutant_class_assignments")
if (istable(rows)) then
    for _, row in ipairs(rows) do
        if (isstring(row.class) and M.IsClassID(row.mutant_class)) then
            M.ClassAssignments[row.class] = row.mutant_class
        end
    end
end

function M.GetMutantClass(ent)
    if (!IsValid(ent) or !ent:IsNPC()) then return nil end
    if (M.IsClassID(ent.SLPMutantClass)) then return ent.SLPMutantClass end
    return M.ClassAssignments[ent:GetClass()]
end

function M.AssignEntity(ent, mutantClass)
    if (!IsValid(ent) or !ent:IsNPC()) then return false, "invalid_npc" end
    if (mutantClass != nil and !M.IsClassID(mutantClass)) then return false, "invalid_mutant_class" end
    ent.SLPMutantClass = mutantClass
    ent.SLPMutantClassIndividual = mutantClass != nil
    return true
end

function M.AssignClass(class, mutantClass)
    if (!isstring(class) or class == "" or #class > 128) then return false, "invalid_class" end
    if (mutantClass != nil and !M.IsClassID(mutantClass)) then return false, "invalid_mutant_class" end

    class = string.Trim(class)
    if (mutantClass) then
        local query = "REPLACE INTO slp_mutant_class_assignments (class, mutant_class) VALUES (" ..
            sql.SQLStr(class) .. ", " .. sql.SQLStr(mutantClass) .. ")"
        if (sql.Query(query) == false) then return false, "database_error" end
        M.ClassAssignments[class] = mutantClass
    else
        local query = "DELETE FROM slp_mutant_class_assignments WHERE class = " .. sql.SQLStr(class)
        if (sql.Query(query) == false) then return false, "database_error" end
        M.ClassAssignments[class] = nil
    end

    for _, ent in ipairs(ents.FindByClass(class)) do
        if (IsValid(ent) and ent:IsNPC() and !ent.SLPMutantClassIndividual) then
            ent.SLPMutantClass = mutantClass
        end
    end
    return true
end

hook.Add("OnEntityCreated", "SLP_Mutants_ApplyClassOnSpawn", function(ent)
    timer.Simple(0, function()
        if (!IsValid(ent) or !ent:IsNPC()) then return end
        if (ent.SLPMutantClassIndividual) then return end
        ent.SLPMutantClass = M.ClassAssignments[ent:GetClass()]
    end)
end)

print("[SLP Mutants] Persistent mutant classification loaded.")
