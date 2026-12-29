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
    local mode = self:GetClientInfo("mode")
    local factionID = self:GetClientInfo("faction")
    if (factionID == "") then factionID = nil end
    local ok
    if (mode == "class") then
        ok = SLP.NPCFactions.AssignClass(trace.Entity:GetClass(), factionID)
    else
        ok = SLP.NPCFactions.AssignEntity(trace.Entity, factionID)
    end
    if (ok) then
        self:GetOwner():ChatPrint("[SLP NPC] Назначена фракция " .. factionID .. " (" .. mode .. ").")
    end
    return ok
end

function TOOL:RightClick(trace)
    if (CLIENT) then return true end
    if (!IsValid(self:GetOwner()) or !self:GetOwner():IsAdmin()) then return false end
    if (!IsValid(trace.Entity) or (!trace.Entity:IsNPC() and !trace.Entity:IsNextBot())) then return false end
    local ok = SLP.NPCFactions.AssignEntity(trace.Entity, nil)
    if (ok) then self:GetOwner():ChatPrint("[SLP NPC] Назначение сущности очищено.") end
    return ok
end

function TOOL:Reload(trace)
    if (CLIENT) then return true end
    if (!IsValid(trace.Entity)) then return false end
    self:GetOwner():ChatPrint("[SLP NPC] " .. trace.Entity:GetClass() .. " / " .. tostring(SLP.NPCFactions.GetEffectiveFaction(trace.Entity) or "NO_FACTION"))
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
        combo:AddChoice("Очистить назначение класса (через команду)", "")
    for _, factionID in ipairs(factions) do combo:AddChoice(factionID, factionID) end
        panel:Help("Для очистки назначения класса используй /slpnpcfaction class clear, наведя прицел на сущность нужного класса.")
    end
end
