-- S.T.A.L.K.E.R. the Local Project
-- Mutant classification: independent metadata; never changes NPC faction or AI disposition.

SLP = SLP or {}
SLP.Mutants = SLP.Mutants or {}
local M = SLP.Mutants

M.CLASS_LIGHT = "slp_mutant_light"
M.CLASS_MEDIUM = "slp_mutant_medium"
M.CLASS_HEAVY = "slp_mutant_heavy"

M.Classes = {
    {id = M.CLASS_LIGHT, name = "Мутант (лёгкий)", xp = 2.5},
    {id = M.CLASS_MEDIUM, name = "Мутант (средний)", xp = 5},
    {id = M.CLASS_HEAVY, name = "Мутант (сложный)", xp = 10}
}

M.BaseNPCXP = 2.5
M.DataTable = "slp_mutant_class_assignments"

function M.IsClassID(classID)
    for _, info in ipairs(M.Classes) do
        if (info.id == classID) then return true end
    end
    return false
end

function M.GetClassInfo(classID)
    for _, info in ipairs(M.Classes) do
        if (info.id == classID) then return info end
    end
end
