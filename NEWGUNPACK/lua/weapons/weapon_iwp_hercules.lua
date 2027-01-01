AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Hercules"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "15% faster and double melee damage for 60 seconds"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_hercules.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_hercules.mdl"
SWEP.SlotPos        = 232

SWEP.Primary.ClipSize    = 1
SWEP.Primary.DefaultClip = 1

SWEP.UseTime        = 5.83
SWEP.EffectTime     = 3.50
SWEP.UseSound       = "IWP.med.hercules"
SWEP.PickupSound    = "IWP.med.hercules_pickup"
SWEP.Effect         = { Speed = 1.15, SpeedTime = 60, Melee = 2, MeleeTime = 60 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/hercules_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/waterbottle_pickup_1.ogg", "iwp/interface/items/waterbottle_pickup_2.ogg", "iwp/interface/items/waterbottle_pickup_3.ogg" } })
