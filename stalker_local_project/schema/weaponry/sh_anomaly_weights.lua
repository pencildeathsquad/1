-- S.T.A.L.K.E.R. the Local Project
-- Phase 1: real-world reference masses for Anomaly TFA weapon platforms.
-- Values are grams, for the unloaded firearm / launcher without ammunition.
-- Variant classes inherit the mass of their underlying platform.
-- Accessories and ammunition loaded into magazines are intentionally excluded.

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}

local A = Schema.AnomalyArsenal

local PLATFORM_MASS = {
    -- Pistols and revolvers.
    pm = 730, pb = 970, aps = 1020, tt33 = 854,
    m1911 = 1100, browning = 1000, beretta = 950,
    cz52 = 950, cz75 = 1000, five_seven = 744, fn57 = 744,
    glock = 625, desert_eagle = 2000, mp412 = 1650,

    -- Submachine guns.
    kiparis = 1600, vz61 = 1300, pp2000 = 1500, p90 = 3000,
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
    svt40 = 3900, mosin = 3900, sks = 3600, kar98 = 3900,
    remington700 = 4000, m24 = 4500, sv98 = 6000,
    trg = 5500, l96 = 6400, mk14 = 5000, sr25 = 4900,
    svd = 4300, svu = 4000, wa2000 = 6500, vssk = 6000,
    m98b = 6000, m82 = 13500, gauss = 10000,

    -- Machine guns.
    pkm = 7500, pkp = 8200, rpd = 7300, m249 = 7500,
    rpk = 4800, m60 = 10500,

    -- Grenade launchers and shotguns.
    rpg7 = 6500, m79 = 2700, rg6 = 6000, m203 = 1360,
    spas12 = 4500, protecta = 4800, saiga = 3600,
    vepr = 4000, usas12 = 5500, remington870 = 3200,
    mossberg590 = 3200, toz34 = 3200, mp133 = 3500,
    mp153 = 3600,

    -- Small thrown / utility objects represented as weapon items.
    bolt = 100, bolt_bullet = 100,
    f1 = 600, gd5 = 310, rgd5 = 310
}

local function GetPlatformMass(shortName)
    local bestKey
    local bestMass
    local bestLength = 0

    for key, mass in pairs(PLATFORM_MASS) do
        if (#key > bestLength and string.StartWith(shortName, key)) then
            bestKey = key
            bestMass = mass
            bestLength = #key
        end
    end

    return bestMass, bestKey
end

function A.GetWeaponWeight(className)
    if (!isstring(className)) then
        return nil
    end

    local shortName = string.gsub(className, "^tfa_anomaly_", "")
    local mass, platform = GetPlatformMass(shortName)

    if (!mass) then
        return nil
    end

    return mass, platform
end

A.PlatformMass = PLATFORM_MASS

print("[SLP Weight] Weapon platform mass table loaded (" .. table.Count(PLATFORM_MASS) .. " reference entries).")
