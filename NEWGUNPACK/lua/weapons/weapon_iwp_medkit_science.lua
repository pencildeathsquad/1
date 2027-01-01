AddCSLuaFile()

SWEP.Base           = "weapon_iwp_med_base"
SWEP.PrintName      = "Scientific Medkit"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by VOIN"
SWEP.Instructions   = "Heals 55 health over 7 seconds and blocks radiation for 20"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Medical"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_medkit_science.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_medkit_science.mdl"
SWEP.SlotPos        = 222

SWEP.Primary.ClipSize    = 2
SWEP.Primary.DefaultClip = 2

SWEP.UseTime        = 2.48
SWEP.EffectTime     = 1.49
SWEP.UseSound       = "IWP.med.medkit_science"
SWEP.PickupSound    = "IWP.med.medkit_science_pickup"
SWEP.Effect         = { Heal = 55, HealTime = 7, Protect = DMG_RADIATION, ProtectScale = 0, ProtectTime = 20 }

sound.Add({ name = SWEP.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/medkit_use_held.ogg" } })
sound.Add({ name = SWEP.PickupSound, channel = CHAN_AUTO, volume = 1, level = 60, sound = { "iwp/interface/items/medkit_pickup.ogg" } })

SWEP.Exo = { UseTime = 1.45, EffectTime = 0.87, UseSound = "IWP.med.medkit_science_exo" }

sound.Add({ name = SWEP.Exo.UseSound, channel = CHAN_ITEM, volume = 1, level = 65, sound = { "iwp/interface/item_usage/medkit_exo_use_held.ogg" } })
