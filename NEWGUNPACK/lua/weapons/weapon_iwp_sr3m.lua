AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SR-3M Vikhr"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/bakes: SAM61, Textures: Mortan, reloads and misfire anims: VOIN, other anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_sr3m.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_sr3m.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 221

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 66
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 900
SWEP.Primary.Recoil         = 0.7
SWEP.Primary.DryFireSound   = "IWP.sr3m.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.sr3m.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.14, 8.55, 0.74), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.913, -2.956, 1.221), Ang = Angle(0.000, -0.100, -0.000), Zoom = 1.15 },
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

    Pivot          = Vector(2.91, 7.5, -4.5),
    AimPivot       = Vector(2.91, 5.5, -3.5),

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

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_ekp", "iwp_9x39scope", "iwp_rakurs", "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(-0.048, 10.707, 2.718), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.142, 4.586, 2.357), Ang = Angle(0.001, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(-0.035, 5.542, 3.241), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_9x39scope = { Bone = "b_wpn", Pos = Vector(0.392, 10.874, 2.505), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(-0.044, 6.258, 3.146), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.015, -2.580, 2.597), Ang = Angle(0.008, 0.001, 0.002) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.008, -1.291, 2.729), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.006, -2.292, 2.781), Ang = Angle(-0.000, -0.002, -0.001) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_vihr" } },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a99.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.961, -1.062, 0.105), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", Radius = 0.591, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a93.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.781, -2.954, 0.466), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", W = 1.319, H = 1.319 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 9.081 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a93.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.957, -2.375, -0.418), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", W = 0.878, H = 0.878 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.339 } } } },
    iwp_9x39scope = { Model = "models/weapons/iwp/attachments/9x39scope_a99.mdl", Sights = { { Name = "PSO-1M2-1 9X39", Zoom = 1.1, Pos = Vector(-2.521, -1.727, 0.319), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", Radius = 0.516, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso-1m2-1_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso-1m2-1_lens.mdl" } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a93.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.964, -2.954, -0.323), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", Radius = 0.677 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 11.790 } } } },
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a90.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.951, -4.847, 0.225), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", Radius = 0.691 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 5.825 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a96.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.926, -4.847, 0.094), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", W = 1.300, H = 0.967 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 6.054 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a93.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.941, -4.847, 0.041), Ang = Angle(0.003, -0.101, -0.000), Lens = { Attachment = "lens", Radius = 0.284 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 2.444 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet", "b_wpn_bullet2" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak47" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x39"
SWEP.MuzzleVelocity         = 295

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/vihr/vihr_muzzle_stereo.ogg", "iwp/shots/vihr/vihr_muzzle_stereo1.ogg", "iwp/shots/vihr/vihr_muzzle_stereo2.ogg", "iwp/shots/vihr/vihr_muzzle_stereo3.ogg", "iwp/shots/vihr/vihr_muzzle_stereo4.ogg", "iwp/shots/vihr/vihr_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/vihr/vihr_muzzle_stereo.ogg", "iwp/tails/vihr/vihr_muzzle_stereo1.ogg", "iwp/tails/vihr/vihr_muzzle_stereo2.ogg", "iwp/tails/vihr/vihr_muzzle_stereo3.ogg", "iwp/tails/vihr/vihr_muzzle_stereo4.ogg", "iwp/tails/vihr/vihr_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/vihr/indoor/stereo/vihr_muzzle_indoor_stereo.ogg", "iwp/shots/vihr/indoor/stereo/vihr_muzzle_indoor_stereo1.ogg", "iwp/shots/vihr/indoor/stereo/vihr_muzzle_indoor_stereo2.ogg", "iwp/shots/vihr/indoor/stereo/vihr_muzzle_indoor_stereo3.ogg", "iwp/shots/vihr/indoor/stereo/vihr_muzzle_indoor_stereo4.ogg", "iwp/shots/vihr/indoor/stereo/vihr_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/vihr/indoor/stereo/vihr_muzzle_indoor_stereo.ogg", "iwp/tails/vihr/indoor/stereo/vihr_muzzle_indoor_stereo1.ogg", "iwp/tails/vihr/indoor/stereo/vihr_muzzle_indoor_stereo2.ogg", "iwp/tails/vihr/indoor/stereo/vihr_muzzle_indoor_stereo3.ogg", "iwp/tails/vihr/indoor/stereo/vihr_muzzle_indoor_stereo4.ogg", "iwp/tails/vihr/indoor/stereo/vihr_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/vintorez/vss_silencer_stereo.ogg", "iwp/shots/vintorez/vss_silencer_stereo1.ogg", "iwp/shots/vintorez/vss_silencer_stereo2.ogg", "iwp/shots/vintorez/vss_silencer_stereo3.ogg", "iwp/shots/vintorez/vss_silencer_stereo4.ogg", "iwp/shots/vintorez/vss_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/vintorez/vss_silencer_stereo.ogg", "iwp/tails/vintorez/vss_silencer_stereo1.ogg", "iwp/tails/vintorez/vss_silencer_stereo2.ogg", "iwp/tails/vintorez/vss_silencer_stereo3.ogg", "iwp/tails/vintorez/vss_silencer_stereo4.ogg", "iwp/tails/vintorez/vss_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo.ogg", "iwp/shots/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo1.ogg", "iwp/shots/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo2.ogg", "iwp/shots/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo3.ogg", "iwp/shots/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo4.ogg", "iwp/shots/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo.ogg", "iwp/tails/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo1.ogg", "iwp/tails/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo2.ogg", "iwp/tails/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo3.ogg", "iwp/tails/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo4.ogg", "iwp/tails/vintorez/indoor/stereo/vintorez_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/ak74u/mono/ak74u_muzzle_mono_distant.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant1.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant10.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant2.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant3.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant4.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant5.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant6.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant7.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant8.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant9.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.sr3m.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_v.ogg" })
sound.Add({ name = "IWP.sr3m.dryfire", channel = CHAN_AUTO, volume = 0.8, level = 70, pitch = 100, sound = "iwp/val/val_empty.ogg" })
sound.Add({ name = "IWP.sr3m.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_v.ogg" })
sound.Add({ name = "IWP.sr3m.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/vihr/vihr_misfire.ogg" })
sound.Add({ name = "IWP.sr3m.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/vihr/vihr_reload.ogg" })
sound.Add({ name = "IWP.sr3m.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/vihr/vihr_reload_empty.ogg" })
sound.Add({ name = "IWP.sr3m.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
