AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "AK-105 Tactical"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ak105.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ak105.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 205

SWEP.Primary.ClipSize       = 45
SWEP.Primary.DefaultClip    = 45
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 700
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.ak105.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.ak105.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-0.94, -9.83, 2.03), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.773, -2.952, 0.998), Ang = Angle(-0.043, -0.115, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(2.77, 7.5, -4.5),
    AimPivot       = Vector(2.77, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.2,
    SemiPitch      = 3.1,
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
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1", "iwp_okp", "iwp_ekp", "iwp_rakurs", "iwp_1p78", "iwp_pso" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.003, -10.414, 3.265), Ang = Angle(0.007, 0.000, 0.001) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.020, -9.299, 3.396), Ang = Angle(-0.001, 0.001, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(0.009, -10.144, 3.455), Ang = Angle(0.000, -0.002, -0.001) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.339, -2.720, 2.569), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.100, -2.139, 3.486), Ang = Angle(-0.000, -0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.078, -1.537, 3.384), Ang = Angle(0.000, 0.001, -0.000) },
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.087, 4.346, 3.074), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.706, 5.302, 2.325), Ang = Angle(-0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_pbs_4" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a90.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.768, -6.273, -0.192), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.691 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 5.764 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a96.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.751, -5.479, -0.323), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 1.300, H = 0.967 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 5.551 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a93.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.762, -6.414, -0.382), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.284 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 2.440 } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.432, -2.959, 0.506), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.594 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.671, -3.144, -0.412), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.238 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.693, -3.582, -0.310), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 11.048 } } } },
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a111.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.684, -1.205, 0.001), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.663, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_b99.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.065, -1.205, 0.749), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.530, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak74" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "545x39"
SWEP.MuzzleVelocity         = 735

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/ak105/ak105_muzzle_stereo.ogg", "iwp/shots/ak105/ak105_muzzle_stereo1.ogg", "iwp/shots/ak105/ak105_muzzle_stereo2.ogg", "iwp/shots/ak105/ak105_muzzle_stereo3.ogg", "iwp/shots/ak105/ak105_muzzle_stereo4.ogg", "iwp/shots/ak105/ak105_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/ak105/ak105_muzzle_stereo.ogg", "iwp/tails/ak105/ak105_muzzle_stereo1.ogg", "iwp/tails/ak105/ak105_muzzle_stereo2.ogg", "iwp/tails/ak105/ak105_muzzle_stereo3.ogg", "iwp/tails/ak105/ak105_muzzle_stereo4.ogg", "iwp/tails/ak105/ak105_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo1.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo2.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo3.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo4.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo1.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo2.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo3.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo4.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/ak105/ak105_silencer_stereo.ogg", "iwp/shots/ak105/ak105_silencer_stereo1.ogg", "iwp/shots/ak105/ak105_silencer_stereo2.ogg", "iwp/shots/ak105/ak105_silencer_stereo3.ogg", "iwp/shots/ak105/ak105_silencer_stereo4.ogg", "iwp/shots/ak105/ak105_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/ak105/ak105_silencer_stereo.ogg", "iwp/tails/ak105/ak105_silencer_stereo1.ogg", "iwp/tails/ak105/ak105_silencer_stereo2.ogg", "iwp/tails/ak105/ak105_silencer_stereo3.ogg", "iwp/tails/ak105/ak105_silencer_stereo4.ogg", "iwp/tails/ak105/ak105_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/ak105/indoor/stereo/ak105_silencer_indoor_stereo.ogg", "iwp/shots/ak105/indoor/stereo/ak105_silencer_indoor_stereo1.ogg", "iwp/shots/ak105/indoor/stereo/ak105_silencer_indoor_stereo2.ogg", "iwp/shots/ak105/indoor/stereo/ak105_silencer_indoor_stereo3.ogg", "iwp/shots/ak105/indoor/stereo/ak105_silencer_indoor_stereo4.ogg", "iwp/shots/ak105/indoor/stereo/ak105_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/ak105/indoor/stereo/ak105_silencer_indoor_stereo.ogg", "iwp/tails/ak105/indoor/stereo/ak105_silencer_indoor_stereo1.ogg", "iwp/tails/ak105/indoor/stereo/ak105_silencer_indoor_stereo2.ogg", "iwp/tails/ak105/indoor/stereo/ak105_silencer_indoor_stereo3.ogg", "iwp/tails/ak105/indoor/stereo/ak105_silencer_indoor_stereo4.ogg", "iwp/tails/ak105/indoor/stereo/ak105_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/ak74u/mono/ak74u_muzzle_mono_distant.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant1.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant10.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant2.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant3.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant4.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant5.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant6.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant7.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant8.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant9.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.ak105.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.ak105.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.ak105.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.ak105.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak74u/ak74u_misfire.ogg" })
sound.Add({ name = "IWP.ak105.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak74u/ak74u_reload.ogg" })
sound.Add({ name = "IWP.ak105.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak74u/ak74u_reload_empty.ogg" })
sound.Add({ name = "IWP.ak105.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
