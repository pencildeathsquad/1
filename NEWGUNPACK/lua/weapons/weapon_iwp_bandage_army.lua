AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Army Bandage"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "Heals 25 health over 5 seconds"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_bandage_army.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_bandage_army.mdl"
SWEP.SlotPos        = 224

SWEP.Primary.ClipSize    = 3
SWEP.Primary.DefaultClip = 3

SWEP.UseTime        = 3.65
SWEP.EffectTime     = 2.19
SWEP.UseSound       = "IWP.med.bandage_army"
SWEP.PickupSound    = "IWP.med.bandage_army_pickup"
SWEP.Effect         = { Heal = 25, HealTime = 5 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/bandage_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/med_bandage_pickup.ogg" } })

SWEP.Exo = { UseTime = 3.65, EffectTime = 2.19, UseSound = "IWP.med.bandage_army_exo" }

sound.Add({ name = SWEP.Exo.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/bandage_use_held.ogg" } })
