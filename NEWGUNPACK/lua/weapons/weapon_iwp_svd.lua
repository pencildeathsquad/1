AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SVD"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: RS2: Vietnam, anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Marksman Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_svd.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_svd.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 259

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 88
SWEP.Primary.Spread         = 0.003
SWEP.Primary.RPM            = 160
SWEP.Primary.Recoil         = 1.5
SWEP.Primary.DryFireSound   = "IWP.svd.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.svd.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(-1.69, 1.81, 0.95), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.181, -2.961, 1.336), Ang = Angle(0.186, -0.072, 0.001), Zoom = 1.15 },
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

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_ekp", "iwp_pso", "iwp_rakurs" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.040, 8.331, 3.111), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.213, 2.032, 2.506), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(-0.027, 1.974, 3.409), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.554, 10.735, 2.709), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(-0.001, 2.824, 3.335), Ang = Angle(-0.000, -0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_svd" } },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a114.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-3.129, -4.074, 0.150), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.681, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.957, -4.933, 0.752), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.567 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-3.197, -5.486, -0.152), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.027 } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_c99.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.616, -2.148, 0.552), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.623, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-3.170, -6.220, -0.077), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 11.414 } } } },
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
    Close                 = { "iwp/svd/svd_muzzle_stereo.ogg", "iwp/svd/svd_muzzle_stereo1.ogg", "iwp/svd/svd_muzzle_stereo2.ogg", "iwp/svd/svd_muzzle_stereo3.ogg", "iwp/svd/svd_muzzle_stereo4.ogg", "iwp/svd/svd_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/svd/indoor/stereo/svd_muzzle_indoor_stereo.ogg", "iwp/svd/indoor/stereo/svd_muzzle_indoor_stereo1.ogg", "iwp/svd/indoor/stereo/svd_muzzle_indoor_stereo2.ogg", "iwp/svd/indoor/stereo/svd_muzzle_indoor_stereo3.ogg", "iwp/svd/indoor/stereo/svd_muzzle_indoor_stereo4.ogg", "iwp/svd/indoor/stereo/svd_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/svd/svd_silencer_stereo.ogg", "iwp/svd/svd_silencer_stereo1.ogg", "iwp/svd/svd_silencer_stereo2.ogg", "iwp/svd/svd_silencer_stereo3.ogg", "iwp/svd/svd_silencer_stereo4.ogg", "iwp/svd/svd_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/svd/indoor/stereo/svd_silencer_indoor_stereo.ogg", "iwp/svd/indoor/stereo/svd_silencer_indoor_stereo1.ogg", "iwp/svd/indoor/stereo/svd_silencer_indoor_stereo2.ogg", "iwp/svd/indoor/stereo/svd_silencer_indoor_stereo3.ogg", "iwp/svd/indoor/stereo/svd_silencer_indoor_stereo4.ogg", "iwp/svd/indoor/stereo/svd_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/svd/mono/svd_muzzle_mono_distant.ogg", "iwp/svd/mono/svd_muzzle_mono_distant1.ogg", "iwp/svd/mono/svd_muzzle_mono_distant2.ogg" },
    LastClick             = { "iwp/svd/svd_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.svd.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.svd.dryfire", channel = CHAN_AUTO, volume = 0.7, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.svd.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.svd.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svd/svd_misfire.ogg" })
sound.Add({ name = "IWP.svd.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svd/svd_reload.ogg" })
sound.Add({ name = "IWP.svd.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svd/svd_reload_empty.ogg" })
sound.Add({ name = "IWP.svd.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
