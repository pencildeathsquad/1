-- SLP IWP ammunition bridge.
-- Keeps Anomaly box items as the visible inventory objects while exposing
-- their exact calibre/variant through SandStorm's native AmmoType attachment API.
if (!ix or !ix.item or !SandSwep or !SandSwep.RegisterAttachment) then
    ErrorNoHalt("[SLP IWP Ammo] SandStorm attachment API is unavailable; IWP ammo bridge disabled.\n")
    return
end

Schema = Schema or {}
Schema.IWP = Schema.IWP or {}
local I = Schema.IWP

I.WeaponInfo = I.WeaponInfo or {}
I.AmmoVariants = I.AmmoVariants or {}
I.CalibreVariants = I.CalibreVariants or {}
I.AmmoBoxMap = I.AmmoBoxMap or {}
I.AmmoBoxByItem = I.AmmoBoxByItem or {}
I.AmmoItemByVariant = I.AmmoItemByVariant or {}

I.DefaultAmmoVariantByCalibre = I.DefaultAmmoVariantByCalibre or {
    ["1143x23"] = "fmj",
    ["127x55"] = "fmj",
    ["12gauge"] = "buck",
    ["357"] = "hp",
    ["46x30"] = "fmj",
    ["50bmg"] = "ball",
    ["545x39"] = "ps",
    ["556x45"] = "fmj",
    ["57x28"] = "ss190",
    ["762x25"] = "p",
    ["762x39"] = "m43",
    ["762x51"] = "fmj",
    ["762x54"] = "7n1",
    ["792x57"] = "fmj",
    ["9x18"] = "fmj",
    ["9x19"] = "fmj",
    ["9x39"] = "pab9",
    ["338lapua"] = "lapua",
    ["300wm"] = "300wm",
    ["44mag"] = "44mag",
    ["50ae"] = "50ae",
    ["9x21"] = "9x21",
    ["40x46"] = "he",
    ["launcher_vog25"] = "vog25",
    ["launcher_og7b"] = "og7b",
    ["gauss"] = "battery"
}

