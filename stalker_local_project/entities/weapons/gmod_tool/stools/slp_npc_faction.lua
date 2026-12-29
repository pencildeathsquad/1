TOOL.Category = "S.T.A.L.K.E.R."
TOOL.Name = "Фракция NPC"
TOOL.Command = nil
TOOL.ConfigName = ""

TOOL.ClientConVar = {
    mode = "entity",
    faction = "singles"
}

local factions = {
    { "Одиночки", "singles" },
    { "Бандиты", "bandits" },
    { "Ренегаты", "renegades" },
    { "Монолит", "monolith" },
    { "ОКСОП (армия)", "oksoop" },
    { "Долг", "dolg" },
    { "Свобода", "freedom" },
    { "Чистое Небо", "clear_sky" },
    { "Тёмное Небо", "dark_sky" },
    { "Грех", "sin" },
    { "Наёмники", "mercenaries" },
    { "Неизвестные", "unknown" }
}

local function SendToolAction(tool, action, trace)
    if (!IsValid(trace.Entity) or (!trace.Entity:IsNPC() and !trace.Entity:IsNextBot())) then
        return false
    end

    net.Start("SLP_NPCFaction_ToolAction")
        net.WriteString(action)
        net.WriteString(tool:GetClientInfo("mode"))
        net.WriteString(tool:GetClientInfo("faction"))
        net.WriteEntity(trace.Entity)
    net.SendToServer()

    return true
end

function TOOL:LeftClick(trace)
    if (CLIENT) then return SendToolAction(self, "assign", trace) end
    return true
end

function TOOL:RightClick(trace)
    if (CLIENT) then return SendToolAction(self, "clear", trace) end
    return true
end

function TOOL:Reload(trace)
    if (CLIENT) then return SendToolAction(self, "inspect", trace) end
    return true
end

if (CLIENT) then
    language.Add("tool.slp_npc_faction.name", "Фракция NPC")
    language.Add("tool.slp_npc_faction.desc", "Назначение фракций NPC и NextBot.")
    language.Add("tool.slp_npc_faction.0", "ЛКМ: назначить | ПКМ: снять назначение в выбранном режиме | R: информация")

    function TOOL.BuildCPanel(panel)
        panel:Help("Назначение фракции NPC или NextBot. Администраторский инструмент.")

        local mode = panel:ComboBox("Режим назначения", "slp_npc_faction_mode")
        mode:AddChoice("Только выбранная сущность", "entity")
        mode:AddChoice("Весь класс сущностей", "class")

        local faction = panel:ComboBox("Группировка", "slp_npc_faction_faction")
        for _, entry in ipairs(factions) do
            faction:AddChoice(entry[1], entry[2])
        end

        panel:Help("ЛКМ — назначить выбранную группировку. ПКМ — очистить назначение в выбранном режиме. R — показать класс, назначение и источник.")
        panel:Help("Назначение класса сохраняется между перезапусками. Назначение отдельной сущности действует до её удаления.")
    end
end
