AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "CZ 75B"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: e.belous, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_cz75b.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_cz75b.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 244

SWEP.Primary.ClipSize       = 16
SWEP.Primary.DefaultClip    = 16
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 36
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.cz75b.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.cz75b.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.06, -15.13, 7.76), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.282, -0.033, 1.389), Ang = Angle(1.332, 0.001, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.28, 16.53, -2.89),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x19"
SWEP.MuzzleVelocity         = 360

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/hpsa/muzzle_hpsa_stereo.ogg", "iwp/shots/hpsa/muzzle_hpsa_stereo1.ogg", "iwp/shots/hpsa/muzzle_hpsa_stereo2.ogg", "iwp/shots/hpsa/muzzle_hpsa_stereo3.ogg", "iwp/shots/hpsa/muzzle_hpsa_stereo4.ogg", "iwp/shots/hpsa/muzzle_hpsa_stereo5.ogg" },
    ShotTail              = { "iwp/tails/hpsa/muzzle_hpsa_stereo.ogg", "iwp/tails/hpsa/muzzle_hpsa_stereo1.ogg", "iwp/tails/hpsa/muzzle_hpsa_stereo2.ogg", "iwp/tails/hpsa/muzzle_hpsa_stereo3.ogg", "iwp/tails/hpsa/muzzle_hpsa_stereo4.ogg", "iwp/tails/hpsa/muzzle_hpsa_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo.ogg", "iwp/shots/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo1.ogg", "iwp/shots/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo2.ogg", "iwp/shots/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo3.ogg", "iwp/shots/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo4.ogg", "iwp/shots/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo.ogg", "iwp/tails/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo1.ogg", "iwp/tails/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo2.ogg", "iwp/tails/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo3.ogg", "iwp/tails/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo4.ogg", "iwp/tails/hpsa/indoor/stereo/muzzle_hpsa_indoor_stereo5.ogg" },
    Distant               = { "iwp/hpsa/mono/hpsa_mono_distant.ogg", "iwp/hpsa/mono/hpsa_mono_distant1.ogg", "iwp/hpsa/mono/hpsa_mono_distant2.ogg" },
    LastClick             = { "iwp/hpsa/hpsa_click.ogg" },
    LastClickIndoor       = { "iwp/hpsa/hpsa_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.cz75b.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.cz75b.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hpsa/hpsa_empty.ogg" })
sound.Add({ name = "IWP.cz75b.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.cz75b.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hpsa/hpsa_misfire.ogg" })
sound.Add({ name = "IWP.cz75b.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hpsa/hpsa_reload.ogg" })
sound.Add({ name = "IWP.cz75b.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hpsa/hpsa_reload_empty.ogg" })
sound.Add({ name = "IWP.cz75b.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
