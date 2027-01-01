AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Steyr AUG A3"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: NWI, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_auga3.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_auga3.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 208

SWEP.Primary.ClipSize       = 42
SWEP.Primary.DefaultClip    = 42
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 720
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.auga3.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "burst", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.auga3.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.14, 11.81, 1.97), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.006, -3.175, 0.693), Ang = Angle(0.003, -0.000, -0.000), Zoom = 1.15 },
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

    Pivot          = Vector(3.01, 7.5, -4.5),
    AimPivot       = Vector(3.01, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 3.7,
    SemiPitch      = 2.8,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 1.9,
    Roll           = 1.9,
    Yaw            = 0.85,
    FlipChance     = 0.55,
    Side           = 0.7,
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
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.006, -2.597, 3.007), Ang = Angle(-0.002, 0.001, -0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.016, 1.346, 3.081), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.009, -1.316, 3.127), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.002, -2.815, 3.175), Ang = Angle(-0.000, 0.000, 0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.004, 1.283, 3.180), Ang = Angle(0.001, 0.000, -0.001) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a87.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.007, -4.476, 0.743), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.668 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 8.989 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a93.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.029, -6.591, 0.670), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.428, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a93.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.005, -4.656, 0.623), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.259, H = 0.937 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 10.228 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a90.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.016, -3.883, 0.575), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.274 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.378 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a96.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.017, -5.712, 0.570), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.487, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet", "b_wpn_bullet1" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_famas" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 920

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/aug/aug_muzzle_stereo.ogg", "iwp/shots/aug/aug_muzzle_stereo1.ogg", "iwp/shots/aug/aug_muzzle_stereo2.ogg", "iwp/shots/aug/aug_muzzle_stereo3.ogg", "iwp/shots/aug/aug_muzzle_stereo4.ogg", "iwp/shots/aug/aug_muzzle_stereo5.ogg", "iwp/shots/aug/aug_muzzle_stereo6.ogg" },
    ShotTail              = { "iwp/tails/aug/aug_muzzle_stereo.ogg", "iwp/tails/aug/aug_muzzle_stereo1.ogg", "iwp/tails/aug/aug_muzzle_stereo2.ogg", "iwp/tails/aug/aug_muzzle_stereo3.ogg", "iwp/tails/aug/aug_muzzle_stereo4.ogg", "iwp/tails/aug/aug_muzzle_stereo5.ogg", "iwp/tails/aug/aug_muzzle_stereo6.ogg" },
    CloseIndoor           = { "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo.ogg", "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo1.ogg", "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo2.ogg", "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo3.ogg", "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo4.ogg", "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo5.ogg", "iwp/shots/aug/indoor/stereo/aug_muzzle_indoor_stereo6.ogg" },
    ShotTailIndoor        = { "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo.ogg", "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo1.ogg", "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo2.ogg", "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo3.ogg", "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo4.ogg", "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo5.ogg", "iwp/tails/aug/indoor/stereo/aug_muzzle_indoor_stereo6.ogg" },
    CloseSuppressed       = { "iwp/shots/aug/aug_silencer_stereo.ogg", "iwp/shots/aug/aug_silencer_stereo1.ogg", "iwp/shots/aug/aug_silencer_stereo2.ogg", "iwp/shots/aug/aug_silencer_stereo3.ogg", "iwp/shots/aug/aug_silencer_stereo4.ogg", "iwp/shots/aug/aug_silencer_stereo5.ogg", "iwp/shots/aug/aug_silencer_stereo6.ogg" },
    ShotTailSuppressed    = { "iwp/tails/aug/aug_silencer_stereo.ogg", "iwp/tails/aug/aug_silencer_stereo1.ogg", "iwp/tails/aug/aug_silencer_stereo2.ogg", "iwp/tails/aug/aug_silencer_stereo3.ogg", "iwp/tails/aug/aug_silencer_stereo4.ogg", "iwp/tails/aug/aug_silencer_stereo5.ogg", "iwp/tails/aug/aug_silencer_stereo6.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo.ogg", "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo1.ogg", "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo2.ogg", "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo3.ogg", "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo4.ogg", "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo5.ogg", "iwp/shots/aug/indoor/stereo/aug_silencer_indoor_stereo6.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo.ogg", "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo1.ogg", "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo2.ogg", "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo3.ogg", "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo4.ogg", "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo5.ogg", "iwp/tails/aug/indoor/stereo/aug_silencer_indoor_stereo6.ogg" },
    Distant               = { "iwp/aug/aug_muzzle_mono_distant.ogg", "iwp/aug/aug_muzzle_mono_distant1.ogg", "iwp/aug/aug_muzzle_mono_distant2.ogg", "iwp/aug/aug_muzzle_mono_distant3.ogg", "iwp/aug/aug_muzzle_mono_distant4.ogg", "iwp/aug/aug_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/m4/m4_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.auga3.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_afgmr.ogg" })
sound.Add({ name = "IWP.auga3.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/aug/aug_empty.ogg" })
sound.Add({ name = "IWP.auga3.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_afgmr.ogg" })
sound.Add({ name = "IWP.auga3.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/aug/aug_misfire.ogg" })
sound.Add({ name = "IWP.auga3.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/aug/aug_reload.ogg" })
sound.Add({ name = "IWP.auga3.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/aug/aug_a3_reload_empty.ogg" })
sound.Add({ name = "IWP.auga3.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/aug/aug_firemode.ogg", "iwp/aug/aug_firemode1.ogg", "iwp/aug/aug_firemode2.ogg" } })
