-- S.T.A.L.K.E.R. the Local Project — PDA network services
if not SERVER then return end

util.AddNetworkString("SLP_PDA_Open")
util.AddNetworkString("SLP_IWP_PDA_Close")
util.AddNetworkString("SLP_PDA_RequestData")
util.AddNetworkString("SLP_PDA_Data")
util.AddNetworkString("SLP_PDA_Submit")
util.AddNetworkString("SLP_PDA_AdminDelete")
util.AddNetworkString("SLP_PDA_AdminGuideAdd")
util.AddNetworkString("SLP_PDA_AdminGuideEdit")
util.AddNetworkString("SLP_PDA_AdminGuideDelete")
util.AddNetworkString("SLP_PDA_Notify")
util.AddNetworkString("SLP_PDA_NoteAdd")
util.AddNetworkString("SLP_PDA_NoteEdit")
util.AddNetworkString("SLP_PDA_NoteDelete")
util.AddNetworkString("SLP_PDA_PersonalArchive")
util.AddNetworkString("SLP_PDA_Event")

-- Distribute PDA audio and main-menu artwork from the installed gamemode folder.
local SLP_RESOURCE_FILES = {
    "gamemodes/stalker_local_project/sound/PDA/pda_draw.ogg",
    "gamemodes/stalker_local_project/sound/PDA/pda_holster.ogg",
    "gamemodes/stalker_local_project/sound/PDA/pda_btn_press.ogg",
    "gamemodes/stalker_local_project/sound/PDA/pda_quest.mp3",
    "gamemodes/stalker_local_project/sound/PDA/pda_message.mp3",




    "gamemodes/stalker_local_project/content/materials/stalker_local_project/menu_phon.png",
    "gamemodes/stalker_local_project/content/materials/stalker_local_project/menu_phon.vmt",
    "gamemodes/stalker_local_project/content/materials/stalker_local_project/menu_title.png",
    "gamemodes/stalker_local_project/content/materials/stalker_local_project/menu_title.vmt",
    "gamemodes/stalker_local_project/content/sound/PDA/menu.mp3"
}
for _, path in ipairs(SLP_RESOURCE_FILES) do resource.AddFile(path) end

-- Personal archive is intentionally memory-only: it resets on server restart.
local PERSONAL_ARCHIVE_LIMIT = 50
local personalArchive = {}

local function ArchiveTime()
    return os.date("%H:%M:%S")
end

