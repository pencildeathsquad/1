AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Enfield L85A2"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: NWI, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_l85a2.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_l85a2.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 216

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 610
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.l85a2.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.l85a2.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.14, 8.77, 1.03), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.186, -2.880, 0.316), Ang = Angle(0.376, -0.059, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.3
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.88,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.19, 7.5, -4.5),
    AimPivot       = Vector(3.19, 5.5, -3.5),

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

SWEP.Bodygroups = { gl = 0, guard = 0, supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter", "iwp_susat" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.009, -1.957, 2.891), Ang = Angle(0.005, 0.000, 0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.016, 4.027, 3.024), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.007, 0.977, 2.996), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.011, -2.671, 3.096), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.018, 3.906, 3.062), Ang = Angle(0.000, 0.000, -0.000) },
            iwp_susat = { Bone = "b_wpn", Pos = Vector(0.007, 2.370, 3.177), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_l85a2_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.191, -4.808, 0.749), Ang = Angle(0.376, -0.059, 0.001), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 11.409 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a108.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.203, -3.775, 0.699), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.496, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a102.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.190, -3.189, 0.664), Ang = Angle(0.376, -0.059, 0.001), Lens = { Attachment = "lens", W = 1.381, H = 1.028 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 12.524 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a102.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.211, -4.343, 0.539), Ang = Angle(0.376, -0.059, 0.001), Lens = { Attachment = "lens", Radius = 0.311 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 4.054 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a108.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.205, -3.011, 0.660), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.548, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
    iwp_susat = { Model = "models/weapons/iwp/attachments/susat_a99.mdl", Bodygroups = { mount = 4 }, Sights = { { Name = "SUSAT", Zoom = 1.1, Pos = Vector(-3.180, -5.144, 0.544), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.443, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_susat", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_susat.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_wpn_launcher_shell", Show = { "^glsetup_reload" } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_3" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 900

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/l85/muzzle_sa80_stereo.ogg", "iwp/shots/l85/muzzle_sa80_stereo1.ogg", "iwp/shots/l85/muzzle_sa80_stereo2.ogg", "iwp/shots/l85/muzzle_sa80_stereo3.ogg", "iwp/shots/l85/muzzle_sa80_stereo4.ogg", "iwp/shots/l85/muzzle_sa80_stereo5.ogg", "iwp/shots/l85/muzzle_sa80_stereo6.ogg" },
    ShotTail              = { "iwp/tails/l85/muzzle_sa80_stereo.ogg", "iwp/tails/l85/muzzle_sa80_stereo1.ogg", "iwp/tails/l85/muzzle_sa80_stereo2.ogg", "iwp/tails/l85/muzzle_sa80_stereo3.ogg", "iwp/tails/l85/muzzle_sa80_stereo4.ogg", "iwp/tails/l85/muzzle_sa80_stereo5.ogg", "iwp/tails/l85/muzzle_sa80_stereo6.ogg" },
    CloseIndoor           = { "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo.ogg", "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo1.ogg", "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo2.ogg", "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo3.ogg", "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo4.ogg", "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo5.ogg", "iwp/shots/l85/indoor/stereo/muzzle_sa80_indoor_stereo6.ogg" },
    ShotTailIndoor        = { "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo.ogg", "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo1.ogg", "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo2.ogg", "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo3.ogg", "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo4.ogg", "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo5.ogg", "iwp/tails/l85/indoor/stereo/muzzle_sa80_indoor_stereo6.ogg" },
    CloseSuppressed       = { "iwp/shots/l85/silencer_sa80_stereo.ogg", "iwp/shots/l85/silencer_sa80_stereo1.ogg", "iwp/shots/l85/silencer_sa80_stereo2.ogg", "iwp/shots/l85/silencer_sa80_stereo3.ogg", "iwp/shots/l85/silencer_sa80_stereo4.ogg", "iwp/shots/l85/silencer_sa80_stereo5.ogg", "iwp/shots/l85/silencer_sa80_stereo6.ogg" },
    ShotTailSuppressed    = { "iwp/tails/l85/silencer_sa80_stereo.ogg", "iwp/tails/l85/silencer_sa80_stereo1.ogg", "iwp/tails/l85/silencer_sa80_stereo2.ogg", "iwp/tails/l85/silencer_sa80_stereo3.ogg", "iwp/tails/l85/silencer_sa80_stereo4.ogg", "iwp/tails/l85/silencer_sa80_stereo5.ogg", "iwp/tails/l85/silencer_sa80_stereo6.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo.ogg", "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo1.ogg", "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo2.ogg", "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo3.ogg", "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo4.ogg", "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo5.ogg", "iwp/shots/l85/indoor/stereo/silencer_sa80_indoor_stereo6.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo.ogg", "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo1.ogg", "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo2.ogg", "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo3.ogg", "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo4.ogg", "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo5.ogg", "iwp/tails/l85/indoor/stereo/silencer_sa80_indoor_stereo6.ogg" },
    Distant               = { "iwp/l85/mono/sa80_muzzle_mono_distant.ogg", "iwp/l85/mono/sa80_muzzle_mono_distant1.ogg", "iwp/l85/mono/sa80_muzzle_mono_distant2.ogg", "iwp/l85/mono/sa80_muzzle_mono_distant3.ogg", "iwp/l85/mono/sa80_muzzle_mono_distant4.ogg", "iwp/l85/mono/sa80_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/m4/m4_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.l85a2.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_slmp.ogg" })
sound.Add({ name = "IWP.l85a2.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/l85/l85_empty.ogg" })
sound.Add({ name = "IWP.l85a2.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/m203_shoot_stereo.ogg" })
sound.Add({ name = "IWP.l85a2.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_gl_deactivate.ogg" })
sound.Add({ name = "IWP.l85a2.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_gl_activate.ogg" })
sound.Add({ name = "IWP.l85a2.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/l85/l85_gl_reload.ogg", "iwp/l85/l85_gl_reload1.ogg", "iwp/l85/l85_gl_reload2.ogg" } })
sound.Add({ name = "IWP.l85a2.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_slmp.ogg" })
sound.Add({ name = "IWP.l85a2.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_misfire.ogg" })
sound.Add({ name = "IWP.l85a2.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_reload.ogg" })
sound.Add({ name = "IWP.l85a2.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_reload_empty.ogg" })
sound.Add({ name = "IWP.l85a2.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
