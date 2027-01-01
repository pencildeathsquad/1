-- S.T.A.L.K.E.R. the Local Project
-- Workshop artifact pack -> Helix inventory items.
-- Artifact effects are metadata only until the future belt system is implemented.
if (!ix or !ix.item or !ix.item.Register) then
    ErrorNoHalt("[SLP Artifacts] Helix item registry is unavailable.\n")
    return
end

Schema = Schema or {}
Schema.ArtifactSystem = Schema.ArtifactSystem or {}
local S = Schema.ArtifactSystem
S.Artifacts = S.Artifacts or {}
S.ArtifactEntities = S.ArtifactEntities or {}
S.Detectors = S.Detectors or {}

-- id, display name, model basename, lore, beneficial properties, drawbacks
local ARTIFACTS = {
    {"soul","Артефакт «Душа»","soul","Органический артефакт, ускоряющий восстановление организма.", "Восстановление здоровья: +2","Радиация: +2"},
    {"blood","Каменная кровь","blood","Красноватое образование из спрессованных растительных остатков, почвы и костных фрагментов.", "Химическая защита: +3","Радиация: +1"},
    {"mincer_meat","Ломоть мяса","mincer_meat","Плотный органический артефакт из гравитационных аномалий.", "Химическая защита: +6","Радиация: +2"},
    {"fuzz_kolobok","Колобок","fuzz kolobok","Органический артефакт с выраженными восстановительными свойствами.", "Восстановление здоровья: +4","Радиация: +2"},
    {"eye","Глаз","eye","Органический артефакт с регенеративными свойствами.", "Заживление ран: +4","Радиация: +2"},
    {"fire","Пламя","fire","Тёплый на ощупь артефакт из термических аномалий.", "Заживление ран: +6","Радиация: +3"},
    {"fireball","Огненный шар","fireball","Термический артефакт, снижающий воздействие высоких температур.", "Термическая защита: +6","Радиация: +2"},
    {"crystal","Кристалл","crystal","Минеральный артефакт из термических аномалий.", "Термическая защита: +3","Радиация: +1"},
    {"electra_sparkler","Бенгальский огонь","electra_sparkler","Небольшой электрический артефакт со слабыми разрядами.", "Защита от электричества: +3","Радиация: +1"},
    {"electra_flash","Вспышка","electra_flash","Полупрозрачное образование из электры с мелкими электрическими разрядами.", "Защита от электричества: +6","Радиация: +2"},
    {"electra_moonlight","Лунный свет","electra_moonlight","Редкий электрический артефакт с выраженным свечением.", "Пси-защита: +6","Радиация: +2"},
    {"crystal_flower","Каменный цветок","crystal_flower","Минеральный артефакт, снижающий воздействие пси-полей.", "Пси-защита: +3","Радиация: +1"},
    {"medusa","Медуза","medusa","Распространённый артефакт гравитационного происхождения.", "Выведение радиации: −2",nil},
    {"vyvert","Выверт","vyvert","Пористый артефакт из гравитационных аномалий.", "Выведение радиации: −3",nil},
    {"ballon","Пузырь","ballon","Артефакт с округлой формой, снижающий накопление радиации.", "Выведение радиации: −4",nil},
    {"nightstar","Ночная звезда","nightstar","Светящийся артефакт с локальным гравитационным полем.", "Допустимый переносимый вес: +4 кг","Радиация: +1"},
    {"gravi","Грави","gravi","Артефакт с устойчивым гравитационным полем.", "Допустимый переносимый вес: +8 кг","Радиация: +2"},
    {"goldfish","Золотая рыбка","gold_fish","Редкий артефакт с мощным направленным гравитационным полем.", "Допустимый переносимый вес: +12 кг","Радиация: +3"},
    {"dummy_battery","Батарейка","dummy_battery","Электрический артефакт, связанный с восстановлением выносливости.", "Восстановление выносливости: +2","Радиация: +1"},
    {"dummy_dummy","Ракушка","dummy_dummy","Артефакт, ускоряющий восстановление выносливости.", "Восстановление выносливости: +4","Радиация: +2"},
    {"ice","Снежинка","ice","Редкий артефакт с холодным свечением.", "Восстановление выносливости: +6","Радиация: +3"},
    {"compass","Компас","compass","Уникальный артефакт со сложным защитным полем.", "Термическая, химическая, пси- и электрическая защита: +3; восстановление сил: +2","Радиация: +4"},
    {"crystal_plant","Сердце Оазиса","crystal_plant","Уникальный артефакт из аномального комплекса «Оазис».", "Восстановление здоровья: +3; заживление ран: +2; насыщение: +1","Радиация: +4"},
    {"psi_field","Изменённый изолятор","psi_field","Искажённый объект пси-происхождения; полезные свойства не выявлены.",nil,"Радиация: +6"},
    {"control","Изменённое колесо","control","Деформированный объект гравитационного происхождения; полезные свойства не выявлены.",nil,"Радиация: +6"},
    {"dummy_glassbeads","Мамины бусы","dummy_glassbeads","Редкий органический артефакт, ускоряющий заживление ран.", "Заживление ран: +2","Радиация: +1"},
    {"glass","Светляк","glass","Редкий артефакт с выраженным восстановительным эффектом.", "Восстановление здоровья: +6","Радиация: +3"}
}

