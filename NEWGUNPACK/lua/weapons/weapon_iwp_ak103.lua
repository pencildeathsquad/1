AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "AK-103"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ak103.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ak103.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 201

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 52
SWEP.Primary.Spread         = 0.008
SWEP.Primary.RPM            = 600
SWEP.Primary.Recoil         = 1.0
SWEP.Primary.DryFireSound   = "IWP.ak103.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.ak103.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.05, 11.55, 1.08), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.722, -2.960, 0.979), Ang = Angle(0.000, -0.000, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(2.72, 7.5, -4.5),
    AimPivot       = Vector(2.72, 5.5, -3.5),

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

SWEP.Bodygroups = { gl = 0, supp = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_pso", "iwp_ekp", "iwp_rakurs" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.026, 12.692, 2.693), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.309, 5.417, 2.196), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.666, 13.825, 1.985), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.062, 6.511, 3.118), Ang = Angle(-0.000, -0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.031, 7.085, 3.007), Ang = Angle(0.000, -0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_pbs1" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_ak103_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a111.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.680, -1.729, 0.002), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.663, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.397, -2.960, 0.500), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.354 } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_b99.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.040, -1.313, 0.710), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.530, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.643, -1.313, -0.423), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 5.265 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.675, -2.399, -0.312), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 9.796 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak47" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x39"
SWEP.MuzzleVelocity         = 715

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/ak103/ak103_shoot_muzzle_stereo.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo1.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo10.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo2.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo3.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo4.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo5.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo6.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo7.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo8.ogg", "iwp/shots/ak103/ak103_shoot_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/ak103/ak103_shoot_muzzle_stereo.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo1.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo10.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo2.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo3.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo4.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo5.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo6.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo7.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo8.ogg", "iwp/tails/ak103/ak103_shoot_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo1.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo10.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo2.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo3.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo4.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo5.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo6.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo7.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo8.ogg", "iwp/shots/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo1.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo10.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo2.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo3.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo4.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo5.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo6.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo7.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo8.ogg", "iwp/tails/ak103/indoor/stereo/ak103_shoot_muzzle_indoor_stereo9.ogg" },
    CloseSuppressed       = { "iwp/shots/ak103/ak103_silencer_stereo.ogg", "iwp/shots/ak103/ak103_silencer_stereo1.ogg", "iwp/shots/ak103/ak103_silencer_stereo2.ogg", "iwp/shots/ak103/ak103_silencer_stereo3.ogg", "iwp/shots/ak103/ak103_silencer_stereo4.ogg" },
    ShotTailSuppressed    = { "iwp/tails/ak103/ak103_silencer_stereo.ogg", "iwp/tails/ak103/ak103_silencer_stereo1.ogg", "iwp/tails/ak103/ak103_silencer_stereo2.ogg", "iwp/tails/ak103/ak103_silencer_stereo3.ogg", "iwp/tails/ak103/ak103_silencer_stereo4.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/ak103/indoor/stereo/ak103_silencer_indoor_stereo.ogg", "iwp/shots/ak103/indoor/stereo/ak103_silencer_indoor_stereo1.ogg", "iwp/shots/ak103/indoor/stereo/ak103_silencer_indoor_stereo2.ogg", "iwp/shots/ak103/indoor/stereo/ak103_silencer_indoor_stereo3.ogg", "iwp/shots/ak103/indoor/stereo/ak103_silencer_indoor_stereo4.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/ak103/indoor/stereo/ak103_silencer_indoor_stereo.ogg", "iwp/tails/ak103/indoor/stereo/ak103_silencer_indoor_stereo1.ogg", "iwp/tails/ak103/indoor/stereo/ak103_silencer_indoor_stereo2.ogg", "iwp/tails/ak103/indoor/stereo/ak103_silencer_indoor_stereo3.ogg", "iwp/tails/ak103/indoor/stereo/ak103_silencer_indoor_stereo4.ogg" },
    Distant               = { "iwp/ak103/mono/akm_muzzle_mono_distant.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant1.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant2.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant3.ogg", "iwp/ak103/mono/akm_muzzle_mono_distant4.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.ak103.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.ak103.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.ak103.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/gp25_shoot_stereo.ogg" })
sound.Add({ name = "IWP.ak103.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_gl_deactivate.ogg" })
sound.Add({ name = "IWP.ak103.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_gl_activate.ogg" })
sound.Add({ name = "IWP.ak103.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gp25_grenload.ogg" })
sound.Add({ name = "IWP.ak103.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.ak103.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak103/ak103_misfire.ogg" })
sound.Add({ name = "IWP.ak103.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak103/ak103_reload.ogg" })
sound.Add({ name = "IWP.ak103.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak103/ak103_reload_empty.ogg" })
sound.Add({ name = "IWP.ak103.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
