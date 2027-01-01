AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "RPK-16"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: NWI, VOIN, other anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Machine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_rpk16.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_rpk16.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 281

SWEP.Primary.ClipSize       = 95
SWEP.Primary.DefaultClip    = 95
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 700
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.rpk16.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.rpk16.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.63, -10.06, 1.87), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.080, -2.519, 0.878), Ang = Angle(0.000, 0.000, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.42
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.08, 7.5, -4.5),
    AimPivot       = Vector(3.08, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.2,
    SemiPitch      = 3.1,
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

SWEP.Bodygroups = { supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.011, -3.006, 3.176), Ang = Angle(-0.003, 0.001, 0.000) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.013, 2.868, 3.227), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.011, -1.465, 3.233), Ang = Angle(-0.000, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.012, -2.288, 3.328), Ang = Angle(-0.000, 0.001, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.006, 3.044, 3.342), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_tgp_a" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.070, -2.519, 0.026), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 8.127 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a102.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.094, -4.707, -0.025), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.469, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.070, -2.862, -0.030), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 8.697 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a99.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.094, -2.519, -0.126), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.465 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a108.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.087, -3.497, -0.139), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.548, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_1" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "545x39"
SWEP.MuzzleVelocity         = 930

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/rpk/545/rpk545_shoot_stereo.ogg", "iwp/shots/rpk/545/rpk545_shoot_stereo1.ogg", "iwp/shots/rpk/545/rpk545_shoot_stereo2.ogg", "iwp/shots/rpk/545/rpk545_shoot_stereo3.ogg" },
    ShotTail              = { "iwp/tails/rpk/545/rpk545_shoot_stereo.ogg", "iwp/tails/rpk/545/rpk545_shoot_stereo1.ogg", "iwp/tails/rpk/545/rpk545_shoot_stereo2.ogg", "iwp/tails/rpk/545/rpk545_shoot_stereo3.ogg" },
    CloseIndoor           = { "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo1.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo2.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo3.ogg" },
    ShotTailIndoor        = { "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo1.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo2.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_indoor_stereo3.ogg" },
    CloseSuppressed       = { "iwp/shots/rpk/545/rpk545_shoot_silencer_stereo.ogg", "iwp/shots/rpk/545/rpk545_shoot_silencer_stereo1.ogg", "iwp/shots/rpk/545/rpk545_shoot_silencer_stereo2.ogg", "iwp/shots/rpk/545/rpk545_shoot_silencer_stereo3.ogg", "iwp/shots/rpk/545/rpk545_shoot_silencer_stereo4.ogg", "iwp/shots/rpk/545/rpk545_shoot_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/rpk/545/rpk545_shoot_silencer_stereo.ogg", "iwp/tails/rpk/545/rpk545_shoot_silencer_stereo1.ogg", "iwp/tails/rpk/545/rpk545_shoot_silencer_stereo2.ogg", "iwp/tails/rpk/545/rpk545_shoot_silencer_stereo3.ogg", "iwp/tails/rpk/545/rpk545_shoot_silencer_stereo4.ogg", "iwp/tails/rpk/545/rpk545_shoot_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo1.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo2.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo3.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo4.ogg", "iwp/shots/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo1.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo2.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo3.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo4.ogg", "iwp/tails/rpk/545/indoor/stereo/rpk545_shoot_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/rpk/545/mono/rpk545_shoot_mono_distant.ogg", "iwp/rpk/545/mono/rpk545_shoot_mono_distant1.ogg", "iwp/rpk/545/mono/rpk545_shoot_mono_distant2.ogg", "iwp/rpk/545/mono/rpk545_shoot_mono_distant3.ogg", "iwp/rpk/545/mono/rpk545_shoot_mono_distant4.ogg", "iwp/rpk/545/mono/rpk545_shoot_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.rpk16.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.rpk16.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.rpk16.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.rpk16.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpk/545/rpk16_misfire.ogg" })
sound.Add({ name = "IWP.rpk16.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpk/545/rpk16_reload.ogg" })
sound.Add({ name = "IWP.rpk16.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpk/545/rpk16_reload_empty.ogg" })
sound.Add({ name = "IWP.rpk16.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
