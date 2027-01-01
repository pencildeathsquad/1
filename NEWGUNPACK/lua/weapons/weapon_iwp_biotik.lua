AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Anabiotic"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "Knocks you out for a moment, then all damage is halved for 20 seconds"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_biotik.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_biotik.mdl"
SWEP.SlotPos        = 231

SWEP.Primary.ClipSize    = 1
SWEP.Primary.DefaultClip = 1

SWEP.UseTime        = 7.50
SWEP.EffectTime     = 4.50
SWEP.UseSound       = "IWP.med.biotik"
SWEP.PickupSound    = "IWP.med.biotik_pickup"
SWEP.Effect         = { Protect = -1, ProtectScale = 0.5, ProtectTime = 20, Blackout = 4 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/anabiotic_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/waterglass_pickup.ogg" } })
