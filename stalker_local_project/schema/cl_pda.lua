-- S.T.A.L.K.E.R. the Local Project — functional PDA shell / phase 02
if not CLIENT then return end

local C = {
    bg=Color(5,8,7,250), panel=Color(14,20,16,250), panel2=Color(24,33,26,250),
    line=Color(91,112,73,220), text=Color(220,224,207), muted=Color(145,158,127),
    accent=Color(166,190,105), green=Color(119,190,87), warn=Color(190,151,83)
}
surface.CreateFont("SLP_PDA_TITLE",{font="Roboto Condensed",size=27,weight=900,extended=true})
surface.CreateFont("SLP_PDA_TAB",{font="Roboto Condensed",size=16,weight=800,extended=true})
surface.CreateFont("SLP_PDA_BODY",{font="Roboto",size=15,weight=500,extended=true})
surface.CreateFont("SLP_PDA_SMALL",{font="Roboto Mono",size=11,weight=600,extended=true})

local TABS={
 {"КАРТА","map"},{"ОБЪЯВЛЕНИЯ","board"},{"СТАТИСТИКА","stats"},{"ОТНОШЕНИЯ","relations"},
 {"КОНТАКТЫ","contacts"},{"СПРАВОЧНИК","guide"},{"РАДИО","radio"},{"СООБЩЕНИЯ","messages"}
}

