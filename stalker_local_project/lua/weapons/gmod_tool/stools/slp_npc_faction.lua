TOOL.Category = "S.T.A.L.K.E.R."
TOOL.Name = "Фракция NPC"
TOOL.Tab = "Utilities"
TOOL.Command = nil
TOOL.ConfigName = ""

MsgN("[SLP NPC Faction] Stool file loaded on " .. (SERVER and "server" or "client") .. " realm.")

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
        panel:Help("НАЗНАЧЕНИЕ ФРАКЦИИ NPC / NEXTBOT")
        panel:Help("Выбери режим и группировку ниже. После этого наведи Toolgun на NPC.")

        -- Use the standard Sandbox AddControl API. It binds the menu directly
        -- to the stool client convars and does not depend on DForm:ComboBox.
        panel:AddControl("ComboBox", {
            Label = "Режим назначения",
            MenuButton = 0,
            Options = {
                ["Только выбранная сущность"] = {
                    slp_npc_faction_mode = "entity"
                },
                ["Весь класс сущностей"] = {
                    slp_npc_faction_mode = "class"
                }
            },
            CVars = { "slp_npc_faction_mode" }
        })

        local factionOptions = {}
        for _, entry in ipairs(factions) do
            factionOptions[entry[1]] = {
                slp_npc_faction_faction = entry[2]
            }
        end

        panel:AddControl("ComboBox", {
            Label = "Группировка",
            MenuButton = 0,
            Options = factionOptions,
            CVars = { "slp_npc_faction_faction" }
        })

        panel:Help("ЛКМ — назначить выбранную группировку.")
        panel:Help("ПКМ — снять назначение в выбранном режиме.")
        panel:Help("R — вывести в чат класс NPC, эффективную фракцию и источник назначения.")
        panel:Help("Режим «Весь класс» сохраняется между перезапусками. Режим «Только выбранная сущность» действует до удаления NPC.")
    end
end
