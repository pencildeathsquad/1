AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Bandage"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "Heals 15 health over 5 seconds"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_bandage.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_bandage.mdl"
SWEP.SlotPos        = 223

SWEP.Primary.ClipSize    = 3
SWEP.Primary.DefaultClip = 3

SWEP.UseTime        = 3.65
SWEP.EffectTime     = 2.19
SWEP.UseSound       = "IWP.med.bandage"
SWEP.PickupSound    = "IWP.med.bandage_pickup"
SWEP.Effect         = { Heal = 15, HealTime = 5 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/bandage_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/med_bandage_pickup.ogg" } })

SWEP.Exo = { UseTime = 3.65, EffectTime = 2.19, UseSound = "IWP.med.bandage_exo" }

sound.Add({ name = SWEP.Exo.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/bandage_use_held.ogg" } })
