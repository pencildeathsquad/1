-- S.T.A.L.K.E.R. the Local Project — PDA shell (revamp foundation)
-- Client-only Derma interface. Gameplay data providers are intentionally separate.
if not CLIENT then return end

local C = {
    bg = Color(12, 16, 13, 250),
    shell = Color(25, 32, 25, 255),
    panel = Color(18, 25, 20, 255),
    panelHi = Color(37, 49, 37, 255),
    line = Color(105, 126, 83, 220),
    text = Color(220, 224, 207),
    muted = Color(142, 155, 128),
    accent = Color(174, 197, 119),
    green = Color(110, 196, 100),
    warning = Color(202, 166, 91)
}

surface.CreateFont("slpPDA_Title", {font = "Roboto Condensed", size = 25, weight = 900, extended = true})
surface.CreateFont("slpPDA_Tab", {font = "Roboto Condensed", size = 16, weight = 800, extended = true})
surface.CreateFont("slpPDA_Body", {font = "Roboto", size = 17, weight = 500, extended = true})
surface.CreateFont("slpPDA_Mono", {font = "Roboto Mono", size = 12, weight = 600, extended = true})

local TABS = {
    {id = "map", label = "КАРТА", title = "КАРТА ЗОНЫ", note = "Картографический модуль подготовлен к подключению игровых данных."},
    {id = "board", label = "ОБЪЯВЛЕНИЯ", title = "ДОСКА ОБЪЯВЛЕНИЙ", note = "Здесь будут отображаться задания, заявки и объявления игроков."},
    {id = "stats", label = "СТАТИСТИКА", title = "СТАТИСТИКА", note = "Личные показатели персонажа и статистика пребывания в Зоне."},
    {id = "relations", label = "ОТНОШЕНИЯ", title = "ОТНОШЕНИЯ ГРУППИРОВОК", note = "Репутация и отношение группировок к вашему персонажу."},
    {id = "contacts", label = "КОНТАКТЫ", title = "КОНТАКТЫ", note = "Список известных персонажей и доступных контактов."},
    {id = "guide", label = "СПРАВОЧНИК", title = "СПРАВОЧНИК ЗОНЫ", note = "Архив материалов, заметок и обнаруженных объектов."},
    {id = "radio", label = "РАДИО", title = "РАДИОЭФИР", note = "Радиомодуль. Источники и каналы связи будут подключены отдельно."},
    {id = "messages", label = "СООБЩЕНИЯ", title = "СООБЩЕНИЯ", note = "Личные сообщения и системные уведомления."}
}

