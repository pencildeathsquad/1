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
    local seed={
        {"МУТАНТЫ","Плоть","Мутировавшее животное, обычно встречающееся небольшими группами. Не стоит недооценивать скорость и агрессию стаи."},
        {"МУТАНТЫ","Снорк","Опасный мутант, передвигающийся низко к земле и атакующий резкими прыжками."},
        {"МУТАНТЫ","Кровосос","Хищник, способный становиться малозаметным. В ближнем бою крайне опасен."},
        {"МУТАНТЫ","Контролёр","Псионически активный мутант. При контакте необходимо искать укрытие и не приближаться."},
        {"МУТАНТЫ","Псевдогигант","Крупный и чрезвычайно живучий мутант. Прямое столкновение крайне нежелательно."},
        {"МУТАНТЫ","Псевдособака","Хищник, охотящийся стаями и использующий отвлекающие образы."},
        {"АРТЕФАКТЫ","Медуза","Распространённый артефакт. Перед подбором проверь фон и используй детектор."},
        {"АРТЕФАКТЫ","Каменный цветок","Артефакт, формирующийся в определённых аномальных зонах."},
        {"АРТЕФАКТЫ","Душа","Редкий артефакт. Не приближайся к неизвестному объекту без детектора."},
        {"АРТЕФАКТЫ","Огненный шар","Артефакт, связанный с термическими аномалиями. Работай в защитном снаряжении."},
        {"АРТЕФАКТЫ","Компас","Редкий артефакт с необычными свойствами."},
        {"ОРУЖИЕ","АК-74","Автомат под патрон 5,45×39 мм. Надёжная платформа, широко распространённая в Зоне."},
        {"ОРУЖИЕ","АКМ","Автомат под патрон 7,62×39 мм."},
        {"ОРУЖИЕ","ВСС «Винторез»","Специальная малошумная винтовка под патрон 9×39 мм."},
        {"ОРУЖИЕ","СВД","Самозарядная снайперская винтовка под патрон 7,62×54 мм R."},
        {"ОРУЖИЕ","ПП-19 «Бизон»","Пистолет-пулемёт; доступность зависит от снабжения."},
        {"БОЕПРИПАСЫ","5,45×39 мм","Распространённый промежуточный патрон для автоматов семейства АК."},
        {"БОЕПРИПАСЫ","7,62×39 мм","Промежуточный винтовочный патрон."},
        {"БОЕПРИПАСЫ","5,56×45 мм NATO","Патрон для части западных образцов оружия."},
        {"БОЕПРИПАСЫ","9×39 мм","Тяжёлый дозвуковой патрон для специализированного оружия."},
        {"БОЕПРИПАСЫ","12×70 мм","Гладкоствольные патроны; встречаются дробовые и пулевые варианты."},
        {"СНАРЯЖЕНИЕ","Детектор артефактов","Помогает обнаруживать аномальные объекты. Модели отличаются дальностью и точностью."},
        {"СНАРЯЖЕНИЕ","Болты","Используются для проверки подозрительных участков и поиска границ аномалий."},
        {"СНАРЯЖЕНИЕ","Аптечка","Средство первой помощи."},
        {"СНАРЯЖЕНИЕ","Бинт","Помогает остановить кровотечение."},
        {"СНАРЯЖЕНИЕ","Антирад","Применяется для снижения радиационного поражения."},
        {"АНОМАЛИИ","Электра","Электрическая аномалия. Опасна разрядами; проверяй путь болтами."},
        {"АНОМАЛИИ","Жарка","Термическая аномалия, способная нанести тяжёлые ожоги."},
        {"АНОМАЛИИ","Воронка","Гравитационная аномалия с сильным притяжением."},
        {"АНОМАЛИИ","Карусель","Гравитационная аномалия, опасная резкими вращательными воздействиями."}
    }
    for _,entry in ipairs(seed) do
        local exists=sql.QueryValue("SELECT id FROM slp_pda_guide WHERE category="..sql.SQLStr(entry[1]).." AND title="..sql.SQLStr(entry[2]).." LIMIT 1")
        if not exists then
            sql.Query("INSERT INTO slp_pda_guide (category,title,body,author,created) VALUES ("..sql.SQLStr(entry[1])..","..sql.SQLStr(entry[2])..","..sql.SQLStr(entry[3])..", 'АРХИВ ЗОНЫ',"..os.time()..")")
        end
    end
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
