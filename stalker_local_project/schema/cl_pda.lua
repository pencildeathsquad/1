-- S.T.A.L.K.E.R. the Local Project — FIELD PDA / phase 03
-- Client-only interface. Uses live Helix/GMod state; does not fake quest, map or reputation services.
if not CLIENT then return end

local C = {
    bg=Color(9,10,10,252), panel=Color(15,15,15,250), panel2=Color(24,24,24,250),
    panel3=Color(35,35,34,250), line=Color(76,76,73,225), text=Color(190,188,181),
    muted=Color(126,124,118), accent=Color(194,192,184), green=Color(132,151,102),
    warn=Color(177,145,94), red=Color(165,83,70), blue=Color(112,143,153)
}
local MAT_CASE=Material("stalker_local_project/pda_case_overlay","smooth")
local MAT_METAL=Material("stalker_local_project/pda_brushed_olive_metal","smooth")
surface.CreateFont("SLP_PDA_TITLE",{font="Roboto Condensed",size=32,weight=900,extended=true})
surface.CreateFont("SLP_PDA_TAB",{font="Roboto Condensed",size=19,weight=800,extended=true})
surface.CreateFont("SLP_PDA_BODY",{font="Roboto",size=17,weight=500,extended=true})
surface.CreateFont("SLP_PDA_SMALL",{font="Roboto Mono",size=13,weight=600,extended=true})
surface.CreateFont("SLP_PDA_BIG",{font="Roboto Condensed",size=36,weight=900,extended=true})

local TABS={
    {"КАРТА","map"},{"ОБЪЯВЛЕНИЯ","board"},{"СООБЩЕНИЯ","messages"},{"СТАТИСТИКА","stats"},
    {"ОТНОШЕНИЯ","relations"},{"КОНТАКТЫ","contacts"},{"СПРАВОЧНИК","guide"},
    {"АРХИВ СООБЩЕНИЙ","personal_archive"}
}
local SLP_PDA_SOUND_FILES = {
    draw = "gamemodes/stalker_local_project/sound/PDA/pda_draw.ogg",
    holster = "gamemodes/stalker_local_project/sound/PDA/pda_holster.ogg",
    button = "gamemodes/stalker_local_project/sound/PDA/pda_btn_press.ogg",
    quest = "gamemodes/stalker_local_project/sound/PDA/pda_quest.mp3",
    message = "gamemodes/stalker_local_project/sound/PDA/pda_message.mp3"
}
local activePDASounds = {}
local function SLP_PlayPDASound(kind)
    local path = SLP_PDA_SOUND_FILES[kind]
    if not path then return end
    local previous = activePDASounds[kind]
    if IsValid(previous) then previous:Stop() end
    sound.PlayFile(path, "noplay", function(channel, errorCode, errorText)
        if not IsValid(channel) then
            ErrorNoHalt("[SLP PDA] Не удалось воспроизвести " .. tostring(path) .. ": " .. tostring(errorText or errorCode) .. "\\n")
            return
        end
        activePDASounds[kind] = channel
        channel:SetVolume(kind == "button" and 0.55 or 0.8)
        channel:Play()
    end)
end
local voiceActive = {}
local notices = {}
local PDAData = {posts={},guide={},notes={},personalArchive={},canModerate=false}
-- Portable word wrapping: string.Wrap is not part of stock GMod Lua.
local function SLP_WrapText(font, text, maxWidth)
    text = tostring(text or "")
    maxWidth = math.max(40, tonumber(maxWidth) or 240)
    local lines = {}
    surface.SetFont(font)
    for paragraph in string.gmatch(text .. "\n", "(.-)\n") do
        if paragraph == "" then
            lines[#lines + 1] = ""
        else
            local line = ""
            for word in string.gmatch(paragraph, "%S+") do
                local candidate = line == "" and word or (line .. " " .. word)
                local width = surface.GetTextSize(candidate)
                if width > maxWidth and line ~= "" then
                    lines[#lines + 1] = line
                    line = word
                else
                    line = candidate
                end
            end
            if line ~= "" then lines[#lines + 1] = line end
        end
    end
    return lines
end

local function SLP_Click(fn)
    return function(...)
        SLP_PlayPDASound("button")
        if fn then return fn(...) end
    end
end

local function SLP_StyleEntry(entry)
    if not IsValid(entry) then return end
    entry:SetFont("SLP_PDA_BODY"); entry:SetTextColor(C.text); entry:SetCursorColor(C.accent)
    entry:SetHighlightColor(Color(118,118,112,180))
    entry.Paint=function(self,w,h)
        surface.SetDrawColor(self:HasFocus() and Color(34,34,32,255) or Color(9,9,9,255)); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(self:HasFocus() and C.accent or C.line); surface.DrawOutlinedRect(0,0,w,h,1)
        self:DrawTextEntryText(C.text,C.accent,C.accent)
    end
end
local function SLP_InputRequest(title,prompt,default,callback)
    local win=vgui.Create("DFrame"); win:SetSize(480,190); win:Center(); win:SetTitle(""); win:MakePopup(); win:ShowCloseButton(false)
    win.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h); surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,2)
        draw.SimpleText(title or "ТЕРМИНАЛ","SLP_PDA_TITLE",18,24,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.SimpleText(prompt or "ВВЕДИТЕ ДАННЫЕ","SLP_PDA_SMALL",20,62,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
    local entry=win:Add("DTextEntry"); entry:SetPos(18,82); entry:SetSize(444,34); entry:SetText(default or ""); SLP_StyleEntry(entry)
    local function addButton(label,x,fn)
        local b=win:Add("DButton"); b:SetText(label); b:SetFont("SLP_PDA_TAB"); b:SetTextColor(C.text); b:SetPos(x,137); b:SetSize(132,34)
        b.Paint=function(self,w,h) surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,w,h); surface.SetDrawColor(self:IsHovered() and C.accent or C.line); surface.DrawOutlinedRect(0,0,w,h,1) end
        b.DoClick=SLP_Click(fn)
    end
    addButton("ПОДТВЕРДИТЬ",180,function() local value=string.Trim(entry:GetValue() or ""); win:Close(); if callback then callback(value) end end)
    addButton("ОТМЕНА",324,function() win:Close() end)
    entry:RequestFocus(); entry:SelectAllText()
end

local function SLP_TextRequest(title,prompt,default,callback,maxChars)
    local win=vgui.Create("DFrame"); win:SetSize(560,316); win:Center(); win:SetTitle(""); win:MakePopup(); win:ShowCloseButton(false)
    win.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h); surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,2)
        draw.SimpleText(title or "ТЕРМИНАЛ","SLP_PDA_TITLE",18,24,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.SimpleText(prompt or "ТЕКСТОВОЕ СООБЩЕНИЕ","SLP_PDA_SMALL",20,56,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
    local entry=win:Add("DTextEntry"); entry:SetPos(18,76); entry:SetSize(524,164); entry:SetMultiline(true); entry:SetVerticalScrollbarEnabled(true); entry:SetText(default or ""); SLP_StyleEntry(entry)
    local counter
    if maxChars then
        counter=win:Add("DLabel"); counter:SetPos(382,244); counter:SetSize(160,16); counter:SetFont("SLP_PDA_SMALL"); counter:SetTextColor(C.muted); counter:SetContentAlignment(6)
        local function updateCount()
            local value=entry:GetValue() or ""
            local length=utf8.len(value) or #value
            if length>maxChars and not entry.slpTrimming then
                entry.slpTrimming=true
                entry:SetText(utf8.sub(value,1,maxChars))
                entry:SetCaretPos(#entry:GetValue())
                entry.slpTrimming=false
                value=entry:GetValue() or ""; length=utf8.len(value) or #value
            end
            counter:SetText(length.." / "..maxChars)
        end
        entry.OnChange=updateCount
        updateCount()
    end
    local function addButton(label,x,fn)
        local b=win:Add("DButton"); b:SetText(label); b:SetFont("SLP_PDA_TAB"); b:SetTextColor(C.text); b:SetPos(x,270); b:SetSize(132,30)
        b.Paint=function(self,w,h) surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,w,h); surface.SetDrawColor(self:IsHovered() and C.accent or C.line); surface.DrawOutlinedRect(0,0,w,h,1) end
        b.DoClick=SLP_Click(fn)
    end
    addButton("ПОДТВЕРДИТЬ",180,function() local value=string.Trim(entry:GetValue() or ""); win:Close(); if callback then callback(value) end end)
    addButton("ОТМЕНА",324,function() win:Close() end)
    entry:RequestFocus()
end
local function SLP_Confirm(message,title,yesLabel,yesFn,noLabel,noFn)
    local win=vgui.Create("DFrame"); win:SetSize(440,164); win:Center(); win:SetTitle(""); win:MakePopup(); win:ShowCloseButton(false)
    win.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h); surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,2)
        draw.SimpleText(title or "ПОДТВЕРЖДЕНИЕ","SLP_PDA_TITLE",18,25,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.DrawText(message or "Подтвердить действие?","SLP_PDA_BODY",20,55,C.text,TEXT_ALIGN_LEFT)
    end
    local function addButton(label,x,fn)
        local b=win:Add("DButton"); b:SetText(label); b:SetFont("SLP_PDA_TAB"); b:SetTextColor(C.text); b:SetPos(x,116); b:SetSize(120,32)
        b.Paint=function(self,w,h) surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,w,h); surface.SetDrawColor(self:IsHovered() and C.accent or C.line); surface.DrawOutlinedRect(0,0,w,h,1) end
        b.DoClick=SLP_Click(function() win:Close(); if fn then fn() end end)
    end
    addButton(yesLabel or "ПОДТВЕРДИТЬ",170,yesFn); addButton(noLabel or "ОТМЕНА",300,noFn)
