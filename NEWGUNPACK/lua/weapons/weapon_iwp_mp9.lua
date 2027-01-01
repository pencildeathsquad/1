AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "BT MP9"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads, misfire anims: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Submachine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_mp9.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_mp9.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "smg"
SWEP.Slot           = 2
SWEP.SlotPos        = 229

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 36
SWEP.Primary.Spread         = 0.012
SWEP.Primary.RPM            = 1100
SWEP.Primary.Recoil         = 0.6
SWEP.Primary.DryFireSound   = "IWP.mp9.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.mp9.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-1.15, 0.26, 4.06), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.956, -2.958, 1.391), Ang = Angle(0.204, -0.072, 0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.26
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(2.96, 7.5, -4.5),
    AimPivot       = Vector(2.96, 5.5, -3.5),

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

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(0.006, -1.504, 3.659), Ang = Angle(0.007, 0.001, 0.002) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.008, -0.017, 3.791), Ang = Angle(0.000, 0.000, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.005, -1.379, 3.846), Ang = Angle(0.000, -0.002, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_mp9" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a90.mdl", Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.963, -3.044, 0.339), Ang = Angle(0.204, -0.072, 0.000), Lens = { Attachment = "lens", Radius = 0.691 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 7.436 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a96.mdl", Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.959, -3.044, 0.211), Ang = Angle(0.204, -0.072, 0.000), Lens = { Attachment = "lens", W = 1.300, H = 0.967 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 8.130 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a93.mdl", Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.974, -3.044, 0.152), Ang = Angle(0.204, -0.072, 0.000), Lens = { Attachment = "lens", Radius = 0.284 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.092 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullets" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_mp5" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x19"
SWEP.MuzzleVelocity         = 400

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/mp9/muzzle_mp9_stereo.ogg", "iwp/shots/mp9/muzzle_mp9_stereo1.ogg", "iwp/shots/mp9/muzzle_mp9_stereo2.ogg", "iwp/shots/mp9/muzzle_mp9_stereo3.ogg", "iwp/shots/mp9/muzzle_mp9_stereo4.ogg", "iwp/shots/mp9/muzzle_mp9_stereo5.ogg" },
    ShotTail              = { "iwp/tails/mp9/muzzle_mp9_stereo.ogg", "iwp/tails/mp9/muzzle_mp9_stereo1.ogg", "iwp/tails/mp9/muzzle_mp9_stereo2.ogg", "iwp/tails/mp9/muzzle_mp9_stereo3.ogg", "iwp/tails/mp9/muzzle_mp9_stereo4.ogg", "iwp/tails/mp9/muzzle_mp9_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/mp9/indoor/stereo/muzzle_mp9_indoor_stereo.ogg", "iwp/shots/mp9/indoor/stereo/muzzle_mp9_indoor_stereo1.ogg", "iwp/shots/mp9/indoor/stereo/muzzle_mp9_indoor_stereo2.ogg", "iwp/shots/mp9/indoor/stereo/muzzle_mp9_indoor_stereo3.ogg", "iwp/shots/mp9/indoor/stereo/muzzle_mp9_indoor_stereo4.ogg", "iwp/shots/mp9/indoor/stereo/muzzle_mp9_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/mp9/indoor/stereo/muzzle_mp9_indoor_stereo.ogg", "iwp/tails/mp9/indoor/stereo/muzzle_mp9_indoor_stereo1.ogg", "iwp/tails/mp9/indoor/stereo/muzzle_mp9_indoor_stereo2.ogg", "iwp/tails/mp9/indoor/stereo/muzzle_mp9_indoor_stereo3.ogg", "iwp/tails/mp9/indoor/stereo/muzzle_mp9_indoor_stereo4.ogg", "iwp/tails/mp9/indoor/stereo/muzzle_mp9_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/mp9/silencer_mp9_stereo.ogg", "iwp/shots/mp9/silencer_mp9_stereo1.ogg", "iwp/shots/mp9/silencer_mp9_stereo2.ogg", "iwp/shots/mp9/silencer_mp9_stereo3.ogg", "iwp/shots/mp9/silencer_mp9_stereo4.ogg", "iwp/shots/mp9/silencer_mp9_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/mp9/silencer_mp9_stereo.ogg", "iwp/tails/mp9/silencer_mp9_stereo1.ogg", "iwp/tails/mp9/silencer_mp9_stereo2.ogg", "iwp/tails/mp9/silencer_mp9_stereo3.ogg", "iwp/tails/mp9/silencer_mp9_stereo4.ogg", "iwp/tails/mp9/silencer_mp9_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/mp9/indoor/stereo/silencer_mp9_indoor_stereo.ogg", "iwp/shots/mp9/indoor/stereo/silencer_mp9_indoor_stereo1.ogg", "iwp/shots/mp9/indoor/stereo/silencer_mp9_indoor_stereo2.ogg", "iwp/shots/mp9/indoor/stereo/silencer_mp9_indoor_stereo3.ogg", "iwp/shots/mp9/indoor/stereo/silencer_mp9_indoor_stereo4.ogg", "iwp/shots/mp9/indoor/stereo/silencer_mp9_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/mp9/indoor/stereo/silencer_mp9_indoor_stereo.ogg", "iwp/tails/mp9/indoor/stereo/silencer_mp9_indoor_stereo1.ogg", "iwp/tails/mp9/indoor/stereo/silencer_mp9_indoor_stereo2.ogg", "iwp/tails/mp9/indoor/stereo/silencer_mp9_indoor_stereo3.ogg", "iwp/tails/mp9/indoor/stereo/silencer_mp9_indoor_stereo4.ogg", "iwp/tails/mp9/indoor/stereo/silencer_mp9_indoor_stereo5.ogg" },
    Distant               = { "iwp/mp9/muzzle_mp9_mono_distant.ogg", "iwp/mp9/muzzle_mp9_mono_distant1.ogg", "iwp/mp9/muzzle_mp9_mono_distant2.ogg" },
    LastClick             = { "iwp/mp9/mp9_click.ogg" },
    LastClickIndoor       = { "iwp/mp9/mp9_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.mp9.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bvsm.ogg" })
sound.Add({ name = "IWP.mp9.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/mp9/mp9_empty.ogg" })
sound.Add({ name = "IWP.mp9.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bvsm.ogg" })
sound.Add({ name = "IWP.mp9.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp9/mp9_misfire.ogg" })
sound.Add({ name = "IWP.mp9.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp9/mp9_reload.ogg" })
sound.Add({ name = "IWP.mp9.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mp9/mp9_reload_empty.ogg" })
sound.Add({ name = "IWP.mp9.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
