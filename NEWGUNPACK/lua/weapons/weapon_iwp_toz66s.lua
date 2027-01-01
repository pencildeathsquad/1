AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "TOZ-66 Sawn-Off"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: SAM61, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_toz66s.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_toz66s.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 285

SWEP.Primary.ClipSize       = 2
SWEP.Primary.DefaultClip    = 2
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 1000
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.toz66s.dryfire"

SWEP.StartingMags           = 10
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.toz66s.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.OpenChambers           = true

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.768, -3.052, 1.513), Ang = Angle(1.318, 0.125, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.77, 8.06, -3.01),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.MagRoundBones          = { "b_wpn_bullet_red2", "b_wpn_bullet_red" }
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/bm16/bm16_short_hole_stereo.ogg", "iwp/bm16/bm16_short_hole_stereo1.ogg", "iwp/bm16/bm16_short_hole_stereo2.ogg", "iwp/bm16/bm16_short_hole_stereo3.ogg" },
    CloseIndoor           = { "iwp/bm16/indoor/stereo/bm16_short_hole_indoor_stereo.ogg", "iwp/bm16/indoor/stereo/bm16_short_hole_indoor_stereo1.ogg", "iwp/bm16/indoor/stereo/bm16_short_hole_indoor_stereo2.ogg", "iwp/bm16/indoor/stereo/bm16_short_hole_indoor_stereo3.ogg" },
    Distant               = { "iwp/bm16/mono/toz66_muzzle_mono_distant.ogg", "iwp/bm16/mono/toz66_muzzle_mono_distant1.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.toz66s.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_db.ogg" })
sound.Add({ name = "IWP.toz66s.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bm16/toz66_empty.ogg" })
sound.Add({ name = "IWP.toz66s.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_db.ogg" })
sound.Add({ name = "IWP.toz66s.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bm16/toz66_reload_empty.ogg" })
sound.Add({ name = "IWP.toz66s.reload_1", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bm16/toz66_reload.ogg" })
sound.Add({ name = "IWP.toz66s.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
