TOOL.Category = "S.T.A.L.K.E.R."
TOOL.Name = "NPC Faction"
TOOL.Command = nil
TOOL.ConfigName = ""

TOOL.ClientConVar = {
    mode = "entity",
    faction = "singles"
}

local factions = {
    "singles", "bandits", "renegades", "monolith", "oksoop", "dolg",
    "freedom", "clear_sky", "dark_sky", "sin", "mercenaries", "unknown"
}

function TOOL:LeftClick(trace)
    if (CLIENT) then return true end
    if (!IsValid(self:GetOwner()) or !self:GetOwner():IsAdmin()) then return false end
    if (!IsValid(trace.Entity) or (!trace.Entity:IsNPC() and !trace.Entity:IsNextBot())) then return false end
    net.Start("SLP_NPCFaction_ToolAssign")
        net.WriteString(self:GetClientInfo("mode"))
        net.WriteString(self:GetClientInfo("faction"))
    net.Send(self:GetOwner())
    return true
end

function TOOL:RightClick(trace)
    if (CLIENT) then return true end
    if (!IsValid(self:GetOwner()) or !self:GetOwner():IsAdmin()) then return false end
    if (!IsValid(trace.Entity) or (!trace.Entity:IsNPC() and !trace.Entity:IsNextBot())) then return false end
    trace.Entity.SLPFactionID = nil
    return true
end

function TOOL:Reload(trace)
    if (CLIENT) then return true end
    if (!IsValid(trace.Entity)) then return false end
    self:GetOwner():ChatPrint("[SLP NPC] " .. trace.Entity:GetClass() .. " / " .. tostring(trace.Entity.SLPFactionID or "NO_FACTION"))
    return true
end

if (CLIENT) then
    language.Add("tool.slp_npc_faction.name", "NPC Faction")
    language.Add("tool.slp_npc_faction.desc", "Назначение фракций NPC и NextBot.")
    language.Add("tool.slp_npc_faction.0", "ЛКМ: назначить | ПКМ: снять назначение сущности | R: информация")
    function TOOL.BuildCPanel(panel)
        panel:Help("Назначение применяется к одному NPC или ко всему классу.")
        panel:ComboBox("Режим назначения", "slp_npc_faction_mode")
        panel:AddControl("ComboBox", {
            Label = "Режим",
            MenuButton = 0,
            Options = { ["Только этот NPC"] = { slp_npc_faction_mode = "entity" }, ["Весь класс"] = { slp_npc_faction_mode = "class" } },
            CVars = {"slp_npc_faction_mode"}
        })
        local combo = panel:ComboBox("Фракция", "slp_npc_faction_faction")
        for _, factionID in ipairs(factions) do combo:AddChoice(factionID, factionID) end
        panel:Help("Для очистки назначения класса используй /slpnpcfaction class clear, наведя прицел на сущность нужного класса.")
    end
end
