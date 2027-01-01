AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "MTs-255"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: Textures: BSG, reloads, misfire and shoots anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_mts255.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_mts255.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 291

SWEP.Primary.ClipSize       = 5
SWEP.Primary.DefaultClip    = 5
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 155
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.mts255.dryfire"

SWEP.StartingMags           = 4
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.mts255.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.OpenChambers           = true
SWEP.ReloadByRounds         = true

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.845, -2.955, 1.422), Ang = Angle(-0.111, -0.043, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.84, 8.74, -2.92),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
}

SWEP.MagRoundBones          = { "b_wpn_bullet1_red", "b_wpn_bullet2_red", "b_wpn_bullet3_red", "b_wpn_bullet4_red", "b_wpn_bullet5_red" }
SWEP.PreviewHideBones       = { "^b_wpn_patron", "^b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/mts255/mts255_shoot_muzzle_stereo.ogg", "iwp/mts255/mts255_shoot_muzzle_stereo1.ogg", "iwp/mts255/mts255_shoot_muzzle_stereo2.ogg", "iwp/mts255/mts255_shoot_muzzle_stereo3.ogg", "iwp/mts255/mts255_shoot_muzzle_stereo4.ogg", "iwp/mts255/mts255_shoot_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/mts255/indoor/stereo/mts255_shoot_indoor_stereo.ogg", "iwp/mts255/indoor/stereo/mts255_shoot_indoor_stereo1.ogg", "iwp/mts255/indoor/stereo/mts255_shoot_indoor_stereo2.ogg", "iwp/mts255/indoor/stereo/mts255_shoot_indoor_stereo3.ogg" },
    Distant               = { "iwp/mts255/mts255_shoot_mono_distant.ogg" },
    Mech                  = { "iwp/mts255/mts255_click.ogg" },
    LastMech              = { "iwp/mts255/mts255_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.mts255.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.mts255.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_click.ogg" })
sound.Add({ name = "IWP.mts255.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.mts255.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_misfire.ogg" })
sound.Add({ name = "IWP.mts255.reload_1", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_load_four.ogg" })
sound.Add({ name = "IWP.mts255.reload_2", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_load_three.ogg" })
sound.Add({ name = "IWP.mts255.reload_3", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_load_two.ogg" })
sound.Add({ name = "IWP.mts255.reload_4", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_load_one.ogg" })
sound.Add({ name = "IWP.mts255.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mts255/mts255_load_five.ogg" })
sound.Add({ name = "IWP.mts255.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
