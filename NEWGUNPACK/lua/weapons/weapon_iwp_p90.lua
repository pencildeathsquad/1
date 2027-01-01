AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "FN P90"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Submachine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_p90.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_p90.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "smg"
SWEP.Slot           = 2
SWEP.SlotPos        = 230

SWEP.Primary.ClipSize       = 50
SWEP.Primary.DefaultClip    = 50
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 36
SWEP.Primary.Spread         = 0.009
SWEP.Primary.RPM            = 900
SWEP.Primary.Recoil         = 0.5
SWEP.Primary.DryFireSound   = "IWP.p90.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.p90.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(0.00, 11.59, -6.00), Velocity = Vector(-15, 10, -120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "RED DOT", Zoom = 1.15, Pos = Vector(-2.989, -6.931, 0.914), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn", Pos = Vector(-0.001, -3.948, 3.730), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.244 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_p90_mark", Size = 3.331 } },
    { Name = "IRONS", Pos = Vector(-2.983, -6.931, 0.917), Ang = Angle(0.000, 0.000, -0.000), Zoom = 1.15 },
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

    Pivot          = Vector(2.98, 7.5, -4.5),
    AimPivot       = Vector(2.98, 5.5, -3.5),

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
        Attachments = { "iwp_ac10632", "iwp_eot", "iwp_microt1" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.009, -4.084, 5.048), Ang = Angle(-0.000, -0.000, 0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.007, -2.472, 5.130), Ang = Angle(-0.000, 0.001, -0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.007, -3.876, 4.447), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_p90" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a93.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.997, -6.931, -0.404), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.714 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.582 } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a96.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.981, -6.931, -0.485), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.300, H = 0.967 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 10.751 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_b99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.995, -6.931, 0.197), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.280 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.862 } } } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_smg" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "57x28"
SWEP.MuzzleVelocity         = 715

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/p90/muzzle_p90_stereo.ogg", "iwp/shots/p90/muzzle_p90_stereo1.ogg", "iwp/shots/p90/muzzle_p90_stereo2.ogg", "iwp/shots/p90/muzzle_p90_stereo3.ogg", "iwp/shots/p90/muzzle_p90_stereo4.ogg", "iwp/shots/p90/muzzle_p90_stereo5.ogg", "iwp/shots/p90/muzzle_p90_stereo6.ogg" },
    ShotTail              = { "iwp/tails/p90/muzzle_p90_stereo.ogg", "iwp/tails/p90/muzzle_p90_stereo1.ogg", "iwp/tails/p90/muzzle_p90_stereo2.ogg", "iwp/tails/p90/muzzle_p90_stereo3.ogg", "iwp/tails/p90/muzzle_p90_stereo4.ogg", "iwp/tails/p90/muzzle_p90_stereo5.ogg", "iwp/tails/p90/muzzle_p90_stereo6.ogg" },
    CloseIndoor           = { "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo.ogg", "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo1.ogg", "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo2.ogg", "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo3.ogg", "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo4.ogg", "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo5.ogg", "iwp/shots/p90/indoor/stereo/muzzle_p90_indoor_stereo6.ogg" },
    ShotTailIndoor        = { "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo.ogg", "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo1.ogg", "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo2.ogg", "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo3.ogg", "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo4.ogg", "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo5.ogg", "iwp/tails/p90/indoor/stereo/muzzle_p90_indoor_stereo6.ogg" },
    CloseSuppressed       = { "iwp/shots/p90/silencer_p90_stereo.ogg", "iwp/shots/p90/silencer_p90_stereo1.ogg", "iwp/shots/p90/silencer_p90_stereo2.ogg", "iwp/shots/p90/silencer_p90_stereo3.ogg", "iwp/shots/p90/silencer_p90_stereo4.ogg", "iwp/shots/p90/silencer_p90_stereo5.ogg", "iwp/shots/p90/silencer_p90_stereo6.ogg" },
    ShotTailSuppressed    = { "iwp/tails/p90/silencer_p90_stereo.ogg", "iwp/tails/p90/silencer_p90_stereo1.ogg", "iwp/tails/p90/silencer_p90_stereo2.ogg", "iwp/tails/p90/silencer_p90_stereo3.ogg", "iwp/tails/p90/silencer_p90_stereo4.ogg", "iwp/tails/p90/silencer_p90_stereo5.ogg", "iwp/tails/p90/silencer_p90_stereo6.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo.ogg", "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo1.ogg", "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo2.ogg", "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo3.ogg", "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo4.ogg", "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo5.ogg", "iwp/shots/p90/indoor/stereo/silencer_p90_indoor_stereo6.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo.ogg", "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo1.ogg", "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo2.ogg", "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo3.ogg", "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo4.ogg", "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo5.ogg", "iwp/tails/p90/indoor/stereo/silencer_p90_indoor_stereo6.ogg" },
    Distant               = { "iwp/p90/mono/p90_muzzle_mono_distant.ogg", "iwp/p90/mono/p90_muzzle_mono_distant1.ogg", "iwp/p90/mono/p90_muzzle_mono_distant2.ogg", "iwp/p90/mono/p90_muzzle_mono_distant3.ogg", "iwp/p90/mono/p90_muzzle_mono_distant4.ogg", "iwp/p90/mono/p90_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.p90.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_fp.ogg" })
sound.Add({ name = "IWP.p90.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/p90/p90_empty.ogg" })
sound.Add({ name = "IWP.p90.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_fp.ogg" })
sound.Add({ name = "IWP.p90.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/p90/p90_misfire.ogg" })
sound.Add({ name = "IWP.p90.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/p90/p90_reload.ogg" })
sound.Add({ name = "IWP.p90.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/p90/p90_reload_empty.ogg" })
sound.Add({ name = "IWP.p90.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
