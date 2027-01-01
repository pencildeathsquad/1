AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Beretta M9A1"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Hung Do, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_m9a1.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_m9a1.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 234

SWEP.Primary.ClipSize       = 15
SWEP.Primary.DefaultClip    = 15
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 36
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.m9a1.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.m9a1.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.06, -15.40, 8.14), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.278, 0.002, 1.655), Ang = Angle(-0.115, -0.056, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.28, 16.53, -3.16),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_9x19" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x19"
SWEP.MuzzleVelocity         = 381

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/beretta/m9a3_muzzle_stereo.ogg", "iwp/shots/beretta/m9a3_muzzle_stereo1.ogg", "iwp/shots/beretta/m9a3_muzzle_stereo2.ogg", "iwp/shots/beretta/m9a3_muzzle_stereo3.ogg", "iwp/shots/beretta/m9a3_muzzle_stereo4.ogg", "iwp/shots/beretta/m9a3_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/beretta/m9a3_muzzle_stereo.ogg", "iwp/tails/beretta/m9a3_muzzle_stereo1.ogg", "iwp/tails/beretta/m9a3_muzzle_stereo2.ogg", "iwp/tails/beretta/m9a3_muzzle_stereo3.ogg", "iwp/tails/beretta/m9a3_muzzle_stereo4.ogg", "iwp/tails/beretta/m9a3_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo1.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo2.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo3.ogg" },
    ShotTailIndoor        = { "iwp/tails/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo1.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo2.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_muzzle_indoor_stereo3.ogg" },
    CloseSuppressed       = { "iwp/shots/beretta/m9a3_silencer_stereo.ogg", "iwp/shots/beretta/m9a3_silencer_stereo1.ogg", "iwp/shots/beretta/m9a3_silencer_stereo2.ogg", "iwp/shots/beretta/m9a3_silencer_stereo3.ogg", "iwp/shots/beretta/m9a3_silencer_stereo4.ogg", "iwp/shots/beretta/m9a3_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/beretta/m9a3_silencer_stereo.ogg", "iwp/tails/beretta/m9a3_silencer_stereo1.ogg", "iwp/tails/beretta/m9a3_silencer_stereo2.ogg", "iwp/tails/beretta/m9a3_silencer_stereo3.ogg", "iwp/tails/beretta/m9a3_silencer_stereo4.ogg", "iwp/tails/beretta/m9a3_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/beretta/indoor/stereo/m9a3_silencer_indoor_stereo.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_silencer_indoor_stereo1.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_silencer_indoor_stereo2.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_silencer_indoor_stereo3.ogg", "iwp/shots/beretta/indoor/stereo/m9a3_silencer_indoor_stereo4.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/beretta/indoor/stereo/m9a3_silencer_indoor_stereo.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_silencer_indoor_stereo1.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_silencer_indoor_stereo2.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_silencer_indoor_stereo3.ogg", "iwp/tails/beretta/indoor/stereo/m9a3_silencer_indoor_stereo4.ogg" },
    Distant               = { "iwp/beretta/mono/beretta_muzzle_mono_distant.ogg" },
    LastClick             = { "iwp/beretta/beretta_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.m9a1.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.m9a1.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/beretta/beretta_empty.ogg" })
sound.Add({ name = "IWP.m9a1.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.m9a1.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/beretta/beretta_misfire.ogg" })
sound.Add({ name = "IWP.m9a1.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/beretta/beretta_reload.ogg" })
sound.Add({ name = "IWP.m9a1.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/beretta/beretta_reload_empty.ogg" })
sound.Add({ name = "IWP.m9a1.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
