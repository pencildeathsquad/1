AddCSLuaFile()
AddCSLuaFile("sandswep_iwp/cl_menu.lua")

if not (SandSwep and SandSwep.RegisterAttachment) then include("autorun/sh_sandswep_attachments.lua") end
if not (SandSwep and SandSwep.RegisterAttachment) then return end
if not SandSwep.IWPUpgradeData then include("autorun/sh_iwp_upgrade_data.lua") end

local MENU_ORDER = 200
local data = SandSwep.IWPUpgradeData
local gunSlots = {}

local function SlotName(track, tier)
    return "up" .. track .. tier
end

local function RegisterPick(gun, slotName, index, pick)
    local id = "iwp_" .. gun .. "_" .. slotName .. index
    local text = data.Texts[pick.T]

    SandSwep.RegisterAttachment(id, {
        Name = text[1],
        Slot = "upgrade",
        Description = text[2],
        UpgradeKind = pick.P,
        Stats = pick.S,
        MagBonus = pick.M,
        FireModes = pick.F,
    })

    return id
end

for gun, tracks in pairs(data.Guns) do
    local slots = {}

    for track, tiers in ipairs(tracks) do
        for _, tier in ipairs(tiers) do
            local name, ids = SlotName(track, tier.Tier), {}
            for index, pick in ipairs(tier) do ids[index] = RegisterPick(gun, name, index, pick) end

            slots[name] = {
                Name = "Upgrade " .. track .. "." .. tier.Tier,
                NoneName = "Not installed",
                Attachments = ids,
                Parent = tier.Parent > 0 and SlotName(track, tier.Parent) or nil,
                MenuOrder = MENU_ORDER + track * 10 + tier.Tier,
                Upgrade = { Track = track, Tier = tier.Tier },
            }
        end
    end

    gunSlots["weapon_iwp_" .. gun] = slots
end

hook.Add("PreRegisterSWEP", "SandSwep_IWPUpgrades", function(swep, class)
    local slots = gunSlots[class]
    if not slots then return end

    swep.AttachmentSlots = swep.AttachmentSlots or {}
    for name, slot in pairs(slots) do swep.AttachmentSlots[name] = slot end
end)

if SERVER then return end

include("sandswep_iwp/cl_menu.lua")
