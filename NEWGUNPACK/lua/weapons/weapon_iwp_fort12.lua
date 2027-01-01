AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Fort-12"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: SAM61, КИТ, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_fort12.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_fort12.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 240

SWEP.Primary.ClipSize       = 13
SWEP.Primary.DefaultClip    = 13
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 32
SWEP.Primary.Spread         = 0.013
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.fort12.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.fort12.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.25, -14.80, 7.61), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.261, -0.002, 1.771), Ang = Angle(0.143, -0.070, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.26, 16.53, -3.27),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_9x18" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet2" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x18"
SWEP.MuzzleVelocity         = 320

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/fort/fort_muzzle_stereo.ogg", "iwp/shots/fort/fort_muzzle_stereo1.ogg", "iwp/shots/fort/fort_muzzle_stereo2.ogg", "iwp/shots/fort/fort_muzzle_stereo3.ogg" },
    ShotTail              = { "iwp/tails/fort/fort_muzzle_stereo.ogg", "iwp/tails/fort/fort_muzzle_stereo1.ogg", "iwp/tails/fort/fort_muzzle_stereo2.ogg", "iwp/tails/fort/fort_muzzle_stereo3.ogg" },
    CloseIndoor           = { "iwp/shots/pm/indoor/stereo/pm_muzzle_indoor_stereo.ogg", "iwp/shots/pm/indoor/stereo/pm_muzzle_indoor_stereo1.ogg", "iwp/shots/pm/indoor/stereo/pm_muzzle_indoor_stereo2.ogg", "iwp/shots/pm/indoor/stereo/pm_muzzle_indoor_stereo3.ogg", "iwp/shots/pm/indoor/stereo/pm_muzzle_indoor_stereo4.ogg", "iwp/shots/pm/indoor/stereo/pm_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/pm/indoor/stereo/pm_muzzle_indoor_stereo.ogg", "iwp/tails/pm/indoor/stereo/pm_muzzle_indoor_stereo1.ogg", "iwp/tails/pm/indoor/stereo/pm_muzzle_indoor_stereo2.ogg", "iwp/tails/pm/indoor/stereo/pm_muzzle_indoor_stereo3.ogg", "iwp/tails/pm/indoor/stereo/pm_muzzle_indoor_stereo4.ogg", "iwp/tails/pm/indoor/stereo/pm_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/fort/fort_silencer_stereo.ogg", "iwp/shots/fort/fort_silencer_stereo1.ogg", "iwp/shots/fort/fort_silencer_stereo2.ogg" },
    ShotTailSuppressed    = { "iwp/tails/fort/fort_silencer_stereo.ogg", "iwp/tails/fort/fort_silencer_stereo1.ogg", "iwp/tails/fort/fort_silencer_stereo2.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/pm/indoor/stereo/pm_silencer_indoor_stereo.ogg", "iwp/shots/pm/indoor/stereo/pm_silencer_indoor_stereo1.ogg", "iwp/shots/pm/indoor/stereo/pm_silencer_indoor_stereo2.ogg", "iwp/shots/pm/indoor/stereo/pm_silencer_indoor_stereo3.ogg", "iwp/shots/pm/indoor/stereo/pm_silencer_indoor_stereo4.ogg", "iwp/shots/pm/indoor/stereo/pm_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/pm/indoor/stereo/pm_silencer_indoor_stereo.ogg", "iwp/tails/pm/indoor/stereo/pm_silencer_indoor_stereo1.ogg", "iwp/tails/pm/indoor/stereo/pm_silencer_indoor_stereo2.ogg", "iwp/tails/pm/indoor/stereo/pm_silencer_indoor_stereo3.ogg", "iwp/tails/pm/indoor/stereo/pm_silencer_indoor_stereo4.ogg", "iwp/tails/pm/indoor/stereo/pm_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/pm/mono/pm_muzzle_mono_distant.ogg", "iwp/pm/mono/pm_muzzle_mono_distant1.ogg" },
    LastClick             = { "iwp/fort/fort_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.fort12.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.fort12.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_empty.ogg" })
sound.Add({ name = "IWP.fort12.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.fort12.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_snag_misfire.ogg" })
sound.Add({ name = "IWP.fort12.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_reload.ogg" })
sound.Add({ name = "IWP.fort12.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fort/fort_reload_empty.ogg" })
sound.Add({ name = "IWP.fort12.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_firemode.ogg" })
