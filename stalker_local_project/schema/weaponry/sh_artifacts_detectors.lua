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

-- Ground actions mirror the already-working SLP IWP interaction flow.
local function InstallWorldActions(item, canEquip)
    item.functions = item.functions or {}
    item.functions.take = {
        name = "take",
        OnCanRun = function(self) return false end
    }

    item.functions.SLP_1_Take = {
        name = "Взять",
        tip = "Поместить предмет в инвентарь",
        icon = "icon16/box.png",
        OnRun = function(self)
            local client = self.player
            local character = IsValid(client) and client:GetCharacter()
            if (!character) then return false end

            local success, err = self:Transfer(character:GetInventory():GetID(), nil, nil, client)
            if (!success) then
                client:NotifyLocalized(err or "unknownError")
                return false
            end
            client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
            return true
        end,
        OnCanRun = function(self)
            return IsValid(self.entity) and IsValid(self.player) and self.player:GetCharacter() != nil
        end
    }

    if (!canEquip) then return end

    item.functions.SLP_2_Equip = {
        name = "Экипировать",
        tip = "Сразу взять детектор в руки",
        icon = "icon16/gun.png",
        OnRun = function(self)
            local client = self.player
            local character = IsValid(client) and client:GetCharacter()
            if (!character) then return false end

            local inventory = character:GetInventory()
            for other, _ in inventory:Iter() do
                if (other.id != self.id and other.isWeapon and other.weaponCategory == self.weaponCategory
                    and other:GetData("equip", false)) then
                    client:Notify("Слот детектора уже занят.")
                    return false
                end
            end

            local itemID = self.id
            local success, err = self:Transfer(inventory:GetID(), nil, nil, client)
            if (!success) then
                client:NotifyLocalized(err or "unknownError")
                return false
            end

            timer.Simple(0, function()
                if (!IsValid(client) or !client:GetCharacter()) then return end
                local inventoryItem = ix.item.instances[itemID]
                if (!inventoryItem) then
                    client:Notify("Детектор перемещён в инвентарь, но экземпляр не найден.")
                    return
                end
                if (hook.Run("CanPlayerEquipItem", client, inventoryItem) == false) then
                    client:Notify("Экипировка детектора запрещена текущими правилами.")
                    return
                end
                inventoryItem:Equip(client)
                if (inventoryItem:GetData("equip", false) != true) then
                    client:Notify("Не удалось экипировать детектор.")
                end
            end)
            return true
        end,
        OnCanRun = function(self)
            return IsValid(self.entity) and IsValid(self.player) and self.player:GetCharacter() != nil
        end
    }
end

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
        InstallWorldActions(item, false)
        S.Artifacts[id]=uniqueID
    else
        ErrorNoHalt("[SLP Artifacts] Failed to register item: "..uniqueID.."\n")
    end
end

-- Resolve the Workshop pack's actual scripted-entity classes instead of
-- assuming guessed class names. The entity definition supplies the real model.
local ARTIFACT_CLASS_TOKENS = {
    soul={"soul"}, blood={"blood"}, mincer_meat={"mincer_meat","mincer"},
    fuzz_kolobok={"fuzz_kolobok","kolobok"}, eye={"eye"}, fireball={"fireball"},
    fire={"fire"}, crystal={"crystal"}, electra_sparkler={"sparkler"},
    electra_flash={"electra_flash","flash"}, electra_moonlight={"moonlight"},
    crystal_flower={"crystal_flower","flower"}, medusa={"medusa"},
    vyvert={"vyvert","whirligig"}, ballon={"ballon","bubble"},
    nightstar={"nightstar"}, gravi={"gravi"}, goldfish={"goldfish","gold_fish"},
    dummy_battery={"dummy_battery","battery"}, dummy_dummy={"dummy_dummy"},
    ice={"ice","snowflake"}, compass={"compass"}, crystal_plant={"crystal_plant","oasis"},
    psi_field={"psi_field"}, control={"control"}, dummy_glassbeads={"glassbeads","beads"},
    glass={"glass","jellyfish"}
}