end
local function SLP_StyleButton(button)
    button:SetTextColor(C.text)
    button.Paint=function(self,w,h)
        surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(self:IsHovered() and C.accent or C.line); surface.DrawOutlinedRect(0,0,w,h,1)
    end
end

local function SLP_ReadEntry(title,body)
    local win=vgui.Create("DFrame"); win:SetSize(560,420); win:Center(); win:SetTitle(""); win:MakePopup(); win:ShowCloseButton(false)
    win.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h); surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,2)
        draw.SimpleText(title or "АРХИВ ЗОНЫ","SLP_PDA_TITLE",18,24,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.SimpleText("СПРАВОЧНЫЙ МАТЕРИАЛ // ЛОКАЛЬНАЯ БАЗА","SLP_PDA_SMALL",20,53,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
    local text=win:Add("DTextEntry"); text:SetPos(18,76); text:SetSize(524,286); text:SetMultiline(true); text:SetVerticalScrollbarEnabled(true); text:SetText(body or "Нет подробной записи."); SLP_StyleEntry(text); text:SetEditable(false)
    local close=win:Add("DButton"); close:SetPos(420,374); close:SetSize(122,30); close:SetText("ЗАКРЫТЬ"); SLP_StyleButton(close); close.DoClick=SLP_Click(function() win:Close() end)
end
-- Incoming PDA items are kept in chat and their PDA tabs; no intrusive screen popups.
local function SLP_Notice() end
local function RequestPDAData() net.Start("SLP_PDA_RequestData"); net.SendToServer() end
hook.Add("PlayerStartVoice","SLP_PDA_VoiceStart",function(ply) voiceActive[ply]=true end)
hook.Add("PlayerEndVoice","SLP_PDA_VoiceEnd",function(ply) voiceActive[ply]=nil end)

local function FactionOf(ply)
    if not IsValid(ply) then return nil end
    local ch=ply:GetCharacter()
    return ch and ix.faction.indices[ch:GetFaction()] or nil
end
local function DrawCard(parent,x,y,w,h,title)
    local card=parent:Add("DPanel"); card:SetPos(x,y); card:SetSize(w,h)
    card.Paint=function(_,cw,ch)
        surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,cw,ch)
        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,cw,ch,1)
        draw.SimpleText(title,"SLP_PDA_SMALL",12,16,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        surface.SetDrawColor(C.line.r,C.line.g,C.line.b,90); surface.DrawRect(10,30,cw-20,1)
    end
    return card
end
local function DrawRow(parent,x,y,w,key,value,col)
    local row=parent:Add("DPanel"); row:SetPos(x,y); row:SetSize(w,32)
    row.Paint=function(_,rw,rh)
        surface.SetDrawColor(55,55,52,100); surface.DrawRect(0,rh-1,rw,1)
        draw.SimpleText(key,"SLP_PDA_SMALL",8,15,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.SimpleText(tostring(value or "НЕТ ДАННЫХ"),"SLP_PDA_BODY",rw-8,15,col or C.text,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
    end
    return row
end
local function MakeLabel(parent,x,y,w,h,text,font,color)
    local l=parent:Add("DLabel"); l:SetPos(x,y); l:SetSize(w,h); l:SetText(text)
    l:SetFont(font or "SLP_PDA_BODY"); l:SetTextColor(color or C.text); l:SetWrap(true)
    return l
end

local function OpenPDA(parent, embedded)
    embedded = embedded == true and IsValid(parent)
    if (!embedded and IsValid(ix.gui.slpPDA)) then
        local current = ix.gui.slpPDA
        if (current.SLPEmbedded) then return end
        if current.SLPClose then current:SLPClose() else current:Close() end
        return
    end
    local frame = embedded and parent or vgui.Create("DFrame")
    frame.SLPEmbedded = embedded
    if (embedded) then
        ix.gui.slpPDAEmbedded = frame
    else
        ix.gui.slpPDA = frame
    end
    local fw, fh
    if (embedded) then
        fw, fh = frame:GetSize()
    else
        -- Standalone shell remains available through /pda.
        local deviceScale=math.min((ScrW()-32)/1672,(ScrH()-32)/941,0.86)
        fw,fh=math.floor(1672*deviceScale),math.floor(941*deviceScale)
        frame:SetSize(fw,fh); frame:Center(); frame:SetTitle(""); frame:ShowCloseButton(false)
        frame:SetDraggable(false); frame:SetAlpha(0); frame:MakePopup(); frame:AlphaTo(255,.28,0)
        SLP_PlayPDASound("draw")
    end
    local screenX,screenY = embedded and 0 or math.floor(fw*0.205), embedded and 0 or math.floor(fh*0.171)
    local screenW,screenH = embedded and fw or math.floor(fw*0.565), embedded and fh or math.floor(fh*0.655)
    frame.Paint=function(_,w,h)
        if (embedded) then
            surface.SetDrawColor(C.bg); surface.DrawRect(0,0,w,h)
        else
            surface.SetDrawColor(8,11,9,255); surface.DrawRect(screenX,screenY,screenW,screenH)
        end
    end
    -- Invisible hitbox aligned with the lower physical side key on the PDA shell.
    local powerX,powerY=math.floor(fw*0.818),math.floor(fh*0.365)
    local powerW,powerH=math.floor(fw*0.047),math.floor(fh*0.052)
    frame.PaintOver=function(_,w,h)
        -- The physical shell artwork is drawn only by the standalone PDA.
        -- On the real IWP screen, render the same status strip inside the embedded display.
        if (not embedded) and not MAT_CASE:IsError() then
            surface.SetMaterial(MAT_CASE)
            surface.SetDrawColor(255,255,255,255)
            surface.DrawTexturedRect(0,0,w,h)
        end

        -- GAMMA-style monochrome status strip: local clock and permanently full battery.
        surface.SetDrawColor(13,13,13,245)
        surface.DrawRect(screenX+6,screenY+5,screenW-12,31)
        local batteryX=screenX+screenW-99
        local batteryY=screenY+14
        draw.SimpleText("SLP // FIELD TERMINAL","SLP_PDA_SMALL",screenX+13,screenY+21,Color(145,143,136),TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        surface.SetDrawColor(157,155,148,220)
        surface.DrawOutlinedRect(batteryX,batteryY,22,12,1)
        surface.DrawRect(batteryX+22,batteryY+3,3,6)
        surface.SetDrawColor(190,188,181,245)
        surface.DrawRect(batteryX+3,batteryY+3,16,6)
        draw.SimpleText(os.date("%H:%M"),"SLP_PDA_SMALL",screenX+screenW-13,screenY+21,C.text,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)

        -- The physical shell artwork stays untouched; only an invisible hitbox is clickable.
    end
    local function ClosePDA()
        if not IsValid(frame) or frame.slpClosing then return end
        frame.slpClosing=true
        SLP_PlayPDASound("holster")
        frame:SetKeyboardInputEnabled(false); frame:SetMouseInputEnabled(false)
        frame:AlphaTo(0,.14,0,function() if IsValid(frame) then frame:Remove() end end)
    end
    frame.SLPClose=ClosePDA
    if (!embedded) then
        frame.OnKeyCodePressed=function(_,key) if key==KEY_ESCAPE then ClosePDA() end end
    end
    frame.OnRemove=function()
        if (ix.gui.slpPDA == frame) then ix.gui.slpPDA = nil end
        if (ix.gui.slpPDAEmbedded == frame) then ix.gui.slpPDAEmbedded = nil end
    end

    if (!embedded) then
        local close=frame:Add("DButton")
        close:SetText("")
        close:SetTooltip("Выключить ПДА")
        close:SetSize(powerW,powerH); close:SetPos(powerX,powerY)
        close.Paint=function() end
        close.DoClick=ClosePDA
    end

    -- Right-aligned category tabs; the current-section status remains on the left.
    local navX,navY=screenX+12,screenY+42
    local navW,navH=screenW-24,38
    local openedW=math.Clamp(math.floor(navW*0.29),190,270)
    local openedCategory="КАРТА"
    local openedStatus=frame:Add("DPanel")
    openedStatus:SetPos(navX,navY)
    openedStatus:SetSize(openedW,navH)
    openedStatus.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,1)
        draw.SimpleText("ОТКРЫТО: "..openedCategory,"SLP_PDA_SMALL",
            10,h/2,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
    local nav=frame:Add("DHorizontalScroller")
    nav:SetPos(navX+openedW+8,navY); nav:SetSize(navW-openedW-8,navH)
    nav:SetOverlap(-2)
    nav.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,1)
    end
    local page=frame:Add("DPanel")
    local pageY=navY+navH+7
    local pageH=(screenY+screenH-12)-pageY
    page:SetPos(screenX+12,pageY); page:SetSize(screenW-24,pageH)
    page.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,1)
    end
    local active="map"
    local function ClearPage()
        for _,child in ipairs(page:GetChildren()) do child:Remove() end
    end
    local function Header(title,code)
        local w=page:GetWide()
        MakeLabel(page,22,12,w-44,34,title,"SLP_PDA_TITLE",C.accent)
        MakeLabel(page,23,44,w-46,20,"FIELD TERMINAL  //  "..string.upper(code),"SLP_PDA_SMALL",C.muted)
    end
    local function Populate(id)
        active=id; frame.SLPActiveTab=id; ClearPage()
        local w,h=page:GetWide(),page:GetTall()
        local ch=LocalPlayer():GetCharacter()
        local fac=FactionOf(LocalPlayer())
        local p=LocalPlayer():GetPos()
        local range=1800
        local mapName=game.GetMap() or "UNKNOWN"
        local title="МОДУЛЬ"
        for _,t in ipairs(TABS) do if t[2]==id then title=t[1] break end end
        openedCategory=title
        Header(title,id)

        if id=="map" then
            local x,y,mw,mh=22,80,w-44,h-102
            DrawCard(page,x,y,mw,mh,"ЛОКАЛЬНЫЙ РАДАР // "..string.upper(mapName))
            local rx,ry,rw,rh=x+14,y+42,mw-28,mh-104
            local overview=Material("overviews/"..mapName..".png","smooth")
            if not overview:IsError() then
                local mapImage=page:Add("DImage"); mapImage:SetPos(rx,ry); mapImage:SetSize(rw,rh); mapImage:SetMaterial(overview)
            end
            local radar=page:Add("DPanel"); radar:SetPos(rx,ry); radar:SetSize(rw,rh)
            radar.Paint=function(_,radarW,radarH)
                surface.SetDrawColor(9,9,9,overview:IsError() and 255 or 165); surface.DrawRect(0,0,radarW,radarH)
                surface.SetDrawColor(72,72,68,100)
                for gx=0,10 do local xx=gx*radarW/10; surface.DrawLine(xx,0,xx,radarH) end
                for gy=0,8 do local yy=gy*radarH/8; surface.DrawLine(0,yy,radarW,yy) end
                local range=1800
                local me=LocalPlayer(); local origin=me:GetPos()
                for _,ply in ipairs(player.GetAll()) do
                    if IsValid(ply) and ply:Alive() then
                        local pos=ply:GetPos()-origin
                        if pos:LengthSqr()<=range*range then
                            local px=math.Clamp(radarW*.5+pos.x/range*radarW*.45,5,radarW-5)
                            local py=math.Clamp(radarH*.5-pos.y/range*radarH*.45,5,radarH-5)
                            local f=FactionOf(ply); local col=ply==me and C.green or (f and f.color or C.warn)
                            surface.SetDrawColor(col); surface.DrawRect(px-3,py-3,6,6)
                            if ply==me then surface.SetDrawColor(C.green.r,C.green.g,C.green.b,80); surface.DrawOutlinedRect(px-7,py-7,14,14,1) end
                        end
                    end
                end
                for _,npc in ipairs(ents.GetAll()) do
                    if IsValid(npc) and (npc:IsNPC() or npc:IsNextBot()) then
                        local alive=true
                        if npc.Health and npc:Health()<=0 then alive=false end
                        if alive then
                            local pos=npc:GetPos()-origin
                            if pos:LengthSqr()<=range*range then
                                local px=math.Clamp(radarW*.5+pos.x/range*radarW*.45,5,radarW-5)
                                local py=math.Clamp(radarH*.5-pos.y/range*radarH*.45,5,radarH-5)
                                surface.SetDrawColor(C.red); surface.DrawRect(px-3,py-3,6,6)
                                surface.SetDrawColor(C.warn); surface.DrawOutlinedRect(px-5,py-5,10,10,1)
                            end
                        end
                    end
                end
                surface.SetDrawColor(C.accent); surface.DrawOutlinedRect(radarW*.5-5,radarH*.5-5,10,10,1)
            end
            MakeLabel(page, x+14,y+mh-52,mw-28,18,"ЦЕНТР — ВАША ПОЗИЦИЯ  •  МЕТКИ: ИГРОКИ / NPC","SLP_PDA_SMALL",C.muted)
            MakeLabel(page,x+14,y+mh-31,mw-28,18,string.format("X %.0f   Y %.0f   Z %.0f   //   РАДИУС %.0f u",p.x,p.y,p.z,range),"SLP_PDA_SMALL",C.text)
        elseif id=="stats" then
            local cw=(w-60)/2
            DrawCard(page,22,82,cw,190,"БИОМЕТРИЯ")
            DrawRow(page,32,122,cw-20,"ЗДОРОВЬЕ",LocalPlayer():Health().." HP",C.green)
            DrawRow(page,32,158,cw-20,"БРОНЯ",LocalPlayer():Armor(),C.accent)
            DrawRow(page,32,194,cw-20,"СОСТОЯНИЕ",LocalPlayer():Alive() and "АКТИВЕН" or "НЕДОСТУПЕН",C.green)
            DrawCard(page,38+cw,82,cw,190,"ИДЕНТИФИКАЦИЯ")
            DrawRow(page,48+cw,122,cw-20,"ПОЗЫВНОЙ",ch and ch:GetName() or "НЕ АВТОРИЗОВАН")
            DrawRow(page,48+cw,158,cw-20,"ГРУППИРОВКА",fac and fac.name or "НЕ ОПРЕДЕЛЕНА",fac and fac.color)
            DrawRow(page,48+cw,194,cw-20,"ID",ch and ch:GetID() or "—",C.accent)
            local rank = SLP.Ranks and SLP.Ranks.GetRank(LocalPlayer():GetNW2Float("SLP_RankXP", 0))
            DrawRow(page,48+cw,230,cw-20,"РАНГ",rank and string.upper(rank.name) or "НОВИЧОК",C.accentBright)
            DrawCard(page,22,286,w-44,104,"ТЕКУЩЕЕ МЕСТОПОЛОЖЕНИЕ")
            MakeLabel(page,38,330,w-76,30,string.format("%s   //   X %.0f   Y %.0f   Z %.0f",game.GetMap(),p.x,p.y,p.z),"SLP_PDA_BODY",C.text)

            DrawCard(page,22,402,w-44,86,"АКТИВНОЕ ОРУЖИЕ // IWP")
            local activeWeapon = LocalPlayer():GetActiveWeapon()
            local iwp = Schema and Schema.IWP
            local weaponStatus = page:Add("DPanel")
            weaponStatus:SetPos(34,438); weaponStatus:SetSize(w-68,42)
            weaponStatus.Paint = function(_,rw,rh)
                local current = LocalPlayer():GetActiveWeapon()
                local info = IsValid(current) and iwp and iwp.WeaponInfo
                    and iwp.WeaponInfo[current:GetClass()] or nil
                local item = IsValid(current) and current.ixItem or nil
                if (info and item and item.isIWP) then
                    local clip = math.max(0, math.floor(tonumber(current:Clip1()) or 0))
                    local reserve = isfunction(current.GetSpareRounds)
                        and math.max(0, math.floor(tonumber(current:GetSpareRounds()) or 0)) or 0
                    local calibre = (iwp.LocalizedCalibreNames and iwp.LocalizedCalibreNames[info.calibre])
                        or info.calibre or "—"
                    draw.SimpleText(string.upper(current.PrintName or current:GetClass()),"SLP_PDA_SMALL",2,10,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText(tostring(calibre).."  //  МАГАЗИН "..clip.."  //  РЕЗЕРВ "..reserve,
                        "SLP_PDA_SMALL",2,30,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    local feed = isfunction(iwp.GetUnderbarrelFeed) and iwp.GetUnderbarrelFeed(current) or nil
                    if (feed and item.GetData) then
                        local reserves = item:GetData("iwpGLReserves", {})
                        local glReserve = istable(reserves) and math.max(0, math.floor(tonumber(reserves[feed]) or 0)) or 0
                        draw.SimpleText("ПОДСТВОЛЬНЫЙ ЗАПАС "..glReserve,"SLP_PDA_SMALL",rw-2,20,C.accent,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                    end
                else
                    draw.SimpleText("IWP-ОРУЖИЕ НЕ ЭКИПИРОВАНО","SLP_PDA_SMALL",2,20,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                end
            end
        elseif id=="contacts" then
            local y=80
            for _,ply in ipairs(player.GetAll()) do
                local pf=FactionOf(ply); local row=page:Add("DPanel")
                row:SetPos(22,y); row:SetSize(w-44,62)
                local avatar=row:Add("SpawnIcon"); avatar:SetPos(7,10); avatar:SetSize(42,42); avatar:SetModel(ply:GetModel() or "models/player/kleiner.mdl")
                row.Paint=function(_,rw,rh)
                    local rank = SLP.Ranks and SLP.Ranks.GetRank(ply:GetNW2Float("SLP_RankXP", 0))
                    surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,rw,rh)
                    surface.SetDrawColor(pf and pf.color or C.line); surface.DrawRect(0,0,4,rh)
                    draw.SimpleText(ply:Nick(),"SLP_PDA_BODY",58,15,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText(pf and pf.name or "НЕ ИДЕНТИФИЦИРОВАН","SLP_PDA_SMALL",58,34,pf and pf.color or C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText("РАНГ: "..(rank and string.upper(rank.name) or "НОВИЧОК"),"SLP_PDA_SMALL",58,51,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText(ply==LocalPlayer() and "ЭТО ВЫ" or (voiceActive[ply] and "ПЕРЕДАЧА ГОЛОСА" or "В СЕТИ"),"SLP_PDA_SMALL",rw-12,31,voiceActive[ply] and C.green or C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                end
                y=y+68
            end
            if y==80 then MakeLabel(page,28,92,w-56,40,"В локальной сессии пока нет зарегистрированных контактов.","SLP_PDA_BODY",C.muted) end
        elseif id=="relations" then
            local REP=SLP.Reputation
            local cache=REP and REP.Cache
            local profile=ch and cache and cache[ch:GetID()] or nil
            local list=page:Add("DScrollPanel")
            list:SetPos(22,78); list:SetSize(w-44,h-94)
            local ownID=fac and REP and REP.NormalizeFactionID(fac.uniqueID) or nil

            local summary=list:Add("DPanel")
            summary:Dock(TOP); summary:DockMargin(0,0,0,9); summary:SetTall(62)
            summary.Paint=function(_,rw,rh)
                surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,rw,rh)
                surface.SetDrawColor(C.accent); surface.DrawOutlinedRect(0,0,rw,rh,1)
                draw.SimpleText("ЛИЧНЫЙ ПРОФИЛЬ РЕПУТАЦИИ","SLP_PDA_SMALL",12,15,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                draw.SimpleText(fac and fac.name or "ГРУППИРОВКА НЕ ОПРЕДЕЛЕНА","SLP_PDA_TAB",12,41,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                draw.SimpleText(profile and "СИНХРОНИЗИРОВАНО" or "ОЖИДАНИЕ ДАННЫХ С СЕРВЕРА","SLP_PDA_SMALL",rw-12,31,profile and C.green or C.warn,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
            end

            if not profile then
                local waiting=list:Add("DPanel")
                waiting:Dock(TOP); waiting:SetTall(52)
                waiting.Paint=function(_,rw,rh)
                    draw.SimpleText("Данные репутации ещё не получены. Перезайдите персонажем или запросите синхронизацию.","SLP_PDA_BODY",8,22,C.warn,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                end
            else
                local factions={}
                for _,faction in pairs(ix.faction.teams or {}) do factions[#factions+1]=faction end
                table.sort(factions,function(a,b) return (a.name or "")<(b.name or "") end)
                for _,faction in ipairs(factions) do
                    local factionID=REP.NormalizeFactionID(faction.uniqueID)
                    if factionID then
                        local value=tonumber(profile[factionID]) or 0
                        local status=REP.GetStatus(value)
                        local row=list:Add("DPanel")
                        row:Dock(TOP); row:DockMargin(0,0,0,5); row:SetTall(58)
                        row.Paint=function(_,rw,rh)
                            surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,rw,rh)
                            surface.SetDrawColor(faction.color or C.line); surface.DrawRect(0,0,4,rh)
                            draw.SimpleText(faction.name or factionID,"SLP_PDA_BODY",12,15,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                            local valColor=value>=250 and C.green or (value<=-250 and C.red or C.muted)
                            draw.SimpleText(string.format("%+d  //  %s",value,status),"SLP_PDA_SMALL",rw-12,15,valColor,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                            local bx,by,bw,bh=12,34,rw-24,9
                            surface.SetDrawColor(5,9,7,230); surface.DrawRect(bx,by,bw,bh)
                            local zero=bx+bw*0.5
                            surface.SetDrawColor(C.line); surface.DrawRect(zero-1,by,2,bh)
                            local extent=math.abs(value)/1000*bw*0.5
                            surface.SetDrawColor(valColor)
                            surface.DrawRect(value>=0 and zero or zero-extent,by,extent,bh)
                        end
                    end
                end
            end
            MakeLabel(page,24,h-22,w-48,16,"ЛИЧНАЯ РЕПУТАЦИЯ ПЕРСОНАЖА // ДИАПАЗОН −1000 ... +1000","SLP_PDA_SMALL",C.muted)
        elseif id=="guide" then
            local categories={"ГРУППИРОВКИ","РАНГИ","МУТАНТЫ","АРТЕФАКТЫ","АНОМАЛИИ","ОРУЖИЕ","БОЕПРИПАСЫ","СНАРЯЖЕНИЕ","ЛОКАЦИИ","ЯВЛЕНИЯ","ПРОЧЕЕ","ЗАМЕТКИ"}
            local selected="ГРУППИРОВКИ"
            local list=page:Add("DScrollPanel"); list:SetPos(22,126); list:SetSize(w-44,h-145)
            local function FillGuide()
                list:Clear()
                local items={}
                if selected=="ЗАМЕТКИ" then
                    for _,note in ipairs(PDAData.notes or {}) do items[#items+1]=note end
                elseif selected=="ГРУППИРОВКИ" then
                    for _,faction in SortedPairsByMemberValue(ix.faction.teams,"name") do
                        items[#items+1]={title=faction.name,body=faction.description or faction.stalkerTagline or ""}
                    end
                end
                if selected~="ЗАМЕТКИ" then
                    for _,entry in ipairs(PDAData.guide or {}) do
                        if entry.category==selected then items[#items+1]=entry end
                    end
                end

                -- The PDA encyclopedia also reads the active IWP registry.
                -- This keeps newly registered firearms and Anomaly-style ammo
                -- boxes documented without manually duplicating every entry in SQL.
                local registry = Schema and Schema.IWP
                if (registry and selected == "ОРУЖИЕ") then
                    local seen = {}
                    for _,entry in ipairs(items) do
                        seen[string.lower(tostring(entry.title or ""))] = true
                    end
                    for className, uniqueID in pairs(registry.Weapons or {}) do
                        local info = registry.WeaponInfo and registry.WeaponInfo[className]
                        local definition = ix.item.list and ix.item.list[uniqueID]
                        if (info and info.kind == "firearm" and definition) then
                            local title = definition.name or className
                            local key = string.lower(tostring(title))
                            if (!seen[key]) then
                                local calibre = (registry.LocalizedCalibreNames and registry.LocalizedCalibreNames[info.calibre])
                                    or info.calibre or "не установлен"
                                local lore = registry.WeaponLore and registry.WeaponLore[className]
                                local body = tostring(lore or definition.description or "Сведения об образце отсутствуют.")
                                body = body .. "\n\nКалибр / система: " .. tostring(calibre) .. "."
                                if (info.feed) then body = body .. "\nТип подачи: " .. tostring(info.feed) .. "." end
                                items[#items + 1] = {title=title, body=body}
                                seen[key] = true
                            end
                        end
                    end
                elseif (registry and selected == "БОЕПРИПАСЫ") then
                    local seen = {}
                    for _,entry in ipairs(items) do
                        seen[string.lower(tostring(entry.title or ""))] = true
                    end
                    for uniqueID, spec in pairs(registry.AmmoBoxByItem or {}) do
                        local definition = ix.item.list and ix.item.list[uniqueID]
                        if (definition and spec) then
                            local title = definition.name or spec.label or uniqueID
                            local key = string.lower(tostring(title))
                            if (!seen[key]) then
                                local calibre = (registry.LocalizedCalibreNames and registry.LocalizedCalibreNames[spec.calibre])
                                    or spec.label or spec.calibre or "специальный боеприпас"
                                local body = tostring(definition.description or "Боеприпас для совместимых систем IWP.")
                                body = body .. "\n\nПрофиль IWP: " .. tostring(calibre) .. "."
                                if (spec.variant) then body = body .. "\nИсполнение: " .. tostring(spec.variant) .. "." end
                                if (spec.feed) then body = body .. "\nПодача: " .. tostring(spec.feed) .. "." end
                                if (spec.feeds and spec.feeds.underbarrel_vog25) then
                                    body = body .. "\nСовместим с подствольным гранатомётом ВОГ-25."
                                end
                                items[#items + 1] = {title=title, body=body}
                                seen[key] = true
                            end
                        end
                    end
                end
                for _,entry in ipairs(items) do
                    local wrapped = selected ~= "ГРУППИРОВКИ"
                        and SLP_WrapText("SLP_PDA_SMALL", entry.body or "", math.max(80, list:GetWide()-28))
                        or {}
                    local cardHeight = math.max(78, 44 + #wrapped * 17 + 10)
                    local card=list:Add("DButton"); card:Dock(TOP); card:DockMargin(0,0,0,7); card:SetTall(cardHeight); card:SetText("")
                    card.Paint=function(self,cw,ch)
                        surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,cw,ch)
                        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,cw,ch,1)
                        draw.SimpleText(entry.title or "БЕЗ НАЗВАНИЯ","SLP_PDA_TAB",12,17,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                        if selected~="ГРУППИРОВКИ" then
                            draw.DrawText(table.concat(wrapped,"\n"),"SLP_PDA_SMALL",12,36,C.muted,TEXT_ALIGN_LEFT)
                        end
                    end
                    card.DoClick=SLP_Click(function()
                        if selected=="ЗАМЕТКИ" then
                            SLP_InputRequest("ЛИЧНАЯ ЗАМЕТКА","Название:",entry.title or "",function(title)
                                SLP_TextRequest("ЛИЧНАЯ ЗАМЕТКА","ТЕКСТ ЗАМЕТКИ:",entry.body or "",function(body)
                                    net.Start("SLP_PDA_NoteEdit"); net.WriteUInt(tonumber(entry.id) or 0,32); net.WriteString(title); net.WriteString(body); net.SendToServer()
                                end)
                            end)
                        elseif PDAData.canModerate and entry.id then
                            SLP_InputRequest("РЕДАКТОР АРХИВА","Название записи:",entry.title or "",function(title)
                                SLP_TextRequest("РЕДАКТОР АРХИВА","ОПИСАНИЕ ЗАПИСИ:",entry.body or "",function(body)
                                    net.Start("SLP_PDA_AdminGuideEdit"); net.WriteUInt(tonumber(entry.id) or 0,32); net.WriteString(title); net.WriteString(body); net.SendToServer()
                                end)
                            end)
                        else
                            SLP_ReadEntry("АРХИВ ЗОНЫ // "..entry.title,entry.body or "Нет подробной записи.")
                        end
                    end)
                    if (PDAData.canModerate and entry.id) or (selected=="ЗАМЕТКИ" and entry.id) then
                        local del=card:Add("DButton"); del:SetText("×"); del:SetSize(24,22); del:SetPos(0,0); del:SetVisible(true); SLP_StyleButton(del)
                        card.PerformLayout=function(self,cw,ch) if IsValid(del) then del:SetPos(cw-30,5) end end
                        del.DoClick=SLP_Click(function()
                            SLP_Confirm("Удалить запись из справочника?","РЕДАКТОР АРХИВА","УДАЛИТЬ",function()
                                if selected=="ЗАМЕТКИ" then net.Start("SLP_PDA_NoteDelete") else net.Start("SLP_PDA_AdminGuideDelete") end; net.WriteUInt(tonumber(entry.id) or 0,32); net.SendToServer()
                            end,"ОТМЕНА",function() end)
                        end)
                    end
                end
                if #items==0 then MakeLabel(list,12,8,list:GetWide()-24,36,"В этой категории пока нет записей. Администратор может добавить их через редактор базы.","SLP_PDA_BODY",C.muted) end
            end
            local add
            local categoryNav=page:Add("DPanel")
            categoryNav:SetPos(22,80); categoryNav:SetSize(w-44,68)
            categoryNav.Paint=function() end
            local categoryButtons={}
            for _,category in ipairs(categories) do
                surface.SetFont("SLP_PDA_SMALL")
                local categoryWidth=math.Clamp(surface.GetTextSize(category)+20,88,150)
                local btn=categoryNav:Add("DButton")
                btn:SetSize(categoryWidth,30)
                btn:SetText(category); btn:SetFont("SLP_PDA_SMALL"); btn:SetTextColor(C.text)
                btn.Paint=function(self,cw,ch)
                    surface.SetDrawColor(selected==category and C.panel3 or (self:IsHovered() and C.panel2 or C.bg)); surface.DrawRect(0,0,cw,ch)
                    surface.SetDrawColor(selected==category and C.accent or C.line); surface.DrawOutlinedRect(0,0,cw,ch,1)
                end
                btn.DoClick=SLP_Click(function()
                    selected=category; FillGuide()
                    if IsValid(add) then
                        add:SetVisible(PDAData.canModerate or selected=="ЗАМЕТКИ")
                        add:SetText(selected=="ЗАМЕТКИ" and "НОВАЯ ЗАМЕТКА" or "ДОБАВИТЬ ЗАПИСЬ")
                    end
                    for _,button in ipairs(categoryButtons) do button:InvalidateLayout() end
                    categoryNav:InvalidateLayout(true)
                end)
                categoryButtons[#categoryButtons+1]=btn
            end
            categoryNav.PerformLayout=function(self)
                local available=self:GetWide()
                local rows={{width=0,buttons={}}}
                local gap=5
                for _,btn in ipairs(categoryButtons) do
                    local bw=btn:GetWide()
                    local row=rows[#rows]
                    if row.width>0 and row.width+gap+bw>available then
                        rows[#rows+1]={width=0,buttons={}}
                        row=rows[#rows]
                    end
                    row.buttons[#row.buttons+1]=btn
                    row.width=row.width+(#row.buttons>1 and gap or 0)+bw
                end
                for rowIndex,row in ipairs(rows) do
                    local x=math.max(0,(available-row.width)*0.5)
                    local y=(rowIndex-1)*34
                    for _,btn in ipairs(row.buttons) do
                        btn:SetPos(x,y)
                        x=x+btn:GetWide()+gap
                    end
                end
            end
            categoryNav:InvalidateLayout(true)
            list:SetPos(22,156); list:SetSize(w-44,h-175)
            FillGuide()
            add=page:Add("DButton"); add:SetText(selected=="ЗАМЕТКИ" and "НОВАЯ ЗАМЕТКА" or "ДОБАВИТЬ ЗАПИСЬ"); add:SetPos(w-180,12); add:SetSize(150,28); add:SetVisible(PDAData.canModerate or selected=="ЗАМЕТКИ"); SLP_StyleButton(add)
            add.DoClick=SLP_Click(function()
                    SLP_InputRequest("НОВАЯ ЗАПИСЬ","Введите название записи:", "",function(title)
                        SLP_TextRequest("НОВАЯ ЗАПИСЬ","ОПИСАНИЕ ЗАПИСИ:", "",function(body)
                            if selected=="ЗАМЕТКИ" then net.Start("SLP_PDA_NoteAdd"); net.WriteString(title); net.WriteString(body) else net.Start("SLP_PDA_AdminGuideAdd"); net.WriteString(selected); net.WriteString(title); net.WriteString(body) end; net.SendToServer()
                        end)
                    end)
                end)
        elseif id=="board" or id=="messages" then
            local isBoard=id=="board"
            DrawCard(page,22,80,w-44,h-102,isBoard and "ОБЪЯВЛЕНИЯ СТАЛКЕРОВ // СЕТЕВОЙ РЕЕСТР" or "ОБЩАЯ СЕТЬ // СООБЩЕНИЯ СТАЛКЕРОВ")
            local add=page:Add("DButton"); add:SetText(isBoard and "РАЗМЕСТИТЬ ОБЪЯВЛЕНИЕ" or "НАПИСАТЬ СООБЩЕНИЕ")
            add:SetPos(w-244,12); add:SetSize(220,28); SLP_StyleButton(add)
            add.DoClick=SLP_Click(function()
                local function submit(title)
                    SLP_TextRequest("СЕТЬ ЗОНЫ",isBoard and "ТЕКСТ ОБЪЯВЛЕНИЯ (ДО 255 СИМВОЛОВ):" or "ТЕКСТ СООБЩЕНИЯ (ДО 255 СИМВОЛОВ):","",function(body)
                        if body=="" then return end
                        net.Start("SLP_PDA_Submit"); net.WriteString(isBoard and "board" or "message"); net.WriteString(title or ""); net.WriteString(body); net.SendToServer()
                    end,255)
                end
                if isBoard then
                    SLP_InputRequest("ОБЪЯВЛЕНИЕ","ЗАГОЛОВОК ОБЪЯВЛЕНИЯ:","",function(title) if title~="" then submit(title) end end)
                else
                    submit("")
                end
            end)
            local feed=page:Add("DScrollPanel"); feed:SetPos(34,124); feed:SetSize(w-68,h-154)
            local feedBar=feed:GetVBar()
            feedBar:SetWide(10)
            feedBar.Paint=function(_,bw,bh) surface.SetDrawColor(8,8,8,210); surface.DrawRect(0,0,bw,bh) end
            feedBar.btnGrip.Paint=function(self,bw,bh) surface.SetDrawColor(self:IsHovered() and C.accent or C.line); surface.DrawRect(1,1,bw-2,bh-2) end
            feedBar.btnUp.Paint=function() end
            feedBar.btnDown.Paint=function() end
            local count=0
            for _,post in ipairs(PDAData.posts or {}) do
                if post.kind==(isBoard and "board" or "message") then
                    count=count+1
                    local card=feed:Add("DButton"); card:SetText(""); card:Dock(TOP); card:DockMargin(0,0,0,7); card:SetTall(88); card:SetTooltip("ОТКРЫТЬ ПОЛНЫЙ ТЕКСТ")
                    card.DoClick=SLP_Click(function()
                        SLP_ReadEntry((isBoard and "ОБЪЯВЛЕНИЕ // " or "СООБЩЕНИЕ // ")..(post.title or post.author or "СЕТЬ ЗОНЫ"),post.body or "Текст отсутствует.")
                    end)
                    local avatar=card:Add("SpawnIcon"); avatar:SetPos(8,20); avatar:SetSize(42,42); avatar:SetModel(post.model and post.model~="" and post.model or "models/player/kleiner.mdl")
                    card.Paint=function(_,cw,ch)
                        surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,cw,ch)
                        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,cw,ch,1)
                        draw.SimpleText(isBoard and string.sub(post.title or "",1,42) or "", "SLP_PDA_TAB",58,16,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                        draw.SimpleText(string.sub(post.author.."  //  "..post.faction,1,math.max(12,math.floor((cw-155)/7))),"SLP_PDA_TAB",58,39,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                        draw.SimpleText(string.sub(post.body,1,math.max(12,math.floor((cw-155)/7))),"SLP_PDA_BODY",58,65,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                        draw.SimpleText(os.date("%d.%m %H:%M",tonumber(post.created) or os.time()),"SLP_PDA_SMALL",cw-12,16,C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                    end
                    if PDAData.canModerate then
                        local del=card:Add("DButton"); del:SetText("×"); del:SetSize(26,26); del:SetVisible(true); SLP_StyleButton(del)
                        card.PerformLayout=function(self,cw,ch) if IsValid(del) then del:SetPos(cw-34,31) end end
                        del.DoClick=SLP_Click(function()
                            SLP_Confirm("Удалить публикацию?","МОДЕРАЦИЯ","УДАЛИТЬ",function()
                                net.Start("SLP_PDA_AdminDelete"); net.WriteUInt(tonumber(post.id) or 0,32); net.SendToServer()
                            end,"ОТМЕНА",function() end)
                        end)
                    end
                end
            end
            if count==0 then MakeLabel(feed,12,8,feed:GetWide()-24,36,isBoard and "Пока нет объявлений. Стань первым, кто оставит заметку на доске." or "Сеть молчит. Оставь сообщение для других сталкеров.","SLP_PDA_BODY",C.muted) end
        elseif id=="personal_archive" then
            DrawCard(page,22,80,w-44,h-102,"ЛИЧНЫЕ СОБЫТИЯ // ПОСЛЕДНИЕ 50 ЗАПИСЕЙ")
            local feed=page:Add("DScrollPanel"); feed:SetPos(34,124); feed:SetSize(w-68,h-154)
            local bar=feed:GetVBar(); bar:SetWide(10)
            bar.Paint=function(_,bw,bh) surface.SetDrawColor(8,8,8,210); surface.DrawRect(0,0,bw,bh) end
            bar.btnGrip.Paint=function(self,bw,bh) surface.SetDrawColor(self:IsHovered() and C.accent or C.line); surface.DrawRect(1,1,bw-2,bh-2) end
            bar.btnUp.Paint=function() end; bar.btnDown.Paint=function() end
            local entries=PDAData.personalArchive or {}
            for i=#entries,1,-1 do
                local entry=entries[i]
                local card=feed:Add("DButton"); card:SetText(""); card:Dock(TOP); card:DockMargin(0,0,0,7); card:SetTall(76)
                card.DoClick=SLP_Click(function()
                    SLP_ReadEntry((entry.kind or "СОБЫТИЕ").." // "..(entry.author or "СИСТЕМА"),entry.body or "")
                end)
                card.Paint=function(self,cw,ch)
                    surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,cw,ch)
                    surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,cw,ch,1)
                    draw.SimpleText(string.upper(entry.kind or "СОБЫТИЕ"),"SLP_PDA_SMALL",12,14,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText(entry.author or "СИСТЕМА","SLP_PDA_TAB",cw-12,14,C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                    local wrapped=SLP_WrapText("SLP_PDA_BODY",entry.body or "",cw-24)
                    draw.DrawText(table.concat(wrapped,"\n"),"SLP_PDA_BODY",12,29,C.text,TEXT_ALIGN_LEFT)
                    draw.SimpleText(entry.time or "", "SLP_PDA_SMALL",cw-12,ch-10,C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                end
            end
            if #entries==0 then MakeLabel(feed,12,8,feed:GetWide()-24,40,"Личный архив пока пуст. Здесь появятся услышанные рядом RP-реплики и события, адресованные вашему персонажу.","SLP_PDA_BODY",C.muted) end
        elseif id=="board" then
            DrawCard(page,22,82,w-44,190,"ДОСКА ОПЕРАТИВНЫХ ОБЪЯВЛЕНИЙ")
            MakeLabel(page,42,130,w-84,38,"СЛУЖБА ОБЪЯВЛЕНИЙ НЕ ПОДКЛЮЧЕНА","SLP_PDA_BIG",C.warn)
            MakeLabel(page,42,182,w-84,62,"Этот модуль зарезервирован под реальные задания, контракты и объявления. Он не показывает фиктивные поручения: подключение будет выполнено вместе с игровой системой заданий.","SLP_PDA_BODY",C.text)
        end
    end

    for i,t in ipairs(TABS) do
        surface.SetFont("SLP_PDA_TAB")
        local labelW=surface.GetTextSize(t[1])
        local tabW=math.Clamp(labelW+28,88,166)
        local btn=vgui.Create("DButton")
        btn:SetText("")
        btn:SetSize(tabW,navH-6)
        nav:AddPanel(btn)
        btn.Paint=function(self,w,h)
            local on=active==t[2]
            surface.SetDrawColor(on and Color(48,48,46) or (self:IsHovered() and Color(34,34,32) or C.panel2))
            surface.DrawRect(0,0,w,h)
            surface.SetDrawColor(on and C.accent or C.line)
            surface.DrawOutlinedRect(0,0,w,h,1)
            if on then surface.DrawRect(4,h-3,w-8,2) end
            draw.SimpleText(t[1],"SLP_PDA_TAB",w/2,h/2,on and C.accent or C.text,TEXT_ALIGN_CENTER,TEXT_ALIGN_CENTER)
        end
        btn.DoClick=SLP_Click(function()
            Populate(t[2])
            if IsValid(nav) then nav:ScrollToChild(btn) end
        end)
    end
    Populate("map")
    frame.SLPRefresh=function() Populate(active) end
    RequestPDAData()
end

SLP_OpenPDA=OpenPDA

-- Both /pda and the physical PDA call this one entry point. When the PDA SWEP
-- is held, refresh its embedded terminal; otherwise open the standard SLP shell.
function SLP_TogglePDA()
    local ply = LocalPlayer()
    local weapon = IsValid(ply) and ply:GetActiveWeapon()

    -- If the physical IWP PDA is equipped, never create a second floating
    -- shell. Its SWEP Think hook creates/refreshes the embedded SLP display.
    if (IsValid(weapon) and weapon:GetClass() == "weapon_iwp_pda") then
        if (IsValid(ix.gui.slpPDAEmbedded) and ix.gui.slpPDAEmbedded.SLPRefresh) then
            ix.gui.slpPDAEmbedded.SLPRefresh()
        end
        return
    end

    OpenPDA()
end

net.Receive("SLP_PDA_Open", function()
    SLP_TogglePDA()
end)
net.Receive("SLP_PDA_Event",function()
    local kind=net.ReadString()
    local title=net.ReadString()
    local body=net.ReadString()
    SLP_PlayPDASound("quest")
    chat.AddText(Color(194,192,184),"[СОБЫТИЕ] ",Color(220,220,210),title," — ",body)
end)
net.Receive("SLP_PDA_Data",function()
    PDAData=net.ReadTable() or {posts={},guide={},notes={},personalArchive={},canModerate=false}
    if IsValid(ix.gui.slpPDA) and ix.gui.slpPDA.SLPRefresh then ix.gui.slpPDA.SLPRefresh() end
    if IsValid(ix.gui.slpPDAEmbedded) and ix.gui.slpPDAEmbedded.SLPRefresh then ix.gui.slpPDAEmbedded.SLPRefresh() end
end)
net.Receive("SLP_PDA_PersonalArchive",function()
    local entry=net.ReadTable() or {}
    PDAData.personalArchive=PDAData.personalArchive or {}
    PDAData.personalArchive[#PDAData.personalArchive+1]=entry
    while #PDAData.personalArchive>50 do table.remove(PDAData.personalArchive,1) end
    if IsValid(ix.gui.slpPDA) and ix.gui.slpPDA.SLPActiveTab=="personal_archive" and ix.gui.slpPDA.SLPRefresh then
        ix.gui.slpPDA.SLPRefresh()
    end
    if IsValid(ix.gui.slpPDAEmbedded) and ix.gui.slpPDAEmbedded.SLPActiveTab=="personal_archive"
        and ix.gui.slpPDAEmbedded.SLPRefresh then
        ix.gui.slpPDAEmbedded.SLPRefresh()
    end
end)
net.Receive("SLP_PDA_Notify",function()
    local kind=net.ReadString(); local author=net.ReadString(); local title=net.ReadString()
    local body=net.ReadString(); local model=net.ReadString(); local faction=net.ReadString()
    SLP_PlayPDASound("message")
    local networkColor = Color(190, 112, 43)
    if kind=="ОБЪЯВЛЕНИЕ" then
        chat.AddText(networkColor,"[Единая сталкерская сеть] ",Color(166,190,105),"[Объявление] ",Color(220,224,207),author,Color(145,158,127)," // ",Color(166,190,105),title or "",Color(220,224,207)," — ",body or "")
    else
        chat.AddText(networkColor,"[Единая сталкерская сеть] ",Color(166,190,105),"[Сообщение] ",Color(220,224,207),author,Color(145,158,127)," // ",body or "")
    end
end)
concommand.Add("slp_pda",SLP_TogglePDA)
