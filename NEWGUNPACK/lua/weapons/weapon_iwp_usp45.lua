AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "HK USP.45 Compact"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_usp45.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_usp45.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 252

SWEP.Primary.ClipSize       = 12
SWEP.Primary.DefaultClip    = 12
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 46
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 1.2
SWEP.Primary.DryFireSound   = "IWP.usp45.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.usp45.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.17, -15.15, 8.37), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.248, -0.000, 1.492), Ang = Angle(0.000, -0.056, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.25, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.25, 16.53, -2.99),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_45" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_mag", Gone = { ["^base_reload$"] = { 0.73611, 0.75000 }, ["^base_reloadempty$"] = { 0.69892, 0.70968 } } },
    { Bone = "b_wpn_bullet", Gone = { ["^base_reload$"] = { 0.73611, 0.75000 }, ["^base_reloadempty$"] = { 0.69892, 0.70968 } } },
    { Bone = "b_wpn_mag2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.75000 }, ["^base_reloadempty$"] = { 0, 0.70968 } } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol_red" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "45acp"
SWEP.MuzzleVelocity         = 270

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/p220/muzzle_p220_stereo.ogg", "iwp/shots/p220/muzzle_p220_stereo1.ogg", "iwp/shots/p220/muzzle_p220_stereo2.ogg", "iwp/shots/p220/muzzle_p220_stereo3.ogg" },
    ShotTail              = { "iwp/tails/p220/muzzle_p220_stereo.ogg", "iwp/tails/p220/muzzle_p220_stereo1.ogg", "iwp/tails/p220/muzzle_p220_stereo2.ogg", "iwp/tails/p220/muzzle_p220_stereo3.ogg" },
    CloseIndoor           = { "iwp/shots/p220/indoor/stereo/muzzle_p220_indoor_stereo.ogg", "iwp/shots/p220/indoor/stereo/muzzle_p220_indoor_stereo1.ogg", "iwp/shots/p220/indoor/stereo/muzzle_p220_indoor_stereo2.ogg", "iwp/shots/p220/indoor/stereo/muzzle_p220_indoor_stereo3.ogg" },
    ShotTailIndoor        = { "iwp/tails/p220/indoor/stereo/muzzle_p220_indoor_stereo.ogg", "iwp/tails/p220/indoor/stereo/muzzle_p220_indoor_stereo1.ogg", "iwp/tails/p220/indoor/stereo/muzzle_p220_indoor_stereo2.ogg", "iwp/tails/p220/indoor/stereo/muzzle_p220_indoor_stereo3.ogg" },
    CloseSuppressed       = { "iwp/shots/p220/silencer_p220_stereo.ogg", "iwp/shots/p220/silencer_p220_stereo1.ogg", "iwp/shots/p220/silencer_p220_stereo2.ogg", "iwp/shots/p220/silencer_p220_stereo3.ogg" },
    ShotTailSuppressed    = { "iwp/tails/p220/silencer_p220_stereo.ogg", "iwp/tails/p220/silencer_p220_stereo1.ogg", "iwp/tails/p220/silencer_p220_stereo2.ogg", "iwp/tails/p220/silencer_p220_stereo3.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/p220/indoor/stereo/silencer_p220_indoor_stereo.ogg", "iwp/shots/p220/indoor/stereo/silencer_p220_indoor_stereo1.ogg", "iwp/shots/p220/indoor/stereo/silencer_p220_indoor_stereo2.ogg", "iwp/shots/p220/indoor/stereo/silencer_p220_indoor_stereo3.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/p220/indoor/stereo/silencer_p220_indoor_stereo.ogg", "iwp/tails/p220/indoor/stereo/silencer_p220_indoor_stereo1.ogg", "iwp/tails/p220/indoor/stereo/silencer_p220_indoor_stereo2.ogg", "iwp/tails/p220/indoor/stereo/silencer_p220_indoor_stereo3.ogg" },
    Distant               = { "iwp/usp45/usp45_muzzle_mono_distant.ogg", "iwp/usp45/usp45_muzzle_mono_distant1.ogg", "iwp/usp45/usp45_muzzle_mono_distant2.ogg" },
    LastClick             = { "iwp/usp45/usp45_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.usp45.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.usp45.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usp45/usp45_empty.ogg" })
sound.Add({ name = "IWP.usp45.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.usp45.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usp45/usp45_misfire.ogg" })
sound.Add({ name = "IWP.usp45.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usp45/usp45_reload.ogg" })
sound.Add({ name = "IWP.usp45.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usp45/usp45_reload_empty.ogg" })
sound.Add({ name = "IWP.usp45.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
