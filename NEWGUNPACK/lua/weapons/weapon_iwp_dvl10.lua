AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "DVL-10"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads, misfire, shoots anims: VOIN, Roozban, other anims: Strifer"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Sniper Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_dvl10.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_dvl10.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 269

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 72
SWEP.Primary.Spread         = 0.005
SWEP.Primary.RPM            = 60
SWEP.Primary.Recoil         = 1.4
SWEP.Primary.DryFireSound   = "IWP.dvl10.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.dvl10.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BoltAction             = true
SWEP.IntegralSuppressor     = true

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-0.84, -10.98, 4.02), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}
SWEP.LiveEjects = SWEP.Ejects

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-3.067, -4.105, 0.229), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn_wpn_scope", Pos = Vector(0.003, 3.629, 1.580), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.614, Overscan = 1.03 }, PIP = { Magnification = 8, Min = 1.10, Max = 8, Start = 8, Step = 1.6437 }, Reticle = { Texture = "models/weapons/iwp/reticles/dvl_10_scope_lens", FillLens = true, Scale = 1.064, Mesh = "models/weapons/iwp/reticles/reticle_dvl_10_scope_lens.mdl" } },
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


SWEP.AttachmentSlots = {}

SWEP.MagRoundBones          = { "b_wpn_ammo1" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_suppressed" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x51"
SWEP.MuzzleVelocity         = 500

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/dvl10/silencer_dvl10_stereo.ogg", "iwp/dvl10/silencer_dvl10_stereo1.ogg", "iwp/dvl10/silencer_dvl10_stereo2.ogg", "iwp/dvl10/silencer_dvl10_stereo3.ogg", "iwp/dvl10/silencer_dvl10_stereo4.ogg" },
    CloseIndoor           = { "iwp/dvl10/indoor/stereo/silencer_dvl10_stereo_indoor.ogg" },
    CloseSuppressed       = { "iwp/dvl10/silencer_dvl10_stereo.ogg", "iwp/dvl10/silencer_dvl10_stereo1.ogg", "iwp/dvl10/silencer_dvl10_stereo2.ogg", "iwp/dvl10/silencer_dvl10_stereo3.ogg", "iwp/dvl10/silencer_dvl10_stereo4.ogg" },
    CloseSuppressedIndoor = { "iwp/dvl10/indoor/stereo/silencer_dvl10_stereo_indoor.ogg" },
    Distant               = { "iwp/dvl10/silencer_dvl10_mono_distant.ogg", "iwp/dvl10/silencer_dvl10_mono_distant1.ogg", "iwp/dvl10/silencer_dvl10_mono_distant2.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.dvl10.cycle", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/dvl10/dvl_bolt_dvl10.ogg" })
sound.Add({ name = "IWP.dvl10.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.dvl10.dryfire", channel = CHAN_AUTO, volume = 0.7, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.dvl10.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.dvl10.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/dvl10/dvl_misfire.ogg" })
sound.Add({ name = "IWP.dvl10.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/dvl10/dvl_reload.ogg" })
sound.Add({ name = "IWP.dvl10.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/dvl10/dvl_reload_empty.ogg" })
sound.Add({ name = "IWP.dvl10.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
