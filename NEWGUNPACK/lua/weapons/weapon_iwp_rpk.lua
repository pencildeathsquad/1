AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "RPK"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Hired Ops, wood parts: IW, reloads anims: NWI, VOIN, other anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Machine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_rpk.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_rpk.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 280

SWEP.Primary.ClipSize       = 75
SWEP.Primary.DefaultClip    = 75
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 52
SWEP.Primary.Spread         = 0.008
SWEP.Primary.RPM            = 600
SWEP.Primary.Recoil         = 1.0
SWEP.Primary.DryFireSound   = "IWP.rpk.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.rpk.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.08, -10.24, 2.06), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.080, -3.133, 1.127), Ang = Angle(0.000, 0.000, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.42
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.08, 7.5, -4.5),
    AimPivot       = Vector(3.08, 5.5, -3.5),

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

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_okp", "iwp_ekp", "iwp_rakurs", "iwp_1p78", "iwp_pso" },
        Offsets = {
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.344, -1.996, 2.560), Ang = Angle(0.000, 0.001, 0.001) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.113, -1.885, 3.474), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.077, -1.144, 3.350), Ang = Angle(-0.000, -0.000, 0.000) },
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.092, 4.600, 3.058), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.709, 5.370, 2.322), Ang = Angle(0.000, -0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_pbs1" } },
}

SWEP.AttachmentOverrides = {
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.737, -2.862, 0.642), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 9.003 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.968, -2.862, -0.271), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.075 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-3.004, -2.519, -0.148), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 9.909 } } } },
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a111.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.989, -1.523, 0.144), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.663, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_b99.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.373, -1.523, 0.880), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.530, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_1" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x39"
SWEP.MuzzleVelocity         = 745

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/rpk/762/rpk762_muzzle_stereo.ogg", "iwp/shots/rpk/762/rpk762_muzzle_stereo1.ogg", "iwp/shots/rpk/762/rpk762_muzzle_stereo2.ogg", "iwp/shots/rpk/762/rpk762_muzzle_stereo3.ogg", "iwp/shots/rpk/762/rpk762_muzzle_stereo4.ogg" },
    ShotTail              = { "iwp/tails/rpk/762/rpk762_muzzle_stereo.ogg", "iwp/tails/rpk/762/rpk762_muzzle_stereo1.ogg", "iwp/tails/rpk/762/rpk762_muzzle_stereo2.ogg", "iwp/tails/rpk/762/rpk762_muzzle_stereo3.ogg", "iwp/tails/rpk/762/rpk762_muzzle_stereo4.ogg" },
    CloseIndoor           = { "iwp/shots/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo1.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo2.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo3.ogg" },
    ShotTailIndoor        = { "iwp/tails/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo1.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo2.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_muzzle_shoot_indoor_stereo3.ogg" },
    CloseSuppressed       = { "iwp/shots/rpk/762/rpk762_silencer_stereo.ogg", "iwp/shots/rpk/762/rpk762_silencer_stereo1.ogg", "iwp/shots/rpk/762/rpk762_silencer_stereo2.ogg", "iwp/shots/rpk/762/rpk762_silencer_stereo3.ogg", "iwp/shots/rpk/762/rpk762_silencer_stereo4.ogg" },
    ShotTailSuppressed    = { "iwp/tails/rpk/762/rpk762_silencer_stereo.ogg", "iwp/tails/rpk/762/rpk762_silencer_stereo1.ogg", "iwp/tails/rpk/762/rpk762_silencer_stereo2.ogg", "iwp/tails/rpk/762/rpk762_silencer_stereo3.ogg", "iwp/tails/rpk/762/rpk762_silencer_stereo4.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo1.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo2.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo3.ogg", "iwp/shots/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo4.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo1.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo2.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo3.ogg", "iwp/tails/rpk/762/indoor/stereo/rpk762_silencer_shoot_indoor_stereo4.ogg" },
    Distant               = { "iwp/ak103/mono/akm_muzzle_mono_distant.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant1.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant2.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant3.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant4.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.rpk.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.rpk.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.rpk.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.rpk.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpk/762/rpk762_misfire.ogg" })
sound.Add({ name = "IWP.rpk.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpk/762/rpk762_reload.ogg" })
sound.Add({ name = "IWP.rpk.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpk/762/rpk762_reload_empty.ogg" })
sound.Add({ name = "IWP.rpk.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
