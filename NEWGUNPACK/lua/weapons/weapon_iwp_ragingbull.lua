AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Taurus Raging Bull"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Neerhom_mod, movement anims: Strifer, other anims: VOIN; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ragingbull.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ragingbull.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "revolver"
SWEP.Slot           = 1
SWEP.SlotPos        = 256

SWEP.Primary.ClipSize       = 6
SWEP.Primary.DefaultClip    = 6
SWEP.Primary.Ammo           = "357"
SWEP.Primary.Damage         = 85
SWEP.Primary.Spread         = 0.011
SWEP.Primary.RPM            = 155
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.ragingbull.dryfire"

SWEP.StartingMags           = 4
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.ragingbull.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.OpenChambers           = true
SWEP.ReloadByRounds         = true

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.248, 0.004, 1.363), Ang = Angle(-0.201, -0.056, 0.004), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 2.3, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.25, 16.28, -2.86),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {}

SWEP.MagRoundBones          = { "b_wpn_bullet1", "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5", "b_wpn_bullet6" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_reloader", Show = { "_reload_[01]$" }, Window = { ["_reload_[01]$"] = { 0.38, 0.72 } } },
    { Bone = "b_wpn_reloader_fics", Show = { "_reload_[01]$" }, Window = { ["_reload_[01]$"] = { 0.38, 0.72 } } },
    { Bone = "b_wpn_bullets", Show = { "_reload_[01]$" }, Window = { ["_reload_[01]$"] = { 0.38, 0.72 } } },
}
SWEP.PreviewHideBones       = { "^b_wpn_reloader", "^b_wpn_bullets$" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol_rbull" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "44mag"
SWEP.MuzzleVelocity         = 506

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/taurus/muzzle_raging_stereo.ogg", "iwp/taurus/muzzle_raging_stereo1.ogg", "iwp/taurus/muzzle_raging_stereo2.ogg", "iwp/taurus/muzzle_raging_stereo3.ogg", "iwp/taurus/muzzle_raging_stereo4.ogg", "iwp/taurus/muzzle_raging_stereo5.ogg" },
    CloseIndoor           = { "iwp/taurus/indoor/stereo/muzzle_raging_indoor_stereo.ogg", "iwp/taurus/indoor/stereo/muzzle_raging_indoor_stereo1.ogg", "iwp/taurus/indoor/stereo/muzzle_raging_indoor_stereo2.ogg", "iwp/taurus/indoor/stereo/muzzle_raging_indoor_stereo3.ogg", "iwp/taurus/indoor/stereo/muzzle_raging_indoor_stereo4.ogg", "iwp/taurus/indoor/stereo/muzzle_raging_indoor_stereo5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.ragingbull.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_dr.ogg" })
sound.Add({ name = "IWP.ragingbull.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_click.ogg" })
sound.Add({ name = "IWP.ragingbull.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_dr.ogg" })
sound.Add({ name = "IWP.ragingbull.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_misfire.ogg" })
sound.Add({ name = "IWP.ragingbull.reload_1", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_reload_empty.ogg" })
sound.Add({ name = "IWP.ragingbull.reload_2", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_reload_four.ogg" })
sound.Add({ name = "IWP.ragingbull.reload_3", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_reload_three.ogg" })
sound.Add({ name = "IWP.ragingbull.reload_4", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_reload_two.ogg" })
sound.Add({ name = "IWP.ragingbull.reload_5", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_reload_one.ogg" })
sound.Add({ name = "IWP.ragingbull.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/taurus/taurus_reload_empty.ogg" })
sound.Add({ name = "IWP.ragingbull.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
