-- S.T.A.L.K.E.R. the Local Project
-- Helix-native NPC faction management tool.
-- Loaded by ix.plugin.LoadEntities from schema/entities/tools/.

TOOL.Category = "S.T.A.L.K.E.R."
TOOL.Name = "Фракция NPC"
TOOL.Tab = "Main"
TOOL.AddToMenu = true
TOOL.Command = nil
TOOL.ConfigName = ""

TOOL.ClientConVar = {
    mode = "entity",
    faction = "singles"
}

-- Helix registers tools before including their schema file, so its initial
-- CreateConVars() call cannot see ClientConVar above. Register the userinfo
-- convars explicitly on the client after this file has been included.
if (CLIENT) then
    CreateClientConVar("slp_npc_faction_mode", "entity", true, true, "NPC faction assignment scope")
    CreateClientConVar("slp_npc_faction_faction", "singles", true, true, "NPC faction ID")
end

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

local function IsAdminOwner(tool)
    local owner = tool:GetOwner()
    return IsValid(owner) and owner:IsPlayer() and owner:IsAdmin(), owner
end

local function Notify(owner, message)
    if (IsValid(owner)) then
        owner:ChatPrint("[SLP NPC] " .. message)
    end
end

local function PerformAction(tool, action, trace)
    if (CLIENT) then
        -- Sandbox predicts the click on the client and executes it on the server.
        return IsValidTarget(trace.Entity)
    end

    local allowed, owner = IsAdminOwner(tool)
    if (!allowed) then return false end

    local ent = trace.Entity
    if (!IsValidTarget(ent)) then
        Notify(owner, "Наведи прицел на NPC или NextBot.")
        return false
    end

    if (owner:GetPos():DistToSqr(ent:GetPos()) > (300 * 300)) then
        Notify(owner, "NPC находится слишком далеко.")
        return false
    end

    local mode = tool:GetClientInfo("mode")
    local factionID = tool:GetClientInfo("faction")
    local NF = SLP and SLP.NPCFactions

    if (!NF) then
        Notify(owner, "Система фракций NPC не загружена.")
        return false
    end

    if (action == "inspect") then
        local faction = NF.GetEffectiveFaction(ent) or NF.NO_FACTION
        local source = "нет"
        if (NF.IsFactionID(ent.SLPFactionID)) then
            source = "сущность"
        elseif (NF.ClassAssignments[ent:GetClass()]) then
            source = "класс"
        end

        local playerFaction = NF.GetPlayerFactionID(owner) or "NO_CHARACTER_FACTION"
        local attitude = NF.GetDispositionForPlayer(faction, owner)
        local engineDisposition = "n/a"
        if (ent:IsNPC() and isfunction(ent.Disposition)) then
            local value = ent:Disposition(owner)
            local names = {[D_LI] = "D_LI", [D_NU] = "D_NU", [D_HT] = "D_HT", [D_FR] = "D_FR"}
            engineDisposition = names[value] or tostring(value)
        end

        Notify(owner, "Класс: " .. ent:GetClass() .. " | NPC: " .. faction .. " (" .. source .. ")")
        Notify(owner, "Твой персонаж: " .. playerFaction .. " | Расчётное отношение: " .. attitude .. " | ИИ: " .. engineDisposition)
        return true
    end

    if (mode != "entity" and mode != "class") then
        Notify(owner, "Некорректный режим назначения.")
        return false
    end

    if (action == "clear") then
        local ok, err
        if (mode == "class") then
            ok, err = NF.AssignClass(ent:GetClass(), nil)
        else
            ok, err = NF.AssignEntity(ent, nil)
        end
        Notify(owner, ok and "Назначение очищено." or ("Ошибка очистки: " .. tostring(err)))
        return ok
    end

    if (!NF.IsFactionID(factionID)) then
        Notify(owner, "Выбери группировку в панели инструмента.")
        return false
    end

    local ok, err
    if (mode == "class") then
        ok, err = NF.AssignClass(ent:GetClass(), factionID)
    else
        ok, err = NF.AssignEntity(ent, factionID)
    end

    Notify(owner, ok and ("Назначена группировка: " .. factionID .. ".") or ("Ошибка назначения: " .. tostring(err)))
    return ok
end

function TOOL:LeftClick(trace)
    return PerformAction(self, "assign", trace)
end

function TOOL:RightClick(trace)
    return PerformAction(self, "clear", trace)
end

function TOOL:Reload(trace)
    return PerformAction(self, "inspect", trace)
end

if (CLIENT) then
    language.Add("tool.slp_npc_faction.name", "Фракция NPC")
    language.Add("tool.slp_npc_faction.desc", "Назначение фракций NPC и NextBot.")
    language.Add("tool.slp_npc_faction.0", "ЛКМ — назначить | ПКМ — снять | R — информация")

    TOOL.BuildCPanel = function(panel)
        panel:Help("УПРАВЛЕНИЕ ФРАКЦИЯМИ NPC")
        panel:Help("Выбери режим назначения и группировку. Выбор применяется при следующем ЛКМ.")

        panel:Help("ОБЛАСТЬ НАЗНАЧЕНИЯ")
        local modeBox = vgui.Create("DComboBox", panel)
        modeBox:SetTall(26)
        modeBox:SetValue("Только этот NPC")
        modeBox:AddChoice("Только этот NPC", "entity")
        modeBox:AddChoice("Весь класс NPC", "class")
        modeBox.OnSelect = function(_, _, _, data)
            RunConsoleCommand("slp_npc_faction_mode", data or "entity")
        end
        panel:AddItem(modeBox)

        panel:Help("ГРУППИРОВКА")
        local factionBox = vgui.Create("DComboBox", panel)
        factionBox:SetTall(26)
        factionBox:SetValue("Одиночки")
        for _, entry in ipairs(FACTIONS) do
            factionBox:AddChoice(entry[1], entry[2])
        end
        factionBox.OnSelect = function(_, _, _, data)
            RunConsoleCommand("slp_npc_faction_faction", data or "singles")
        end
        panel:AddItem(factionBox)

        panel:Help("ЛКМ — назначить выбранную группировку.")
        panel:Help("ПКМ — удалить назначение в выбранной области.")
        panel:Help("R — показать класс, эффективную фракцию и источник назначения.")
        panel:Help("Назначение класса сохраняется между перезапусками карты.")
        panel:Help("Назначение конкретной сущности действует до её удаления.")
        panel:Help("Для NextBot реакция ИИ зависит от поддержки адаптера его аддона.")
    end
end

MsgN("[SLP NPC Faction] Helix tool file included.")
