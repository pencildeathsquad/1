AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "FN F2000 Tactical"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Hired Ops, reloads anims: VOIN, on and off launcher anims: VOIN, Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_f2000t.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_f2000t.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 210

SWEP.Primary.ClipSize       = 40
SWEP.Primary.DefaultClip    = 40
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 850
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.f2000t.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.f2000t.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.44, -24.02, 2.76), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.886, -4.466, 1.076), Ang = Angle(-0.025, -0.057, -0.000), Zoom = 1.15 },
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

    Pivot          = Vector(2.89, 7.5, -4.5),
    AimPivot       = Vector(2.89, 5.5, -3.5),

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
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.009, -3.304, 3.857), Ang = Angle(-0.000, 0.000, -0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.012, 1.626, 3.925), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.008, -1.618, 3.910), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.003, -2.634, 4.046), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.011, 1.465, 4.057), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_f2000t_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.882, -4.947, 0.480), Ang = Angle(-0.025, -0.057, -0.000), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.197 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a105.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.898, -6.710, 0.410), Ang = Angle(-0.025, -0.057, -0.000), Lens = { Attachment = "lens", Radius = 0.483, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.881, -4.741, 0.425), Ang = Angle(-0.025, -0.057, -0.000), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.613 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a102.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.893, -3.921, 0.291), Ang = Angle(-0.025, -0.057, -0.000), Lens = { Attachment = "lens", Radius = 0.311 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.633 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a111.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.897, -5.629, 0.277), Ang = Angle(-0.025, -0.057, -0.000), Lens = { Attachment = "lens", Radius = 0.563, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet", "b_wpn_bullet1" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_wpn_launcher_shell", Show = { "^glsetup_reload" } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_famas" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 900

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/fn2000/muzzle_fn2000_stereo.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo1.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo2.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo3.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo4.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo5.ogg" },
    ShotTail              = { "iwp/tails/fn2000/muzzle_fn2000_stereo.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo1.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo2.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo3.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo4.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo1.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo2.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo3.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo4.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo1.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo2.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo3.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo4.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/fn2000/silencer_fn2000_stereo.ogg", "iwp/shots/fn2000/silencer_fn2000_stereo1.ogg", "iwp/shots/fn2000/silencer_fn2000_stereo2.ogg" },
    ShotTailSuppressed    = { "iwp/tails/fn2000/silencer_fn2000_stereo.ogg", "iwp/tails/fn2000/silencer_fn2000_stereo1.ogg", "iwp/tails/fn2000/silencer_fn2000_stereo2.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo.ogg", "iwp/shots/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo1.ogg", "iwp/shots/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo2.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo.ogg", "iwp/tails/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo1.ogg", "iwp/tails/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo2.ogg" },
    Distant               = { "iwp/aug/aug_muzzle_mono_distant.ogg", "iwp/aug/aug_muzzle_mono_distant1.ogg", "iwp/aug/aug_muzzle_mono_distant2.ogg", "iwp/aug/aug_muzzle_mono_distant3.ogg", "iwp/aug/aug_muzzle_mono_distant4.ogg", "iwp/aug/aug_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.f2000t.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_afgmr.ogg" })
sound.Add({ name = "IWP.f2000t.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_empty.ogg" })
sound.Add({ name = "IWP.f2000t.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/m203_shoot_stereo.ogg" })
sound.Add({ name = "IWP.f2000t.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_gl_deactivate.ogg" })
sound.Add({ name = "IWP.f2000t.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_gl_activate.ogg" })
sound.Add({ name = "IWP.f2000t.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_gl_reload.ogg" })
sound.Add({ name = "IWP.f2000t.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_afgmr.ogg" })
sound.Add({ name = "IWP.f2000t.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_misfire.ogg" })
sound.Add({ name = "IWP.f2000t.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_reload.ogg" })
sound.Add({ name = "IWP.f2000t.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_reload_empty.ogg" })
sound.Add({ name = "IWP.f2000t.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_firemode.ogg" })
