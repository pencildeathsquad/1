AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Molot OP-SKS"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Marksman Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_sks.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_sks.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 258

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 52
SWEP.Primary.Spread         = 0.008
SWEP.Primary.RPM            = 305
SWEP.Primary.Recoil         = 1.0
SWEP.Primary.DryFireSound   = "IWP.sks.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.sks.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.08, -18.35, 4.42), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.368, -3.740, 1.456), Ang = Angle(0.344, -0.029, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.34
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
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


SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_ekp", "iwp_pso", "iwp_rakurs" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.236, 0.824, 3.901), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.564, -6.166, 3.098), Ang = Angle(0.000, -0.000, -0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.265, -6.248, 4.205), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.877, 2.497, 3.035), Ang = Angle(0.001, -0.002, -0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.304, -4.938, 3.877), Ang = Angle(-0.000, 0.000, 0.000) },
        },
    },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a114.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-3.127, -3.096, 0.193), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.681, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a93.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.799, -4.976, 0.993), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.319, H = 1.319 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.500 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_b99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-3.098, -4.976, -0.114), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 0.989, H = 0.989 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.320 } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_b99.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.486, -1.779, 1.059), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.530, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a93.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-3.059, -6.113, 0.215), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.677 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 12.011 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_1" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x39"
SWEP.MuzzleVelocity         = 735

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/sks/sks_muzzle_stereo.ogg", "iwp/shots/sks/sks_muzzle_stereo1.ogg", "iwp/shots/sks/sks_muzzle_stereo2.ogg", "iwp/shots/sks/sks_muzzle_stereo3.ogg", "iwp/shots/sks/sks_muzzle_stereo4.ogg", "iwp/shots/sks/sks_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/sks/sks_muzzle_stereo.ogg", "iwp/tails/sks/sks_muzzle_stereo1.ogg", "iwp/tails/sks/sks_muzzle_stereo2.ogg", "iwp/tails/sks/sks_muzzle_stereo3.ogg", "iwp/tails/sks/sks_muzzle_stereo4.ogg", "iwp/tails/sks/sks_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/sks/indoor/stereo/sks_muzzle_indoor_stereo.ogg", "iwp/shots/sks/indoor/stereo/sks_muzzle_indoor_stereo1.ogg", "iwp/shots/sks/indoor/stereo/sks_muzzle_indoor_stereo2.ogg", "iwp/shots/sks/indoor/stereo/sks_muzzle_indoor_stereo3.ogg", "iwp/shots/sks/indoor/stereo/sks_muzzle_indoor_stereo4.ogg", "iwp/shots/sks/indoor/stereo/sks_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/sks/indoor/stereo/sks_muzzle_indoor_stereo.ogg", "iwp/tails/sks/indoor/stereo/sks_muzzle_indoor_stereo1.ogg", "iwp/tails/sks/indoor/stereo/sks_muzzle_indoor_stereo2.ogg", "iwp/tails/sks/indoor/stereo/sks_muzzle_indoor_stereo3.ogg", "iwp/tails/sks/indoor/stereo/sks_muzzle_indoor_stereo4.ogg", "iwp/tails/sks/indoor/stereo/sks_muzzle_indoor_stereo5.ogg" },
    Distant               = { "iwp/sks/sks_muzzle_mono_distant.ogg", "iwp/sks/sks_muzzle_mono_distant1.ogg", "iwp/sks/sks_muzzle_mono_distant2.ogg" },
    LastClick             = { "iwp/svd/svd_click.ogg" },
    LastClickIndoor       = { "iwp/svd/svd_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.sks.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_acgc.ogg" })
sound.Add({ name = "IWP.sks.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.sks.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_acgc.ogg" })
sound.Add({ name = "IWP.sks.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sks/sks_misfire.ogg" })
sound.Add({ name = "IWP.sks.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sks/sks_reload.ogg" })
sound.Add({ name = "IWP.sks.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sks/sks_reload_empty.ogg" })
sound.Add({ name = "IWP.sks.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