local function OpenPDA()
 if IsValid(ix.gui.slpPDA) then ix.gui.slpPDA:Remove() return end
 local frame=vgui.Create("DFrame")
 ix.gui.slpPDA=frame
 frame:SetSize(math.min(ScrW()-48,1180),math.min(ScrH()-48,740))
 frame:Center() frame:SetTitle("") frame:ShowCloseButton(false) frame:SetDraggable(false) frame:MakePopup()
 frame.Paint=function(_,w,h)
  surface.SetDrawColor(C.bg) surface.DrawRect(0,0,w,h)
  surface.SetDrawColor(C.line) surface.DrawOutlinedRect(0,0,w,h,2)
  surface.SetDrawColor(17,25,19,255) surface.DrawRect(10,10,w-20,54)
  draw.SimpleText("S.T.A.L.K.E.R.  //  FIELD PDA","SLP_PDA_TITLE",25,37,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
  draw.SimpleText("ZONE NETWORK  •  LOCAL SESSION","SLP_PDA_SMALL",w-60,26,C.green,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
  draw.SimpleText(os.date("%d.%m.%Y  //  %H:%M:%S"),"SLP_PDA_SMALL",w-60,46,C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
  surface.SetDrawColor(C.line) surface.DrawRect(18,72,w-36,1)
  local pulse=math.abs(math.sin(RealTime()*2.5))
  surface.SetDrawColor(100,220,110,80+pulse*150) surface.DrawRect(w-35,31,6,6)
 end
 frame.OnKeyCodePressed=function(self,key) if key==KEY_ESCAPE then self:Close() end end

 local close=frame:Add("DButton")
 close:SetText("×") close:SetFont("SLP_PDA_TITLE") close:SetTextColor(C.text)
 close:SetSize(34,32) close:SetPos(frame:GetWide()-48,20)
 close.Paint=function(self,w,h)
  surface.SetDrawColor(self:IsHovered() and Color(80,45,36) or C.panel2) surface.DrawRect(0,0,w,h)
  surface.SetDrawColor(C.line) surface.DrawOutlinedRect(0,0,w,h,1)
 end
 close.DoClick=function() frame:Close() end

 local nav=frame:Add("DPanel")
 nav:SetPos(18,84) nav:SetSize(178,frame:GetTall()-102)
 nav.Paint=function(_,w,h)
  surface.SetDrawColor(C.panel) surface.DrawRect(0,0,w,h)
  surface.SetDrawColor(C.line) surface.DrawOutlinedRect(0,0,w,h,1)
  draw.SimpleText("МОДУЛИ","SLP_PDA_SMALL",12,16,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
 end
 local page=frame:Add("DPanel")
 page:SetPos(208,84) page:SetSize(frame:GetWide()-226,frame:GetTall()-102)
 page.Paint=function(_,w,h)
  surface.SetDrawColor(C.panel) surface.DrawRect(0,0,w,h)
  surface.SetDrawColor(C.line) surface.DrawOutlinedRect(0,0,w,h,1)
 end

 local active="stats"
 local buttons={}
 local function Clear()
  for _,child in ipairs(page:GetChildren()) do child:Remove() end
 end
 local function Label(x,y,w,h,txt,font,col)
  local l=page:Add("DLabel") l:SetPos(x,y) l:SetSize(w,h)
  l:SetText(txt) l:SetFont(font or "SLP_PDA_BODY") l:SetTextColor(col or C.text)
  l:SetWrap(true) return l
 end
 local function Card(x,y,w,h,title)
  local p=page:Add("DPanel") p:SetPos(x,y) p:SetSize(w,h)
  p.Paint=function(_,pw,ph)
   surface.SetDrawColor(C.panel2) surface.DrawRect(0,0,pw,ph)
   surface.SetDrawColor(C.line) surface.DrawOutlinedRect(0,0,pw,ph,1)
   draw.SimpleText(title,"SLP_PDA_SMALL",12,16,C.accent,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
   surface.SetDrawColor(C.line.r,C.line.g,C.line.b,80) surface.DrawRect(10,30,pw-20,1)
  end
  return p
 end
 local function Row(parent,y,w,key,value,color)
  local r=parent:Add("DPanel") r:SetPos(10,y) r:SetSize(w-20,34)
  r.Paint=function(_,rw,rh)
   surface.SetDrawColor(40,50,39,100) surface.DrawRect(0,rh-1,rw,1)
   draw.SimpleText(key,"SLP_PDA_SMALL",7,16,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
   draw.SimpleText(tostring(value or "НЕТ ДАННЫХ"),"SLP_PDA_BODY",rw-7,16,color or C.text,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
  end
 end
 local function Populate(id)
  active=id Clear()
  local w,h=page:GetWide(),page:GetTall()
  local tabTitle,tabName
  for _,t in ipairs(TABS) do if t[2]==id then tabTitle=t[1] tabName=t[1] break end end
  Label(22,16,w-44,34,tabTitle or "PDA","SLP_PDA_TITLE",C.accent)
  Label(23,48,w-46,20,"FIELD TERMINAL  //  "..string.upper(id),"SLP_PDA_SMALL",C.muted)
  local ch=LocalPlayer():GetCharacter()
  local fac=ch and ix.faction.indices[ch:GetFaction()]
  if id=="stats" then
   local a=Card(22,82,w*0.48-28,190,"БИОМЕТРИЯ")
   Row(a,40,a:GetWide(),"ЗДОРОВЬЕ",LocalPlayer():Health().." HP",C.green)
   Row(a,76,a:GetWide(),"БРОНЯ",LocalPlayer():Armor(),C.accent)
   Row(a,112,a:GetWide(),"СОСТОЯНИЕ",LocalPlayer():Alive() and "АКТИВЕН" or "НЕДОСТУПЕН",C.green)
   local b=Card(w*0.5+2,82,w*0.5-24,190,"ИДЕНТИФИКАЦИЯ")
   Row(b,40,b:GetWide(),"ПОЗЫВНОЙ",ch and ch:GetName() or "НЕ АВТОРИЗОВАН")
   Row(b,76,b:GetWide(),"ГРУППИРОВКА",fac and fac.name or "НЕ ОПРЕДЕЛЕНА",fac and fac.color)
   Row(b,112,b:GetWide(),"ID",ch and ch:GetID() or "—",C.accent)
   local p=LocalPlayer():GetPos()
   local c=Card(22,286,w-44,90,"ТЕКУЩИЕ КООРДИНАТЫ")
   Label(36,330,w-72,28,string.format("X  %.0f     Y  %.0f     Z  %.0f",p.x,p.y,p.z),"SLP_PDA_BODY",C.text)
  elseif id=="contacts" then
   local y=84
   for _,ply in ipairs(player.GetAll()) do
    local pc=ply:GetCharacter() local pf=pc and ix.faction.indices[pc:GetFaction()]
    local r=page:Add("DPanel") r:SetPos(22,y) r:SetSize(w-44,43)
    r.Paint=function(_,rw,rh)
     surface.SetDrawColor(C.panel2) surface.DrawRect(0,0,rw,rh)
     surface.SetDrawColor(pf and pf.color or C.line) surface.DrawRect(0,0,4,rh)
     draw.SimpleText(ply:Nick(),"SLP_PDA_BODY",13,13,C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
     draw.SimpleText(pf and pf.name or "НЕ ИДЕНТИФИЦИРОВАН","SLP_PDA_SMALL",13,31,pf and pf.color or C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
     draw.SimpleText(ply==LocalPlayer() and "ЭТО ВЫ" or "В СЕТИ","SLP_PDA_SMALL",rw-12,22,C.green,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
    end
    y=y+49
   end
  elseif id=="relations" or id=="guide" then
   local y=84
   for _,f in SortedPairsByMemberValue(ix.faction.teams,"name") do
    local r=page:Add("DPanel") r:SetPos(22,y) r:SetSize(w-44,id=="guide" and 62 or 38)
    r.Paint=function(_,rw,rh)
     surface.SetDrawColor(C.panel2) surface.DrawRect(0,0,rw,rh)
     surface.SetDrawColor(f.color or C.line) surface.DrawRect(0,0,4,rh)
     draw.SimpleText(f.name,"SLP_PDA_TAB",13,17,f.color or C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
     if id=="guide" then
      draw.SimpleText(string.sub(f.description or "Запись отсутствует.",1,130).."...","SLP_PDA_SMALL",13,43,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
     else
      draw.SimpleText(f.index==(ch and ch:GetFaction()) and "ВАША ГРУППИРОВКА" or "РЕПУТАЦИЯ НЕ НАСТРОЕНА","SLP_PDA_SMALL",rw-12,19,C.muted,TEXT_ALIGN_RIGHT,TEXT_ALIGN_CENTER)
     end
    end
    y=y+(id=="guide" and 68 or 44)
   end
  else
   local messages={
    map={"КАРТОГРАФИЧЕСКИЙ МОДУЛЬ","Карта не подключена. Для отображения необходимы игровые map-ресурсы и навигационные данные."},
    board={"ДОСКА ОБЪЯВЛЕНИЙ","Модуль ожидает подключения системы заданий и объявлений."},
    radio={"РАДИОПРИЁМНИК","Нет доступного радиоканала. Модуль ожидает игровую систему радиосвязи."},
    messages={"АРХИВ СООБЩЕНИЙ","Нет подключённого сервиса личных сообщений и системных уведомлений."}
   }
   local m=messages[id] or {"МОДУЛЬ","Нет данных."}
   local c=Card(22,84,w-44,150,m[1])
   Label(38,132,w-76,76,m[2],"SLP_PDA_BODY",C.warn)
  end
  for key,btn in pairs(buttons) do btn:SetSelected(key==id) end
 end

 for i,t in ipairs(TABS) do
  local btn=nav:Add("DButton") buttons[t[2]]=btn
  btn:SetText("") btn:SetPos(8,38+(i-1)*43) btn:SetSize(nav:GetWide()-16,37)
  btn.Paint=function(self,w,h)
   local on=active==t[2]
   surface.SetDrawColor(on and Color(48,64,42) or (self:IsHovered() and Color(35,47,35) or C.panel2))
   surface.DrawRect(0,0,w,h)
   surface.SetDrawColor(on and C.accent or C.line) surface.DrawRect(0,0,3,h)
   draw.SimpleText(string.format("%02d",i),"SLP_PDA_SMALL",10,h/2,C.muted,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
   draw.SimpleText(t[1],"SLP_PDA_TAB",36,h/2,on and C.accent or C.text,TEXT_ALIGN_LEFT,TEXT_ALIGN_CENTER)
  end
  btn.DoClick=function() Populate(t[2]) end
 end
 Populate("stats")
end

concommand.Add("slp_pda",OpenPDA)
hook.Add("OnPlayerChat","SLP_PDA_ChatCommand",function(ply,message)
 if ply==LocalPlayer() and string.Trim(string.lower(message or ""))=="/pda" then OpenPDA() return true end
end)
