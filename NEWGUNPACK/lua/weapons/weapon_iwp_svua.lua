AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SVU-A"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: Sarvs, Textures: SAM61, anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Marksman Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_svua.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_svua.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 262

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 88
SWEP.Primary.Spread         = 0.003
SWEP.Primary.RPM            = 470
SWEP.Primary.Recoil         = 1.5
SWEP.Primary.DryFireSound   = "IWP.svua.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.svua.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.IntegralSuppressor     = true

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(-1.80, 11.81, 0.83), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.050, -3.337, 0.567), Ang = Angle(0.003, -0.000, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.34
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 1.4,
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.05, 7.5, -4.5),
    AimPivot       = Vector(3.05, 5.5, -3.5),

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

    Settle         = 0.35,
    SettleFreq     = 0.85,
    SettleDamp     = 0.6,
    SettleMax      = 1.2,
    SettleBackMax  = 0.12,
    SettleShots    = 4,
    SettleCam      = 0.3,

    RecoverFreq    = 0.65,
    RecoverDelay   = 0.12,

    Jolt           = 1.0,
    JoltFreq       = 17,
    JoltDamp       = 0.35,
    JoltCam        = 0.08,
}

SWEP.Bodygroups = { mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_ekp", "iwp_pso", "iwp_rakurs" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(-0.055, 2.977, 3.743), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.215, -4.146, 3.137), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.025, -3.626, 3.860), Ang = Angle(-0.000, -0.000, 0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.558, 5.408, 3.120), Ang = Angle(0.000, 0.000, -0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(-0.008, -2.798, 3.958), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a114.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-3.102, -5.286, -0.396), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.681, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.832, -6.093, 0.209), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 7.853 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-3.022, -7.153, -0.514), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 0.907, H = 0.907 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 5.999 } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_c93.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.489, -3.496, 0.226), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.585, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-3.055, -7.676, -0.612), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 11.410 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_svd" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x54r"
SWEP.MuzzleVelocity         = 800

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/svu/svu_muzzle_stereo.ogg", "iwp/shots/svu/svu_muzzle_stereo1.ogg", "iwp/shots/svu/svu_muzzle_stereo2.ogg", "iwp/shots/svu/svu_muzzle_stereo3.ogg", "iwp/shots/svu/svu_muzzle_stereo4.ogg", "iwp/shots/svu/svu_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/svu/svu_muzzle_stereo.ogg", "iwp/tails/svu/svu_muzzle_stereo1.ogg", "iwp/tails/svu/svu_muzzle_stereo2.ogg", "iwp/tails/svu/svu_muzzle_stereo3.ogg", "iwp/tails/svu/svu_muzzle_stereo4.ogg", "iwp/tails/svu/svu_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo1.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo2.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo3.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo4.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo1.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo2.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo3.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo4.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/svu/svu_muzzle_stereo.ogg", "iwp/shots/svu/svu_muzzle_stereo1.ogg", "iwp/shots/svu/svu_muzzle_stereo2.ogg", "iwp/shots/svu/svu_muzzle_stereo3.ogg", "iwp/shots/svu/svu_muzzle_stereo4.ogg", "iwp/shots/svu/svu_muzzle_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/svu/svu_muzzle_stereo.ogg", "iwp/tails/svu/svu_muzzle_stereo1.ogg", "iwp/tails/svu/svu_muzzle_stereo2.ogg", "iwp/tails/svu/svu_muzzle_stereo3.ogg", "iwp/tails/svu/svu_muzzle_stereo4.ogg", "iwp/tails/svu/svu_muzzle_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo1.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo2.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo3.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo4.ogg", "iwp/shots/svu/indoor/stereo/svu_muzzle_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo1.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo2.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo3.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo4.ogg", "iwp/tails/svu/indoor/stereo/svu_muzzle_indoor_stereo5.ogg" },
    Distant               = { "iwp/svu/mono/svu_muzzle_mono_distant.ogg", "iwp/svu/mono/svu_muzzle_mono_distant1.ogg", "iwp/svu/mono/svu_muzzle_mono_distant2.ogg", "iwp/svu/mono/svu_muzzle_mono_distant3.ogg", "iwp/svu/mono/svu_muzzle_mono_distant4.ogg", "iwp/svu/mono/svu_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.svua.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.svua.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.svua.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.svua.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svu/svu_misfire.ogg" })
sound.Add({ name = "IWP.svua.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svu/svu_reload.ogg" })
sound.Add({ name = "IWP.svua.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/svu/svu_reload_empty.ogg" })
sound.Add({ name = "IWP.svua.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