local EFFECTS = {
    soul={healthRegen=2,radiation=2}, blood={chemicalProtection=3,radiation=1},
    mincer_meat={chemicalProtection=6,radiation=2}, fuzz_kolobok={healthRegen=4,radiation=2},
    eye={woundHealing=4,radiation=2}, fire={woundHealing=6,radiation=3},
    fireball={thermalProtection=6,radiation=2}, crystal={thermalProtection=3,radiation=1},
    electra_sparkler={electricProtection=3,radiation=1}, electra_flash={electricProtection=6,radiation=2},
    electra_moonlight={psiProtection=6,radiation=2}, crystal_flower={psiProtection=3,radiation=1},
    medusa={radiation=-2}, vyvert={radiation=-3}, ballon={radiation=-4},
    nightstar={carryBonusKg=4,radiation=1}, gravi={carryBonusKg=8,radiation=2},
    goldfish={carryBonusKg=12,radiation=3}, dummy_battery={staminaRegen=2,radiation=1},
    dummy_dummy={staminaRegen=4,radiation=2}, ice={staminaRegen=6,radiation=3},
    compass={thermalProtection=3,chemicalProtection=3,psiProtection=3,electricProtection=3,strengthRegen=2,radiation=4},
    crystal_plant={healthRegen=3,woundHealing=2,satietyRegen=1,radiation=4},
    psi_field={radiation=6}, control={radiation=6}, dummy_glassbeads={woundHealing=2,radiation=1},
    glass={healthRegen=6,radiation=3}
}

