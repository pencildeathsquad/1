-- S.T.A.L.K.E.R. the Local Project
-- Dynamic Helix item definitions for the Anomaly TFA weapon pack.
-- The weapon pack, TFA Base and TFA INS2 Shared Parts must be mounted by the game.

if (!ix or !ix.item or !ix.item.Register) then
    ErrorNoHalt("[SLP Arsenal] Helix item registry is unavailable.\n")
    return
end

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}
local A = Schema.AnomalyArsenal

local SLOT_2 = {
    bizon = true, kiparis = true, mp5 = true, mp5_nimble = true,
    mp5sd = true, mp7 = true, p90 = true, pp2000 = true,
    ppsh41 = true, ump45 = true, vityaz = true, vz61 = true
}

local SLOT_4 = {
    m249 = true, m60 = true, pkm = true, pkm_zulus = true,
    pkp = true, rpd = true, rpk = true, rpk74 = true,
    gauss = true, m82 = true, m98b = true, vssk = true,
    m79 = true, rg6 = true, rpg7 = true
}

local THROWABLES = {
    bolt = true, bolt_bullet = true, f1 = true, gd5 = true, rgd5 = true
}

local function GetWeaponSlotSize(className, swep)
    local shortName = string.gsub(className, "^tfa_anomaly_", "")

    if (swep.Slot == 0 or swep.Slot == 1 or THROWABLES[shortName]) then
        return 1
    end

    if (SLOT_2[shortName]) then
        return 2
    end

    if (SLOT_4[shortName]) then
        return 4
    end

    return 3
end

local function RegisterWeapon(className, swep)
    local shortName = string.gsub(className, "^tfa_anomaly_", "")
    local uniqueID = "slp_anomaly_weapon_" .. shortName
    local item = ix.item.Register(uniqueID, "base_weapons", false, nil, true)

    if (!item) then
        ErrorNoHalt("[SLP Arsenal] Failed to register weapon item: " .. className .. "\n")
        return false
    end

    item.name = swep.PrintName or shortName
    item.description = "Оружие из арсенала S.T.A.L.K.E.R. Anomaly."
    item.model = swep.WorldModel or "models/weapons/w_pistol.mdl"
    item.class = className
    item.width = GetWeaponSlotSize(className, swep)
    item.height = 1
    item.category = "Оружие"
    item.noBusiness = true
    item.weaponCategory = "slp_" .. className
    item.isGrenade = THROWABLES[shortName] == true
    item.useSound = "items/ammo_pickup.wav"

    A.Weapons = A.Weapons or {}
    A.Weapons[className] = uniqueID
    return true
end

local weaponCount = 0
local weaponClasses = {}

for _, weaponInfo in ipairs(weapons.GetList()) do
    local className = weaponInfo.ClassName

    if (isstring(className) and string.StartWith(className, "tfa_anomaly_")) then
        weaponClasses[className] = true
    end
end

for className in pairs(weaponClasses) do
    local swep = weapons.GetStored(className)

    if (istable(swep) and isstring(swep.WorldModel)) then
        if (RegisterWeapon(className, swep)) then
            weaponCount = weaponCount + 1
        end
    else
        ErrorNoHalt("[SLP Arsenal] Missing TFA weapon definition/model: " .. className .. "\n")
    end
end

if (weaponCount != 160) then
    ErrorNoHalt("[SLP Arsenal] Expected 160 Anomaly weapons, registered " .. weaponCount .. ". Check the TFA pack and dependencies.\n")
else
    print("[SLP Arsenal] Registered " .. weaponCount .. " Anomaly weapon items.")
end

