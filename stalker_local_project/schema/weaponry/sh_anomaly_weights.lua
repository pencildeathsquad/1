-- S.T.A.L.K.E.R. the Local Project
-- Phase 1: real-world reference masses for Anomaly TFA weapon platforms.
-- Values are grams, for the unloaded firearm / launcher without ammunition.
-- Variant classes inherit the mass of their underlying platform.
-- Accessories and ammunition loaded into magazines are intentionally excluded.

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}

local A = Schema.AnomalyArsenal

local PLATFORM_MASS = {
    -- Pistols and revolvers (unloaded, standard empty magazine).
    pm = 730, pb = 970, aps = 1020, tt33 = 854,
    m1911 = 1100, browning = 1000, beretta = 950,
    cz52 = 950, cz75 = 1000, five_seven = 744, fn57 = 744,
    glock = 625, desert_eagle = 2000, mp412 = 1650,

    -- Knives, bayonets and hand tools: deliberately lightweight.
    knife = 300, knife2 = 300, combatknife = 350, bayonet = 350,
    huntingknife = 280, tacticalknife = 320, axe = 450, hatchet = 400,

    -- Submachine guns.
    kiparis = 1600, vz61 = 1300, pp2000 = 1500, p90 = 2800,
    bizon = 2700, vityaz = 2800, mp5 = 2800, mp7 = 1900,
    ump = 2300, ppsh = 3700,

    -- Assault rifles and battle rifles.
    ak47 = 3500, akm = 3100, ak74 = 3300, ak12 = 3400,
    aek971 = 3700, an94 = 3500, galil = 3800, fal = 4250,
    fnc = 3500, lr300 = 3200, m16 = 3400, m4 = 3200,
    l85 = 3800, hk416 = 3600, g36 = 3600, famas = 3700,
    aug = 3800, xm8 = 3200, sg550 = 4100, scar = 3500,
    f2000 = 3600, ash12 = 6000, g3 = 4400, asval = 2500,
    vintorez = 2600, ["9a91"] = 2000, vsk94 = 2800,
    sr3 = 2000, groza = 3500,

    -- Designated marksman and sniper rifles.
    svt = 3850, svt40 = 3850, mosin = 3900, sks = 3600, kar98 = 3900,
    remington700 = 4000, m24 = 4500, sv98 = 6000,
    trg = 5500, l96 = 6400, mk14 = 5000, sr25 = 4900,
    svd = 4300, svu = 4000, wa2000 = 6500, vssk = 6000,
    m98b = 6000, m82 = 13500,

    -- Individually mapped Anomaly pack classes that previously fell through
    -- to slot-based estimates. Values are unloaded platform masses in grams.
    -- Variant suffixes retain the base firearm mass unless the configuration
    -- materially changes the weapon itself.
    abakan = 3500,       -- AN-94
    ace21 = 3400,        -- IWI ACE 21
    aek973 = 3700,       -- AEK-973
    ak = 3100,           -- AKM-family base class
    ak101 = 3500,
    ak102 = 3200,
    ak103 = 3500,
    ak104 = 3200,
    ak105 = 3200,
    aks = 3300,
    aks74 = 3300,
    bm16 = 3200,
    bm16full = 3200,
    colt1911 = 1100,
    fn2000 = 3600,
    fnp45 = 940,
    fnx45 = 940,
    fort = 950,          -- Fort-12
    fort500 = 2900,      -- Fort-500 pump-action shotgun
    g43 = 4100,
    grach = 950,         -- MP-443
    gsh18 = 590,
    hk417 = 4610,
    hpsa = 950,          -- HP-series pistol
    k98 = 3900,          -- Karabiner 98k
    oc33 = 1150,         -- Stechkin OTs-33 Pernach
    sig220 = 850,
    sig550 = 4100,
    sig550luckygun = 4100,
    sig550sniper = 4400, -- scoped/sniper configuration estimate
    sig552 = 3200,
    toz194 = 2900,
    type63 = 3800,
    usp = 770,
    uspmatch = 850,
    uspnimble = 770,
    val = 2500,
    valsk1 = 2500,
    vihr = 2000,         -- SR-3 Vikhr
    walter = 700,        -- Walther P99 with empty magazine

    -- Fictional / anomalous weapons use plausible gameplay estimates.
    gauss = 10000,

    -- Machine guns.
    pkm = 7500, pkp = 8200, rpd = 7300, m249 = 7500,
    rpk = 4800, m60 = 10500,

    -- Launchers and shotguns.
    rpg7 = 6500, m79 = 2700, rg6 = 6000, m203 = 1360,
    spas12 = 4500, protecta = 4800, saiga = 3600,
    vepr = 4000, usas12 = 5500, remington870 = 3200,
    mossberg590 = 3200, toz34 = 3200, mp133 = 3500,
    mp153 = 3600,

    -- Hand grenades and utility throwables. Grenades are capped at 500 g
    -- for the project's carry-weight balance, even where real variants differ.
    f1 = 500, gd5 = 310, rgd5 = 310, m67 = 400,
    rgn = 310, rgo = 500, smokegrenade = 450,
    flashbang = 350, molotov = 450,
    bolt = 0, bolt_bullet = 0
}
local function NormalizePlatformName(value)
    value = string.lower(tostring(value or ""))
    value = string.gsub(value, "^tfa_anomaly_", "")
    value = string.gsub(value, "[^%w]", "")
    return value