local function BuildDescription(entry)
    local lines = {entry[4], "", "Свойства при ношении на поясе:"}
    lines[#lines+1] = entry[5] and ("+ "..entry[5]) or "+ Полезные свойства не выявлены."
    lines[#lines+1] = entry[6] and ("− "..entry[6]) or "− Отрицательные свойства не выявлены."
    lines[#lines+1] = ""
    lines[#lines+1] = "Масса: 0,50 кг."
    lines[#lines+1] = "Эффекты пока не применяются. Система пояса будет реализована отдельно."
    return table.concat(lines,"\n")
end

for _, entry in ipairs(ARTIFACTS) do
    local id, name, model = entry[1], entry[2], entry[3]
    local uniqueID = "slp_artifact_"..id
    local item = ix.item.Register(uniqueID,nil,false,nil,true)
    if (item) then
        item.name=name
        item.description=BuildDescription(entry)
        item.model="models/predatorcz/stalker/artifacts/"..model..".mdl"
        item.width=1; item.height=1; item.category="Артефакты"
        item.noBusiness=true; item.slpAnomaly=true; item.slpWorldItem=true
        item.isArtifact=true; item.artifactID=id
        item.artifactEffects=table.Copy(EFFECTS[id] or {})
        item.weightGrams=500; item.weightSource="artifact_standard_500g"
        S.Artifacts[id]=uniqueID
    else
        ErrorNoHalt("[SLP Artifacts] Failed to register item: "..uniqueID.."\n")
    end
end

-- Original entity class names supplied by the Workshop addon.
local ENTITY_TO_ARTIFACT = {
    soul="soul", blood="blood", mincer_meat="mincer_meat", eye="eye", fire="fire",
    fireball="fireball", crystal="crystal", electra_sparkler="electra_sparkler",
    electra_flash="electra_flash", electra_moonlight="electra_moonlight",
    crystal_flower="crystal_flower", medusa="medusa", vyvert="vyvert", ballon="ballon",
    fuzz_kolobok="fuzz_kolobok", nightstar="nightstar", gravi="gravi", goldfish="goldfish",
    dummy_battery="dummy_battery", dummy_dummy="dummy_dummy", ice="ice", compass="compass",
    crystal_plant="crystal_plant", psi_field="psi_field", control="control",
    dummy_glassbeads="dummy_glassbeads", glass="glass"
}
for entityClass, artifactID in pairs(ENTITY_TO_ARTIFACT) do
    S.ArtifactEntities[entityClass]=S.Artifacts[artifactID]
end

-- Convert map-placed addon artifacts into Helix world items when the player uses them.
if (SERVER) then
    hook.Add("PlayerUse","SLP_ArtifactToHelixItem",function(client,entity)
        if (!IsValid(client) or !client:IsPlayer() or !IsValid(entity)) then return end
        local uniqueID=S.ArtifactEntities[entity:GetClass()]
        if (!uniqueID or entity.SLPArtifactConverting) then return end
        entity.SLPArtifactConverting=true
        local pos,ang=entity:GetPos(),entity:GetAngles()
        ix.item.Spawn(uniqueID,pos,function(item,itemEntity)
            if (IsValid(itemEntity)) then itemEntity:SetPos(pos); itemEntity:SetAngles(ang) end
            if (IsValid(entity)) then entity:Remove() end
        end,ang)
        return false
    end)
end

local DETECTORS = {
    {class="detector_bear",id="bear",name="Детектор «Медведь»",model="models/tnb/weapons/w_detector_bear.mdl",weight=700,
        description="Ранний серийный детектор артефактов. Подаёт звуковые сигналы, частота которых меняется в зависимости от близости обнаруженного объекта."},
    {class="detector_echo",id="echo",name="Детектор «Отклик»",model="models/tnb/weapons/w_detector_echo.mdl",weight=850,
        description="Детектор с направленным поиском. Звуковая индикация помогает определить направление на ближайший артефакт; экран и световой индикатор реагируют на сигнал."},
    {class="detector_veles",id="veles",name="Детектор «Велес»",model="models/tnb/weapons/w_detector_veles.mdl",weight=1100,
        description="Современный детектор с экранной индикацией. Отображает обнаруженные артефакты в пределах рабочей зоны и сопровождает поиск звуковым сигналом."}
}
for _, spec in ipairs(DETECTORS) do
    if (istable(weapons.GetStored(spec.class))) then
        local uniqueID="slp_detector_"..spec.id
        local item=ix.item.Register(uniqueID,"base_weapons",false,nil,true)
        if (item) then
            item.name=spec.name
            item.description=spec.description.."\n\nМасса: "..string.format("%.2f",spec.weight/1000).." кг.\nДля работы требуется экипировка детектора."
            item.model=spec.model; item.class=spec.class; item.isWeapon=true
            item.slpDetector=true; item.slpAnomaly=true; item.slpWorldItem=true
            item.weaponCategory="detector"; item.width=2; item.height=2
            item.category="Детекторы"; item.noBusiness=true
            item.weightGrams=spec.weight; item.weightSource="estimated_detector_mass"
            item.useSound="items/ammo_pickup.wav"
            S.Detectors[spec.class]=uniqueID
        end
    else
        ErrorNoHalt("[SLP Detectors] SWEP unavailable: "..spec.class.."\n")
    end
end

-- Sandbox-spawned detectors are represented by inventory item entities, not loose SWEPs.
if (SERVER) then
    hook.Add("PlayerSpawnedSWEP","SLP_DetectorSpawnedAsItem",function(client,entity)
        if (!IsValid(entity)) then return end
        local uniqueID=S.Detectors[entity:GetClass()]
        if (!uniqueID) then return end
        local pos,ang=entity:GetPos(),entity:GetAngles()
        ix.item.Spawn(uniqueID,pos,function(item,itemEntity)
            if (IsValid(itemEntity)) then itemEntity:SetPos(pos); itemEntity:SetAngles(ang); itemEntity:SetCreator(client) end
            if (IsValid(entity)) then entity:Remove() end
        end,ang)
    end)
    hook.Add("PlayerGiveSWEP","SLP_DetectorGivenAsItem",function(client,className)
        local uniqueID=S.Detectors[className]
        if (!uniqueID or !IsValid(client)) then return end
        local alreadyOwned=client:HasWeapon(className)
        local pos=client:GetPos()+client:GetForward()*48+Vector(0,0,12)
        local ang=Angle(0,client:EyeAngles().y,0)
        ix.item.Spawn(uniqueID,pos,function(item,itemEntity)
            if (IsValid(itemEntity)) then itemEntity:SetPos(pos); itemEntity:SetAngles(ang); itemEntity:SetCreator(client) end
        end,ang)
        timer.Simple(0,function()
            if (IsValid(client) and !alreadyOwned and client:HasWeapon(className)) then client:StripWeapon(className) end
        end)
    end)
end

S.RegistryAudit={artifacts=table.Count(S.Artifacts),detectors=table.Count(S.Detectors),artifactEntities=table.Count(S.ArtifactEntities)}
print(string.format("[SLP Artifacts] Registered %d artifacts and %d detectors; belt effects remain inactive.",
    S.RegistryAudit.artifacts,S.RegistryAudit.detectors))