local AMMO = {
    {"anomaly_ammo_1143x23_fmj", "Патроны .45 ACP", "models/flaymi/anomaly/ammo/ammo_1143x23_fmj.mdl", 14, "ammo_1143x23_fmj"},
    {"anomaly_ammo_1143x23_hydro", "Патроны .45 ACP Hydra-shock", "models/flaymi/anomaly/ammo/ammo_1143x23_hydro.mdl", 14, "ammo_1143x23_hydro"},
    {"anomaly_ammo_127x55_ap", "Патроны 12,7x55 мм СЦ-130 ВПС", "models/flaymi/anomaly/ammo/ammo_127x55_ap.mdl", 10, "ammo_127x55_ap"},
    {"anomaly_ammo_127x55_fmj", "Патроны 12,7x55 мм СЦ-130", "models/flaymi/anomaly/ammo/ammo_127x55_fmj.mdl", 10, "ammo_127x55_fmj"},
    {"anomaly_ammo_12x70_buck", "Патроны 12x70 мм Дробь", "models/flaymi/anomaly/ammo/ammo_12x70_buck.mdl", 10, "ammo_12x70_buck"},
    {"anomaly_ammo_12x76_bull", "Патроны 12x76 мм «Bull»", "models/flaymi/anomaly/ammo/ammo_12x76_dart.mdl", 10, "ammo_12x76_bull"},
    {"anomaly_ammo_12x76_dart", "Патроны 12x76 мм Дротик", "models/flaymi/anomaly/ammo/ammo_12x76_dart.mdl", 10, "ammo_12x76_dart"},
    {"anomaly_ammo_12x76_zhekan", "Патроны 12x76 мм Жекан", "models/flaymi/anomaly/ammo/ammo_12x76_zhekan.mdl", 10, "ammo_12x76_zhekan"},
    {"anomaly_ammo_357_hp_mag", "Патроны .357 HP", "models/flaymi/anomaly/ammo/ammo_357_jhp.mdl", 13, "ammo_357_hp_mag"},
    {"anomaly_ammo_46x30_fmj", "Патроны 4.6x30 мм FMJ", "models/flaymi/anomaly/ammo/ammo_46x30_fmj.mdl", 15, "ammo_46x30_fmj"},
    {"anomaly_ammo_50_bmg", "Патроны .50 BMG", "models/flaymi/anomaly/ammo/ammo_50_bmg.mdl", 15, "ammo_50_bmg"},
    {"anomaly_ammo_545x39_ap", "Патроны 5,45x39 мм БП", "models/flaymi/anomaly/ammo/ammo_545x39_ap.mdl", 15, "ammo_545x39_ap"},
    {"anomaly_ammo_545x39_ep", "Патроны 5,45x39 мм ПП", "models/flaymi/anomaly/ammo/ammo_545x39_fmj.mdl", 15, "ammo_545x39_ep"},
    {"anomaly_ammo_545x39_fmj", "Патроны 5,45x39 мм ПС", "models/flaymi/anomaly/ammo/ammo_545x39_fmj.mdl", 15, "ammo_545x39_fmj"},
    {"anomaly_ammo_556x45_ap", "Патроны 5,56x45 мм EPR", "models/flaymi/anomaly/ammo/ammo_556x45_ap.mdl", 15, "ammo_556x45_ap"},
    {"anomaly_ammo_556x45_fmj", "Патроны 5,56x45 мм FMJ", "models/flaymi/anomaly/ammo/ammo_556x45_s190.mdl", 15, "ammo_556x45_fmj"},
    {"anomaly_ammo_556x45_ss190", "Патроны 5,56x45 мм EP", "models/flaymi/anomaly/ammo/ammo_556x45_s190.mdl", 15, "ammo_556x45_ss190"},
    {"anomaly_ammo_57x28_ss190", "Патроны 5.7х28 мм SS190", "models/flaymi/anomaly/ammo/ammo_57x28_s190.mdl", 15, "ammo_57x28_ss190"},
    {"anomaly_ammo_57x28_ss195", "Патроны 5.7x28 мм ЭП", "models/flaymi/anomaly/ammo/ammo_57x28_s195.mdl", 15, "ammo_57x28_ss195"},
    {"anomaly_ammo_762x25_p", "Патроны 7,62x25 мм П", "models/flaymi/anomaly/ammo/ammo_762x25_p.mdl", 16, "ammo_762x25_p"},
    {"anomaly_ammo_762x25_ps", "Патроны 7,62x25 мм Пст", "models/flaymi/anomaly/ammo/ammo_762x25_ps.mdl", 16, "ammo_762x25_ps"},
    {"anomaly_ammo_762x39_ap", "Патроны 7,62x39 мм M43", "models/flaymi/anomaly/ammo/ammo_762x39_ap.mdl", 15, "ammo_762x39_ap"},
    {"anomaly_ammo_762x39_fmj", "Патроны 7,62x39 мм FMJ", "models/flaymi/anomaly/ammo/ammo_762x39_fmj.mdl", 15, "ammo_762x39_fmj"},
    {"anomaly_ammo_762x51_ap", "Патроны 7,62x51 мм НАТО AP", "models/flaymi/anomaly/ammo/ammo_762x51_ap.mdl", 15, "ammo_762x51_ap"},
    {"anomaly_ammo_762x51_fmj", "Патроны 7,62x51 мм НАТО FMJ", "models/flaymi/anomaly/ammo/ammo_762x51_fmj.mdl", 15, "ammo_762x51_fmj"},
    {"anomaly_ammo_762x54_7h1", "Патроны 7,62x54 мм 7Н1", "models/flaymi/anomaly/ammo/ammo_762x54_7h1.mdl", 10, "ammo_762x54_7h1"},
    {"anomaly_ammo_762x54_7h14", "Патроны 7,62x54 мм 7Н14", "models/flaymi/anomaly/ammo/ammo_762x54_7h14.mdl", 10, "ammo_762x54_7h14"},
    {"anomaly_ammo_762x54_ap", "Патроны 7,62x54 мм ПП", "models/flaymi/anomaly/ammo/ammo_762x54_ap.mdl", 15, "ammo_762x54_ap"},
    {"anomaly_ammo_792x33_ap", "Патроны 7,92x57 мм ПС", "models/flaymi/anomaly/ammo/ammo_792x33_ap.mdl", 15, "ammo_792x33_ap"},
    {"anomaly_ammo_792x33_fmj", "Патроны 7,92x57 мм Mauser", "models/flaymi/anomaly/ammo/ammo_792x33_fmj.mdl", 15, "ammo_792x33_fmj"},
    {"anomaly_ammo_9x18_ap", "Патроны 9x18 мм РГ028", "models/flaymi/anomaly/ammo/ammo_9x18_fmj.mdl", 16, "ammo_9x18_ap"},
    {"anomaly_ammo_9x18_fmj", "Патроны 9x18 мм FMJ", "models/flaymi/anomaly/ammo/ammo_9x18_fmj.mdl", 16, "ammo_9x18_fmj"},
    {"anomaly_ammo_9x18_pmm", "Патроны 9x18 мм +P+", "models/flaymi/anomaly/ammo/ammo_9x18_pmm.mdl", 16, "ammo_9x18_pmm"},
    {"anomaly_ammo_9x19_ap", "Патроны 9x19 мм БП", "models/flaymi/anomaly/ammo/ammo_9x19_fmj.mdl", 15, "ammo_9x19_ap"},
    {"anomaly_ammo_9x19_fmj", "Патроны 9x19 мм FMJ", "models/flaymi/anomaly/ammo/ammo_9x19_fmj.mdl", 15, "ammo_9x19_fmj"},
    {"anomaly_ammo_9x19_pbp", "Патроны 9x19 мм Дум-дум", "models/flaymi/anomaly/ammo/ammo_9x19_pbp.mdl", 15, "ammo_9x19_pbp"},
    {"anomaly_ammo_9x39_ap", "Патроны 9x39 мм СП-6", "models/flaymi/anomaly/ammo/ammo_9x39_ap.mdl", 15, "ammo_9x39_ap"},
    {"anomaly_ammo_9x39_pab9", "Патроны 9x39 мм СП-5", "models/flaymi/anomaly/ammo/ammo_9x39_pab9.mdl", 15, "ammo_9x39_pab9"},
    {"anomaly_ammo_gauss", "Аккумуляторы", "models/flaymi/anomaly/ammo/ammo_gauss.mdl", 8, "ammo_gauss"},
    {"anomaly_ammo_gauss_cardan", "Самодельные аккумуляторы", "models/flaymi/anomaly/ammo/ammo_gauss_custom.mdl", 6, "ammo_gauss"},
    {"anomaly_ammo_m209", "Граната М209", "models/flaymi/anomaly/ammo/ammo_m209.mdl", 1, "ammo_m209"},
    {"anomaly_ammo_magnum_300", "Патроны .338 Lapua Magnum", "models/flaymi/anomaly/ammo/ammo_338_lapua.mdl", 20, "ammo_magnum_300"},
    {"anomaly_ammo_og-7b", "Выстрел ОГ-7В", "models/flaymi/anomaly/ammo/ammo_og_7b.mdl", 1, "ammo_og-7b"},
    {"anomaly_ammo_pkm_100", "Патроны 7,62x54 мм R", "models/flaymi/anomaly/ammo/ammo_pkm.mdl", 50, "ammo_pkm_100"},
    {"anomaly_ammo_vog-25", "Граната ВОГ-25", "models/flaymi/anomaly/ammo/ammo_vog_25.mdl", 1, "ammo_vog-25"}
}

