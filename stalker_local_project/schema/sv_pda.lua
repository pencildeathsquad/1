-- S.T.A.L.K.E.R. the Local Project — PDA network services
if not SERVER then return end

util.AddNetworkString("SLP_PDA_Open")
util.AddNetworkString("SLP_PDA_RequestData")
util.AddNetworkString("SLP_PDA_Data")
util.AddNetworkString("SLP_PDA_Submit")
util.AddNetworkString("SLP_PDA_AdminDelete")
util.AddNetworkString("SLP_PDA_AdminGuideAdd")
util.AddNetworkString("SLP_PDA_AdminGuideEdit")
util.AddNetworkString("SLP_PDA_AdminGuideDelete")

local function InitTables()
    sql.Query([[CREATE TABLE IF NOT EXISTS slp_pda_posts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        kind TEXT NOT NULL,
        author TEXT NOT NULL,
        steamid TEXT NOT NULL,
        faction TEXT NOT NULL,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        created INTEGER NOT NULL
    )]])
    sql.Query([[CREATE TABLE IF NOT EXISTS slp_pda_guide (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        author TEXT NOT NULL,
        created INTEGER NOT NULL
    )]])
end
hook.Add("Initialize","SLP_PDA_SQLInit",InitTables)
timer.Simple(0,InitTables)

local cooldown={}
local function Allowed(ply,key,delay)
    local id=ply:SteamID64() or ply:SteamID()
    cooldown[id]=cooldown[id] or {}
    if (cooldown[id][key] or 0)>CurTime() then return false end
    cooldown[id][key]=CurTime()+(delay or 2)
    return true
end
local function Clean(value,maxLen)
    value=tostring(value or "")
    value=string.Trim(string.gsub(value,"[%c]"," "))
    value=string.sub(value,1,maxLen or 500)
    return value
end
local function CharacterInfo(ply)
    local ch=ply:GetCharacter()
    local faction=ch and ix.faction.indices[ch:GetFaction()]
    return ch and ch:GetName() or ply:Nick(), faction and faction.name or "Не определена"
end
local function SendData(ply)
    local posts=sql.Query("SELECT * FROM slp_pda_posts ORDER BY created DESC LIMIT 50") or {}
    local guide=sql.Query("SELECT * FROM slp_pda_guide ORDER BY category ASC, title ASC LIMIT 150") or {}
    net.Start("SLP_PDA_Data")
        net.WriteTable({posts=posts,guide=guide,canModerate=ply:IsAdmin() or ply:IsSuperAdmin()})
    net.Send(ply)
end

hook.Add("PlayerSay","SLP_PDA_ChatOpen",function(ply,message)
    local command=string.lower(string.Trim(message or ""))
    if command=="/pda" or command=="!pda" then
        net.Start("SLP_PDA_Open"); net.Send(ply)
        return ""
    end
end)

net.Receive("SLP_PDA_RequestData",function(_,ply)
    if not IsValid(ply) or not ply:IsPlayer() then return end
    SendData(ply)
end)

net.Receive("SLP_PDA_Submit",function(_,ply)
    if not IsValid(ply) or not ply:IsPlayer() or not ply:GetCharacter() then return end
    if not Allowed(ply,"post",12) then return end
    local kind=net.ReadString()
    local title=Clean(net.ReadString(),64)
    local body=Clean(net.ReadString(),500)
    if kind~="board" and kind~="message" then return end
    if #title<3 or #body<5 then return end
    local author,faction=CharacterInfo(ply)
    sql.Query("INSERT INTO slp_pda_posts (kind,author,steamid,faction,title,body,created) VALUES ("..
        sql.SQLStr(kind)..","..sql.SQLStr(author)..","..sql.SQLStr(ply:SteamID64() or ply:SteamID())..","..
        sql.SQLStr(faction)..","..sql.SQLStr(title)..","..sql.SQLStr(body)..","..os.time()..")")
    SendData(ply)
end)

net.Receive("SLP_PDA_AdminDelete",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"delete",1) then return end
    local id=net.ReadUInt(32)
    if id<=0 then return end
    sql.Query("DELETE FROM slp_pda_posts WHERE id="..id)
    SendData(ply)
end)

net.Receive("SLP_PDA_AdminGuideAdd",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"guide",3) then return end
    local category=Clean(net.ReadString(),24)
    local title=Clean(net.ReadString(),64)
    local body=Clean(net.ReadString(),500)
    local valid={["ГРУППИРОВКИ"]=true,["МУТАНТЫ"]=true,["АРТЕФАКТЫ"]=true,["ОРУЖИЕ"]=true,["БОЕПРИПАСЫ"]=true,["СНАРЯЖЕНИЕ"]=true,["АНОМАЛИИ"]=true,["ПРОЧЕЕ"]=true}
    if not valid[category] or #title<2 or #body<5 then return end
    sql.Query("INSERT INTO slp_pda_guide (category,title,body,author,created) VALUES ("..
        sql.SQLStr(category)..","..sql.SQLStr(title)..","..sql.SQLStr(body)..","..sql.SQLStr(ply:Nick())..","..os.time()..")")
    SendData(ply)
end)

net.Receive("SLP_PDA_AdminGuideEdit",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"guideedit",2) then return end
    local id=net.ReadUInt(32)
    local title=Clean(net.ReadString(),64)
    local body=Clean(net.ReadString(),500)
    if id<=0 or #title<2 or #body<5 then return end
    sql.Query("UPDATE slp_pda_guide SET title="..sql.SQLStr(title)..", body="..sql.SQLStr(body).." WHERE id="..id)
    SendData(ply)
end)

net.Receive("SLP_PDA_AdminGuideDelete",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"guidedelete",1) then return end
    local id=net.ReadUInt(32)
    if id<=0 then return end
    sql.Query("DELETE FROM slp_pda_guide WHERE id="..id)
    SendData(ply)
end)

hook.Add("PlayerDisconnected","SLP_PDA_CooldownCleanup",function(ply)
    cooldown[ply:SteamID64() or ply:SteamID()]=nil
end)
