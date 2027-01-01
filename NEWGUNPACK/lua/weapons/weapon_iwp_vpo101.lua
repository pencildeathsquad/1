AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "VPO-101 Vepr Hunter"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Marksman Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_vpo101.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_vpo101.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 263

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 72
SWEP.Primary.Spread         = 0.005
SWEP.Primary.RPM            = 270
SWEP.Primary.Recoil         = 1.4
SWEP.Primary.DryFireSound   = "IWP.vpo101.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.vpo101.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.13, -0.07, 1.05), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.365, -3.622, 1.446), Ang = Angle(-0.029, -0.057, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.34
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 2.0,
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.37, 7.5, -4.5),
    AimPivot       = Vector(3.37, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.0,
    SemiPitch      = 3.0,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 1.9,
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
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_ekp", "iwp_pso", "iwp_rakurs" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.324, 8.128, 3.335), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.579, 1.880, 2.826), Ang = Angle(0.001, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.351, 1.782, 3.707), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.911, 10.807, 2.912), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.368, 2.473, 3.622), Ang = Angle(-0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_vpo" } },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a108.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-3.035, -3.632, -0.234), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.645, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a96.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.780, -4.911, 0.273), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.362, H = 1.362 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 9.031 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a96.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-3.007, -5.061, -0.608), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 0.907, H = 0.907 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.056 } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_c93.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.447, -1.414, 0.190), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.585, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a96.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.991, -6.220, -0.522), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.699 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 12.012 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet", "b_wpn_bullet2" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak47" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x51"
SWEP.MuzzleVelocity         = 864

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/vpo101/vpo101_muzzle_stereo.ogg", "iwp/shots/vpo101/vpo101_muzzle_stereo1.ogg", "iwp/shots/vpo101/vpo101_muzzle_stereo2.ogg", "iwp/shots/vpo101/vpo101_muzzle_stereo3.ogg", "iwp/shots/vpo101/vpo101_muzzle_stereo4.ogg", "iwp/shots/vpo101/vpo101_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/vpo101/vpo101_muzzle_stereo.ogg", "iwp/tails/vpo101/vpo101_muzzle_stereo1.ogg", "iwp/tails/vpo101/vpo101_muzzle_stereo2.ogg", "iwp/tails/vpo101/vpo101_muzzle_stereo3.ogg", "iwp/tails/vpo101/vpo101_muzzle_stereo4.ogg", "iwp/tails/vpo101/vpo101_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo1.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo2.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo3.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo4.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo1.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo2.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo3.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo4.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/vpo101/vpo101_silencer_stereo.ogg", "iwp/shots/vpo101/vpo101_silencer_stereo1.ogg", "iwp/shots/vpo101/vpo101_silencer_stereo2.ogg", "iwp/shots/vpo101/vpo101_silencer_stereo3.ogg", "iwp/shots/vpo101/vpo101_silencer_stereo4.ogg", "iwp/shots/vpo101/vpo101_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/vpo101/vpo101_silencer_stereo.ogg", "iwp/tails/vpo101/vpo101_silencer_stereo1.ogg", "iwp/tails/vpo101/vpo101_silencer_stereo2.ogg", "iwp/tails/vpo101/vpo101_silencer_stereo3.ogg", "iwp/tails/vpo101/vpo101_silencer_stereo4.ogg", "iwp/tails/vpo101/vpo101_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo1.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo2.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo3.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo4.ogg", "iwp/shots/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo1.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo2.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo3.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo4.ogg", "iwp/tails/vpo101/indoor/stereo/vpo101_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/vpo101/vpo101_muzzle_mono_distant.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.vpo101.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.vpo101.dryfire", channel = CHAN_AUTO, volume = 0.7, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.vpo101.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.vpo101.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/vpo101/vpo101_misfire.ogg" })
sound.Add({ name = "IWP.vpo101.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/vpo101/vpo101_reload.ogg" })
sound.Add({ name = "IWP.vpo101.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/vpo101/vpo101_reload_empty.ogg" })
sound.Add({ name = "IWP.vpo101.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
