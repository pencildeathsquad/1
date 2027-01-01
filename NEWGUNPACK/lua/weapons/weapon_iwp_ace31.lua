AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Galil ACE 31"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: CS2, Textures: CS2, Jan_2.0, reloads anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ace31.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ace31.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 213

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 52
SWEP.Primary.Spread         = 0.008
SWEP.Primary.RPM            = 650
SWEP.Primary.Recoil         = 1.0
SWEP.Primary.DryFireSound   = "IWP.ace31.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.ace31.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-0.97, -10.27, 2.05), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.881, -2.964, 0.843), Ang = Angle(0.473, -0.043, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(2.88, 7.5, -4.5),
    AimPivot       = Vector(2.88, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.9,
    SemiPitch      = 3.6,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 2.2,
    Roll           = 1.9,
    Yaw            = 0.85,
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
    CamPitch       = 4.3,
    CamRoll        = 1.55,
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

    Jolt           = 1.4,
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
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.000, -2.891, 3.194), Ang = Angle(-0.001, -0.000, -0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.015, 2.261, 3.270), Ang = Angle(0.000, -0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.007, -1.413, 3.253), Ang = Angle(0.000, 0.001, 0.001) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.004, -2.274, 3.388), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.001, 2.297, 3.405), Ang = Angle(0.000, -0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato_762" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.878, -2.899, 0.113), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.076 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a105.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.894, -4.620, 0.037), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.483, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.871, -2.899, 0.054), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.462 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a102.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.883, -2.899, -0.081), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.311 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.976 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a111.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.879, -3.337, -0.098), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.563, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak47" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x39"
SWEP.MuzzleVelocity         = 600

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/galil31/stereo/galil31_muzzle_stereo.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo1.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo10.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo2.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo3.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo4.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo5.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo6.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo7.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo8.ogg", "iwp/shots/galil31/stereo/galil31_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/galil31/stereo/galil31_muzzle_stereo.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo1.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo10.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo2.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo3.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo4.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo5.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo6.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo7.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo8.ogg", "iwp/tails/galil31/stereo/galil31_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/galil/indoor/stereo/galil_muzzle_indoor_stereo.ogg", "iwp/shots/galil/indoor/stereo/galil_muzzle_indoor_stereo1.ogg", "iwp/shots/galil/indoor/stereo/galil_muzzle_indoor_stereo2.ogg", "iwp/shots/galil/indoor/stereo/galil_muzzle_indoor_stereo3.ogg", "iwp/shots/galil/indoor/stereo/galil_muzzle_indoor_stereo4.ogg", "iwp/shots/galil/indoor/stereo/galil_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/galil/indoor/stereo/galil_muzzle_indoor_stereo.ogg", "iwp/tails/galil/indoor/stereo/galil_muzzle_indoor_stereo1.ogg", "iwp/tails/galil/indoor/stereo/galil_muzzle_indoor_stereo2.ogg", "iwp/tails/galil/indoor/stereo/galil_muzzle_indoor_stereo3.ogg", "iwp/tails/galil/indoor/stereo/galil_muzzle_indoor_stereo4.ogg", "iwp/tails/galil/indoor/stereo/galil_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/galil31/stereo/galil31_silencer_stereo.ogg", "iwp/shots/galil31/stereo/galil31_silencer_stereo1.ogg", "iwp/shots/galil31/stereo/galil31_silencer_stereo2.ogg", "iwp/shots/galil31/stereo/galil31_silencer_stereo3.ogg", "iwp/shots/galil31/stereo/galil31_silencer_stereo4.ogg", "iwp/shots/galil31/stereo/galil31_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/galil31/stereo/galil31_silencer_stereo.ogg", "iwp/tails/galil31/stereo/galil31_silencer_stereo1.ogg", "iwp/tails/galil31/stereo/galil31_silencer_stereo2.ogg", "iwp/tails/galil31/stereo/galil31_silencer_stereo3.ogg", "iwp/tails/galil31/stereo/galil31_silencer_stereo4.ogg", "iwp/tails/galil31/stereo/galil31_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo1.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo2.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo3.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo4.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo1.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo2.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo3.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo4.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/galil31/mono/galil31_muzzle_mono_distant.ogg", "iwp/galil31/mono/galil31_muzzle_mono_distant1.ogg", "iwp/galil31/mono/galil31_muzzle_mono_distant2.ogg", "iwp/galil31/mono/galil31_muzzle_mono_distant3.ogg", "iwp/galil31/mono/galil31_muzzle_mono_distant4.ogg", "iwp/galil31/mono/galil31_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.ace31.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/assault_draw.ogg" })
sound.Add({ name = "IWP.ace31.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.ace31.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/assault_holster.ogg" })
sound.Add({ name = "IWP.ace31.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/galil/galil762_misfire.ogg" })
sound.Add({ name = "IWP.ace31.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/galil/galil762_reload.ogg" })
sound.Add({ name = "IWP.ace31.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/galil/galil762_reload_empty.ogg" })
sound.Add({ name = "IWP.ace31.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