-- The variant identity is authoritative. PenMult remains neutral until the
-- weapon pack's damage/penetration balance is calibrated against the project.
local BOXES = {
    ammo_1143x23_fmj = {calibre = "1143x23", variant = "fmj", label = ".45 ACP FMJ"},
    ammo_1143x23_hydro = {calibre = "1143x23", variant = "hydra", label = ".45 ACP Hydra-Shok"},
    ammo_127x55_ap = {calibre = "127x55", variant = "ap", label = "СЦ-130 ВПС"},
    ammo_127x55_fmj = {calibre = "127x55", variant = "fmj", label = "СЦ-130"},
    ammo_12x70_buck = {calibre = "12gauge", variant = "buck", label = "12/70 — дробь"},
    ammo_12x76_bull = {calibre = "12gauge", variant = "bull", label = "12/76 — Bull"},
    ammo_12x76_dart = {calibre = "12gauge", variant = "dart", label = "12/76 — дротик"},
    ammo_12x76_zhekan = {calibre = "12gauge", variant = "zhekan", label = "12/76 — жекан"},
    ammo_357_hp_mag = {calibre = "357", variant = "hp", label = ".357 HP"},
    ammo_46x30_fmj = {calibre = "46x30", variant = "fmj", label = "4,6×30 мм FMJ"},
    ammo_50_bmg = {calibre = "50bmg", variant = "ball", label = ".50 BMG"},
    ammo_545x39_ap = {calibre = "545x39", variant = "bp", label = "5,45×39 мм БП"},
    ammo_545x39_ep = {calibre = "545x39", variant = "pp", label = "5,45×39 мм ПП"},
    ammo_545x39_fmj = {calibre = "545x39", variant = "ps", label = "5,45×39 мм ПС"},
    ammo_556x45_ap = {calibre = "556x45", variant = "epr", label = "5,56×45 мм EPR"},
    ammo_556x45_fmj = {calibre = "556x45", variant = "fmj", label = "5,56×45 мм FMJ"},
    ammo_556x45_ss190 = {calibre = "556x45", variant = "ss190", label = "5,56×45 мм SS190"},
    ammo_57x28_ss190 = {calibre = "57x28", variant = "ss190", label = "5,7×28 мм SS190"},
    ammo_57x28_ss195 = {calibre = "57x28", variant = "ss195", label = "5,7×28 мм SS195"},
    ammo_762x25_p = {calibre = "762x25", variant = "p", label = "7,62×25 мм П"},
    ammo_762x25_ps = {calibre = "762x25", variant = "pst", label = "7,62×25 мм Пст"},
    ammo_762x39_ap = {calibre = "762x39", variant = "m43", label = "7,62×39 мм M43"},
    ammo_762x39_fmj = {calibre = "762x39", variant = "fmj", label = "7,62×39 мм FMJ"},
    ammo_762x51_ap = {calibre = "762x51", variant = "ap", label = "7,62×51 мм НАТО AP"},
    ammo_762x51_fmj = {calibre = "762x51", variant = "fmj", label = "7,62×51 мм НАТО FMJ"},
    ammo_762x54_7h1 = {calibre = "762x54", variant = "7n1", label = "7,62×54 мм 7Н1"},
    ammo_762x54_7h14 = {calibre = "762x54", variant = "7n14", label = "7,62×54 мм 7Н14"},
    ammo_762x54_ap = {calibre = "762x54", variant = "pp", label = "7,62×54 мм ПП"},
    ammo_792x33_ap = {calibre = "792x57", variant = "ps", label = "7,92×57 мм ПС"},
    ammo_792x33_fmj = {calibre = "792x57", variant = "fmj", label = "7,92×57 мм Mauser"},
    ammo_9x18_ap = {calibre = "9x18", variant = "rg028", label = "9×18 мм РГ028"},
    ammo_9x18_fmj = {calibre = "9x18", variant = "fmj", label = "9×18 мм FMJ"},
    ammo_9x18_pmm = {calibre = "9x18", variant = "pmm", label = "9×18 мм ПММ"},
    ammo_9x19_ap = {calibre = "9x19", variant = "bp", label = "9×19 мм БП"},
    ammo_9x19_fmj = {calibre = "9x19", variant = "fmj", label = "9×19 мм FMJ"},
    ammo_9x19_pbp = {calibre = "9x19", variant = "pbp", label = "9×19 мм ПБП"},
    ammo_9x39_ap = {calibre = "9x39", variant = "sp6", label = "9×39 мм СП-6"},
    ammo_9x39_pab9 = {calibre = "9x39", variant = "pab9", label = "9×39 мм ПАБ-9"},
    ammo_magnum_300 = {calibre = "338lapua", variant = "lapua", label = ".338 Lapua Magnum"},
    ammo_300wm = {calibre = "300wm", variant = "300wm", label = ".300 Winchester Magnum"},
    ammo_44mag = {calibre = "44mag", variant = "44mag", label = ".44 Magnum"},
    ammo_50ae = {calibre = "50ae", variant = "50ae", label = ".50 Action Express"},
    ammo_9x21 = {calibre = "9x21", variant = "9x21", label = "9×21 мм IMI"}
}

local CALIBRE_ALIASES = {
    ["762x54r"] = "762x54",
    ["45acp"] = "1143x23"
}

local function NormalizeCalibre(value)
    if (!isstring(value)) then return nil end
    local calibre = string.lower(value)
    return CALIBRE_ALIASES[calibre] or calibre
end

local function IsDerivedFrom(swep, targetBase)
    local current = swep
    for _ = 1, 12 do
        if (!istable(current)) then return false end
        if (current.Base == targetBase) then return true end
        current = weapons.GetStored(current.Base or "")
    end
    return false
end

local function GetInheritedField(swep, key)
    local current = swep
    for _ = 1, 12 do
        if (!istable(current)) then return nil end
        local value = current[key]
        if (value != nil) then return value end
        current = weapons.GetStored(current.Base or "")
    end
end

