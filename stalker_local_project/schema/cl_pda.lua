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
surface.CreateFont("SLP_PDA_TITLE",{font="Roboto Condensed",size=27,weight=900,extended=true})
surface.CreateFont("SLP_PDA_TAB",{font="Roboto Condensed",size=16,weight=800,extended=true})
surface.CreateFont("SLP_PDA_BODY",{font="Roboto",size=15,weight=500,extended=true})
surface.CreateFont("SLP_PDA_SMALL",{font="Roboto Mono",size=11,weight=600,extended=true})
surface.CreateFont("SLP_PDA_BIG",{font="Roboto Condensed",size=31,weight=900,extended=true})

local TABS={
    {"КАРТА","map"},{"ОБЪЯВЛЕНИЯ","board"},{"СТАТИСТИКА","stats"},{"ОТНОШЕНИЯ","relations"},
    {"КОНТАКТЫ","contacts"},{"СПРАВОЧНИК","guide"},{"РАДИО","radio"},{"СООБЩЕНИЯ","messages"},
    {"АРХИВ СООБЩЕНИЙ","personal_archive"}
}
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
        surface.PlaySound("buttons/button14.wav")
        if fn then return fn(...) end
    end
end

local function SLP_StyleEntry(entry)
    if not IsValid(entry) then return end
    entry:SetFont("SLP_PDA_BODY"); entry:SetTextColor(C.text); entry:SetCursorColor(C.accent)
    entry:SetHighlightColor(Color(118,118,112,180))
    entry.Paint=function(self,w,h)
        surface.SetDrawColor(self:HasFocus() and Color(31,43,29,255) or Color(10,15,12,255)); surface.DrawRect(0,0,w,h)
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
local activeBroadcasts={}
local function SLP_Notice(kind,author,title,body,model,faction)
    for i=#activeBroadcasts,1,-1 do if not IsValid(activeBroadcasts[i]) then table.remove(activeBroadcasts,i) end end
    local panel=vgui.Create("DPanel",vgui.GetWorldPanel())
    local panelWidth=math.min(440,ScrW()-32)
    panel:SetSize(panelWidth,112)
    local index=#activeBroadcasts+1
    panel:SetPos(ScrW()-panel:GetWide()-18,90)
    panel:SetAlpha(0)
    panel:AlphaTo(245,.2,0)
    panel:SetZPos(30000+index)
    panel:SetMouseInputEnabled(true)
    panel.Paint=function(self,w,h)
        surface.SetDrawColor(7,12,9,220); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(91,112,73,245); surface.DrawOutlinedRect(0,0,w,h,1)
        surface.SetDrawColor(119,190,87,220); surface.DrawRect(0,0,3,h)
        surface.SetDrawColor(255,255,255,12); surface.DrawRect(4,4,w-8,h-8)
        draw.SimpleText(string.upper(kind or "СЕТЬ ЗОНЫ"),"SLP_PDA_SMALL",62,17,Color(166,190,105),TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.SimpleText(string.sub(author or "НЕИЗВЕСТНЫЙ",1,34).."  //  "..string.sub(faction or "СТАЛКЕР",1,24),"SLP_PDA_TAB",62,39,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        if title and title~="" then draw.SimpleText(string.sub(title,1,44),"SLP_PDA_SMALL",62,59,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER) end
    end
    local avatar=panel:Add("SpawnIcon")
    avatar:SetPos(12,27); avatar:SetSize(42,52)
    avatar:SetModel(model and model~="" and model or "models/player/kleiner.mdl")
    local bodyLabel=panel:Add("DLabel")
    local bodyY=kind=="ОБЪЯВЛЕНИЕ" and 76 or 62
    bodyLabel:SetPos(62,bodyY)
    bodyLabel:SetWide(panelWidth-112)
    bodyLabel:SetFont("SLP_PDA_BODY"); bodyLabel:SetTextColor(C.text)
    bodyLabel:SetWrap(true); bodyLabel:SetAutoStretchVertical(true)
    bodyLabel:SetText(body or "")
    bodyLabel:InvalidateLayout(true)
    bodyLabel:SizeToContentsY()
    local bodyHeight=math.Clamp(bodyLabel:GetTall(),34,112)
    panel:SetTall(math.Clamp(bodyY+bodyHeight+12,112,230))
    local close=panel:Add("DButton")
    close:SetText("×"); close:SetFont("SLP_PDA_TAB"); close:SetTextColor(C.text)
    close:SetSize(24,24); close:SetPos(panel:GetWide()-29,5)
    close.Paint=function(self,w,h)
        surface.SetDrawColor(self:IsHovered() and C.red or C.panel2); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,1)
    end
    close.DoClick=SLP_Click(function() if IsValid(panel) then panel:AlphaTo(0,.15,0,function(p) if IsValid(p) then p:Remove() end end) end end)
    activeBroadcasts[#activeBroadcasts+1]=panel
    surface.PlaySound("buttons/button15.wav")
    timer.Simple(14,function() if IsValid(panel) then panel:AlphaTo(0,.35,0,function(p) if IsValid(p) then p:Remove() end end) end end)
    for i=#activeBroadcasts,1,-1 do
        if not IsValid(activeBroadcasts[i]) then table.remove(activeBroadcasts,i) end
    end
end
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

local function OpenPDA()
    if IsValid(ix.gui.slpPDA) then
        ix.gui.slpPDA:Close()
        return
    end
    local frame=vgui.Create("DFrame")
    ix.gui.slpPDA=frame
    -- Physical PDA shell: preserve the device aspect ratio and fit the whole unit on screen.
    local deviceScale=math.min((ScrW()-32)/1672,(ScrH()-32)/941,0.86)
    local fw,fh=math.floor(1672*deviceScale),math.floor(941*deviceScale)
    frame:SetSize(fw,fh); frame:Center(); frame:SetTitle(""); frame:ShowCloseButton(false)
    frame:SetDraggable(false); frame:SetAlpha(0); frame:MakePopup(); frame:AlphaTo(255,.28,0); surface.PlaySound("buttons/button17.wav")
    local screenX,screenY=math.floor(fw*0.205),math.floor(fh*0.171)
    local screenW,screenH=math.floor(fw*0.565),math.floor(fh*0.655)
    frame.Paint=function(_,w,h)
        surface.SetDrawColor(8,11,9,255); surface.DrawRect(screenX,screenY,screenW,screenH)
    end
    local powerX,powerY=math.floor(fw*0.818),math.floor(fh*0.315)
    local powerW,powerH=math.floor(fw*0.047),math.floor(fh*0.052)
    frame.PaintOver=function(_,w,h)
        if not MAT_CASE:IsError() then
            surface.SetMaterial(MAT_CASE)
            surface.SetDrawColor(255,255,255,255)
            surface.DrawTexturedRect(0,0,w,h)
        end

        -- GAMMA-style monochrome status strip: local clock and permanently full battery.
        surface.SetDrawColor(13,13,13,238)
        surface.DrawRect(screenX+4,screenY+4,screenW-8,25)
        draw.SimpleText("SLP // FIELD TERMINAL","SLP_PDA_SMALL",screenX+13,screenY+16,Color(145,143,136),TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        local batteryX=screenX+screenW-91
        local batteryY=screenY+9
        surface.SetDrawColor(157,155,148,220)
        surface.DrawOutlinedRect(batteryX,batteryY,23,12,1)
        surface.DrawRect(batteryX+23,batteryY+3,3,6)
        surface.SetDrawColor(190,188,181,245)
        surface.DrawRect(batteryX+3,batteryY+3,17,6)
        draw.SimpleText(os.date("%H:%M"),"SLP_PDA_SMALL",screenX+screenW-15,screenY+16,C.text,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)

        -- One physical hardware key on the shell; its arrow is the visible power/close control.
        draw.RoundedBox(4,powerX,powerY,powerW,powerH,frame.SLPPowerHovered and Color(65,65,61,255) or Color(29,29,28,255))
        surface.SetDrawColor(111,111,105,235)
        surface.DrawOutlinedRect(powerX,powerY,powerW,powerH,1)
        draw.SimpleText("➜","SLP_PDA_BIG",powerX+powerW/2,powerY+powerH/2,Color(226,224,216),TEXT_ALIGN_CENTER,TEXT_ALIGN_CENTER)
    end
    local function ClosePDA()
        if not IsValid(frame) or frame.slpClosing then return end
        frame.slpClosing=true; surface.PlaySound("buttons/button19.wav"); frame:SetKeyboardInputEnabled(false); frame:SetMouseInputEnabled(false)
        frame:AlphaTo(0,.14,0,function() if IsValid(frame) then frame:Remove() end end)
    end
    frame.OnKeyCodePressed=function(_,key) if key==KEY_ESCAPE then ClosePDA() end end
    frame.OnRemove=function() if ix.gui.slpPDA==frame then ix.gui.slpPDA=nil end end

    local close=frame:Add("DButton")
    close:SetText("")
    close:SetTooltip("Кнопка на корпусе: выключить ПДА")
    close:SetSize(powerW,powerH); close:SetPos(powerX,powerY)
    close.Paint=function(self,w,h)
        frame.SLPPowerHovered=self:IsHovered()
    end
    close.DoClick=SLP_Click(ClosePDA)

    local nav=frame:Add("DPanel")
    local navX,navY=screenX+12,screenY+34
    local navW=math.floor(screenW*0.235)
    nav:SetPos(navX,navY); nav:SetSize(navW,screenH-46)
    nav.Paint=function(_,w,h)
        surface.SetDrawColor(C.panel); surface.DrawRect(0,0,w,h)
        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,w,h,1)
        draw.SimpleText("МОДУЛИ","SLP_PDA_SMALL",12,16,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        draw.SimpleText("SLP // FIELD UNIT","SLP_PDA_SMALL",12,h-17,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
    end
    local page=frame:Add("DPanel")
    local pageX=navX+navW+10
    page:SetPos(pageX,navY); page:SetSize((screenX+screenW-12)-pageX,screenH-46)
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
            DrawCard(page,22,286,w-44,104,"ТЕКУЩЕЕ МЕСТОПОЛОЖЕНИЕ")
            MakeLabel(page,38,330,w-76,30,string.format("%s   //   X %.0f   Y %.0f   Z %.0f",game.GetMap(),p.x,p.y,p.z),"SLP_PDA_BODY",C.text)
        elseif id=="contacts" then
            local y=80
            for _,ply in ipairs(player.GetAll()) do
                local pf=FactionOf(ply); local row=page:Add("DPanel")
                row:SetPos(22,y); row:SetSize(w-44,52)
                local avatar=row:Add("SpawnIcon"); avatar:SetPos(7,6); avatar:SetSize(40,40); avatar:SetModel(ply:GetModel() or "models/player/kleiner.mdl")
                row.Paint=function(_,rw,rh)
                    surface.SetDrawColor(C.panel2); surface.DrawRect(0,0,rw,rh)
                    surface.SetDrawColor(pf and pf.color or C.line); surface.DrawRect(0,0,4,rh)
                    draw.SimpleText(ply:Nick(),"SLP_PDA_BODY",56,16,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText(pf and pf.name or "НЕ ИДЕНТИФИЦИРОВАН","SLP_PDA_SMALL",56,36,pf and pf.color or C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                    draw.SimpleText(ply==LocalPlayer() and "ЭТО ВЫ" or (voiceActive[ply] and "ПЕРЕДАЧА ГОЛОСА" or "В СЕТИ"),"SLP_PDA_SMALL",rw-12,26,voiceActive[ply] and C.green or C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
                end
                y=y+58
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
            local categories={"ГРУППИРОВКИ","МУТАНТЫ","АРТЕФАКТЫ","ОРУЖИЕ","БОЕПРИПАСЫ","СНАРЯЖЕНИЕ","АНОМАЛИИ","ЗАМЕТКИ"}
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
                if selected~="ЗАМЕТКИ" then for _,entry in ipairs(PDAData.guide or {}) do if entry.category==selected then items[#items+1]=entry end end end
                for _,entry in ipairs(items) do
                    local card=list:Add("DButton"); card:Dock(TOP); card:DockMargin(0,0,0,7); card:SetTall(78); card:SetText("")
                    card.Paint=function(self,cw,ch)
                        surface.SetDrawColor(self:IsHovered() and C.panel3 or C.panel2); surface.DrawRect(0,0,cw,ch)
                        surface.SetDrawColor(C.line); surface.DrawOutlinedRect(0,0,cw,ch,1)
                        draw.SimpleText(entry.title or "БЕЗ НАЗВАНИЯ","SLP_PDA_TAB",12,17,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
                        if selected~="ГРУППИРОВКИ" then
                            local wrapped=SLP_WrapText("SLP_PDA_SMALL",entry.body or "",cw-28)
                            draw.DrawText(table.concat(wrapped,"\n"),"SLP_PDA_SMALL",12,34,C.muted,TEXT_ALIGN_LEFT)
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
            local tabScroller=page:Add("DHorizontalScroller")
            tabScroller:SetPos(22,80); tabScroller:SetSize(w-44,38)
            tabScroller:SetOverlap(-4)
            for _,category in ipairs(categories) do
                local btn=vgui.Create("DButton")
                btn:SetSize(124,34)
                tabScroller:AddPanel(btn)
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
                end)
            end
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
        elseif id=="radio" then
            DrawCard(page,22,82,w-44,190,"МОНИТОР РАДИОЭФИРА")
            local activeCount=0
            for ply,isTalking in pairs(voiceActive) do if isTalking and IsValid(ply) then activeCount=activeCount+1 end end
            MakeLabel(page,42,128,w-84,42,activeCount>0 and ("ОБНАРУЖЕНА АКТИВНОСТЬ: "..activeCount.." ПЕРЕДАЧ(И)") or "АКТИВНЫХ ГОЛОСОВЫХ ПЕРЕДАЧ НЕ ОБНАРУЖЕНО","SLP_PDA_TAB",activeCount>0 and C.green or C.muted)
            MakeLabel(page,42,174,w-84,72,"Монитор отображает активность встроенного голосового чата Garry's Mod. Отдельная система радиоканалов пока не подключена.","SLP_PDA_BODY",C.text)
        elseif id=="board" then
            DrawCard(page,22,82,w-44,190,"ДОСКА ОПЕРАТИВНЫХ ОБЪЯВЛЕНИЙ")
            MakeLabel(page,42,130,w-84,38,"СЛУЖБА ОБЪЯВЛЕНИЙ НЕ ПОДКЛЮЧЕНА","SLP_PDA_BIG",C.warn)
            MakeLabel(page,42,182,w-84,62,"Этот модуль зарезервирован под реальные задания, контракты и объявления. Он не показывает фиктивные поручения: подключение будет выполнено вместе с игровой системой заданий.","SLP_PDA_BODY",C.text)
        end
    end

    local navScroll=nav:Add("DScrollPanel")
    navScroll:SetPos(6,34); navScroll:SetSize(nav:GetWide()-12,nav:GetTall()-64)
    local navBar=navScroll:GetVBar(); navBar:SetWide(5)
    navBar.Paint=function(_,bw,bh) surface.SetDrawColor(8,8,8,150); surface.DrawRect(0,0,bw,bh) end
    navBar.btnGrip.Paint=function(self,bw,bh) surface.SetDrawColor(C.line); surface.DrawRect(1,1,bw-2,bh-2) end
    for i,t in ipairs(TABS) do
        local btn=navScroll:Add("DButton"); btn:SetText(""); btn:Dock(TOP); btn:DockMargin(2,2,7,4); btn:SetTall(37)
        btn.Paint=function(self,w,h)
            local on=active==t[2]
            surface.SetDrawColor(on and Color(48,48,46) or (self:IsHovered() and Color(34,34,32) or C.panel2)); surface.DrawRect(0,0,w,h)
            surface.SetDrawColor(on and C.accent or C.line); surface.DrawRect(0,0,3,h)
            draw.SimpleText(string.format("%02d",i),"SLP_PDA_SMALL",10,h/2,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
            draw.SimpleText(t[1],"SLP_PDA_TAB",36,h/2,on and C.accent or C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
        end
        btn.DoClick=SLP_Click(function() Populate(t[2]) end)
    end
    Populate("map")
    frame.SLPRefresh=function() Populate(active) end
    RequestPDAData()
end

SLP_OpenPDA=OpenPDA
net.Receive("SLP_PDA_Open",function() OpenPDA() end)
net.Receive("SLP_PDA_Data",function()
    PDAData=net.ReadTable() or {posts={},guide={},notes={},personalArchive={},canModerate=false}
    if IsValid(ix.gui.slpPDA) and ix.gui.slpPDA.SLPRefresh then ix.gui.slpPDA.SLPRefresh() end
end)
net.Receive("SLP_PDA_PersonalArchive",function()
    local entry=net.ReadTable() or {}
    PDAData.personalArchive=PDAData.personalArchive or {}
    PDAData.personalArchive[#PDAData.personalArchive+1]=entry
    while #PDAData.personalArchive>50 do table.remove(PDAData.personalArchive,1) end
    if IsValid(ix.gui.slpPDA) and ix.gui.slpPDA.SLPActiveTab=="personal_archive" and ix.gui.slpPDA.SLPRefresh then
        ix.gui.slpPDA.SLPRefresh()
    end
end)
net.Receive("SLP_PDA_Notify",function()
    local kind=net.ReadString(); local author=net.ReadString(); local title=net.ReadString()
    local body=net.ReadString(); local model=net.ReadString(); local faction=net.ReadString()
    SLP_Notice(kind,author,title,body,model,faction)
    if kind=="ОБЪЯВЛЕНИЕ" then
        chat.AddText(Color(166,190,105),"[ОБЪЯВЛЕНИЕ] ",Color(220,224,207),author,Color(145,158,127)," // ",Color(166,190,105),title or "",Color(220,224,207)," — ",body or "")
    else
        chat.AddText(Color(166,190,105),"[СООБЩЕНИЕ] ",Color(220,224,207),author,Color(145,158,127)," // ",body or "")
    end
end)
concommand.Add("slp_pda",OpenPDA)
