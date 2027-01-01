AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "FN Five-seveN USG"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_fiveseven.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_fiveseven.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 239

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 36
SWEP.Primary.Spread         = 0.009
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.fiveseven.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.fiveseven.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.25, -14.79, 7.89), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.270, -0.002, 1.374), Ang = Angle(0.057, -0.036, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.27, 16.53, -2.87),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_57" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "57x28"
SWEP.MuzzleVelocity         = 520

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/fiveseven/muzzle_fiveseven_stereo.ogg", "iwp/shots/fiveseven/muzzle_fiveseven_stereo1.ogg", "iwp/shots/fiveseven/muzzle_fiveseven_stereo2.ogg", "iwp/shots/fiveseven/muzzle_fiveseven_stereo3.ogg", "iwp/shots/fiveseven/muzzle_fiveseven_stereo4.ogg", "iwp/shots/fiveseven/muzzle_fiveseven_stereo5.ogg" },
    ShotTail              = { "iwp/tails/fiveseven/muzzle_fiveseven_stereo.ogg", "iwp/tails/fiveseven/muzzle_fiveseven_stereo1.ogg", "iwp/tails/fiveseven/muzzle_fiveseven_stereo2.ogg", "iwp/tails/fiveseven/muzzle_fiveseven_stereo3.ogg", "iwp/tails/fiveseven/muzzle_fiveseven_stereo4.ogg", "iwp/tails/fiveseven/muzzle_fiveseven_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo.ogg", "iwp/shots/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo1.ogg", "iwp/shots/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo2.ogg", "iwp/shots/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo3.ogg", "iwp/shots/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo4.ogg", "iwp/shots/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo.ogg", "iwp/tails/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo1.ogg", "iwp/tails/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo2.ogg", "iwp/tails/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo3.ogg", "iwp/tails/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo4.ogg", "iwp/tails/fiveseven/indoor/stereo/muzzle_fiveseven_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/fiveseven/silencer_fiveseven_stereo.ogg", "iwp/shots/fiveseven/silencer_fiveseven_stereo1.ogg", "iwp/shots/fiveseven/silencer_fiveseven_stereo2.ogg", "iwp/shots/fiveseven/silencer_fiveseven_stereo3.ogg", "iwp/shots/fiveseven/silencer_fiveseven_stereo4.ogg", "iwp/shots/fiveseven/silencer_fiveseven_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/fiveseven/silencer_fiveseven_stereo.ogg", "iwp/tails/fiveseven/silencer_fiveseven_stereo1.ogg", "iwp/tails/fiveseven/silencer_fiveseven_stereo2.ogg", "iwp/tails/fiveseven/silencer_fiveseven_stereo3.ogg", "iwp/tails/fiveseven/silencer_fiveseven_stereo4.ogg", "iwp/tails/fiveseven/silencer_fiveseven_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo.ogg", "iwp/shots/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo1.ogg", "iwp/shots/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo2.ogg", "iwp/shots/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo3.ogg", "iwp/shots/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo4.ogg", "iwp/shots/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo.ogg", "iwp/tails/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo1.ogg", "iwp/tails/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo2.ogg", "iwp/tails/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo3.ogg", "iwp/tails/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo4.ogg", "iwp/tails/fiveseven/indoor/stereo/silencer_fiveseven_indoor_stereo5.ogg" },
    Distant               = { "iwp/fiveseven/mono/fiveseven_muzzle_mono_distant.ogg", "iwp/fiveseven/mono/fiveseven_muzzle_mono_distant1.ogg", "iwp/fiveseven/mono/fiveseven_muzzle_mono_distant2.ogg", "iwp/fiveseven/mono/fiveseven_muzzle_mono_distant3.ogg", "iwp/fiveseven/mono/fiveseven_muzzle_mono_distant4.ogg", "iwp/fiveseven/mono/fiveseven_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/fiveseven/fiveseven_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.fiveseven.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.fiveseven.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fiveseven/fiveseven_empty.ogg" })
sound.Add({ name = "IWP.fiveseven.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.fiveseven.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fiveseven/fiveseven_misfire.ogg" })
sound.Add({ name = "IWP.fiveseven.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fiveseven/fiveseven_reload.ogg" })
sound.Add({ name = "IWP.fiveseven.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fiveseven/fiveseven_reload_empty.ogg" })
sound.Add({ name = "IWP.fiveseven.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
