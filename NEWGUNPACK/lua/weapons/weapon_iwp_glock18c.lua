AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Glock 18C"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_glock18c.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_glock18c.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 243

SWEP.Primary.ClipSize       = 33
SWEP.Primary.DefaultClip    = 33
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 36
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 800
SWEP.Primary.Recoil         = 0.4
SWEP.Primary.DryFireSound   = "IWP.glock18c.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.glock18c.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.22, -13.97, 7.83), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.274, 0.001, 2.003), Ang = Angle(0.014, -0.085, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.27, 16.54, -3.50),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_glock" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x19"
SWEP.MuzzleVelocity         = 350

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/glock/muzzle_glock17_stereo.ogg", "iwp/shots/glock/muzzle_glock17_stereo1.ogg", "iwp/shots/glock/muzzle_glock17_stereo2.ogg", "iwp/shots/glock/muzzle_glock17_stereo3.ogg", "iwp/shots/glock/muzzle_glock17_stereo4.ogg", "iwp/shots/glock/muzzle_glock17_stereo5.ogg" },
    ShotTail              = { "iwp/tails/glock/muzzle_glock17_stereo.ogg", "iwp/tails/glock/muzzle_glock17_stereo1.ogg", "iwp/tails/glock/muzzle_glock17_stereo2.ogg", "iwp/tails/glock/muzzle_glock17_stereo3.ogg", "iwp/tails/glock/muzzle_glock17_stereo4.ogg", "iwp/tails/glock/muzzle_glock17_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/glock/indoor/stereo/muzzle_glock17_indoor_stereo.ogg", "iwp/shots/glock/indoor/stereo/muzzle_glock17_indoor_stereo1.ogg", "iwp/shots/glock/indoor/stereo/muzzle_glock17_indoor_stereo2.ogg", "iwp/shots/glock/indoor/stereo/muzzle_glock17_indoor_stereo3.ogg", "iwp/shots/glock/indoor/stereo/muzzle_glock17_indoor_stereo4.ogg", "iwp/shots/glock/indoor/stereo/muzzle_glock17_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/glock/indoor/stereo/muzzle_glock17_indoor_stereo.ogg", "iwp/tails/glock/indoor/stereo/muzzle_glock17_indoor_stereo1.ogg", "iwp/tails/glock/indoor/stereo/muzzle_glock17_indoor_stereo2.ogg", "iwp/tails/glock/indoor/stereo/muzzle_glock17_indoor_stereo3.ogg", "iwp/tails/glock/indoor/stereo/muzzle_glock17_indoor_stereo4.ogg", "iwp/tails/glock/indoor/stereo/muzzle_glock17_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/glock/silencer_glock17_stereo.ogg", "iwp/shots/glock/silencer_glock17_stereo1.ogg", "iwp/shots/glock/silencer_glock17_stereo2.ogg", "iwp/shots/glock/silencer_glock17_stereo3.ogg", "iwp/shots/glock/silencer_glock17_stereo4.ogg", "iwp/shots/glock/silencer_glock17_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/glock/silencer_glock17_stereo.ogg", "iwp/tails/glock/silencer_glock17_stereo1.ogg", "iwp/tails/glock/silencer_glock17_stereo2.ogg", "iwp/tails/glock/silencer_glock17_stereo3.ogg", "iwp/tails/glock/silencer_glock17_stereo4.ogg", "iwp/tails/glock/silencer_glock17_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/glock/indoor/stereo/silencer_glock17_indoor_stereo.ogg", "iwp/shots/glock/indoor/stereo/silencer_glock17_indoor_stereo1.ogg", "iwp/shots/glock/indoor/stereo/silencer_glock17_indoor_stereo2.ogg", "iwp/shots/glock/indoor/stereo/silencer_glock17_indoor_stereo3.ogg", "iwp/shots/glock/indoor/stereo/silencer_glock17_indoor_stereo4.ogg", "iwp/shots/glock/indoor/stereo/silencer_glock17_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/glock/indoor/stereo/silencer_glock17_indoor_stereo.ogg", "iwp/tails/glock/indoor/stereo/silencer_glock17_indoor_stereo1.ogg", "iwp/tails/glock/indoor/stereo/silencer_glock17_indoor_stereo2.ogg", "iwp/tails/glock/indoor/stereo/silencer_glock17_indoor_stereo3.ogg", "iwp/tails/glock/indoor/stereo/silencer_glock17_indoor_stereo4.ogg", "iwp/tails/glock/indoor/stereo/silencer_glock17_indoor_stereo5.ogg" },
    Distant               = { "iwp/glock/mono/glock17_muzzle_mono_distant.ogg", "iwp/glock/mono/glock17_muzzle_mono_distant1.ogg", "iwp/glock/mono/glock17_muzzle_mono_distant2.ogg", "iwp/glock/mono/glock17_muzzle_mono_distant3.ogg", "iwp/glock/mono/glock17_muzzle_mono_distant4.ogg", "iwp/glock/mono/glock17_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/glock/glock18_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.glock18c.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.glock18c.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_empty.ogg" })
sound.Add({ name = "IWP.glock18c.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.glock18c.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_misfire.ogg" })
sound.Add({ name = "IWP.glock18c.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_reload.ogg" })
sound.Add({ name = "IWP.glock18c.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_reload_empty.ogg" })
sound.Add({ name = "IWP.glock18c.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/glock/glock18_firemode.ogg" })
