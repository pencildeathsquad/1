AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SV-98M"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: AlexFinsher, reloads, misfire, shoots anims: VOIN, Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Sniper Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_sv98m.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_sv98m.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 273

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 88
SWEP.Primary.Spread         = 0.003
SWEP.Primary.RPM            = 60
SWEP.Primary.Recoil         = 1.5
SWEP.Primary.DryFireSound   = "IWP.sv98m.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.sv98m.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BoltAction             = true

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(-0.77, -12.07, 4.64), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}
SWEP.LiveEjects = SWEP.Ejects

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-3.062, -2.376, 0.568), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn_body", Pos = Vector(0.009, 1.105, 3.724), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.647, Overscan = 1.03 }, PIP = { Magnification = 7.06, Min = 1.09, Max = 7.06, Start = 7.06, Step = 1.4530 }, Reticle = { Texture = "models/weapons/iwp/reticles/dvl_10_scope_lens", FillLens = true, Scale = 1.064, Mesh = "models/weapons/iwp/reticles/reticle_dvl_10_scope_lens.mdl" } },
}
SWEP.AimTime                = 0.4
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 2.2,
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.06, 7.5, -4.5),
    AimPivot       = Vector(3.06, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 3.4,
    SemiPitch      = 2.6,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 1.6,
    Roll           = 1.3,
    Yaw            = 0.6,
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
    CamPitch       = 3.0,
    CamRoll        = 1.1,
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

    Jolt           = 1.0,
    JoltFreq       = 17,
    JoltDamp       = 0.35,
    JoltCam        = 0.08,
}

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_sv98" } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo1", "b_wpn_ammo2" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_m24" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x54r"
SWEP.MuzzleVelocity         = 860

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/sv98/muzzle_sv98_stereo.ogg", "iwp/sv98/muzzle_sv98_stereo1.ogg", "iwp/sv98/muzzle_sv98_stereo2.ogg" },
    CloseIndoor           = { "iwp/sv98/indoor/stereo/sv98_shoot_muzzle_indoor_stereo.ogg", "iwp/sv98/indoor/stereo/sv98_shoot_muzzle_indoor_stereo1.ogg", "iwp/sv98/indoor/stereo/sv98_shoot_muzzle_indoor_stereo2.ogg" },
    CloseSuppressed       = { "iwp/sv98/silencer_sv98_stereo.ogg", "iwp/sv98/silencer_sv98_stereo1.ogg", "iwp/sv98/silencer_sv98_stereo2.ogg" },
    CloseSuppressedIndoor = { "iwp/sv98/indoor/stereo/sv98_shoot_silencer_indoor_stereo.ogg", "iwp/sv98/indoor/stereo/sv98_shoot_silencer_indoor_stereo1.ogg", "iwp/sv98/indoor/stereo/sv98_shoot_silencer_indoor_stereo2.ogg", "iwp/sv98/indoor/stereo/sv98_shoot_silencer_indoor_stereo3.ogg" },
    Distant               = { "iwp/sv98/muzzle_sv98_mono_distant.ogg" },
    LastCloseSuppressed   = { "iwp/sv98/silencer_sv98_stereo.ogg", "iwp/sv98/silencer_sv98_stereo1.ogg", "iwp/sv98/silencer_sv98_stereo2.ogg", "iwp/sv98/silencer_sv98_stereo3.ogg", "iwp/sv98/silencer_sv98_stereo4.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.sv98m.cycle", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sv98/bolt_sv98m.ogg" })
sound.Add({ name = "IWP.sv98m.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.sv98m.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.sv98m.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.sv98m.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sv98/misfire.ogg" })
sound.Add({ name = "IWP.sv98m.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sv98/reload.ogg" })
sound.Add({ name = "IWP.sv98m.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sv98/reload_empty.ogg" })
sound.Add({ name = "IWP.sv98m.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