local function AddVariant(ammoType, spec, item, attachmentSuffix)
    local suffix = attachmentSuffix or string.gsub(ammoType, "^ammo_", "")
    local attachmentID = "slp_ammo_" .. string.gsub(suffix, "[^%w_]", "_")
    spec.ammoType = ammoType
    spec.attachmentID = attachmentID
    spec.itemUniqueID = item.uniqueID
    spec.roundsPerBox = tonumber(item.ammoAmount) or 0

    I.AmmoBoxMap[ammoType] = I.AmmoBoxMap[ammoType] or spec
    I.AmmoBoxByItem[item.uniqueID] = spec
    I.AmmoVariants[attachmentID] = spec
    I.AmmoItemByVariant[attachmentID] = item.uniqueID
    I.CalibreVariants[spec.calibre] = I.CalibreVariants[spec.calibre] or {}
    I.CalibreVariants[spec.calibre][#I.CalibreVariants[spec.calibre] + 1] = attachmentID

    if (!spec.noAttachment and !SandSwep.Attachments[attachmentID]) then
        SandSwep.RegisterAttachment(attachmentID, {
            Name = spec.label,
            Slot = "ammo",
            AmmoType = true,
            Variant = spec.variant,
            PenMult = 1
        })
    end

    item.iwpAmmoSpec = spec
    item.iwpCalibre = spec.calibre
    item.iwpAmmoVariant = spec.variant
    item.iwpAmmoAttachment = attachmentID
end

local mappedBoxes, missingBoxes = 0, {}
for ammoType, spec in pairs(BOXES) do
    local uniqueID
    for _, candidateID in pairs((Schema.AnomalyArsenal and Schema.AnomalyArsenal.AmmoItems) or {}) do
        local candidate = ix.item.list[candidateID]
        if (candidate and candidate.ammo == ammoType) then
            uniqueID = candidateID
            break
        end
    end

    local item = uniqueID and ix.item.list[uniqueID]
    if (item) then
        AddVariant(ammoType, table.Copy(spec), item)
        mappedBoxes = mappedBoxes + 1
    else
        missingBoxes[#missingBoxes + 1] = ammoType
    end
end

-- These special items share or specialize internal ammo IDs, so they are mapped
-- by their exact Helix item uniqueID rather than by the old ammo bucket name.
local SPECIAL_BOXES = {
    ["slp_anomaly_ammo_gauss"] = {
        calibre = "gauss", variant = "battery", label = "Аккумулятор Гаусс",
        attachmentSuffix = "gauss_battery"
    },
    ["slp_anomaly_ammo_gauss_cardan"] = {
        calibre = "gauss", variant = "cardan", label = "Самодельный аккумулятор Гаусс",
        attachmentSuffix = "gauss_cardan"
    },
    ["slp_anomaly_ammo_pkm_100"] = {
        calibre = "762x54", variant = "pkm_belt", label = "Лента ПКМ 7,62×54 мм R",
        beltOnly = true, attachmentSuffix = "pkm_100"
    },
    ["slp_anomaly_ammo_m209"] = {
        calibre = "40x46", variant = "m209", label = "40×46 мм M209",
        noAttachment = true, feed = "underbarrel_m209", attachmentSuffix = "m209_he"
    },
    ["slp_anomaly_ammo_m433"] = {
        calibre = "40x46", variant = "m433", label = "40×46 мм M433 HEDP",
        noAttachment = true, feed = "underbarrel_m433", attachmentSuffix = "m433_ugl"
    },
    ["slp_anomaly_ammo_vog_25"] = {
        calibre = "launcher_vog25", variant = "vog25", label = "ВОГ-25",
        noAttachment = true, feed = "vog25_launcher",
        feeds = {underbarrel_vog25 = true}, attachmentSuffix = "vog25_feed"
    },
    ["slp_anomaly_ammo_og_7b"] = {
        calibre = "launcher_og7b", variant = "og7b", label = "ОГ-7В",
        noAttachment = true, feed = "og7b_rocket", attachmentSuffix = "og7b_feed"
    }
}

for uniqueID, spec in pairs(SPECIAL_BOXES) do
    local item = ix.item.list[uniqueID]
    if (item) then
        AddVariant(item.ammo or "ammo_special", table.Copy(spec), item, spec.attachmentSuffix)
        mappedBoxes = mappedBoxes + 1
    else
        missingBoxes[#missingBoxes + 1] = uniqueID
    end
end

local function IsBaseClass(className)
    return className == "weapon_iwp_base" or className == "weapon_iwp_med_base"
        or className == "weapon_iwp_knife_base"
end

-- The IWP shotgun SWEPs expose only the generic Buckshot ammo bucket.
-- Use one shared gameplay profile; the box variant still preserves 12/70 vs 12/76.
local SHOTGUN_CLASSES = {
    ["weapon_iwp_aa12"] = true,
    ["weapon_iwp_b725"] = true,
    ["weapon_iwp_m1014"] = true,
    ["weapon_iwp_m590"] = true,
    ["weapon_iwp_m870"] = true,
    ["weapon_iwp_mp133"] = true,
    ["weapon_iwp_mp153"] = true,
    ["weapon_iwp_mp43"] = true,
    ["weapon_iwp_mp43s"] = true,
    ["weapon_iwp_mts255"] = true,
    ["weapon_iwp_protecta"] = true,
    ["weapon_iwp_saiga12k"] = true,
    ["weapon_iwp_saiga12m"] = true,
    ["weapon_iwp_spas12"] = true,
    ["weapon_iwp_toz34"] = true,
    ["weapon_iwp_toz34h"] = true,
    ["weapon_iwp_toz66"] = true,
    ["weapon_iwp_toz66s"] = true,
    ["weapon_iwp_usas12"] = true
}

local SPECIAL_WEAPONS = {
    -- The M320 is a standalone 40×46 mm low-velocity launcher.
    -- Its projectile definition is supplied by the IWP SWEP itself.
    ["weapon_iwp_m320"] = {calibre = "40x46", feed = "single_launcher"},
    ["weapon_iwp_rg6"] = {calibre = "launcher_vog25", feed = "vog25_launcher"},
    ["weapon_iwp_rgm40"] = {calibre = "launcher_vog25", feed = "vog25_launcher"},
    ["weapon_iwp_rpg7"] = {calibre = "launcher_og7b", feed = "og7b_rocket"}
}

local classCount, compatibleCount = 0, 0
for _, entry in ipairs(weapons.GetList()) do
    local className = entry.ClassName
    if (isstring(className) and string.StartWith(className, "weapon_iwp_") and !IsBaseClass(className)) then
        local swep = weapons.GetStored(className)
        if (istable(swep)) then
            classCount = classCount + 1
            local weaponCalibre = GetInheritedField(swep, "Calibre")
            if (!isstring(weaponCalibre)) then
                local referenceID = GetInheritedField(swep, "AmmoReference")
                local reference = isstring(referenceID) and SandSwep.Attachments[referenceID]
                weaponCalibre = istable(reference) and reference.Calibre or nil
            end
            local specialWeapon = SPECIAL_WEAPONS[className]
            if (!isstring(weaponCalibre) and SHOTGUN_CLASSES[className]) then
                weaponCalibre = "12gauge"
            end
            -- Special launchers use projectile/feed identities rather than the
            -- inherited Sandstorm calibre string (which may describe the tube or
            -- a generic engine ammo bucket). Their exact feed profile must win.
            local calibre = specialWeapon and specialWeapon.calibre or NormalizeCalibre(weaponCalibre)
            local primary = GetInheritedField(swep, "Primary") or {}

            local holdType = string.lower(tostring(GetInheritedField(swep, "HoldType") or ""))
            local kind = "firearm"
            if (className == "weapon_iwp_pda") then
                kind = "device"
            elseif (GetInheritedField(swep, "IsIWPMedical") or IsDerivedFrom(swep, "weapon_iwp_med_base")) then
                kind = "medical"
            elseif (holdType == "knife" or IsDerivedFrom(swep, "weapon_iwp_knife_base")) then
                kind = "melee"
            end

            local weaponInfo = {
                calibre = calibre,
                weaponCalibre = weaponCalibre,
                internalAmmo = primary.Ammo,
                clipSize = tonumber(primary.ClipSize) or 0,
                slot = tonumber(GetInheritedField(swep, "Slot")),
                launcher = GetInheritedField(swep, "Launcher") == true,
                beltFed = GetInheritedField(swep, "BeltLinkBones") != nil,
                feed = specialWeapon and specialWeapon.feed or nil,
                kind = kind
            }
            I.WeaponInfo[className] = weaponInfo

            local ammoVariants = {}
            for _, attachmentID in ipairs(I.CalibreVariants[calibre] or {}) do
                local variantSpec = I.AmmoVariants[attachmentID]
                if (variantSpec and !variantSpec.noAttachment
                    and (!variantSpec.beltOnly or weaponInfo.beltFed)) then
                    ammoVariants[#ammoVariants + 1] = attachmentID
                end
            end

            if (#ammoVariants > 0) then
                local slots = table.Copy(GetInheritedField(swep, "AttachmentSlots") or {})
                local ammoSlot = table.Copy(slots.ammo or {})
                ammoSlot.Name = ammoSlot.Name or "Тип боеприпаса"
                ammoSlot.NoneName = ammoSlot.NoneName or "Не выбран"
                ammoSlot.Attachments = ammoSlot.Attachments or {}

                local seen = {}
                for _, id in ipairs(ammoSlot.Attachments) do seen[id] = true end
                for _, id in ipairs(ammoVariants) do
                    if (!seen[id]) then
                        ammoSlot.Attachments[#ammoSlot.Attachments + 1] = id
                        seen[id] = true
                    end
                end

                -- Ammo variants are inventory-controlled, not a free weapon-menu attachment.
                ammoSlot.Hidden = true
                slots.ammo = ammoSlot
                swep.AttachmentSlots = slots
                compatibleCount = compatibleCount + 1
            elseif (specialWeapon and I.CalibreVariants[calibre]) then
                compatibleCount = compatibleCount + 1
            end
        end
    end
end

table.sort(missingBoxes)
local unsupportedCalibres, noCalibreClasses = {}, {}
for className, info in pairs(I.WeaponInfo) do
    if (info.kind == "firearm") then
        if (!isstring(info.calibre)) then
            noCalibreClasses[#noCalibreClasses + 1] = className
        elseif (!I.CalibreVariants[info.calibre] or #I.CalibreVariants[info.calibre] == 0) then
            unsupportedCalibres[info.calibre] = unsupportedCalibres[info.calibre] or {}
            unsupportedCalibres[info.calibre][#unsupportedCalibres[info.calibre] + 1] = className
        end
    end
end

table.sort(noCalibreClasses)
for _, classes in pairs(unsupportedCalibres) do table.sort(classes) end

I.AmmoAudit = {
    mappedBoxes = mappedBoxes,
    missingBoxes = missingBoxes,
    weaponClasses = classCount,
    compatibleWeapons = compatibleCount,
    unsupportedCalibres = unsupportedCalibres,
    noCalibreClasses = noCalibreClasses
}

print("[SLP IWP Ammo] Registered " .. mappedBoxes .. " Anomaly box variants; "
    .. compatibleCount .. " IWP classes have exact calibre matches.")


-- Prevent the legacy GiveAmmo actions from consuming Anomaly boxes while
-- an IWP weapon is active. The old actions remain available for the old arsenal.
local function IsActiveIWP(client)
    if (!IsValid(client)) then return false end
    local weapon = client:GetActiveWeapon()
    return IsValid(weapon) and I.WeaponInfo[weapon:GetClass()] != nil
end

for uniqueID, boxSpec in pairs(I.AmmoBoxByItem) do
    local item = ix.item.list[uniqueID]
    if (item and item.functions) then
        for _, functionName in ipairs({"Load", "SLP_2_Load"}) do
            local oldFunction = item.functions[functionName]
            if (oldFunction and isfunction(oldFunction.OnCanRun)) then
                local oldCanRun = oldFunction.OnCanRun
                oldFunction.OnCanRun = function(self, ...)
                    if (IsActiveIWP(self.player)) then return false end
                    return oldCanRun(self, ...)
                end
            end
        end
    end
end

-- Client-visible inventory action. The server revalidates every condition in
-- I.LoadAmmoBox before changing the weapon or consuming any rounds.
for uniqueID, boxSpec in pairs(I.AmmoBoxByItem) do
    local itemSpec = boxSpec
    local item = ix.item.list[uniqueID]
    if (item) then
        item.functions = item.functions or {}
        item.functions.LoadIWP = {
            name = "Зарядить IWP",
            tip = "Передать патроны в запас оружия Sandstorm",
            icon = "icon16/add.png",
            OnRun = function(self)
                if (Schema.IWP and isfunction(Schema.IWP.LoadAmmoBox)) then
                    return Schema.IWP.LoadAmmoBox(self)
                end
                if (IsValid(self.player)) then
                    self.player:Notify("Система боеприпасов IWP пока недоступна.")
                end
                return false
            end,
            OnCanRun = function(self)
                local client = self.player
                if (!IsValid(client) or !client:GetCharacter() or IsValid(self.entity)) then return false end

                local rounds = math.max(0, math.floor(tonumber(self:GetData("rounds", self.ammoAmount)) or 0))
                if (rounds <= 0) then return false end

                local weapon = isfunction(I.GetLoadWeaponForAmmo)
                    and I.GetLoadWeaponForAmmo(client, itemSpec) or client:GetActiveWeapon()
                if (!IsValid(weapon) or weapon.SLPAmmoUnloadPending) then return false end

                local info = I.WeaponInfo[weapon:GetClass()]
                if (!info or info.kind != "firearm") then return false end

                local equippedItem = weapon.ixItem
                if (!equippedItem or !equippedItem.isIWP
                    or equippedItem:GetData("equip", false) != true) then return false end

                local underbarrelFeed = isfunction(I.GetUnderbarrelFeed)
                    and I.GetUnderbarrelFeed(weapon) or nil
                if (underbarrelFeed and isfunction(I.SupportsAmmoFeed)
                    and I.SupportsAmmoFeed(itemSpec, underbarrelFeed)) then
                    if (isfunction(weapon.GetGLMode) and weapon:GetGLMode()) then return false end
                    if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return false end
                    if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return false end
                    if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return false end
                    return true
                end

                local specialFeed = info.feed or nil
                if ((info.launcher and !specialFeed) or info.calibre != itemSpec.calibre
                    or itemSpec.feed != specialFeed
                    or ((itemSpec.noAttachment == true) != (specialFeed != nil))
                    or (itemSpec.beltOnly and !info.beltFed)) then
                    return false
                end
                if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return false end
                if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return false end
                if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return false end
                return true
            end
        }
    end
end
