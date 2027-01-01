AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Barvinok"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: MaxG3D, КИТ, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "Heals 45 health over 30 seconds"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_coagulant.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_coagulant.mdl"
SWEP.SlotPos        = 228

SWEP.Primary.ClipSize    = 2
SWEP.Primary.DefaultClip = 2

SWEP.UseTime        = 3.43
SWEP.EffectTime     = 2.06
SWEP.UseSound       = "IWP.med.coagulant"
SWEP.PickupSound    = "IWP.med.coagulant_pickup"
SWEP.Effect         = { Heal = 45, HealTime = 30 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/pills_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/vitaminbottle_pickup_1.ogg", "iwp/interface/items/vitaminbottle_pickup_2.ogg", "iwp/interface/items/vitaminbottle_pickup_3.ogg" } })
