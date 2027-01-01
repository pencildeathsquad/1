AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "ASh-12"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads, misfire, draw, holster anims: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ash12.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ash12.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 206

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 115
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 650
SWEP.Primary.Recoil         = 1.6
SWEP.Primary.DryFireSound   = "IWP.ash12.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.ash12.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/127x55.mdl", Attachment = "shell", Pos = Vector(-1.59, 11.36, 1.39), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.867, -1.437, 0.324), Ang = Angle(0.003, -0.000, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.3
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(2.87, 7.5, -4.5),
    AimPivot       = Vector(2.87, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 6.2,
    SemiPitch      = 4.6,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 2.8,
    Roll           = 2.3,
    Yaw            = 1.0,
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
    CamPitch       = 5.2,
    CamRoll        = 1.9,
    CamYaw         = 0.7,
    CamFov         = 0.8,
    CamAimScale    = 0.60,

    Settle         = 0.35,
    SettleFreq     = 0.85,
    SettleDamp     = 0.6,
    SettleMax      = 1.2,
    SettleBackMax  = 0.12,
    SettleShots    = 4,
    SettleCam      = 0.3,

    RecoverFreq    = 0.65,
    RecoverDelay   = 0.12,

    Jolt           = 1.8,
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
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.010, -2.949, 3.172), Ang = Angle(-0.001, -0.000, -0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.014, 1.487, 3.201), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.009, -0.868, 4.776), Ang = Angle(-0.001, 0.001, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.002, -3.066, 3.340), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.001, 1.647, 4.844), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_ash12" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a93.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.853, -3.883, 0.772), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.714 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.237 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a96.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.876, -5.789, 0.743), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.441, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a96.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.852, -4.261, -0.836), Ang = Angle(0.003, -0.000, -0.101), Lens = { Attachment = "lens", W = 1.300, H = 0.967 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 11.633 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.865, -4.394, 0.604), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.293 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.970 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a102.mdl", Bodygroups = { mount = 4 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.862, -4.579, -0.904), Ang = Angle(0.003, -0.000, -0.101), Lens = { Attachment = "lens", Radius = 0.517, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bulletinzatvor", "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_g3" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "127x55"
SWEP.MuzzleVelocity         = 315

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/ash12/stereo/ash12_muzzle_stereo.ogg", "iwp/shots/ash12/stereo/ash12_muzzle_stereo1.ogg", "iwp/shots/ash12/stereo/ash12_muzzle_stereo2.ogg", "iwp/shots/ash12/stereo/ash12_muzzle_stereo3.ogg", "iwp/shots/ash12/stereo/ash12_muzzle_stereo4.ogg" },
    ShotTail              = { "iwp/tails/ash12/stereo/ash12_muzzle_stereo.ogg", "iwp/tails/ash12/stereo/ash12_muzzle_stereo1.ogg", "iwp/tails/ash12/stereo/ash12_muzzle_stereo2.ogg", "iwp/tails/ash12/stereo/ash12_muzzle_stereo3.ogg", "iwp/tails/ash12/stereo/ash12_muzzle_stereo4.ogg" },
    CloseIndoor           = { "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo1.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo10.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo2.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo3.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo4.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo5.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo6.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo7.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo8.ogg", "iwp/shots/ash12/indoor/stereo/ash12_muzzle_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo1.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo10.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo2.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo3.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo4.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo5.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo6.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo7.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo8.ogg", "iwp/tails/ash12/indoor/stereo/ash12_muzzle_indoor_stereo9.ogg" },
    CloseSuppressed       = { "iwp/shots/ash12/stereo/ash12_silencer_stereo.ogg", "iwp/shots/ash12/stereo/ash12_silencer_stereo1.ogg", "iwp/shots/ash12/stereo/ash12_silencer_stereo2.ogg", "iwp/shots/ash12/stereo/ash12_silencer_stereo3.ogg", "iwp/shots/ash12/stereo/ash12_silencer_stereo4.ogg", "iwp/shots/ash12/stereo/ash12_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/ash12/stereo/ash12_silencer_stereo.ogg", "iwp/tails/ash12/stereo/ash12_silencer_stereo1.ogg", "iwp/tails/ash12/stereo/ash12_silencer_stereo2.ogg", "iwp/tails/ash12/stereo/ash12_silencer_stereo3.ogg", "iwp/tails/ash12/stereo/ash12_silencer_stereo4.ogg", "iwp/tails/ash12/stereo/ash12_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo1.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo10.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo2.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo3.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo4.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo5.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo6.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo7.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo8.ogg", "iwp/shots/ash12/indoor/stereo/ash12_silencer_indoor_stereo9.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo1.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo10.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo2.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo3.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo4.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo5.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo6.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo7.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo8.ogg", "iwp/tails/ash12/indoor/stereo/ash12_silencer_indoor_stereo9.ogg" },
    Distant               = { "iwp/ash12/mono/ash12_muzzle_mono_distant.ogg", "iwp/ash12/mono/ash12_muzzle_mono_distant1.ogg", "iwp/ash12/mono/ash12_muzzle_mono_distant2.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.ash12.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/assault_draw.ogg" })
sound.Add({ name = "IWP.ash12.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.ash12.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/assault_holster.ogg" })
sound.Add({ name = "IWP.ash12.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/ash12/misfire.ogg", "iwp/ash12/misfire1.ogg", "iwp/ash12/misfire2.ogg" } })
sound.Add({ name = "IWP.ash12.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ash12/reload.ogg" })
sound.Add({ name = "IWP.ash12.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ash12/reload_empty.ogg" })
sound.Add({ name = "IWP.ash12.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
