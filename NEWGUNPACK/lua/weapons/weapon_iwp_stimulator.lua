AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Stimulator"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: VOIN"
SWEP.Instructions   = "Heals 30 health over 2 seconds, 15% faster for 20"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_stimulator.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_stimulator.mdl"
SWEP.SlotPos        = 226

SWEP.Primary.ClipSize    = 1
SWEP.Primary.DefaultClip = 1

SWEP.UseTime        = 1.57
SWEP.EffectTime     = 0.94
SWEP.UseSound       = "IWP.med.stimulator"
SWEP.PickupSound    = "IWP.med.stimulator_pickup"
SWEP.Effect         = { Heal = 30, HealTime = 2, Speed = 1.15, SpeedTime = 20 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/stimulator_use_held.ogg", "iwp/interface/item_usage/stimulator_use1_held.ogg", "iwp/interface/item_usage/stimulator_use2_held.ogg", "iwp/interface/item_usage/stimulator_use3_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/stimulator_pickup.ogg" } })

SWEP.Exo = { UseTime = 1.57, EffectTime = 0.94, UseSound = "IWP.med.stimulator_exo" }

sound.Add({ name = SWEP.Exo.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/stimulator_use_held.ogg", "iwp/interface/item_usage/stimulator_use1_held.ogg", "iwp/interface/item_usage/stimulator_use2_held.ogg", "iwp/interface/item_usage/stimulator_use3_held.ogg" } })
