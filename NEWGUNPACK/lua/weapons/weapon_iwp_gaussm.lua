AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Gauss Rifle M"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Synap, anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Sniper Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_gaussm.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_gaussm.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 275

SWEP.Primary.ClipSize       = 10
SWEP.Primary.DefaultClip    = 10
SWEP.Primary.Ammo           = "SniperRound"
SWEP.Primary.Damage         = 260
SWEP.Primary.Spread         = 0.0004
SWEP.Primary.RPM            = 45
SWEP.Primary.Recoil         = 3.0
SWEP.Primary.DryFireSound   = "IWP.gaussm.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.gaussm.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.GaussTrail             = true
SWEP.FoldingScreen          = true
SWEP.SoundEvents = { screen_in = { { t = 0, s = "IWP.gaussm.screen_in" } }, screen_out = { { t = 0, s = "IWP.gaussm.screen_out" } } }

SWEP.Ejects = {}

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-3.544, -3.724, 0.456), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn_wpn_scope", Pos = Vector(0.000, 3.645, 0.725), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.400, Overscan = 1.03 }, PIP = { Magnification = 14, Min = 1.12, Max = 14, Start = 14, Step = 1.5236 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_crosshair_gauss", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_crosshair_gauss.mdl" } },
}
SWEP.AimTime                = 0.4
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 2.0,
    CurveScale     = 0.85,
    JoltYaw        = 14,
    CurvePosScale  = 2.0,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.54, 7.5, -4.5),
    AimPivot       = Vector(3.54, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 6.6,
    SemiPitch      = 9.6,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 1.9,
    Roll           = 1.9,
    Yaw            = 0.85,
    FlipChance     = 0.55,
    Side           = 0.7,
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

    Settle         = 1.2,
    SettleFreq     = 1.0,
    SettleDamp     = 0.55,
    SettleMax      = 9.0,
    SettleBackMax  = 0.12,
    SettleShots    = 4,
    SettleCam      = 0.12,

    RecoverFreq    = 0.65,
    RecoverDelay   = 0.12,

    Jolt           = 0.75,
    JoltFreq       = 8,
    JoltDamp       = 0.16,
    JoltCam        = 0.08,
}


SWEP.AttachmentSlots = {
    ammo = { Name = "Magazine", NoneName = "IEMW Cartridge", Attachments = { "iwp_gauss_mini" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_mui_amount_0", Rounds = 0 },
    { Bone = "b_wpn_mui_amount_1", Rounds = 1 },
    { Bone = "b_wpn_mui_amount_2", Rounds = 2 },
    { Bone = "b_wpn_mui_amount_3", Rounds = 3 },
    { Bone = "b_wpn_mui_amount_4", Rounds = 4 },
    { Bone = "b_wpn_mui_amount_5", Rounds = 5 },
    { Bone = "b_wpn_mui_amount_6", Rounds = 6 },
    { Bone = "b_wpn_mui_amount_7", Rounds = 7 },
    { Bone = "b_wpn_mui_amount_8", Rounds = 8 },
    { Bone = "b_wpn_mui_amount_9", Rounds = 9 },
    { Bone = "b_wpn_mui_amount_10", Rounds = 10 },
    { Bone = "b_wpn_mui_amount_11", Rounds = 11 },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_gauss" }, supp = "iwp_fas_suppressed", LightColor = Color(120, 165, 255), LightTime = 0.6, LightBrightness = 4, LightScale = 2.4 }
SWEP.Calibre                = "gauss"
SWEP.MuzzleVelocity         = 2500

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/gauss/gauss_comp_shoot_stereo.ogg" },
    CloseIndoor           = { "iwp/gauss/indoor/stereo/gauss_comp_shoot_indoor_stereo.ogg" },
    Distant               = { "iwp/gauss/gauss_shoot_distant.ogg", "iwp/gauss/gauss_shoot_distant1.ogg" },
    LastClose             = { "iwp/gauss/gauss_comp_shoot_stereo_last.ogg" },
    LastCloseIndoor       = { "iwp/gauss/indoor/stereo/gauss_comp_shoot_indoor_stereo_last.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.gaussm.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_gw.ogg" })
sound.Add({ name = "IWP.gaussm.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/gauss/gauss_empty.ogg" })
sound.Add({ name = "IWP.gaussm.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_gw.ogg" })
sound.Add({ name = "IWP.gaussm.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gauss/gauss_comp_misfire.ogg" })
sound.Add({ name = "IWP.gaussm.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gauss/gauss_reload.ogg" })
sound.Add({ name = "IWP.gaussm.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gauss/gauss_reload_empty.ogg" })
sound.Add({ name = "IWP.gaussm.screen_in", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gauss/gauss_mui_off.ogg" })
sound.Add({ name = "IWP.gaussm.screen_out", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gauss/gauss_mui_on.ogg" })
sound.Add({ name = "IWP.gaussm.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gauss/gauss_mui_on.ogg" })