local function AddPersonalArchive(client, kind, author, body)
    if not IsValid(client) or not client:IsPlayer() or not client:GetCharacter() then return false end
    personalArchive[client] = personalArchive[client] or {}
    local entries = personalArchive[client]
    local entry = {
        kind = string.sub(tostring(kind or "СОБЫТИЕ"), 1, 32),
        author = tostring(author or "СИСТЕМА"),
        body = tostring(body or ""),
        time = ArchiveTime()
    }
    entries[#entries + 1] = entry
    while #entries > PERSONAL_ARCHIVE_LIMIT do table.remove(entries, 1) end
    net.Start("SLP_PDA_PersonalArchive")
        net.WriteTable(entry)
    net.Send(client)
    return true
end

SLP = SLP or {}
SLP.PDA = SLP.PDA or {}
SLP.PDA.AddPersonalArchive = AddPersonalArchive
-- Private system event channel for future quests, emissions and character events.
-- Pass a player to notify one recipient; pass nil to notify the whole session.
function SLP.PDA.NotifyEvent(client, kind, title, body)
    kind = string.sub(tostring(kind or "СОБЫТИЕ"), 1, 32)
    title = string.sub(tostring(title or "СИСТЕМНОЕ СОБЫТИЕ"), 1, 96)
    body = string.sub(tostring(body or ""), 1, 500)
    local function Send(target)
        if not IsValid(target) or not target:IsPlayer() then return end
        net.Start("SLP_PDA_Event")
            net.WriteString(kind)
            net.WriteString(title)
            net.WriteString(body)
        net.Send(target)
        AddPersonalArchive(target, kind, "СИСТЕМА", title .. " — " .. body)
    end
    if IsValid(client) and client:IsPlayer() then Send(client)
    else for _, target in ipairs(player.GetAll()) do Send(target) end end
end


local function InitTables()
    sql.Query([[CREATE TABLE IF NOT EXISTS slp_pda_posts (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        kind TEXT NOT NULL,
        author TEXT NOT NULL,
        steamid TEXT NOT NULL,
        faction TEXT NOT NULL,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        created INTEGER NOT NULL,
        model TEXT NOT NULL DEFAULT ''
    )]])
    sql.Query([[CREATE TABLE IF NOT EXISTS slp_pda_guide (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT NOT NULL,
        title TEXT NOT NULL,
        body TEXT NOT NULL,
        author TEXT NOT NULL,
        created INTEGER NOT NULL
    )]])
    sql.Query([[CREATE TABLE IF NOT EXISTS slp_pda_notes (id INTEGER PRIMARY KEY AUTOINCREMENT, steamid TEXT NOT NULL, title TEXT NOT NULL, body TEXT NOT NULL, created INTEGER NOT NULL)]])
    local columns=sql.Query("PRAGMA table_info(slp_pda_posts)") or {}
    local hasModel=false
    for _,column in ipairs(columns) do if column.name=="model" then hasModel=true break end end
    if not hasModel then sql.Query("ALTER TABLE slp_pda_posts ADD COLUMN model TEXT NOT NULL DEFAULT ''") end
    local seed={
        {"РАНГИ","Ранги сталкеров","РАНГИ СТАЛКЕРОВ // ПАМЯТКА ЕДИНОЙ СЕТИ\n\nРанг отражает личный опыт, навыки и достижения сталкера в Зоне. Он не является мерой богатства, не определяет отношение группировок и не говорит о моральных качествах человека. Репутация и ранг — разные вещи.\n\nНОВИЧОК — недавно пришедший в Зону. Ещё только учится ориентироваться, распознавать опасности и соблюдать негласные правила выживания.\n\nСТАЖЁР — освоил основы. Уже увереннее держится в рейдах, знает цену подготовке и начинает понимать повадки Зоны.\n\nОПЫТНЫЙ — не первый день за Периметром. Знаком с распространёнными угрозами, умеет действовать самостоятельно и сохранять голову холодной.\n\nПРОФЕССИОНАЛ — подготовленный и надёжный сталкер. Умеет планировать вылазки, оценивать риски и справляться со сложными задачами.\n\nВЕТЕРАН — прошёл через множество опасных передряг. Его опыт заслуживает уважения, а советы нередко оказываются ценнее хорошего снаряжения.\n\nЭКСПЕРТ — глубоко изучил многие стороны Зоны. Способен распознавать сложные угрозы и находить выход там, где другие теряются.\n\nМАСТЕР — один из наиболее умелых сталкеров. За плечами серьёзный опыт, а имя может быть известно далеко за пределами родного лагеря.\n\nЛЕГЕНДА — исключительная фигура Зоны. О таких людях рассказывают истории у костров, а их поступки становятся частью местных преданий.\n\nПомни: высокий ранг не делает человека бессмертным. В Зоне ошибку не прощают никому."},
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
        {"АНОМАЛИИ","Карусель","Гравитационная аномалия, опасная резкими вращательными воздействиями."},
        {"МУТАНТЫ","Тушкан","Мелкий стайный мутант. Большая стая способна окружить и быстро измотать сталкера."},
        {"МУТАНТЫ","Бюрер","Псионический мутант, способный воздействовать на предметы и оружие на расстоянии."},
        {"МУТАНТЫ","Химера","Быстрый хищник с мощными прыжками. Опасен в ближнем бою и при атаке с фланга."},
        {"МУТАНТЫ","Излом","Мутант с необычной анатомией и сильными конечностями. Не подпускай его близко."},
        {"МУТАНТЫ","Зомбированный","Человек, поражённый пси-воздействием. Может сохранять оружие и нападать группами."},
        {"МУТАНТЫ","Пси-собака","Псионический мутант, создающий фантомные образы и сбивающий сталкера с толку."},
        {"МУТАНТЫ","Слепой пёс","Стайный хищник с развитым слухом и агрессивным поведением."},
        {"АРТЕФАКТЫ","Выверт","Артефакт гравитационного происхождения, встречающийся в гравитационных аномалиях."},
        {"АРТЕФАКТЫ","Грави","Гравитационный артефакт. Перед использованием изучи свойства и уровень радиации."},
        {"АРТЕФАКТЫ","Золотая рыбка","Редкий гравитационный артефакт, высоко ценимый торговцами и исследователями."},
        {"АРТЕФАКТЫ","Вспышка","Электрический артефакт, связанный с электрическими аномалиями."},
        {"АРТЕФАКТЫ","Батарейка","Артефакт электрической природы. Свойства зависят от разновидности и состояния находки."},
        {"АРТЕФАКТЫ","Капля","Термический артефакт, формирующийся в горячих аномальных зонах."},
        {"АРТЕФАКТЫ","Кристалл","Артефакт, связанный с экстремально горячими аномалиями."},
        {"АРТЕФАКТЫ","Пламя","Редкий термический артефакт. Требует осторожного обращения."},
        {"АРТЕФАКТЫ","Снежинка","Редкий артефакт с необычными защитными свойствами."},
        {"АРТЕФАКТЫ","Глаз","Артефакт, встречающийся в термических аномалиях."},
        {"АРТЕФАКТЫ","Колобок","Артефакт гравитационного происхождения с необычными свойствами."},
        {"АРТЕФАКТЫ","Пружина","Артефакт, связанный с гравитационными аномалиями."},
        {"АРТЕФАКТЫ","Лунный свет","Электрический артефакт, представляющий интерес для опытных сталкеров."},
        {"АРТЕФАКТЫ","Ночная звезда","Гравитационный артефакт, ценимый за свои свойства."},
        {"АРТЕФАКТЫ","Пустышка","Артефакт с аномальными свойствами. Изучи воздействие перед применением."},
        {"АНОМАЛИИ","Трамплин","Гравитационная аномалия, резко подбрасывающая и повреждающая всё в зоне действия."},
        {"АНОМАЛИИ","Кисель","Химическая аномалия с едкой средой. Не пересекай без подходящей защиты."},
        {"АНОМАЛИИ","Газировка","Химическая аномалия, выделяющая опасные испарения."},
        {"АНОМАЛИИ","Ржавые волосы","Опасная химическая аномалия с протяжённой зоной воздействия."},
        {"АНОМАЛИИ","Жгучий пух","Термическая аномалия, способная воспламенять и обжигать."},
        {"АНОМАЛИИ","Пси-поле","Область сильного псионического воздействия. Требуется специальная защита."},
        {"ОРУЖИЕ","ОЦ-14 «Гроза»","Компактный автоматно-гранатомётный комплекс, встречающийся в нескольких конфигурациях."},
        {"ОРУЖИЕ","АС «Вал»","Бесшумный автомат под патрон 9×39 мм."},
        {"ОРУЖИЕ","СР-3 «Вихрь»","Компактный автомат под патрон 9×39 мм."},
        {"ОРУЖИЕ","ТОЗ-34","Двуствольное охотничье ружьё."},
        {"ОРУЖИЕ","СПАС-12","Тактический дробовик, использующий патроны 12-го калибра."},
        {"ОРУЖИЕ","ГП-25","Подствольный гранатомёт для совместимых автоматов."},
        {"ОРУЖИЕ","РПГ-7","Редкое тяжёлое вооружение для поражения защищённых целей."},
        {"БОЕПРИПАСЫ","9×18 мм","Пистолетный патрон, используемый рядом распространённых образцов оружия."},
        {"БОЕПРИПАСЫ","9×19 мм","Пистолетный патрон для ряда современных образцов оружия."},
        {"БОЕПРИПАСЫ","7,62×54 мм R","Винтовочный патрон для пулемётов и снайперских винтовок."},
        {"БОЕПРИПАСЫ","Подствольные гранаты","Боеприпасы для совместимых подствольных гранатомётов."},
        {"СНАРЯЖЕНИЕ","Экзоскелет","Тяжёлый защитный костюм с усилением подвижности и высокой грузоподъёмностью."},
        {"СНАРЯЖЕНИЕ","Комбинезон СЕВА","Защитный костюм с фильтрацией и повышенной защитой от аномальных воздействий."},
        {"СНАРЯЖЕНИЕ","Булат","Бронекостюм военного типа с усиленной защитой."},
        {"СНАРЯЖЕНИЕ","ПНВ","Прибор ночного видения. Эффективность зависит от поколения и состояния."},
        {"СНАРЯЖЕНИЕ","Пси-шлем","Защищает от псионического воздействия в опасных зонах."},
        {"СНАРЯЖЕНИЕ","Детектор «Сварог»","Продвинутый детектор аномалий и артефактов."},
        {"ЛОКАЦИИ","Кордон","Пограничная территория, через которую многие сталкеры впервые попадают в Зону."},
        {"ЛОКАЦИИ","Свалка","Опасная территория среди скоплений металлолома и лагерей сталкеров."},
        {"ЛОКАЦИИ","Агропром","Промышленный комплекс с подземными коммуникациями и опасными обитателями."},
        {"ЛОКАЦИИ","Янтарь","Территория с сильным псионическим воздействием и исследовательской инфраструктурой."},
        {"ЛОКАЦИИ","Радар","Опасная область с мощным пси-излучением."},
        {"ЛОКАЦИИ","Припять","Заброшенный город в глубине Зоны."},
        {"ЯВЛЕНИЯ","Выброс","Масштабное аномальное явление. Немедленно ищи надёжное укрытие."},
        {"ЯВЛЕНИЯ","Пси-шторм","Опасное усиление псионической активности. Избегай открытых участков."},
        {"ЯВЛЕНИЯ","Радиационный фон","Ионизирующее излучение, накапливающееся при нахождении в заражённых местах."},
        {"ПРОЧЕЕ","Правило проверки аномалий","Бросай болт перед собой, чтобы выявить невидимые границы аномальных полей."},
        {"ПРОЧЕЕ","Правило поиска артефактов","Сканируй местность постепенно и оцени радиационный фон до подбора находки."}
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

local function CleanUTF8(value,maxChars)
    value=tostring(value or "")
    value=string.Trim(string.gsub(value,"[%c]"," "))
    local length=utf8.len(value)
    if length and length>maxChars then value=utf8.sub(value,1,maxChars) end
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
    local notes=sql.Query("SELECT id,title,body,created FROM slp_pda_notes WHERE steamid="..sql.SQLStr(ply:SteamID64() or ply:SteamID()).." ORDER BY created DESC LIMIT 80") or {}
    local archive=personalArchive[ply] or {}
    net.Start("SLP_PDA_Data")
        net.WriteTable({posts=posts,guide=guide,notes=notes,personalArchive=archive,canModerate=ply:IsAdmin() or ply:IsSuperAdmin()})
    net.Send(ply)
end
local function BroadcastData()
    for _,target in ipairs(player.GetAll()) do SendData(target) end
end

hook.Add("PlayerMessageSend", "SLP_PDA_CaptureNearbyRoleplay", function(speaker, chatType, text, anonymous, receivers)
    local allowed = {ic=true, me=true, it=true, w=true, y=true}
    chatType = string.lower(tostring(chatType or ""))
    if not allowed[chatType] or not istable(receivers) then return end
    local character = IsValid(speaker) and speaker:GetCharacter()
    local author = character and character:GetName() or (IsValid(speaker) and speaker:Nick() or "Неизвестный")
    local labels = {ic="РЕЧЬ РЯДОМ", me="ДЕЙСТВИЕ РЯДОМ", it="ОПИСАНИЕ РЯДОМ", w="ШЁПОТ", y="КРИК"}
    local body = tostring(text or "")
    if anonymous then author = "НЕИЗВЕСТНЫЙ" end
    for _, listener in ipairs(receivers) do
        if IsValid(listener) and listener:GetCharacter() then
            AddPersonalArchive(listener, labels[chatType] or "RP", author, body)
        end
    end
end)

-- Any character-specific reputation change becomes a private archive entry.
hook.Add("SLP_ReputationChanged", "SLP_PDA_ArchiveReputation", function(character, factionID, oldValue, newValue, reason)
    if not character or not character.GetPlayer then return end
    local client = character:GetPlayer()
    if not IsValid(client) then return end
    local factionName = tostring(factionID or "неизвестно")
    for _, faction in pairs(ix.faction.teams or {}) do
        if SLP.Reputation and SLP.Reputation.NormalizeFactionID(faction.uniqueID) == factionID then
            factionName = faction.name or factionName
            break
        end
    end
    AddPersonalArchive(client, "ИЗМЕНЕНИЕ РЕПУТАЦИИ", "СИСТЕМА", string.format(
        "Репутация с группировкой «%s»: %d → %d (%+d).", factionName, oldValue, newValue, newValue - oldValue
    ))
end)

hook.Add("CharacterLoaded", "SLP_PDA_ResetArchiveForCharacter", function(character)
    if not character or not character.GetPlayer then return end
    local client = character:GetPlayer()
    if IsValid(client) then
        personalArchive[client] = {}
    end
end)

hook.Add("PlayerDisconnected", "SLP_PDA_ClearPersonalArchive", function(ply)
    personalArchive[ply] = nil
end)

local function SendPDAOpen(client)
    if (!IsValid(client) or !client:IsPlayer()) then return end

    -- The Sandstorm base owns the PDA's aim state and native aim animations.
    local weapon = client:GetActiveWeapon()
    if (IsValid(weapon) and weapon:GetClass() == "weapon_iwp_pda"
        and isfunction(weapon.GetAiming) and isfunction(weapon.SetAimState)) then
        weapon:SetAimState(not weapon:GetAiming())
    end

    net.Start("SLP_PDA_Open")
    net.Send(client)
end

-- The physical PDA screen uses the mouse clicker while raised. A dedicated
-- close request lets the client lower it with RMB without opening Sandbox UI.
net.Receive("SLP_IWP_PDA_Close", function(_, client)
    if (!IsValid(client) or !client:IsPlayer()) then return end
    local weapon = client:GetActiveWeapon()
    if (!IsValid(weapon) or weapon:GetClass() ~= "weapon_iwp_pda") then return end
    if isfunction(weapon.GetAiming) and isfunction(weapon.SetAimState) and weapon:GetAiming() then
        weapon:SetAimState(false)
    end
end)

-- Register as a native Helix command as well as a chat fallback. This avoids
-- command-parser differences between Helix versions and keeps /pda on the
-- exact same client OpenPDA implementation used by the physical IWP device.
if (ix and ix.command) then
    ix.command.Add("pda", {
        description = "Открыть персональный полевой терминал.",
        OnRun = function(self, client)
            SendPDAOpen(client)
        end
    })
end

hook.Add("PlayerSay","SLP_PDA_ChatOpen",function(ply,message)
    local command=string.lower(string.Trim(message or ""))
    if command=="/pda" or command=="!pda" then
        SendPDAOpen(ply)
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
    local title=CleanUTF8(net.ReadString(),64)
    local body=CleanUTF8(net.ReadString(),255)
    if kind~="board" and kind~="message" then return end
    local titleLength=utf8.len(title) or #title
    local bodyLength=utf8.len(body) or #body
    if (kind=="board" and titleLength<3) or (kind=="message" and titleLength>0) or bodyLength<5 then return end
    local author,faction=CharacterInfo(ply)
    local model=Clean(ply:GetModel() or "",128)
    sql.Query("INSERT INTO slp_pda_posts (kind,author,steamid,faction,title,body,created,model) VALUES ("..
        sql.SQLStr(kind)..","..sql.SQLStr(author)..","..sql.SQLStr(ply:SteamID64() or ply:SteamID())..","..
        sql.SQLStr(faction)..","..sql.SQLStr(title)..","..sql.SQLStr(body)..","..os.time()..","..sql.SQLStr(model)..")")
    net.Start("SLP_PDA_Notify")
        net.WriteString(kind=="board" and "ОБЪЯВЛЕНИЕ" or "СООБЩЕНИЕ")
        net.WriteString(author)
        net.WriteString(title)
        net.WriteString(body)
        net.WriteString(model)
        net.WriteString(faction)
    net.Broadcast()
    BroadcastData()
end)

net.Receive("SLP_PDA_AdminDelete",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"delete",1) then return end
    local id=net.ReadUInt(32)
    if id<=0 then return end
    sql.Query("DELETE FROM slp_pda_posts WHERE id="..id)
    BroadcastData()
end)

net.Receive("SLP_PDA_AdminGuideAdd",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"guide",3) then return end
    local category=Clean(net.ReadString(),24)
    local title=Clean(net.ReadString(),64)
    local body=Clean(net.ReadString(),3000)
    local valid={["РАНГИ"]=true,["ГРУППИРОВКИ"]=true,["МУТАНТЫ"]=true,["АРТЕФАКТЫ"]=true,["ОРУЖИЕ"]=true,["БОЕПРИПАСЫ"]=true,["СНАРЯЖЕНИЕ"]=true,["АНОМАЛИИ"]=true,["ЛОКАЦИИ"]=true,["ЯВЛЕНИЯ"]=true,["ПРОЧЕЕ"]=true}
    if not valid[category] or #title<2 or #body<5 then return end
    sql.Query("INSERT INTO slp_pda_guide (category,title,body,author,created) VALUES ("..
        sql.SQLStr(category)..","..sql.SQLStr(title)..","..sql.SQLStr(body)..","..sql.SQLStr(ply:Nick())..","..os.time()..")")
    BroadcastData()
end)