end

local function GetPlatformMass(shortName)
    local normalized = NormalizePlatformName(shortName)
    local bestMass
    local bestKey
    local bestLength = 0

    for key, mass in pairs(PLATFORM_MASS) do
        local normalizedKey = NormalizePlatformName(key)
        if (#normalizedKey > bestLength and string.StartWith(normalized, normalizedKey)) then
            bestMass = mass
            bestKey = key
            bestLength = #normalizedKey
        end
    end

    return bestMass, bestKey
end

local function GetFallbackMass(className, swep)
    local shortName = string.lower(string.gsub(className, "^tfa_anomaly_", ""))
    local displayName = string.lower(tostring(swep and swep.PrintName or ""))
    local combined = shortName .. " " .. displayName

    -- Check throwable / melee classes before generic weapon slots.
    if (string.find(combined, "knife", 1, true) or string.find(combined, "нож", 1, true)) then
        return 300, "estimated_knife"
    end
    if (string.find(combined, "bayonet", 1, true) or string.find(combined, "штык", 1, true)) then
        return 350, "estimated_bayonet"
    end
    if (string.find(combined, "axe", 1, true) or string.find(combined, "hatchet", 1, true) or string.find(combined, "топор", 1, true)) then
        return 450, "estimated_hand_tool"
    end
    if (string.find(combined, "bolt", 1, true) or string.find(combined, "болт", 1, true)) then
        return 0, "anomaly_bolt"
    end
    if (string.find(combined, "grenade", 1, true) or string.find(combined, "гранат", 1, true)
        or string.find(combined, "rgd", 1, true) or string.find(combined, "f1", 1, true)
        or string.find(combined, "flash", 1, true) or string.find(combined, "дым", 1, true)) then
        return 400, "estimated_grenade"
    end
    if (string.find(combined, "gauss", 1, true) or string.find(combined, "гаус", 1, true)) then
        return 10000, "estimated_gauss"
    end

    -- Last-resort estimates by broad weapon slot; never leave an item weightless.
    local slot = tonumber(swep and swep.Slot)
    if (slot == 0) then return 850, "estimated_pistol" end
    if (slot == 1) then return 2500, "estimated_smg" end
    if (slot == 2) then return 3600, "estimated_rifle" end
    if (slot == 3) then return 7500, "estimated_heavy_weapon" end

    if (string.find(combined, "pistol", 1, true) or string.find(combined, "пистолет", 1, true)) then
        return 850, "estimated_pistol"
    end
    if (string.find(combined, "smg", 1, true) or string.find(combined, "пулемет-пистолет", 1, true)) then
        return 2500, "estimated_smg"
    end
    if (string.find(combined, "shotgun", 1, true) or string.find(combined, "дробов", 1, true)) then
        return 3600, "estimated_shotgun"
    end
    if (string.find(combined, "launcher", 1, true) or string.find(combined, "гранатом", 1, true)) then
        return 6000, "estimated_launcher"
    end

    return 3500, "estimated_general_weapon"
end

function A.GetWeaponWeight(className, swep)
    if (!isstring(className)) then
        return 3500, "estimated_general_weapon"
    end

    local shortName = NormalizePlatformName(className)
    local mass, matchedKey = GetPlatformMass(shortName)

    if (mass != nil) then
        return mass, "catalog", matchedKey
    end

    local fallbackMass, fallbackSource = GetFallbackMass(className, swep)
    return fallbackMass, fallbackSource, nil
end

A.PlatformMass = PLATFORM_MASS

print("[SLP Weight] Weapon mass catalog loaded (" .. table.Count(PLATFORM_MASS) .. " named entries; fallback estimates enabled).")
