AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Antirad"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "Blocks radiation for 60 seconds"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_antirad.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_antirad.mdl"
SWEP.SlotPos        = 225

SWEP.Primary.ClipSize    = 2
SWEP.Primary.DefaultClip = 2

SWEP.UseTime        = 5.78
SWEP.EffectTime     = 3.47
SWEP.UseSound       = "IWP.med.antirad"
SWEP.PickupSound    = "IWP.med.antirad_pickup"
SWEP.Effect         = { Protect = DMG_RADIATION, ProtectScale = 0, ProtectTime = 60 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/antirad_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/stimulator_pickup.ogg" } })

SWEP.Exo = { UseTime = 1.45, EffectTime = 0.87, UseSound = "IWP.med.antirad_exo" }

sound.Add({ name = SWEP.Exo.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/antirad_exo_use_held.ogg" } })
