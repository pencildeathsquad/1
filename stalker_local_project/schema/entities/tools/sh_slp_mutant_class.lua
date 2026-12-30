-- S.T.A.L.K.E.R. the Local Project
-- Helix-native Toolgun tool for classifying NPCs as mutants.
-- Classification is independent of faction, reputation and AI disposition.

TOOL.Category = "S.T.A.L.K.E.R."
TOOL.Name = "Класс мутанта"
TOOL.Tab = "Main"
TOOL.AddToMenu = true
TOOL.Command = nil
TOOL.ConfigName = ""

TOOL.ClientConVar = {
    mode = "class",
    mutant_class = "slp_mutant_light"
}

if (CLIENT) then
    CreateClientConVar("slp_mutant_class_mode", "class", true, true, "Mutant classification scope")
    CreateClientConVar("slp_mutant_class_mutant_class", "slp_mutant_light", true, true, "Mutant class")
end

local OPTIONS = {
    {"Мутант (лёгкий) — 2.5 XP", "slp_mutant_light"},
    {"Мутант (средний) — 5 XP", "slp_mutant_medium"},
    {"Мутант (сложный) — 10 XP", "slp_mutant_heavy"}
}

function TOOL:ReleaseGhostEntity()
    local ghost = self.GhostEntity
    if (IsValid(ghost)) then ghost:Remove() end
    self.GhostEntity = nil
end

function TOOL:Think()
    self:ReleaseGhostEntity()
end

function TOOL:UpdateData() end
function TOOL:DrawHUD() end
function TOOL:FreezeMovement() return false end
function TOOL:GetStage() return self.Stage or 0 end
function TOOL:ClearObjects()
    self.Objects = {}
    self.Stage = 0
end

function TOOL:GetHelpText()
    return "ЛКМ — назначить класс мутанта; ПКМ — снять назначение; R — информация."
end

local function IsTarget(ent)
    return IsValid(ent) and ent:IsNPC()
end

local function IsAdminOwner(tool)
    local owner = tool:GetOwner()
    return IsValid(owner) and owner:IsPlayer() and owner:IsAdmin(), owner
end

local function Notify(owner, message)
    if (IsValid(owner)) then owner:ChatPrint("[SLP Мутанты] " .. message) end
end

local function PerformAction(tool, action, trace)
    if (CLIENT) then return IsTarget(trace.Entity) end

    local allowed, owner = IsAdminOwner(tool)
    if (!allowed) then return false end

    local ent = trace.Entity
    if (!IsTarget(ent)) then
        Notify(owner, "Наведи прицел на NPC.")
        return false
    end

    if (owner:GetPos():DistToSqr(ent:GetPos()) > (300 * 300)) then
        Notify(owner, "NPC находится слишком далеко.")
        return false
    end

    local M = SLP and SLP.Mutants
    if (!M) then return false end

    local mode = tool:GetClientInfo("mode")
    if (mode != "entity" and mode != "class") then return false end

    if (action == "inspect") then
        local mutantClass = M.GetMutantClass(ent)
        local info = M.GetClassInfo(mutantClass)
        Notify(owner, "NPC: " .. ent:GetClass() .. " | Класс мутанта: " .. (info and info.name or "не назначен"))
        return true
    end

    local mutantClass
    if (action != "clear") then
        mutantClass = tool:GetClientInfo("mutant_class")
        if (!M.IsClassID(mutantClass)) then return false end
    end

    local ok
    if (mode == "class") then
        ok = M.AssignClass(ent:GetClass(), mutantClass)
    else
        ok = M.AssignEntity(ent, mutantClass)
    end

    if (!ok) then
        Notify(owner, "Не удалось изменить классификацию NPC.")
        return false
    end

    if (action == "clear") then
        Notify(owner, mode == "class" and "Классификация класса NPC снята." or "Классификация этого NPC снята.")
    else
        local info = M.GetClassInfo(mutantClass)
        Notify(owner, "Назначено: " .. (info and info.name or mutantClass) .. (mode == "class" and " для всего класса NPC." or " для этого NPC."))
    end
    return true
end

function TOOL:LeftClick(trace) return PerformAction(self, "assign", trace) end
function TOOL:RightClick(trace) return PerformAction(self, "clear", trace) end
function TOOL:Reload(trace) return PerformAction(self, "inspect", trace) end

if (CLIENT) then
    language.Add("tool.slp_mutant_class.name", "Класс мутанта")
    language.Add("tool.slp_mutant_class.desc", "Классификация NPC для системы рангов.")
    language.Add("tool.slp_mutant_class.0", "ЛКМ — назначить | ПКМ — снять | R — информация")

    TOOL.BuildCPanel = function(panel)
        panel:Help("КЛАССИФИКАЦИЯ МУТАНТОВ")
        panel:Help("Классификация не меняет группировку, отношения или поведение NPC.")

        panel:Help("ОБЛАСТЬ НАЗНАЧЕНИЯ")
        local modeBox = vgui.Create("DComboBox", panel)
        modeBox:SetTall(26)
        modeBox:SetValue("Весь класс NPC (сохраняется)")
        modeBox:AddChoice("Только этот NPC", "entity")
        modeBox:AddChoice("Весь класс NPC (сохраняется)", "class")
        modeBox.OnSelect = function(_, _, _, data)
            RunConsoleCommand("slp_mutant_class_mode", data or "class")
        end
        panel:AddItem(modeBox)

        panel:Help("КЛАСС МУТАНТА")
        local classBox = vgui.Create("DComboBox", panel)
        classBox:SetTall(26)
        classBox:SetValue(OPTIONS[1][1])
        for _, option in ipairs(OPTIONS) do
            classBox:AddChoice(option[1], option[2])
        end
        classBox.OnSelect = function(_, _, _, data)
            RunConsoleCommand("slp_mutant_class_mutant_class", data or "slp_mutant_light")
        end
        panel:AddItem(classBox)

        panel:Help("ЛКМ — назначить выбранный класс.")
        panel:Help("ПКМ — снять классификацию в выбранной области.")
        panel:Help("R — посмотреть текущую классификацию.")
    end
end

MsgN("[SLP Mutants] Helix mutant tool file included.")
