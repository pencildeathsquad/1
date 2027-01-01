AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "HK MG36"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: Mr. Brightside, Noodum, Textures: Domcha, Roozban, reloads and misfire anims: NWI, VOIN, other anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Machine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_mg36.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_mg36.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 276

SWEP.Primary.ClipSize       = 100
SWEP.Primary.DefaultClip    = 100
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 750
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.mg36.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "burst", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.mg36.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.02, 2.18, 3.84), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.727, -2.838, 0.438), Ang = Angle(0.763, -0.100, 0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.42
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.88,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(2.73, 7.5, -4.5),
    AimPivot       = Vector(2.73, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.4,
    SemiPitch      = 3.2,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 2,
    Roll           = 1.9,
    Yaw            = 0.85,
    FlipChance     = 0.55,
    Side           = 0.8,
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
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.003, 0.448, 5.125), Ang = Angle(-0.001, -0.000, 0.000) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.013, 5.683, 5.210), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.005, 1.637, 5.274), Ang = Angle(-0.000, 0.001, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.007, 0.405, 5.387), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.004, 5.486, 5.417), Ang = Angle(-0.001, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a93.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.716, -2.959, -0.291), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.714 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 8.889 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.732, -4.383, -0.376), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.455, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.714, -2.959, -0.440), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.582 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a102.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.726, -2.959, -0.553), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.311 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.860 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a111.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.723, -3.336, -0.583), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.563, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullets" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_4" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 920

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/g36/muzzle_g36_stereo.ogg", "iwp/shots/g36/muzzle_g36_stereo1.ogg", "iwp/shots/g36/muzzle_g36_stereo10.ogg", "iwp/shots/g36/muzzle_g36_stereo11.ogg", "iwp/shots/g36/muzzle_g36_stereo12.ogg", "iwp/shots/g36/muzzle_g36_stereo13.ogg", "iwp/shots/g36/muzzle_g36_stereo14.ogg", "iwp/shots/g36/muzzle_g36_stereo15.ogg", "iwp/shots/g36/muzzle_g36_stereo2.ogg", "iwp/shots/g36/muzzle_g36_stereo3.ogg", "iwp/shots/g36/muzzle_g36_stereo4.ogg", "iwp/shots/g36/muzzle_g36_stereo5.ogg", "iwp/shots/g36/muzzle_g36_stereo6.ogg", "iwp/shots/g36/muzzle_g36_stereo7.ogg", "iwp/shots/g36/muzzle_g36_stereo8.ogg", "iwp/shots/g36/muzzle_g36_stereo9.ogg" },
    ShotTail              = { "iwp/tails/g36/muzzle_g36_stereo.ogg", "iwp/tails/g36/muzzle_g36_stereo1.ogg", "iwp/tails/g36/muzzle_g36_stereo10.ogg", "iwp/tails/g36/muzzle_g36_stereo11.ogg", "iwp/tails/g36/muzzle_g36_stereo12.ogg", "iwp/tails/g36/muzzle_g36_stereo13.ogg", "iwp/tails/g36/muzzle_g36_stereo14.ogg", "iwp/tails/g36/muzzle_g36_stereo15.ogg", "iwp/tails/g36/muzzle_g36_stereo2.ogg", "iwp/tails/g36/muzzle_g36_stereo3.ogg", "iwp/tails/g36/muzzle_g36_stereo4.ogg", "iwp/tails/g36/muzzle_g36_stereo5.ogg", "iwp/tails/g36/muzzle_g36_stereo6.ogg", "iwp/tails/g36/muzzle_g36_stereo7.ogg", "iwp/tails/g36/muzzle_g36_stereo8.ogg", "iwp/tails/g36/muzzle_g36_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo1.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo10.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo11.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo12.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo13.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo14.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo15.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo2.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo3.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo4.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo5.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo6.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo7.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo8.ogg", "iwp/shots/g36/indoor/stereo/muzzle_g36_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo1.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo10.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo11.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo12.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo13.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo14.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo15.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo2.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo3.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo4.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo5.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo6.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo7.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo8.ogg", "iwp/tails/g36/indoor/stereo/muzzle_g36_indoor_stereo9.ogg" },
    CloseSuppressed       = { "iwp/shots/g36/silencer_g36_stereo.ogg", "iwp/shots/g36/silencer_g36_stereo1.ogg", "iwp/shots/g36/silencer_g36_stereo2.ogg", "iwp/shots/g36/silencer_g36_stereo3.ogg", "iwp/shots/g36/silencer_g36_stereo4.ogg", "iwp/shots/g36/silencer_g36_stereo5.ogg", "iwp/shots/g36/silencer_g36_stereo6.ogg", "iwp/shots/g36/silencer_g36_stereo7.ogg", "iwp/shots/g36/silencer_g36_stereo8.ogg", "iwp/shots/g36/silencer_g36_stereo9.ogg" },
    ShotTailSuppressed    = { "iwp/tails/g36/silencer_g36_stereo.ogg", "iwp/tails/g36/silencer_g36_stereo1.ogg", "iwp/tails/g36/silencer_g36_stereo2.ogg", "iwp/tails/g36/silencer_g36_stereo3.ogg", "iwp/tails/g36/silencer_g36_stereo4.ogg", "iwp/tails/g36/silencer_g36_stereo5.ogg", "iwp/tails/g36/silencer_g36_stereo6.ogg", "iwp/tails/g36/silencer_g36_stereo7.ogg", "iwp/tails/g36/silencer_g36_stereo8.ogg", "iwp/tails/g36/silencer_g36_stereo9.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo1.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo2.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo3.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo4.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo5.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo6.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo7.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo8.ogg", "iwp/shots/g36/indoor/stereo/silencer_g36_indoor_stereo9.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo1.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo2.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo3.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo4.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo5.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo6.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo7.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo8.ogg", "iwp/tails/g36/indoor/stereo/silencer_g36_indoor_stereo9.ogg" },
    Distant               = { "iwp/g36/muzzle_g36_mono_distant.ogg", "iwp/g36/muzzle_g36_mono_distant1.ogg", "iwp/g36/muzzle_g36_mono_distant2.ogg", "iwp/g36/muzzle_g36_mono_distant3.ogg", "iwp/g36/muzzle_g36_mono_distant4.ogg", "iwp/g36/muzzle_g36_mono_distant5.ogg" },
    LastClick             = { "iwp/g36/g36_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.mg36.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_a.ogg" })
sound.Add({ name = "IWP.mg36.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/g36/g36_empty.ogg" })
sound.Add({ name = "IWP.mg36.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_a.ogg" })
sound.Add({ name = "IWP.mg36.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/g36/g36_misfire.ogg" })
sound.Add({ name = "IWP.mg36.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/g36/mg36_reload.ogg" })
sound.Add({ name = "IWP.mg36.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/g36/mg36_reload_empty.ogg" })
sound.Add({ name = "IWP.mg36.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
