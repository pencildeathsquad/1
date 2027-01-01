AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Colt M45A1"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_m45a1.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_m45a1.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 236

SWEP.Primary.ClipSize       = 7
SWEP.Primary.DefaultClip    = 7
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 46
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 1.2
SWEP.Primary.DryFireSound   = "IWP.m45a1.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.m45a1.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(0.23, -16.35, 8.66), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.287, -0.021, 1.217), Ang = Angle(1.003, -0.085, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.25, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.29, 16.53, -2.72),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_45" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5", "b_wpn_bullet6", "b_wpn_bullet7", "b_wpn_bullet8" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol_red" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "45acp"
SWEP.MuzzleVelocity         = 250

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/colt/muzzle_colt1911_stereo.ogg", "iwp/shots/colt/muzzle_colt1911_stereo1.ogg", "iwp/shots/colt/muzzle_colt1911_stereo2.ogg", "iwp/shots/colt/muzzle_colt1911_stereo3.ogg", "iwp/shots/colt/muzzle_colt1911_stereo4.ogg" },
    ShotTail              = { "iwp/tails/colt/muzzle_colt1911_stereo.ogg", "iwp/tails/colt/muzzle_colt1911_stereo1.ogg", "iwp/tails/colt/muzzle_colt1911_stereo2.ogg", "iwp/tails/colt/muzzle_colt1911_stereo3.ogg", "iwp/tails/colt/muzzle_colt1911_stereo4.ogg" },
    CloseIndoor           = { "iwp/shots/colt/indoor/stereo/muzzle_colt1911_indoor_stereo.ogg", "iwp/shots/colt/indoor/stereo/muzzle_colt1911_indoor_stereo1.ogg", "iwp/shots/colt/indoor/stereo/muzzle_colt1911_indoor_stereo2.ogg", "iwp/shots/colt/indoor/stereo/muzzle_colt1911_indoor_stereo3.ogg", "iwp/shots/colt/indoor/stereo/muzzle_colt1911_indoor_stereo4.ogg" },
    ShotTailIndoor        = { "iwp/tails/colt/indoor/stereo/muzzle_colt1911_indoor_stereo.ogg", "iwp/tails/colt/indoor/stereo/muzzle_colt1911_indoor_stereo1.ogg", "iwp/tails/colt/indoor/stereo/muzzle_colt1911_indoor_stereo2.ogg", "iwp/tails/colt/indoor/stereo/muzzle_colt1911_indoor_stereo3.ogg", "iwp/tails/colt/indoor/stereo/muzzle_colt1911_indoor_stereo4.ogg" },
    CloseSuppressed       = { "iwp/shots/colt/silencer_colt1911_stereo.ogg", "iwp/shots/colt/silencer_colt1911_stereo1.ogg", "iwp/shots/colt/silencer_colt1911_stereo2.ogg", "iwp/shots/colt/silencer_colt1911_stereo3.ogg", "iwp/shots/colt/silencer_colt1911_stereo4.ogg" },
    ShotTailSuppressed    = { "iwp/tails/colt/silencer_colt1911_stereo.ogg", "iwp/tails/colt/silencer_colt1911_stereo1.ogg", "iwp/tails/colt/silencer_colt1911_stereo2.ogg", "iwp/tails/colt/silencer_colt1911_stereo3.ogg", "iwp/tails/colt/silencer_colt1911_stereo4.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/colt/indoor/stereo/silencer_colt1911_indoor_stereo.ogg", "iwp/shots/colt/indoor/stereo/silencer_colt1911_indoor_stereo1.ogg", "iwp/shots/colt/indoor/stereo/silencer_colt1911_indoor_stereo2.ogg", "iwp/shots/colt/indoor/stereo/silencer_colt1911_indoor_stereo3.ogg", "iwp/shots/colt/indoor/stereo/silencer_colt1911_indoor_stereo4.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/colt/indoor/stereo/silencer_colt1911_indoor_stereo.ogg", "iwp/tails/colt/indoor/stereo/silencer_colt1911_indoor_stereo1.ogg", "iwp/tails/colt/indoor/stereo/silencer_colt1911_indoor_stereo2.ogg", "iwp/tails/colt/indoor/stereo/silencer_colt1911_indoor_stereo3.ogg", "iwp/tails/colt/indoor/stereo/silencer_colt1911_indoor_stereo4.ogg" },
    Distant               = { "iwp/colt/mono/m1911_muzzle_mono_distant.ogg", "iwp/colt/mono/m1911_muzzle_mono_distant1.ogg", "iwp/colt/mono/m1911_muzzle_mono_distant2.ogg", "iwp/colt/mono/m1911_muzzle_mono_distant3.ogg", "iwp/colt/mono/m1911_muzzle_mono_distant4.ogg", "iwp/colt/mono/m1911_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/colt/colt_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.m45a1.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_p.ogg" })
sound.Add({ name = "IWP.m45a1.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/colt/colt_empty.ogg" })
sound.Add({ name = "IWP.m45a1.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_p.ogg" })
sound.Add({ name = "IWP.m45a1.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/colt/colt_misfire.ogg" })
sound.Add({ name = "IWP.m45a1.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/colt/colt_reload.ogg" })
sound.Add({ name = "IWP.m45a1.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/colt/colt_reload_empty.ogg" })
sound.Add({ name = "IWP.m45a1.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
