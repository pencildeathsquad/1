AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SVD-S"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Marksman Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_svds.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_svds.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 260

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 88
SWEP.Primary.Spread         = 0.003
SWEP.Primary.RPM            = 200
SWEP.Primary.Recoil         = 1.5
SWEP.Primary.DryFireSound   = "IWP.svds.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.svds.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(-1.69, 2.08, 0.87), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.181, -2.957, 1.563), Ang = Angle(0.029, -0.072, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.34
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 2.8,
    CurveScale     = 0.5,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.18, 7.5, -4.5),
    AimPivot       = Vector(3.18, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 3.4,
    SemiPitch      = 2.6,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 1.6,
    Roll           = 1.3,
    Yaw            = 0.6,
    FlipChance     = 0.55,
    Side           = 0.75,
    BackSpeed      = 1.2,

    Subtle         = 0.17,
    SubtleSpeed    = 2.0,
    SubtleDir      = 1.0,
    SubtleHip      = 1.2,

    HoldStart      = 1.5,
    Hold           = 0.14,
    HoldMax        = 1.3,
    HoldBack       = 0.12,
    HoldBackMax    = 0.30,
    HoldDecay      = 3.5,
    HoldAimCam     = 0.18,

    BumpUp         = -0.008,
    BumpUpHip      = 0.008,

    AimRotScale    = 0.45,
    AimPosScale    = 0.72,
    AimLatScale    = 0.46,
    AimBackScale   = 0.2,

    CamScale       = 0.8,
    CamPitch       = 3.0,
    CamRoll        = 1.1,
    CamYaw         = 0.7,
    CamFov         = 0.8,
    CamAimScale    = 0.60,

    Settle         = 2.4,
    SettleFreq     = 1.4,
    SettleDamp     = 0.36,
    SettleMax      = 20,
    SettleBackMax  = 0.4,
    SettleShots    = 4,
    SettleCam      = 0.12,

    RecoverFreq    = 0.65,
    RecoverDelay   = 0.12,

    Jolt           = 1.0,
    JoltFreq       = 17,
    JoltDamp       = 0.35,
    JoltCam        = 0.08,
}

SWEP.Bodygroups = { supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.013, 3.260, 3.113), Ang = Angle(-0.001, 0.000, -0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.037, 7.798, 3.238), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(-0.012, 4.470, 3.200), Ang = Angle(-0.000, 0.000, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.026, 3.058, 3.330), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.031, 7.484, 3.371), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_svd" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a102.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.183, -3.903, 0.146), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.783 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.753 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a111.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.217, -5.916, 0.018), Ang = Angle(0.032, -0.072, 0.000), Lens = { Attachment = "lens", Radius = 0.510, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a102.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.181, -3.903, 0.059), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.381, H = 1.028 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.906 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a105.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.195, -3.345, -0.072), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.320 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.690 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a117.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.201, -5.040, -0.111), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.593, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet", "b_wpn_bullet2" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_svd" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x54r"
SWEP.MuzzleVelocity         = 830

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/svd/svd_muzzle_stereo.ogg", "iwp/shots/svd/svd_muzzle_stereo1.ogg", "iwp/shots/svd/svd_muzzle_stereo2.ogg", "iwp/shots/svd/svd_muzzle_stereo3.ogg", "iwp/shots/svd/svd_muzzle_stereo4.ogg", "iwp/shots/svd/svd_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/svd/svd_muzzle_stereo.ogg", "iwp/tails/svd/svd_muzzle_stereo1.ogg", "iwp/tails/svd/svd_muzzle_stereo2.ogg", "iwp/tails/svd/svd_muzzle_stereo3.ogg", "iwp/tails/svd/svd_muzzle_stereo4.ogg", "iwp/tails/svd/svd_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/svd/indoor/stereo/svd_muzzle_indoor_stereo.ogg", "iwp/shots/svd/indoor/stereo/svd_muzzle_indoor_stereo1.ogg", "iwp/shots/svd/indoor/stereo/svd_muzzle_indoor_stereo2.ogg", "iwp/shots/svd/indoor/stereo/svd_muzzle_indoor_stereo3.ogg", "iwp/shots/svd/indoor/stereo/svd_muzzle_indoor_stereo4.ogg", "iwp/shots/svd/indoor/stereo/svd_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/svd/indoor/stereo/svd_muzzle_indoor_stereo.ogg", "iwp/tails/svd/indoor/stereo/svd_muzzle_indoor_stereo1.ogg", "iwp/tails/svd/indoor/stereo/svd_muzzle_indoor_stereo2.ogg", "iwp/tails/svd/indoor/stereo/svd_muzzle_indoor_stereo3.ogg", "iwp/tails/svd/indoor/stereo/svd_muzzle_indoor_stereo4.ogg", "iwp/tails/svd/indoor/stereo/svd_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/svd/svd_silencer_stereo.ogg", "iwp/shots/svd/svd_silencer_stereo1.ogg", "iwp/shots/svd/svd_silencer_stereo2.ogg", "iwp/shots/svd/svd_silencer_stereo3.ogg", "iwp/shots/svd/svd_silencer_stereo4.ogg", "iwp/shots/svd/svd_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/svd/svd_silencer_stereo.ogg", "iwp/tails/svd/svd_silencer_stereo1.ogg", "iwp/tails/svd/svd_silencer_stereo2.ogg", "iwp/tails/svd/svd_silencer_stereo3.ogg", "iwp/tails/svd/svd_silencer_stereo4.ogg", "iwp/tails/svd/svd_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/svd/indoor/stereo/svd_silencer_indoor_stereo.ogg", "iwp/shots/svd/indoor/stereo/svd_silencer_indoor_stereo1.ogg", "iwp/shots/svd/indoor/stereo/svd_silencer_indoor_stereo2.ogg", "iwp/shots/svd/indoor/stereo/svd_silencer_indoor_stereo3.ogg", "iwp/shots/svd/indoor/stereo/svd_silencer_indoor_stereo4.ogg", "iwp/shots/svd/indoor/stereo/svd_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/svd/indoor/stereo/svd_silencer_indoor_stereo.ogg", "iwp/tails/svd/indoor/stereo/svd_silencer_indoor_stereo1.ogg", "iwp/tails/svd/indoor/stereo/svd_silencer_indoor_stereo2.ogg", "iwp/tails/svd/indoor/stereo/svd_silencer_indoor_stereo3.ogg", "iwp/tails/svd/indoor/stereo/svd_silencer_indoor_stereo4.ogg", "iwp/tails/svd/indoor/stereo/svd_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/svd/mono/svd_muzzle_mono_distant.ogg", "iwp/svd/mono/svd_muzzle_mono_distant1.ogg", "iwp/svd/mono/svd_muzzle_mono_distant2.ogg" },
    LastClick             = { "iwp/svd/svd_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.svds.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.svds.dryfire", channel = CHAN_AUTO, volume = 0.7, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.svds.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.svds.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svd/svd_misfire.ogg" })
sound.Add({ name = "IWP.svds.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svd/svd_reload.ogg" })
sound.Add({ name = "IWP.svds.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svd/svd_reload_empty.ogg" })
sound.Add({ name = "IWP.svds.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