local function RegisterAmmo(entry)
    local className, name, model, amount, ammoType = unpack(entry)
    local shortName = string.gsub(className, "^anomaly_ammo_", "")
    shortName = string.gsub(shortName, "[^%w_]", "_")
    local uniqueID = "slp_anomaly_ammo_" .. shortName
    local item = ix.item.Register(uniqueID, nil, false, nil, true)

    if (!item) then
        ErrorNoHalt("[SLP Arsenal] Failed to register ammo item: " .. className .. "\n")
        return false
    end

    item.name = name
    item.description = "Боеприпасы из арсенала S.T.A.L.K.E.R. Anomaly. В упаковке: " .. amount .. " шт."
    item.model = model
    item.width = 1
    item.height = 1
    item.category = "Боеприпасы"
    item.noBusiness = true
    item.ammo = ammoType
    item.ammoAmount = amount
    item.useSound = "items/ammo_pickup.wav"

    function item:GetDescription()
        local rounds = self:GetData("rounds", self.ammoAmount)
        return "Боеприпасы для оружия. В упаковке: " .. tostring(rounds) .. " шт."
    end

    if (CLIENT) then
        function item:PaintOver(itemEntity, w, h)
            draw.SimpleText(
                self:GetData("rounds", self.ammoAmount),
                "DermaDefault",
                w - 5, h - 5,
                color_white,
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_BOTTOM,
                1,
                color_black
            )
        end
    end

    item.functions.Load = {
        name = "Зарядить",
        tip = "Загрузить боеприпасы в запас",
        icon = "icon16/add.png",
        OnRun = function(self)
            local client = self.player

            if (!IsValid(client) or !client:IsPlayer()) then
                return false
            end

            local rounds = math.max(0, math.floor(tonumber(self:GetData("rounds", self.ammoAmount)) or 0))

            if (rounds <= 0) then
                return false
            end

            client:GiveAmmo(rounds, self.ammo)
            client:EmitSound(self.useSound, 80)
            return true
        end,
        OnCanRun = function(self)
            return !IsValid(self.entity) and IsValid(self.player)
        end
    }

    A.Ammo = A.Ammo or {}
    A.Ammo[ammoType] = A.Ammo[ammoType] or uniqueID
    A.AmmoItems = A.AmmoItems or {}
    A.AmmoItems[className] = uniqueID
    return true
