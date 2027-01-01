AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SIG SG 552 Commando"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: NWI, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_sg552.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_sg552.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 218

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 725
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.sg552.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "burst", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.sg552.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.19, -1.90, 5.14), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.031, -2.558, 1.272), Ang = Angle(0.417, -0.014, -0.001), Zoom = 1.15 },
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

SWEP.Bodygroups = { supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.004, 0.561, 4.142), Ang = Angle(-0.001, 0.000, -0.000) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.015, 4.214, 4.219), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.007, 2.101, 4.225), Ang = Angle(-0.000, 0.000, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.004, -0.869, 4.301), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.007, 3.939, 4.276), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a90.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.026, -3.777, 0.796), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.691 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.421 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.045, -6.058, 0.718), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.441, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a93.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.023, -3.781, 0.713), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.259, H = 0.937 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 10.516 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a93.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.033, -3.588, 0.637), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.284 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.247 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a96.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.036, -5.307, 0.661), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.487, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo1", "b_wpn_ammo2", "b_wpn_ammo3" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_mag30", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo1", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo2", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo3", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_mag30_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo1_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo2_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo3_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_3" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 730

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/sig550/sig552_muzzle_shoot_stereo.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo1.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo10.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo2.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo3.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo4.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo5.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo6.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo7.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo8.ogg", "iwp/shots/sig550/sig552_muzzle_shoot_stereo9.ogg" },
    ShotTail              = { "iwp/tails/sig550/sig552_muzzle_shoot_stereo.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo1.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo10.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo2.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo3.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo4.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo5.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo6.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo7.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo8.ogg", "iwp/tails/sig550/sig552_muzzle_shoot_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo1.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo10.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo2.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo3.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo4.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo5.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo6.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo7.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo8.ogg", "iwp/shots/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo1.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo10.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo2.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo3.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo4.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo5.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo6.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo7.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo8.ogg", "iwp/tails/sig550/indoor/stereo/sig552_muzzle_shoot_indoor_stereo9.ogg" },
    CloseSuppressed       = { "iwp/shots/galil/silencer_galil_stereo.ogg", "iwp/shots/galil/silencer_galil_stereo1.ogg", "iwp/shots/galil/silencer_galil_stereo2.ogg", "iwp/shots/galil/silencer_galil_stereo3.ogg", "iwp/shots/galil/silencer_galil_stereo4.ogg", "iwp/shots/galil/silencer_galil_stereo5.ogg", "iwp/shots/galil/silencer_galil_stereo6.ogg" },
    ShotTailSuppressed    = { "iwp/tails/galil/silencer_galil_stereo.ogg", "iwp/tails/galil/silencer_galil_stereo1.ogg", "iwp/tails/galil/silencer_galil_stereo2.ogg", "iwp/tails/galil/silencer_galil_stereo3.ogg", "iwp/tails/galil/silencer_galil_stereo4.ogg", "iwp/tails/galil/silencer_galil_stereo5.ogg", "iwp/tails/galil/silencer_galil_stereo6.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo1.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo2.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo3.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo4.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo5.ogg", "iwp/shots/galil/indoor/stereo/galil_silencer_indoor_stereo6.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo1.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo2.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo3.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo4.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo5.ogg", "iwp/tails/galil/indoor/stereo/galil_silencer_indoor_stereo6.ogg" },
    LastClick             = { "iwp/sa58/sa58_click.ogg" },
    LastClickIndoor       = { "iwp/sa58/sa58_click.ogg" },
    Distant               = { "iwp/sig550/mono/sig550_muzzle_mono_distant.ogg", "iwp/sig550/mono/sig550_muzzle_mono_distant1.ogg", "iwp/sig550/mono/sig550_muzzle_mono_distant2.ogg", "iwp/sig550/mono/sig550_muzzle_mono_distant3.ogg", "iwp/sig550/mono/sig550_muzzle_mono_distant4.ogg", "iwp/sig550/mono/sig550_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.sg552.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_a.ogg" })
sound.Add({ name = "IWP.sg552.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/sig550/sig550_empty.ogg" })
sound.Add({ name = "IWP.sg552.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_a.ogg" })
sound.Add({ name = "IWP.sg552.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sig550/sig550_misfire.ogg" })
sound.Add({ name = "IWP.sg552.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sig550/sig550_reload.ogg" })
sound.Add({ name = "IWP.sg552.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sig550/sig550_reload_empty.ogg" })
sound.Add({ name = "IWP.sg552.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
