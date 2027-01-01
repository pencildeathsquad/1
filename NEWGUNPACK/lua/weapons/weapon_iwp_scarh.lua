AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "FN SCAR-H"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Battle Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_scarh.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_scarh.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 225

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 72
SWEP.Primary.Spread         = 0.005
SWEP.Primary.RPM            = 625
SWEP.Primary.Recoil         = 1.4
SWEP.Primary.DryFireSound   = "IWP.scarh.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.scarh.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.16, 0.19, 5.03), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.933, -3.061, 0.355), Ang = Angle(-0.129, 0.017, 0.000), Zoom = 1.15 },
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

    Pivot          = Vector(2.94, 7.5, -4.5),
    AimPivot       = Vector(2.94, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.0,
    SemiPitch      = 3.0,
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

SWEP.Bodygroups = { gl = 0, supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.016, 2.038, 4.952), Ang = Angle(-0.002, -0.000, -0.001) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.020, 7.010, 5.045), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(-0.006, 3.122, 5.071), Ang = Angle(0.000, 0.001, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.013, 1.861, 5.147), Ang = Angle(-0.001, -0.000, 0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.021, 6.237, 5.127), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato_762" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_scarh_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a93.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.955, -2.761, 0.508), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", Radius = 0.714 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.388 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a99.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.953, -3.941, 0.423), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", Radius = 0.455, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.943, -3.842, 0.391), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", W = 1.300, H = 0.967 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 11.368 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.951, -2.649, 0.314), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", Radius = 0.293 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.732 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a102.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.955, -3.718, 0.340), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", Radius = 0.517, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo1", "b_wpn_ammo2" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_mag30", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 }, ["^gl_reload$"] = { 0.69231, 0.70192 }, ["^gl_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo1", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 }, ["^gl_reload$"] = { 0.69231, 0.70192 }, ["^gl_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo2", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 }, ["^gl_reload$"] = { 0.69231, 0.70192 }, ["^gl_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_mag30_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 }, ["^gl_reload$"] = { 0, 0.70192 }, ["^gl_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo1_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 }, ["^gl_reload$"] = { 0, 0.70192 }, ["^gl_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo2_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 }, ["^gl_reload$"] = { 0, 0.70192 }, ["^gl_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_wpn_launcher_shell", Show = { "^glsetup_reload" } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_g3" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x51"
SWEP.MuzzleVelocity         = 710

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/scar/scar_muzzle_stereo.ogg", "iwp/shots/scar/scar_muzzle_stereo1.ogg", "iwp/shots/scar/scar_muzzle_stereo10.ogg", "iwp/shots/scar/scar_muzzle_stereo2.ogg", "iwp/shots/scar/scar_muzzle_stereo3.ogg", "iwp/shots/scar/scar_muzzle_stereo4.ogg", "iwp/shots/scar/scar_muzzle_stereo5.ogg", "iwp/shots/scar/scar_muzzle_stereo6.ogg", "iwp/shots/scar/scar_muzzle_stereo7.ogg", "iwp/shots/scar/scar_muzzle_stereo8.ogg", "iwp/shots/scar/scar_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/scar/scar_muzzle_stereo.ogg", "iwp/tails/scar/scar_muzzle_stereo1.ogg", "iwp/tails/scar/scar_muzzle_stereo10.ogg", "iwp/tails/scar/scar_muzzle_stereo2.ogg", "iwp/tails/scar/scar_muzzle_stereo3.ogg", "iwp/tails/scar/scar_muzzle_stereo4.ogg", "iwp/tails/scar/scar_muzzle_stereo5.ogg", "iwp/tails/scar/scar_muzzle_stereo6.ogg", "iwp/tails/scar/scar_muzzle_stereo7.ogg", "iwp/tails/scar/scar_muzzle_stereo8.ogg", "iwp/tails/scar/scar_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/scar/indoor/stereo/scar_muzzle_indoor_stereo.ogg", "iwp/shots/scar/indoor/stereo/scar_muzzle_indoor_stereo1.ogg", "iwp/shots/scar/indoor/stereo/scar_muzzle_indoor_stereo2.ogg", "iwp/shots/scar/indoor/stereo/scar_muzzle_indoor_stereo3.ogg", "iwp/shots/scar/indoor/stereo/scar_muzzle_indoor_stereo4.ogg", "iwp/shots/scar/indoor/stereo/scar_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/scar/indoor/stereo/scar_muzzle_indoor_stereo.ogg", "iwp/tails/scar/indoor/stereo/scar_muzzle_indoor_stereo1.ogg", "iwp/tails/scar/indoor/stereo/scar_muzzle_indoor_stereo2.ogg", "iwp/tails/scar/indoor/stereo/scar_muzzle_indoor_stereo3.ogg", "iwp/tails/scar/indoor/stereo/scar_muzzle_indoor_stereo4.ogg", "iwp/tails/scar/indoor/stereo/scar_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/scar/scar_silencer_stereo.ogg", "iwp/shots/scar/scar_silencer_stereo1.ogg", "iwp/shots/scar/scar_silencer_stereo2.ogg", "iwp/shots/scar/scar_silencer_stereo3.ogg", "iwp/shots/scar/scar_silencer_stereo4.ogg", "iwp/shots/scar/scar_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/scar/scar_silencer_stereo.ogg", "iwp/tails/scar/scar_silencer_stereo1.ogg", "iwp/tails/scar/scar_silencer_stereo2.ogg", "iwp/tails/scar/scar_silencer_stereo3.ogg", "iwp/tails/scar/scar_silencer_stereo4.ogg", "iwp/tails/scar/scar_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/scar/indoor/stereo/scar_silencer_indoor_stereo.ogg", "iwp/shots/scar/indoor/stereo/scar_silencer_indoor_stereo1.ogg", "iwp/shots/scar/indoor/stereo/scar_silencer_indoor_stereo2.ogg", "iwp/shots/scar/indoor/stereo/scar_silencer_indoor_stereo3.ogg", "iwp/shots/scar/indoor/stereo/scar_silencer_indoor_stereo4.ogg", "iwp/shots/scar/indoor/stereo/scar_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/scar/indoor/stereo/scar_silencer_indoor_stereo.ogg", "iwp/tails/scar/indoor/stereo/scar_silencer_indoor_stereo1.ogg", "iwp/tails/scar/indoor/stereo/scar_silencer_indoor_stereo2.ogg", "iwp/tails/scar/indoor/stereo/scar_silencer_indoor_stereo3.ogg", "iwp/tails/scar/indoor/stereo/scar_silencer_indoor_stereo4.ogg", "iwp/tails/scar/indoor/stereo/scar_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/scar/scar_muzzle_mono_distant.ogg", "iwp/scar/scar_muzzle_mono_distant1.ogg", "iwp/scar/scar_muzzle_mono_distant2.ogg", "iwp/scar/scar_muzzle_mono_distant3.ogg", "iwp/scar/scar_muzzle_mono_distant4.ogg", "iwp/scar/scar_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/scar/scar_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.scarh.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_a.ogg" })
sound.Add({ name = "IWP.scarh.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/scar/scar_empty.ogg" })
sound.Add({ name = "IWP.scarh.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/m203_shoot_stereo.ogg" })
sound.Add({ name = "IWP.scarh.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m203/m203_deactivate.ogg" })
sound.Add({ name = "IWP.scarh.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m203/m203_activate.ogg" })
sound.Add({ name = "IWP.scarh.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m203/m203_reload.ogg" })
sound.Add({ name = "IWP.scarh.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_a.ogg" })
sound.Add({ name = "IWP.scarh.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/scar/scar_misfire.ogg" })
sound.Add({ name = "IWP.scarh.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/scar/scar_reload.ogg" })
sound.Add({ name = "IWP.scarh.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/scar/scar_reload_empty.ogg" })
sound.Add({ name = "IWP.scarh.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