local function DrawPDAFrame(w, h)
    surface.SetDrawColor(C.shell)
    surface.DrawRect(0, 0, w, h)
    surface.SetDrawColor(7, 10, 8, 255)
    surface.DrawOutlinedRect(0, 0, w, h, 5)
    surface.SetDrawColor(C.line)
    surface.DrawOutlinedRect(7, 7, w - 14, h - 14, 1)
    surface.SetDrawColor(10, 15, 11, 255)
    surface.DrawRect(13, 13, w - 26, 48)
    draw.SimpleText("S.T.A.L.K.E.R. // FIELD PDA", "slpPDA_Title", 27, 37, C.text, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    draw.SimpleText("LOCAL PROJECT  •  BUILD 01", "slpPDA_Mono", w - 26, 37, C.accent, TEXT_ALIGN_RIGHT, TEXT_ALIGN_CENTER)
    local pulse = 0.5 + 0.5 * math.sin(RealTime() * 2.7)
    surface.SetDrawColor(95, 220, 105, 100 + pulse * 140)
    surface.DrawRect(w - 18, 20, 5, 5)
end

local function OpenPDA()
    if IsValid(ix.gui.slpPDA) then
        ix.gui.slpPDA:Remove()
    end

    local frame = vgui.Create("DFrame")
    ix.gui.slpPDA = frame
    frame:SetSize(math.min(ScrW() - 70, 1120), math.min(ScrH() - 70, 720))
    frame:Center()
    frame:SetTitle("")
    frame:ShowCloseButton(false)
    frame:SetDraggable(true)
    frame:MakePopup()
    frame.Paint = function(_, w, h) DrawPDAFrame(w, h) end

    local close = frame:Add("DButton")
    close:SetText("×")
    close:SetFont("slpPDA_Title")
    close:SetTextColor(C.text)
    close:SetSize(34, 30)
    close:SetPos(frame:GetWide() - 48, 20)
    close.Paint = function(btn, w, h)
        surface.SetDrawColor(btn:IsHovered() and Color(105, 49, 39) or Color(42, 48, 39))
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end
    close.DoClick = function() frame:Close() end

    local nav = frame:Add("DPanel")
    nav:SetPos(18, 76)
    nav:SetSize(174, frame:GetTall() - 112)
    nav.Paint = function(_, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
        draw.SimpleText("МОДУЛИ", "slpPDA_Mono", 13, 16, C.accent, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
    end

    local content = frame:Add("DPanel")
    content:SetPos(204, 76)
    content:SetSize(frame:GetWide() - 222, frame:GetTall() - 112)
    content.Paint = function(_, w, h)
        surface.SetDrawColor(C.panel)
        surface.DrawRect(0, 0, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawOutlinedRect(0, 0, w, h, 1)
    end

    local current = "map"
    local title = content:Add("DLabel")
    title:SetPos(24, 22)
    title:SetSize(content:GetWide() - 48, 36)
    title:SetFont("slpPDA_Title")
    title:SetTextColor(C.accent)

    local separator = content:Add("DPanel")
    separator:SetPos(24, 64)
    separator:SetSize(content:GetWide() - 48, 1)
    separator.Paint = function(_, w, h)
        surface.SetDrawColor(C.line)
        surface.DrawRect(0, 0, w, h)
    end

    local description = content:Add("DLabel")
    description:SetPos(26, 88)
    description:SetSize(content:GetWide() - 52, 72)
    description:SetFont("slpPDA_Body")
    description:SetTextColor(C.text)
    description:SetWrap(true)
    description:SetAutoStretchVertical(false)

    local state = content:Add("DLabel")
    state:SetPos(26, content:GetTall() - 42)
    state:SetSize(content:GetWide() - 52, 22)
    state:SetFont("slpPDA_Mono")
    state:SetTextColor(C.muted)
    state:SetText("MODULE STATUS: STANDBY  //  DATA PROVIDER NOT CONNECTED")

    local buttons = {}
    local function SelectTab(id)
        current = id
        for _, tab in ipairs(TABS) do
            local btn = buttons[tab.id]
            if IsValid(btn) then btn:SetSelected(tab.id == current) end
            if tab.id == current then
                title:SetText(tab.title)
                description:SetText(tab.note)
            end
        end
    end

    for i, tab in ipairs(TABS) do
        local btn = nav:Add("DButton")
        buttons[tab.id] = btn
        btn:SetText("")
        btn:SetPos(8, 38 + (i - 1) * 43)
        btn:SetSize(nav:GetWide() - 16, 37)
        btn:SetSelected(false)
        btn.Paint = function(pnl, w, h)
            local active = current == tab.id
            surface.SetDrawColor(active and C.panelHi or (pnl:IsHovered() and Color(30, 40, 31) or C.panel))
            surface.DrawRect(0, 0, w, h)
            surface.SetDrawColor(active and C.accent or C.line)
            surface.DrawRect(0, 0, 3, h)
            draw.SimpleText(tab.label, "slpPDA_Tab", 12, h / 2, active and C.text or C.muted, TEXT_ALIGN_LEFT, TEXT_ALIGN_CENTER)
        end
        btn.DoClick = function() SelectTab(tab.id) end
    end

    SelectTab("map")
    frame.OnKeyCodePressed = function(pnl, key)
        if key == KEY_ESCAPE then pnl:Close() end
    end
end

concommand.Add("slp_pda", OpenPDA)

hook.Add("OnPlayerChat", "SLP_OpenPDAChatCommand", function(ply, message)
    if ply ~= LocalPlayer() then return end
    local command = string.Trim(string.lower(message or ""))
    if command == "/pda" or command == "!pda" then
        OpenPDA()
        return true
    end
end)
