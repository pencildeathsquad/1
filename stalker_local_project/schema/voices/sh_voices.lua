-- S.T.A.L.K.E.R. the Local Project
-- Shared faction voice registry. A phrase is both the exact IC text and its voice trigger.

Schema = Schema or {}
Schema.voices = Schema.voices or {}
local V = Schema.voices

V.sets = V.sets or {}

local function Normalize(text)
    text = string.Trim(tostring(text or ""))
    text = string.gsub(text, "%s+", " ")

    if (text.utf8lower) then
        return text:utf8lower()
    end

    return string.lower(text)
end

function V.Add(factionID, phrase, soundPath)
    if (!isstring(factionID) or factionID == "" or !isstring(phrase) or phrase == "" or !isstring(soundPath) or soundPath == "") then
        return false
    end

    local set = V.sets[factionID]

    if (!set) then
        set = {
            factionID = factionID,
            lines = {},
            byPhrase = {}
        }
        V.sets[factionID] = set
    end

    local key = Normalize(phrase)
    if (set.byPhrase[key]) then
        ErrorNoHalt("[SLP Voices] Duplicate phrase in set '" .. factionID .. "': " .. phrase .. "\\n")
        return false
    end

    local entry = {
        phrase = phrase,
        sound = soundPath
    }

    set.lines[#set.lines + 1] = entry
    set.byPhrase[key] = entry

    return true
end

function V.GetSet(factionID)
    if (!isstring(factionID)) then return nil end

    -- Helix derives faction uniqueIDs from filenames. Our faction files are
    -- named sh_04_monolith.lua, so the real ID is "04_monolith", while the
    -- voice pack is intentionally registered under the stable ID "monolith".
    local set = V.sets[factionID]
    if (set) then return set end

    local normalizedID = string.gsub(factionID, "^%d+_", "")
    return V.sets[normalizedID]
end

function V.GetSetForCharacter(character)
    if (!character) then return nil end

    local faction = ix.faction.indices[character:GetFaction()]
    if (!faction) then return nil end

    return V.GetSet(faction.uniqueID)
end

-- Original Monolith voice lines. The filenames supplied by the project owner
-- contain the full spoken Russian phrase; audio is packaged with this schema.
V.Add("monolith", "А вчера вода с неба. Мокро. Холодно.. Мне холодно..", "voices/monolith/001.mp3")
V.Add("monolith", "Братья, внимание! Противник!", "voices/monolith/002.mp3")
V.Add("monolith", "Братья, враг Монолита!", "voices/monolith/003.mp3")
V.Add("monolith", "Братья! Граната!", "voices/monolith/004.mp3")
V.Add("monolith", "Братья! Здесь враг!", "voices/monolith/005.mp3")
V.Add("monolith", "Братья! Один из нас погиб", "voices/monolith/006.mp3")
V.Add("monolith", "Братья! Я обойду его, помогите мне", "voices/monolith/007.mp3")
V.Add("monolith", "Веду бой с противником!", "voices/monolith/008.mp3")
V.Add("monolith", "Вижу врага!", "voices/monolith/009.mp3")
V.Add("monolith", "Внимание! Граната!", "voices/monolith/010.mp3")
V.Add("monolith", "Внимание! Противник!", "voices/monolith/011.mp3")
V.Add("monolith", "Вперёд, братья!", "voices/monolith/012.mp3")
V.Add("monolith", "Вперёд! Убьем его", "voices/monolith/013.mp3")
V.Add("monolith", "Вперёд!", "voices/monolith/014.mp3")
V.Add("monolith", "Враг в зоне видимости!", "voices/monolith/015.mp3")
V.Add("monolith", "Враг Монолита ранен!", "voices/monolith/016.mp3")
V.Add("monolith", "Враг Монолита убит!", "voices/monolith/017.mp3")
V.Add("monolith", "Враг Монолита! Его нужно найти!", "voices/monolith/018.mp3")
V.Add("monolith", "Враг не обнаружен! Продолжаю поиск", "voices/monolith/019.mp3")
V.Add("monolith", "Враг ранен!", "voices/monolith/020.mp3")
V.Add("monolith", "Враг рядом! Обнаружить и искоренить", "voices/monolith/021.mp3")
V.Add("monolith", "Враг убит!", "voices/monolith/022.mp3")
V.Add("monolith", "Врага не наблюдаю, розыскать!", "voices/monolith/023.mp3")
V.Add("monolith", "Враги близко, такова воля Монолита", "voices/monolith/024.mp3")
V.Add("monolith", "Граната!", "voices/monolith/025.mp3")
V.Add("monolith", "За Монолит!", "voices/monolith/026.mp3")
V.Add("monolith", "Защитим Монолит!", "voices/monolith/027.mp3")
V.Add("monolith", "Здесь раненный!", "voices/monolith/028.mp3")
V.Add("monolith", "И в тот день когда будет признан достойный, Монолит вернется..", "voices/monolith/029.mp3")
V.Add("monolith", "И придёт день, и воссияет вновь Монолит во славе своей", "voices/monolith/030.mp3")
V.Add("monolith", "Иди! Я буду защищать", "voices/monolith/031.mp3")
V.Add("monolith", "Иди! Я на готове", "voices/monolith/032.mp3")
V.Add("monolith", "Искоренён", "voices/monolith/033.mp3")
V.Add("monolith", "Искореним врага, братья", "voices/monolith/034.mp3")
V.Add("monolith", "Искореним врагов Монолита!", "voices/monolith/035.mp3")
V.Add("monolith", "Искоренить!", "voices/monolith/036.mp3")
V.Add("monolith", "Искореняю врага Монолита!", "voices/monolith/037.mp3")
V.Add("monolith", "Ликвидируем его!", "voices/monolith/038.mp3")
V.Add("monolith", "Лови гранату, враг Монолита!", "voices/monolith/039.mp3")
V.Add("monolith", "Лови гранату, червь!", "voices/monolith/040.mp3")
V.Add("monolith", "Лови, враг Монолита!", "voices/monolith/041.mp3")
V.Add("monolith", "М-м-монолит..", "voices/monolith/042.mp3")
V.Add("monolith", "Маневрирую! Обеспечьте безопасность!", "voices/monolith/043.mp3")
V.Add("monolith", "Мне нужно.. Нужно вспомнить. Монолит, помоги мне!", "voices/monolith/044.mp3")
V.Add("monolith", "Монол-лит.. А-а-аа..", "voices/monolith/045.mp3")
V.Add("monolith", "Монолит это свет и знания, знания и свет, он вернется.. Вернется", "voices/monolith/046.mp3")
V.Add("monolith", "Монолит, почему ты оставил нас, мы плачем, мы ждем", "voices/monolith/047.mp3")
V.Add("monolith", "Монолит, твои дети ждут тебя. Твою мудрость, твою силу, твой свет", "voices/monolith/048.mp3")
V.Add("monolith", "Монолит.. Великий Монолит..", "voices/monolith/049.mp3")
V.Add("monolith", "Монолит.. Монолит.. Вернись к покинутым детям своим", "voices/monolith/050.mp3")
V.Add("monolith", "Монолит.. Он ушёл от нас", "voices/monolith/051.mp3")
V.Add("monolith", "Монолит..", "voices/monolith/052.mp3")
V.Add("monolith", "Мы знаем что они хотят, но мы выполним свое предназначение. Мы защитим Монолит. Он вернется и возрадуется, мы возрадуемся", "voices/monolith/053.mp3")
V.Add("monolith", "Мы сильны твоей волей Монолит, ты направил нас. Ты дал нам видеть и знать. Почему мы не слышим твой голос", "voices/monolith/054.mp3")
V.Add("monolith", "Нас стало меньше, братья!", "voices/monolith/055.mp3")
V.Add("monolith", "Наш брат покинул нас!", "voices/monolith/056.mp3")
V.Add("monolith", "Наш брат ранен!", "voices/monolith/057.mp3")
V.Add("monolith", "Не оставляй меня Монолит.. Не оставляй нас! Твоих детей", "voices/monolith/058.mp3")
V.Add("monolith", "Не уйдёшь, враг Монолита!", "voices/monolith/059.mp3")
V.Add("monolith", "Никому не верь кроме Монолита и братьев своих, никому", "voices/monolith/060.mp3")
V.Add("monolith", "Но пришёл тогда первый от Монолита и сказал - вразумитесь! Но не слушали они", "voices/monolith/061.mp3")
V.Add("monolith", "Нужно уничтожить его!", "voices/monolith/062.mp3")
V.Add("monolith", "Обнаружен противник!", "voices/monolith/063.mp3")
V.Add("monolith", "Обхожу противника, прикройте!", "voices/monolith/064.mp3")
V.Add("monolith", "Он сменил позицию! Ищите братья!", "voices/monolith/065.mp3")
V.Add("monolith", "Они думали застать нас врасплох.. Но, Великий Монолит дал нам силу, открыл нам глаза", "voices/monolith/066.mp3")
V.Add("monolith", "Подлежит ликвидации!", "voices/monolith/067.mp3")
V.Add("monolith", "Получай, слепец!", "voices/monolith/068.mp3")
V.Add("monolith", "Придёт время избранные спасутся, Монолит даст им совершенство", "voices/monolith/069.mp3")
V.Add("monolith", "Противник! Его нужно найти", "voices/monolith/070.mp3")
V.Add("monolith", "Противник! Ликвидировать!", "voices/monolith/071.mp3")
V.Add("monolith", "Сейчас ты будешь уничтожен!", "voices/monolith/072.mp3")
V.Add("monolith", "Скоро Монолит покарает тебя!", "voices/monolith/073.mp3")
V.Add("monolith", "Скоро ты умрешь! Враг Монолита!", "voices/monolith/074.mp3")
V.Add("monolith", "Сл-луг-га тво-ой..", "voices/monolith/075.mp3")
V.Add("monolith", "Слуга Монолита погиб!", "voices/monolith/076.mp3")
V.Add("monolith", "Слуга Монолита уничтожит тебя!", "voices/monolith/077.mp3")
V.Add("monolith", "Тебе граната, враг!", "voices/monolith/078.mp3")
V.Add("monolith", "Тебе не скрыться, червь!", "voices/monolith/079.mp3")
V.Add("monolith", "Ты будешь ликвидирован!", "voices/monolith/080.mp3")
V.Add("monolith", "Ты не коснешься Монолита", "voices/monolith/081.mp3")
V.Add("monolith", "Ты не осквернишь Монолит", "voices/monolith/082.mp3")
V.Add("monolith", "Ты не скроешься от слуг Монолита!", "voices/monolith/083.mp3")
V.Add("monolith", "Ты не уйдешь!", "voices/monolith/084.mp3")
V.Add("monolith", "Убьем его, братья!", "voices/monolith/085.mp3")
V.Add("monolith", "Умирай!", "voices/monolith/086.mp3")
V.Add("monolith", "Уничтожим его, братья!", "voices/monolith/087.mp3")
V.Add("monolith", "Цель поражена", "voices/monolith/088.mp3")
V.Add("monolith", "Червь! Ты будешь растоптан!", "voices/monolith/089.mp3")
V.Add("monolith", "Что я.. Здесь.. Нет, Монолит, великий Монолит..", "voices/monolith/090.mp3")
V.Add("monolith", "Я буду прикрывать!", "voices/monolith/091.mp3")
V.Add("monolith", "Я буду следить за врагом!", "voices/monolith/092.mp3")
V.Add("monolith", "Я зайду с другой стороны, прикройте!", "voices/monolith/093.mp3")
V.Add("monolith", "Я обойду его и уничтожу! Нужно прикрытие", "voices/monolith/094.mp3")
V.Add("monolith", "Я обойду его! Прошу помощи!", "voices/monolith/095.mp3")
V.Add("monolith", "Я попал в него!", "voices/monolith/096.mp3")
V.Add("monolith", "Я прикрываю!", "voices/monolith/097.mp3")
V.Add("monolith", "Я ранил его!", "voices/monolith/098.mp3")
V.Add("monolith", "Я убил его!", "voices/monolith/099.mp3")
