-- S.T.A.L.K.E.R. the Local Project
-- Helix-native NPC faction management tool.
-- Loaded by ix.plugin.LoadEntities from schema/entities/tools/.

TOOL.Category = "S.T.A.L.K.E.R."
TOOL.Name = "Фракция NPC"
TOOL.Tab = "Utilities"
TOOL.Command = nil
TOOL.ConfigName = ""

TOOL.ClientConVar = {
    mode = "entity",
    faction = "singles"
}

local FACTIONS = {
    {"Одиночки", "singles"},
    {"Бандиты", "bandits"},
    {"Ренегаты", "renegades"},
    {"Монолит", "monolith"},
    {"ОКСОП — армия", "oksoop"},
    {"Долг", "dolg"},
    {"Свобода", "freedom"},
    {"Чистое Небо", "clear_sky"},
    {"Тёмное Небо", "dark_sky"},
    {"Грех", "sin"},
    {"Наёмники", "mercenaries"},
    {"Неизвестные", "unknown"}
}

-- Helix's tool meta calls this from Think/Deploy/Holster.
-- This tool does not create ghost props, but the method must exist.
function TOOL:ReleaseGhostEntity()
    local ghost = self.GhostEntity

    if (IsValid(ghost)) then
        ghost:Remove()
    end

    self.GhostEntity = nil
end

function TOOL:Think()
    self:ReleaseGhostEntity()
end

-- Helix's lightweight tool meta does not include all methods expected by
-- Sandbox's gmod_tool SWEP. Supply the harmless defaults this tool needs.
function TOOL:UpdateData()
    -- This tool has no staged object data.
end

function TOOL:DrawHUD()
    -- Help is provided by the standard Toolgun header.
end

function TOOL:FreezeMovement()
    return false
end

function TOOL:GetHelpText()
    return "ЛКМ — назначить фракцию; ПКМ — снять; R — информация."
end

function TOOL:GetStage()
    return self.Stage or 0
end

function TOOL:ClearObjects()
    self.Objects = {}
    self.Stage = 0
end

local function IsValidTarget(ent)
    return IsValid(ent) and (ent:IsNPC() or ent:IsNextBot())
end

local function SendAction(tool, action, trace)
    if (!IsValidTarget(trace.Entity)) then return false end

    net.Start("SLP_NPCFaction_ToolAction")
        net.WriteString(action)
        net.WriteString(tool:GetClientInfo("mode"))
        net.WriteString(tool:GetClientInfo("faction"))
        net.WriteEntity(trace.Entity)
    net.SendToServer()

    return true
end

function TOOL:LeftClick(trace)
    if (CLIENT) then return SendAction(self, "assign", trace) end
    return IsValidTarget(trace.Entity)
end

function TOOL:RightClick(trace)
    if (CLIENT) then return SendAction(self, "clear", trace) end
    return IsValidTarget(trace.Entity)
end

function TOOL:Reload(trace)
    if (CLIENT) then return SendAction(self, "inspect", trace) end
    return IsValidTarget(trace.Entity)
end

if (CLIENT) then
    language.Add("tool.slp_npc_faction.name", "Фракция NPC")
    language.Add("tool.slp_npc_faction.desc", "Назначение фракций NPC и NextBot.")
    language.Add("tool.slp_npc_faction.0", "ЛКМ — назначить | ПКМ — снять | R — информация")

    function TOOL.BuildCPanel(panel)
        panel:ClearControls()
        panel:Help("УПРАВЛЕНИЕ ФРАКЦИЯМИ NPC")
        panel:Help("Назначай группировку конкретному NPC или всем сущностям его класса.")

        local mode = panel:ComboBox("Область назначения", "slp_npc_faction_mode")
        mode:AddChoice("Только этот NPC", "entity")
        mode:AddChoice("Весь класс NPC", "class")

        local faction = panel:ComboBox("Группировка", "slp_npc_faction_faction")
        for _, entry in ipairs(FACTIONS) do
            faction:AddChoice(entry[1], entry[2])
        end

        panel:Help("ЛКМ — применить выбранную группировку.")
        panel:Help("ПКМ — удалить назначение в выбранной области.")
        panel:Help("R — показать класс, эффективную фракцию и источник назначения.")
        panel:Help("Назначение класса сохраняется между перезапусками карты.")
        panel:Help("Назначение конкретной сущности действует до её удаления.")
        panel:Help("Важно: для NextBot реакция ИИ зависит от поддержки адаптера его аддона.")
    end
end

MsgN("[SLP NPC Faction] Helix tool file included.")
