AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "APB"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: SAM61, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_apb.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_apb.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 247

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 32
SWEP.Primary.Spread         = 0.013
SWEP.Primary.RPM            = 700
SWEP.Primary.Recoil         = 0.4
SWEP.Primary.DryFireSound   = "IWP.apb.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.apb.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.17, -14.22, 8.99), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.115, -0.002, 1.389), Ang = Angle(0.086, -0.056, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.12, 16.53, -2.89),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_apb" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet6", "b_wpn_bullet8", "b_wpn_bullet10", "b_wpn_bullet12", "b_wpn_bullet14", "b_wpn_bullet16", "b_wpn_bullet18", "b_wpn_bullet20" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x18"
SWEP.MuzzleVelocity         = 340

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/aps/aps_muzzle_stereo.ogg", "iwp/shots/aps/aps_muzzle_stereo1.ogg", "iwp/shots/aps/aps_muzzle_stereo2.ogg", "iwp/shots/aps/aps_muzzle_stereo3.ogg", "iwp/shots/aps/aps_muzzle_stereo4.ogg", "iwp/shots/aps/aps_muzzle_stereo5.ogg", "iwp/shots/aps/aps_muzzle_stereo6.ogg", "iwp/shots/aps/aps_muzzle_stereo7.ogg" },
    ShotTail              = { "iwp/tails/aps/aps_muzzle_stereo.ogg", "iwp/tails/aps/aps_muzzle_stereo1.ogg", "iwp/tails/aps/aps_muzzle_stereo2.ogg", "iwp/tails/aps/aps_muzzle_stereo3.ogg", "iwp/tails/aps/aps_muzzle_stereo4.ogg", "iwp/tails/aps/aps_muzzle_stereo5.ogg", "iwp/tails/aps/aps_muzzle_stereo6.ogg", "iwp/tails/aps/aps_muzzle_stereo7.ogg" },
    CloseIndoor           = { "iwp/shots/aps/indoor/stereo/aps_muzzle_indoor_stereo.ogg", "iwp/shots/aps/indoor/stereo/aps_muzzle_indoor_stereo1.ogg", "iwp/shots/aps/indoor/stereo/aps_muzzle_indoor_stereo2.ogg", "iwp/shots/aps/indoor/stereo/aps_muzzle_indoor_stereo3.ogg", "iwp/shots/aps/indoor/stereo/aps_muzzle_indoor_stereo4.ogg", "iwp/shots/aps/indoor/stereo/aps_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/aps/indoor/stereo/aps_muzzle_indoor_stereo.ogg", "iwp/tails/aps/indoor/stereo/aps_muzzle_indoor_stereo1.ogg", "iwp/tails/aps/indoor/stereo/aps_muzzle_indoor_stereo2.ogg", "iwp/tails/aps/indoor/stereo/aps_muzzle_indoor_stereo3.ogg", "iwp/tails/aps/indoor/stereo/aps_muzzle_indoor_stereo4.ogg", "iwp/tails/aps/indoor/stereo/aps_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/aps/aps_silencer_stereo.ogg", "iwp/shots/aps/aps_silencer_stereo1.ogg", "iwp/shots/aps/aps_silencer_stereo2.ogg", "iwp/shots/aps/aps_silencer_stereo3.ogg", "iwp/shots/aps/aps_silencer_stereo4.ogg", "iwp/shots/aps/aps_silencer_stereo5.ogg", "iwp/shots/aps/aps_silencer_stereo6.ogg", "iwp/shots/aps/aps_silencer_stereo7.ogg", "iwp/shots/aps/aps_silencer_stereo8.ogg" },
    ShotTailSuppressed    = { "iwp/tails/aps/aps_silencer_stereo.ogg", "iwp/tails/aps/aps_silencer_stereo1.ogg", "iwp/tails/aps/aps_silencer_stereo2.ogg", "iwp/tails/aps/aps_silencer_stereo3.ogg", "iwp/tails/aps/aps_silencer_stereo4.ogg", "iwp/tails/aps/aps_silencer_stereo5.ogg", "iwp/tails/aps/aps_silencer_stereo6.ogg", "iwp/tails/aps/aps_silencer_stereo7.ogg", "iwp/tails/aps/aps_silencer_stereo8.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/aps/indoor/stereo/aps_silencer_indoor_stereo.ogg", "iwp/shots/aps/indoor/stereo/aps_silencer_indoor_stereo1.ogg", "iwp/shots/aps/indoor/stereo/aps_silencer_indoor_stereo2.ogg", "iwp/shots/aps/indoor/stereo/aps_silencer_indoor_stereo3.ogg", "iwp/shots/aps/indoor/stereo/aps_silencer_indoor_stereo4.ogg", "iwp/shots/aps/indoor/stereo/aps_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/aps/indoor/stereo/aps_silencer_indoor_stereo.ogg", "iwp/tails/aps/indoor/stereo/aps_silencer_indoor_stereo1.ogg", "iwp/tails/aps/indoor/stereo/aps_silencer_indoor_stereo2.ogg", "iwp/tails/aps/indoor/stereo/aps_silencer_indoor_stereo3.ogg", "iwp/tails/aps/indoor/stereo/aps_silencer_indoor_stereo4.ogg", "iwp/tails/aps/indoor/stereo/aps_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/aps/mono/aps_muzzle_mono_distant.ogg", "iwp/aps/mono/aps_muzzle_mono_distant1.ogg", "iwp/aps/mono/aps_muzzle_mono_distant2.ogg", "iwp/aps/mono/aps_muzzle_mono_distant3.ogg", "iwp/aps/mono/aps_muzzle_mono_distant4.ogg", "iwp/aps/mono/aps_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/pm/pm_click.ogg" },
    LastClickIndoor       = { "iwp/pm/pm_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.apb.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.apb.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pm/pm_empty.ogg" })
sound.Add({ name = "IWP.apb.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.apb.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pm/pm_misfire.ogg" })
sound.Add({ name = "IWP.apb.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pm/pm_reload.ogg" })
sound.Add({ name = "IWP.apb.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pm/pm_reload_empty.ogg" })
sound.Add({ name = "IWP.apb.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_firemode.ogg" })
