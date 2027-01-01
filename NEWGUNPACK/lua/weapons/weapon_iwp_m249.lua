AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "FN M249 SAW"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: NWI, reloads anims: NWI, draw, hide anims: Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Machine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_m249.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_m249.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 277

SWEP.Primary.ClipSize       = 200
SWEP.Primary.DefaultClip    = 200
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 800
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.m249.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = false
SWEP.FireModes              = { "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.m249.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BeltLinkBones          = 2

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.99, 4.19, 1.06), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.202, -3.193, 1.567), Ang = Angle(0.181, -0.069, -0.002), Zoom = 1.15 },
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

    Pivot          = Vector(3.20, 7.5, -4.5),
    AimPivot       = Vector(3.20, 5.5, -3.5),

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
            iwp_ac10632 = { Bone = "b_wpn_lid", Pos = Vector(3.070, -0.008, 2.074), Ang = Angle(-0.001, -90.000, -0.001) },
            iwp_acog = { Bone = "b_wpn_lid", Pos = Vector(8.339, 0.015, 2.135), Ang = Angle(-0.000, -90.000, 0.000) },
            iwp_eot = { Bone = "b_wpn_lid", Pos = Vector(5.095, -0.008, 2.158), Ang = Angle(-0.000, -90.000, 0.000) },
            iwp_microt1 = { Bone = "b_wpn_lid", Pos = Vector(3.509, 0.007, 2.242), Ang = Angle(-0.001, -90.000, -0.000) },
            iwp_specter = { Bone = "b_wpn_lid", Pos = Vector(8.350, -0.001, 2.264), Ang = Angle(0.000, -90.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.201, -3.193, 0.356), Ang = Angle(0.181, -0.069, -0.002), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 8.303 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a102.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.208, -5.791, 0.337), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.469, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.199, -3.193, 0.278), Ang = Angle(0.181, -0.069, -0.002), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 9.075 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a99.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.216, -3.193, 0.189), Ang = Angle(0.181, -0.069, -0.002), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.447 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a108.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.192, -4.482, 0.208), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.548, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet1", "b_wpn_ammo1", "b_wpn_bullet2", "b_wpn_ammo2", "b_wpn_bullet3", "b_wpn_ammo3", "b_wpn_ammo4", "b_wpn_bullet4", "b_wpn_ammo5", "b_wpn_bullet5", "b_wpn_ammo6", "b_wpn_bullet6", "b_wpn_ammo7", "b_wpn_bullet7", "b_wpn_ammo8", "b_wpn_bullet8", "b_wpn_ammo9", "b_wpn_bullet9", "b_wpn_ammo10", "b_wpn_bullet10", "b_wpn_ammo11", "b_wpn_bullet11", "b_wpn_ammo12", "b_wpn_bullet12", "b_wpn_bullet13", "b_wpn_ammo13" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_minimi" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 866

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/m249/muzzle_m249_stereo.ogg", "iwp/shots/m249/muzzle_m249_stereo1.ogg", "iwp/shots/m249/muzzle_m249_stereo2.ogg", "iwp/shots/m249/muzzle_m249_stereo3.ogg", "iwp/shots/m249/muzzle_m249_stereo4.ogg", "iwp/shots/m249/muzzle_m249_stereo5.ogg", "iwp/shots/m249/muzzle_m249_stereo6.ogg", "iwp/shots/m249/muzzle_m249_stereo7.ogg" },
    ShotTail              = { "iwp/tails/m249/muzzle_m249_stereo.ogg", "iwp/tails/m249/muzzle_m249_stereo1.ogg", "iwp/tails/m249/muzzle_m249_stereo2.ogg", "iwp/tails/m249/muzzle_m249_stereo3.ogg", "iwp/tails/m249/muzzle_m249_stereo4.ogg", "iwp/tails/m249/muzzle_m249_stereo5.ogg", "iwp/tails/m249/muzzle_m249_stereo6.ogg", "iwp/tails/m249/muzzle_m249_stereo7.ogg" },
    CloseIndoor           = { "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo1.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo2.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo3.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo4.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo5.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo6.ogg", "iwp/shots/m249/indoor/stereo/muzzle_m249_indoor_stereo7.ogg" },
    ShotTailIndoor        = { "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo1.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo2.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo3.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo4.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo5.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo6.ogg", "iwp/tails/m249/indoor/stereo/muzzle_m249_indoor_stereo7.ogg" },
    CloseSuppressed       = { "iwp/shots/m249/silencer_m249_stereo.ogg", "iwp/shots/m249/silencer_m249_stereo1.ogg", "iwp/shots/m249/silencer_m249_stereo2.ogg", "iwp/shots/m249/silencer_m249_stereo3.ogg", "iwp/shots/m249/silencer_m249_stereo4.ogg", "iwp/shots/m249/silencer_m249_stereo5.ogg", "iwp/shots/m249/silencer_m249_stereo6.ogg", "iwp/shots/m249/silencer_m249_stereo7.ogg", "iwp/shots/m249/silencer_m249_stereo8.ogg" },
    ShotTailSuppressed    = { "iwp/tails/m249/silencer_m249_stereo.ogg", "iwp/tails/m249/silencer_m249_stereo1.ogg", "iwp/tails/m249/silencer_m249_stereo2.ogg", "iwp/tails/m249/silencer_m249_stereo3.ogg", "iwp/tails/m249/silencer_m249_stereo4.ogg", "iwp/tails/m249/silencer_m249_stereo5.ogg", "iwp/tails/m249/silencer_m249_stereo6.ogg", "iwp/tails/m249/silencer_m249_stereo7.ogg", "iwp/tails/m249/silencer_m249_stereo8.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo1.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo2.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo3.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo4.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo5.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo6.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo7.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo8.ogg", "iwp/shots/m249/indoor/stereo/silencer_m249_indoor_stereo9.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo1.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo2.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo3.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo4.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo5.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo6.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo7.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo8.ogg", "iwp/tails/m249/indoor/stereo/silencer_m249_indoor_stereo9.ogg" },
    Distant               = { "iwp/m249/muzzle_m249_mono_distant.ogg", "iwp/m249/muzzle_m249_mono_distant1.ogg", "iwp/m249/muzzle_m249_mono_distant2.ogg", "iwp/m249/muzzle_m249_mono_distant3.ogg", "iwp/m249/muzzle_m249_mono_distant4.ogg", "iwp/m249/muzzle_m249_mono_distant5.ogg" },
    LastCloseSuppressed   = { "iwp/shots/m249/silencer_m249_stereo_last.ogg" },
    LastCloseSuppressedIndoor = { "iwp/shots/m249/silencer_m249_stereo_last.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.m249.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m249/m249_draw.ogg" })
sound.Add({ name = "IWP.m249.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/m249/m249_empty.ogg" })
sound.Add({ name = "IWP.m249.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m249/m249_holster.ogg" })
sound.Add({ name = "IWP.m249.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m249/m249_misfire.ogg" })
sound.Add({ name = "IWP.m249.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m249/m249_reload.ogg" })
sound.Add({ name = "IWP.m249.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/m249/m249_reload_empty.ogg" })
sound.Add({ name = "IWP.m249.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
