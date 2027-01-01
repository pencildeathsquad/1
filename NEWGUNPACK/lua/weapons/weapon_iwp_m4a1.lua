AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "M4A1"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, misfire anim: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_m4a1.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_m4a1.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 217

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 800
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.m4a1.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.m4a1.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-0.86, 1.50, 5.32), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.027, -2.090, 0.642), Ang = Angle(-0.141, -0.000, -0.000), Zoom = 1.15 },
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

    Pivot          = Vector(3.03, 7.5, -4.5),
    AimPivot       = Vector(3.03, 5.5, -3.5),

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

SWEP.Bodygroups = { gl = 0, supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.007, 0.484, 4.400), Ang = Angle(0.005, 0.000, -0.000) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.021, 5.793, 4.468), Ang = Angle(0.000, -0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.007, 2.939, 4.479), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.009, 0.081, 4.564), Ang = Angle(-0.001, 0.000, 0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.004, 5.577, 4.554), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_m4a1_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.022, -2.082, 0.765), Ang = Angle(-0.686, -0.029, -0.000), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.308 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a105.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.044, -3.485, 0.575), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.483, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.021, -2.083, 0.647), Ang = Angle(-0.628, -0.029, -0.000), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 11.123 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.033, -2.090, 0.493), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.550 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a105.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.027, -2.691, 0.490), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.532, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo1" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_mag30", Gone = { ["^base_reload$"] = { 0.67619, 0.68571 }, ["^base_reloadempty$"] = { 0.59167, 0.60000 }, ["^gl_reload$"] = { 0.67619, 0.68571 }, ["^gl_reloadempty$"] = { 0.59167, 0.60000 } } },
    { Bone = "b_wpn_ammo1", Gone = { ["^base_reload$"] = { 0.67619, 0.68571 }, ["^base_reloadempty$"] = { 0.59167, 0.60000 }, ["^gl_reload$"] = { 0.67619, 0.68571 }, ["^gl_reloadempty$"] = { 0.59167, 0.60000 } } },
    { Bone = "b_wpn_mag30_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.68571 }, ["^base_reloadempty$"] = { 0, 0.60000 }, ["^gl_reload$"] = { 0, 0.68571 }, ["^gl_reloadempty$"] = { 0, 0.60000 } } },
    { Bone = "b_wpn_ammo2_1", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.68571 }, ["^base_reloadempty$"] = { 0, 0.60000 }, ["^gl_reload$"] = { 0, 0.68571 }, ["^gl_reloadempty$"] = { 0, 0.60000 } } },
    { Bone = "b_wpn_wpn_launcher_grenade_shell", Show = { "^glsetup_reload" } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_6" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 884

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/m4/m4a1_muzzle_stereo.ogg", "iwp/shots/m4/m4a1_muzzle_stereo1.ogg", "iwp/shots/m4/m4a1_muzzle_stereo2.ogg", "iwp/shots/m4/m4a1_muzzle_stereo3.ogg", "iwp/shots/m4/m4a1_muzzle_stereo4.ogg", "iwp/shots/m4/m4a1_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/m4/m4a1_muzzle_stereo.ogg", "iwp/tails/m4/m4a1_muzzle_stereo1.ogg", "iwp/tails/m4/m4a1_muzzle_stereo2.ogg", "iwp/tails/m4/m4a1_muzzle_stereo3.ogg", "iwp/tails/m4/m4a1_muzzle_stereo4.ogg", "iwp/tails/m4/m4a1_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo1.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo2.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo3.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo4.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo1.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo2.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo3.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo4.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/m4/m4a1_silencer_stereo.ogg", "iwp/shots/m4/m4a1_silencer_stereo1.ogg", "iwp/shots/m4/m4a1_silencer_stereo2.ogg", "iwp/shots/m4/m4a1_silencer_stereo3.ogg", "iwp/shots/m4/m4a1_silencer_stereo4.ogg", "iwp/shots/m4/m4a1_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/m4/m4a1_silencer_stereo.ogg", "iwp/tails/m4/m4a1_silencer_stereo1.ogg", "iwp/tails/m4/m4a1_silencer_stereo2.ogg", "iwp/tails/m4/m4a1_silencer_stereo3.ogg", "iwp/tails/m4/m4a1_silencer_stereo4.ogg", "iwp/tails/m4/m4a1_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo1.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo2.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo3.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo4.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo1.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo2.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo3.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo4.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/m4/m4a1_muzzle_mono_distant.ogg", "iwp/m4/m4a1_muzzle_mono_distant1.ogg", "iwp/m4/m4a1_muzzle_mono_distant2.ogg", "iwp/m4/m4a1_muzzle_mono_distant3.ogg", "iwp/m4/m4a1_muzzle_mono_distant4.ogg", "iwp/m4/m4a1_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/m4/m4_click.ogg" },
    LastClickIndoor       = { "iwp/m4/m4_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.m4a1.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_a.ogg" })
sound.Add({ name = "IWP.m4a1.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/m4/m4_empty.ogg" })
sound.Add({ name = "IWP.m4a1.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/m203_shoot_stereo.ogg" })
sound.Add({ name = "IWP.m4a1.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m203/m203_deactivate.ogg" })
sound.Add({ name = "IWP.m4a1.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m203/m203_activate.ogg" })
sound.Add({ name = "IWP.m4a1.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m203/m203_reload.ogg" })
sound.Add({ name = "IWP.m4a1.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_a.ogg" })
sound.Add({ name = "IWP.m4a1.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m4/m4_misfire.ogg" })
sound.Add({ name = "IWP.m4a1.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m4/m4_reload.ogg" })
sound.Add({ name = "IWP.m4a1.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m4/m4_reload_empty.ogg" })
sound.Add({ name = "IWP.m4a1.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