net.Receive("SLP_PDA_AdminGuideEdit",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"guideedit",2) then return end
    local id=net.ReadUInt(32)
    local title=Clean(net.ReadString(),64)
    local body=Clean(net.ReadString(),3000)
    if id<=0 or #title<2 or #body<5 then return end
    sql.Query("UPDATE slp_pda_guide SET title="..sql.SQLStr(title)..", body="..sql.SQLStr(body).." WHERE id="..id)
    BroadcastData()
end)

net.Receive("SLP_PDA_AdminGuideDelete",function(_,ply)
    if not IsValid(ply) or not (ply:IsAdmin() or ply:IsSuperAdmin()) then return end
    if not Allowed(ply,"guidedelete",1) then return end
    local id=net.ReadUInt(32)
    if id<=0 then return end
    sql.Query("DELETE FROM slp_pda_guide WHERE id="..id)
    BroadcastData()
end)

net.Receive("SLP_PDA_NoteAdd",function(_,ply)
    if not IsValid(ply) or not ply:GetCharacter() or not Allowed(ply,"note",2) then return end
    local title=Clean(net.ReadString(),64); local body=Clean(net.ReadString(),500)
    if #title<2 or #body<2 then return end
    sql.Query("INSERT INTO slp_pda_notes (steamid,title,body,created) VALUES ("..sql.SQLStr(ply:SteamID64() or ply:SteamID())..","..sql.SQLStr(title)..","..sql.SQLStr(body)..","..os.time()..")")
    SendData(ply)
end)
net.Receive("SLP_PDA_NoteEdit",function(_,ply)
    if not IsValid(ply) or not ply:GetCharacter() or not Allowed(ply,"noteedit",2) then return end
    local id=net.ReadUInt(32); local title=Clean(net.ReadString(),64); local body=Clean(net.ReadString(),500)
    if id<=0 or #title<2 or #body<2 then return end
    sql.Query("UPDATE slp_pda_notes SET title="..sql.SQLStr(title)..",body="..sql.SQLStr(body).." WHERE id="..id.." AND steamid="..sql.SQLStr(ply:SteamID64() or ply:SteamID()))
    SendData(ply)
end)
net.Receive("SLP_PDA_NoteDelete",function(_,ply)
    if not IsValid(ply) or not ply:GetCharacter() or not Allowed(ply,"notedelete",1) then return end
    local id=net.ReadUInt(32)
    if id<=0 then return end
    sql.Query("DELETE FROM slp_pda_notes WHERE id="..id.." AND steamid="..sql.SQLStr(ply:SteamID64() or ply:SteamID()))
    SendData(ply)
end)

hook.Add("PlayerDisconnected","SLP_PDA_CooldownCleanup",function(ply)
    cooldown[ply:SteamID64() or ply:SteamID()]=nil
end)
