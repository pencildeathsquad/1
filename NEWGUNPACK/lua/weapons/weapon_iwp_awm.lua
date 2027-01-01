AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "AWM-F"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Caliber, reloads, misfire, shoots anims: VOIN, Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Sniper Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_awm.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_awm.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 268

SWEP.Primary.ClipSize       = 5
SWEP.Primary.DefaultClip    = 5
SWEP.Primary.Ammo           = "SniperRound"
SWEP.Primary.Damage         = 175
SWEP.Primary.Spread         = 0.0008
SWEP.Primary.RPM            = 60
SWEP.Primary.Recoil         = 3.4
SWEP.Primary.DryFireSound   = "IWP.awm.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.awm.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BoltAction             = true

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(-0.90, -13.41, 3.49), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}
SWEP.LiveEjects = SWEP.Ejects

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-2.987, -2.436, 0.781), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn", Pos = Vector(0.003, 0.734, 3.155), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.581, Overscan = 1.03 }, PIP = { Magnification = 10, Min = 1.10, Max = 10, Start = 10, Step = 1.5536 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_crosshair_awm", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_crosshair_awm.mdl" } },
}
SWEP.AimTime                = 0.4
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 2.0,
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(2.99, 7.5, -4.5),
    AimPivot       = Vector(2.99, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 6.6,
    SemiPitch      = 5.2,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 2.1,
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

SWEP.MuzzleFX               = { fp = { "iwp_fas_m24" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "338lapua"
SWEP.MuzzleVelocity         = 936

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/awm/awm_muzzle_stereo.ogg", "iwp/awm/awm_muzzle_stereo1.ogg", "iwp/awm/awm_muzzle_stereo2.ogg", "iwp/awm/awm_muzzle_stereo3.ogg" },
    CloseIndoor           = { "iwp/awm/indoor/stereo/awm_shoot_muzzle_indoor_stereo.ogg" },
    LastClose             = { "iwp/awm/awm_muzzle_stereo.ogg", "iwp/awm/awm_muzzle_stereo1.ogg", "iwp/awm/awm_muzzle_stereo2.ogg", "iwp/awm/awm_muzzle_stereo3.ogg", "iwp/awm/awm_muzzle_stereo4.ogg", "iwp/awm/awm_muzzle_stereo5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.awm.cycle", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/awm/awm_bolt_awm.ogg" })
sound.Add({ name = "IWP.awm.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.awm.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.awm.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.awm.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/awm/awm_misfire.ogg" })
sound.Add({ name = "IWP.awm.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/awm/awm_reload.ogg" })
sound.Add({ name = "IWP.awm.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/awm/awm_reload_empty.ogg" })
sound.Add({ name = "IWP.awm.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
