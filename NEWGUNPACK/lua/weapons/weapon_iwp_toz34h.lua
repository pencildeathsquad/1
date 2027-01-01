AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "TOZ-34 Hunter"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: SAM61, PU scope: SAM61, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_toz34h.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_toz34h.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 290

SWEP.Primary.ClipSize       = 2
SWEP.Primary.DefaultClip    = 2
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 132
SWEP.Primary.NumShots       = 1
SWEP.TracerAmmo             = true
SWEP.Hitscan                = true
SWEP.Primary.Spread         = 0.003
SWEP.Primary.RPM            = 1000
SWEP.Primary.Recoil         = 3.7
SWEP.Primary.DryFireSound   = "IWP.toz34h.dryfire"

SWEP.StartingMags           = 10
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.toz34h.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.OpenChambers           = true

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-2.797, -6.180, 0.424), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn_barrel", Pos = Vector(-0.409, 3.524, 3.405), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.364, Overscan = 1.03 }, PIP = { Magnification = 3.51 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_crosshair_pu", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_crosshair_pu.mdl" } },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.80, 7.77, -1.91),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.MagRoundBones          = { "b_wpn_bullet_red2", "b_wpn_bullet_red" }
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/toz34/toz34_hole_stereo.ogg", "iwp/toz34/toz34_hole_stereo1.ogg", "iwp/toz34/toz34_hole_stereo2.ogg" },
    CloseIndoor           = { "iwp/toz34/indoor/stereo/toz34_hole_indoor_stereo.ogg", "iwp/toz34/indoor/stereo/toz34_hole_indoor_stereo1.ogg", "iwp/toz34/indoor/stereo/toz34_hole_indoor_stereo2.ogg" },
    Distant               = { "iwp/bm16/mono/toz66_muzzle_mono_distant.ogg", "iwp/bm16/mono/toz66_muzzle_mono_distant1.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.toz34h.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_db.ogg" })
sound.Add({ name = "IWP.toz34h.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bm16/toz66_empty.ogg" })
sound.Add({ name = "IWP.toz34h.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_db.ogg" })
sound.Add({ name = "IWP.toz34h.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/toz34/toz34_reload_empty.ogg" })
sound.Add({ name = "IWP.toz34h.reload_1", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/toz34/toz34_reload.ogg" })
sound.Add({ name = "IWP.toz34h.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