end

local ammoCount = 0

for _, entry in ipairs(AMMO) do
    if (RegisterAmmo(entry)) then
        ammoCount = ammoCount + 1
    end
end

if (ammoCount != 45) then
    ErrorNoHalt("[SLP Arsenal] Expected 45 Anomaly ammo items, registered " .. ammoCount .. ".\n")
else
    print("[SLP Arsenal] Registered " .. ammoCount .. " Anomaly ammunition items.")
end


-- Admin helper for placing a registered weapon/ammo item into the world.
-- Accepts an item uniqueID, SWEP class, or original ammo entity class.
if (SERVER and ix.command) then
    ix.command.Add("SLPSpawnItem", {
        description = "Создать предмет арсенала на земле по его ID или классу.",
        adminOnly = true,
        arguments = {ix.type.string},
        OnRun = function(self, client, requestedID)
            local uniqueID = requestedID

            if (A.Weapons and A.Weapons[requestedID]) then
                uniqueID = A.Weapons[requestedID]
            elseif (A.AmmoItems and A.AmmoItems[requestedID]) then
                uniqueID = A.AmmoItems[requestedID]
            end

            if (!ix.item.list[uniqueID]) then
                return "Предмет не найден: " .. tostring(requestedID)
            end

            local trace = client:GetEyeTraceNoCursor()
            local position = trace.HitPos + trace.HitNormal * 12

            ix.item.Spawn(uniqueID, position, nil, Angle(0, client:EyeAngles().y, 0))
            return "Предмет создан: " .. uniqueID
        end
    })
end