local function GetEntityDefinition(entry)
    if (!istable(entry)) then return nil end
    return istable(entry.t) and entry.t or entry
end

local function IsArtifactEntityCandidate(className, modelPath)
    local class = string.lower(tostring(className or ""))
    local model = string.lower(tostring(modelPath or ""))

    return string.find(class, "artifact", 1, true) != nil
        or string.find(class, "artefact", 1, true) != nil
        or string.find(class, "art_", 1, true) != nil
        or string.find(class, "art-", 1, true) != nil
        or string.find(class, "af_", 1, true) != nil
        or string.find(model, "/artifacts/", 1, true) != nil
        or string.find(model, "/artefacts/", 1, true) != nil
        or string.find(model, "/artifact/", 1, true) != nil
        or string.find(model, "/artefact/", 1, true) != nil
end

local function MatchArtifactClass(className, modelPath)
    local lower = string.lower(tostring(className or "") .. " " .. tostring(modelPath or ""))
    local bestID, bestLength = nil, 0
    for artifactID, tokens in pairs(ARTIFACT_CLASS_TOKENS) do
        for _, token in ipairs(tokens) do
            if (#token > bestLength and string.find(lower, token, 1, true)) then
                bestID, bestLength = artifactID, #token
            end
        end
    end
    return bestID
end

local function ConvertArtifactEntity(entity)
    if (!SERVER or !IsValid(entity) or entity.SLPArtifactConverting) then return end
    local className = entity:GetClass()
    local uniqueID = S.ArtifactEntities[className]
    if (!uniqueID and IsArtifactEntityCandidate(className, entity:GetModel())) then
        local artifactID = MatchArtifactClass(className, entity:GetModel())
        uniqueID = artifactID and S.Artifacts[artifactID] or nil
        if (uniqueID) then
            S.ArtifactEntities[className] = uniqueID
        end
    end
    if (!uniqueID) then return end

    -- Preserve the exact Workshop model on the Helix item definition.
    local itemDefinition = ix.item.list[uniqueID]
    local worldModel = entity:GetModel()
    if (itemDefinition and isstring(worldModel) and worldModel != "") then
        itemDefinition.model = worldModel
    end

    entity.SLPArtifactConverting = true
    local pos, ang = entity:GetPos(), entity:GetAngles()
    ix.item.Spawn(uniqueID, pos, function(item, itemEntity)
        if (IsValid(itemEntity)) then
            itemEntity:SetPos(pos)
            itemEntity:SetAngles(ang)
        end
        if (IsValid(entity)) then entity:Remove() end
    end, ang)
end

for className, entry in pairs(scripted_ents.GetList() or {}) do
    local definition = GetEntityDefinition(entry)
    local model = definition and (definition.Model or definition.model)
    local artifactID = IsArtifactEntityCandidate(className, model)
        and MatchArtifactClass(className, model) or nil
    if (artifactID) then
        local uniqueID = S.Artifacts[artifactID]
        S.ArtifactEntities[className] = uniqueID
        local item = uniqueID and ix.item.list[uniqueID]
        if (item and isstring(model) and model != "") then item.model = model end
    end
end

if (SERVER) then
    hook.Add("OnEntityCreated", "SLP_ArtifactToHelixItem", function(entity)
        timer.Simple(0, function() ConvertArtifactEntity(entity) end)
    end)
    -- Map entities may have spawned before the schema installed its hooks.
    timer.Simple(0, function()
        for _, entity in ipairs(ents.GetAll()) do ConvertArtifactEntity(entity) end
    end)
end

local DETECTOR_SPECS = {
    {id="bear",name="Детектор «Медведь»",weight=700,description="Серийный детектор артефактов. Частота звуковых сигналов меняется в зависимости от близости находки."},
    {id="echo",name="Детектор «Отклик»",weight=850,description="Детектор с направленной звуковой индикацией, помогающей определить направление на артефакт."},
    {id="veles",name="Детектор «Велес»",weight=1100,description="Продвинутый детектор с экранной индикацией обнаруженных артефактов."}
}

local function GetInheritedSWEPField(swep, key)
    local current = swep
    for _ = 1, 12 do
        if (!istable(current)) then return nil end
        if (current[key] != nil) then return current[key] end
        current = weapons.GetStored(current.Base or "")
    end
end

local function ResolveDetectorClass(detectorID)
    local candidates = {}
    for _, entry in ipairs(weapons.GetList() or {}) do
        local className = entry.ClassName
        if (isstring(className)) then
            local lower = string.lower(className)
            if (string.find(lower, detectorID, 1, true)
                and (string.find(lower, "detector", 1, true)
                    or string.StartWith(lower, "weapon_"))) then
                candidates[#candidates + 1] = className
            end
        end
    end
    table.sort(candidates)
    return candidates[1]
end

for _, spec in ipairs(DETECTOR_SPECS) do
    local className = ResolveDetectorClass(spec.id)
    local swep = className and weapons.GetStored(className)
    if (className and istable(swep)) then
        local uniqueID = "slp_detector_" .. spec.id
        local item = ix.item.Register(uniqueID, "base_weapons", false, nil, true)
        if (item) then
            item.name = spec.name
            item.description = spec.description .. "\n\nМасса: " .. string.format("%.2f", spec.weight / 1000)
                .. " кг.\nДля работы требуется экипировка детектора."
            item.model = GetInheritedSWEPField(swep, "WorldModel") or GetInheritedSWEPField(swep, "ViewModel") or "models/weapons/w_pistol.mdl"
            item.class = className
            item.isWeapon = true
            item.slpDetector = true
            item.slpAnomaly = true
            item.weaponCategory = "detector"
            item.width = 1
            item.height = 1
            item.category = "Детекторы"
            item.noBusiness = true
            item.weightGrams = spec.weight
            item.weightSource = "estimated_detector_mass"
            item.useSound = "items/ammo_pickup.wav"
            InstallWorldActions(item, true)
            S.Detectors[className] = uniqueID
        end
    else
        ErrorNoHalt("[SLP Detectors] Could not resolve Workshop SWEP class for detector: " .. spec.id .. "\n")
    end
end

if (SERVER) then
    local function ConvertDetectorEntity(client, entity, force)
        if (!IsValid(entity) or entity.SLPDetectorConverting or (!force and IsValid(entity:GetOwner()))) then return end
        local uniqueID = S.Detectors[entity:GetClass()]
        if (!uniqueID) then return end
        entity.SLPDetectorConverting = true
        local pos, ang = entity:GetPos(), entity:GetAngles()
        ix.item.Spawn(uniqueID, pos, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(pos)
                itemEntity:SetAngles(ang)
                if (IsValid(client)) then itemEntity:SetCreator(client) end
            end
            if (IsValid(entity)) then entity:Remove() end
        end, ang)
    end

    hook.Add("OnEntityCreated", "SLP_DetectorWorldEntityToItem", function(entity)
        timer.Simple(0.1, function() ConvertDetectorEntity(nil, entity) end)
    end)
    hook.Add("PlayerSpawnedSWEP", "SLP_DetectorSpawnedAsItem", function(client, entity)
        timer.Simple(0, function() ConvertDetectorEntity(client, entity, true) end)
    end)
    hook.Add("PlayerGiveSWEP", "SLP_DetectorGivenAsItem", function(client, className)
        local uniqueID = S.Detectors[className]
        if (!uniqueID or !IsValid(client) or client:HasWeapon(className)) then return end
        local pos = client:GetPos() + client:GetForward() * 48 + Vector(0, 0, 12)
        local ang = Angle(0, client:EyeAngles().y, 0)
        ix.item.Spawn(uniqueID, pos, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(pos)
                itemEntity:SetAngles(ang)
                itemEntity:SetCreator(client)
            end
        end, ang)
        timer.Simple(0, function()
            if (IsValid(client) and client:HasWeapon(className)) then client:StripWeapon(className) end
        end)
    end)
end

if (SERVER and ix.command) then
    ix.command.Add("SLPArtifactAudit", {
        description = "Проверить регистрацию артефактов и детекторов.",
        adminOnly = true,
        OnRun = function(self, client)
            local missingActions, artifactCount, detectorCount = {}, 0, 0
            for id, uniqueID in pairs(S.Artifacts) do
                artifactCount = artifactCount + 1
                local item = ix.item.list[uniqueID]
                if (!item or !item.functions or !item.functions.SLP_1_Take) then
                    missingActions[#missingActions + 1] = id
                end
            end
            for className, uniqueID in pairs(S.Detectors) do
                detectorCount = detectorCount + 1
                local item = ix.item.list[uniqueID]
                if (!item or !item.functions or !item.functions.SLP_1_Take
                    or !item.functions.SLP_2_Equip) then
                    missingActions[#missingActions + 1] = className
                end
            end
            table.sort(missingActions)
            client:ChatPrint("[SLP Artifacts] Предметов: " .. artifactCount
                .. "; классов энтити: " .. table.Count(S.ArtifactEntities)
                .. "; детекторов: " .. detectorCount
                .. "; ошибок действий: " .. #missingActions)
            if (#missingActions > 0) then
                client:ChatPrint("Нет действий Take/Equip: " .. table.concat(missingActions, ", "))
            end
            for className in pairs(S.Detectors) do client:ChatPrint("Детектор SWEP: " .. className) end
            for className in pairs(S.ArtifactEntities) do client:ChatPrint("Энтити артефакта: " .. className) end
            return "Проверка артефактов и детекторов завершена."
        end
    })

    ix.command.Add("SLPSpawnArtifact", {
        description = "Создать артефакт на земле по его ID.",
        adminOnly = true,
        arguments = {ix.type.string},
        OnRun = function(self, client, artifactID)
            local uniqueID = S.Artifacts[string.lower(artifactID or "")]
            if (!uniqueID or !ix.item.list[uniqueID]) then
                return "Артефакт не найден. Используй ID из реестра SLP.ArtifactSystem.Artifacts."
            end
            local trace = client:GetEyeTraceNoCursor()
            ix.item.Spawn(uniqueID, trace.HitPos + trace.HitNormal * 12, nil,
                Angle(0, client:EyeAngles().y, 0))
            return "Артефакт создан: " .. uniqueID
        end
    })

    ix.command.Add("SLPSpawnDetector", {
        description = "Создать детектор на земле по названию: bear, echo или veles.",
        adminOnly = true,
        arguments = {ix.type.string},
        OnRun = function(self, client, detectorID)
            local requested = string.lower(detectorID or "")
            local uniqueID
            for className, itemID in pairs(S.Detectors) do
                if (string.find(string.lower(className), requested, 1, true)) then
                    uniqueID = itemID
                    break
                end
            end
            if (!uniqueID or !ix.item.list[uniqueID]) then
                return "Детектор не найден. Выполни /slpartifactaudit и проверь список классов."
            end
            local trace = client:GetEyeTraceNoCursor()
            ix.item.Spawn(uniqueID, trace.HitPos + trace.HitNormal * 12, nil,
                Angle(0, client:EyeAngles().y, 0))
            return "Детектор создан: " .. uniqueID
        end
    })
end

S.RegistryAudit={artifacts=table.Count(S.Artifacts),detectors=table.Count(S.Detectors),artifactEntities=table.Count(S.ArtifactEntities)}
print(string.format("[SLP Artifacts] Registered %d artifacts and %d detectors; belt effects remain inactive.",
    S.RegistryAudit.artifacts,S.RegistryAudit.detectors))
