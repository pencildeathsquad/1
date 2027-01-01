AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "HK416 A5"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: VOIN, misfire anim: Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_hk416.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_hk416.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 219

SWEP.Primary.ClipSize       = 60
SWEP.Primary.DefaultClip    = 60
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 850
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.hk416.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.hk416.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-0.69, 1.37, 5.32), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.029, -2.086, 0.527), Ang = Angle(-0.270, -0.057, -0.000), Zoom = 1.15 },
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
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.000, 0.102, 4.589), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.024, 5.436, 4.688), Ang = Angle(-0.000, 0.000, 0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(-0.001, 1.512, 4.711), Ang = Angle(-0.000, 0.000, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.014, 0.417, 4.798), Ang = Angle(-0.001, -0.000, -0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.006, 5.449, 4.823), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-3.023, -2.905, 0.469), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.737 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.463 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a102.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-3.047, -3.592, 0.356), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.469, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-3.025, -2.905, 0.342), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 10.220 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-3.037, -2.905, 0.258), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 4.025 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a108.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-3.030, -2.691, 0.221), Ang = Angle(-0.141, -0.000, -0.000), Lens = { Attachment = "lens", Radius = 0.548, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_6" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 897

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/hk416/hk416_muzzle_stereo.ogg", "iwp/shots/hk416/hk416_muzzle_stereo1.ogg", "iwp/shots/hk416/hk416_muzzle_stereo2.ogg", "iwp/shots/hk416/hk416_muzzle_stereo3.ogg", "iwp/shots/hk416/hk416_muzzle_stereo4.ogg", "iwp/shots/hk416/hk416_muzzle_stereo5.ogg", "iwp/shots/hk416/hk416_muzzle_stereo6.ogg", "iwp/shots/hk416/hk416_muzzle_stereo7.ogg" },
    ShotTail              = { "iwp/tails/hk416/hk416_muzzle_stereo.ogg", "iwp/tails/hk416/hk416_muzzle_stereo1.ogg", "iwp/tails/hk416/hk416_muzzle_stereo2.ogg", "iwp/tails/hk416/hk416_muzzle_stereo3.ogg", "iwp/tails/hk416/hk416_muzzle_stereo4.ogg", "iwp/tails/hk416/hk416_muzzle_stereo5.ogg", "iwp/tails/hk416/hk416_muzzle_stereo6.ogg", "iwp/tails/hk416/hk416_muzzle_stereo7.ogg" },
    CloseIndoor           = { "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo1.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo2.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo3.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo4.ogg", "iwp/shots/m4/indoor/stereo/m4a1_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo1.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo2.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo3.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo4.ogg", "iwp/tails/m4/indoor/stereo/m4a1_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/m4/m4a1_silencer_stereo.ogg", "iwp/shots/m4/m4a1_silencer_stereo1.ogg", "iwp/shots/m4/m4a1_silencer_stereo2.ogg", "iwp/shots/m4/m4a1_silencer_stereo3.ogg", "iwp/shots/m4/m4a1_silencer_stereo4.ogg", "iwp/shots/m4/m4a1_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/m4/m4a1_silencer_stereo.ogg", "iwp/tails/m4/m4a1_silencer_stereo1.ogg", "iwp/tails/m4/m4a1_silencer_stereo2.ogg", "iwp/tails/m4/m4a1_silencer_stereo3.ogg", "iwp/tails/m4/m4a1_silencer_stereo4.ogg", "iwp/tails/m4/m4a1_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo1.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo2.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo3.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo4.ogg", "iwp/shots/m4/indoor/stereo/m4a1_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo1.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo2.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo3.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo4.ogg", "iwp/tails/m4/indoor/stereo/m4a1_silencer_indoor_stereo5.ogg" },
    LastClick             = { "iwp/hk416/hk416_click.ogg" },
    LastClickIndoor       = { "iwp/hk416/hk416_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.hk416.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_a.ogg" })
sound.Add({ name = "IWP.hk416.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/m4/m4_empty.ogg" })
sound.Add({ name = "IWP.hk416.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_a.ogg" })
sound.Add({ name = "IWP.hk416.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hk416/hk416_misfire.ogg" })
sound.Add({ name = "IWP.hk416.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hk416/hk416_reload.ogg" })
sound.Add({ name = "IWP.hk416.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hk416/hk416_reload_empty.ogg" })
sound.Add({ name = "IWP.hk416.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
