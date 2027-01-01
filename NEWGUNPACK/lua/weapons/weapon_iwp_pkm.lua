AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "PKM"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: NWI, reloads anims: NWI, draw, hide, shoots anims: Roozban; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Machine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_pkm.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_pkm.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 278

SWEP.Primary.ClipSize       = 100
SWEP.Primary.DefaultClip    = 100
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 75
SWEP.Primary.Spread         = 0.016
SWEP.Primary.RPM            = 600
SWEP.Primary.Recoil         = 1.6
SWEP.Primary.DryFireSound   = "IWP.pkm.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = false
SWEP.FireModes              = { "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.pkm.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BeltLinkBones          = 2

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(2.61, 11.30, 2.12), Velocity = Vector(-15, -150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.980, -3.190, 1.734), Ang = Angle(0.418, -0.007, 10.106), Zoom = 1.15 },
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

    Pivot          = Vector(2.98, 7.5, -4.5),
    AimPivot       = Vector(2.98, 5.5, -3.5),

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

SWEP.MagRoundBones          = { "b_wpn_bullet1", "b_wpn_bullet1_2", "b_wpn_bullet2", "b_wpn_bullet1_3", "b_wpn_bullet3", "b_wpn_bullet1_4", "b_wpn_bullet1_5", "b_wpn_bullet4", "b_wpn_bullet1_6", "b_wpn_bullet5", "b_wpn_bullet1_7", "b_wpn_bullet6", "b_wpn_bullet1_8", "b_wpn_bullet7", "b_wpn_bullet1_9", "b_wpn_bullet8", "b_wpn_bullet1_10", "b_wpn_bullet9", "b_wpn_bullet1_11", "b_wpn_bullet10", "b_wpn_bullet11", "b_wpn_bullet1_12" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_5" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x54r"
SWEP.MuzzleVelocity         = 825

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/pkm/muzzle_pkm_stereo.ogg", "iwp/shots/pkm/muzzle_pkm_stereo1.ogg", "iwp/shots/pkm/muzzle_pkm_stereo10.ogg", "iwp/shots/pkm/muzzle_pkm_stereo2.ogg", "iwp/shots/pkm/muzzle_pkm_stereo3.ogg", "iwp/shots/pkm/muzzle_pkm_stereo4.ogg", "iwp/shots/pkm/muzzle_pkm_stereo5.ogg", "iwp/shots/pkm/muzzle_pkm_stereo6.ogg", "iwp/shots/pkm/muzzle_pkm_stereo7.ogg", "iwp/shots/pkm/muzzle_pkm_stereo8.ogg", "iwp/shots/pkm/muzzle_pkm_stereo9.ogg" },
    ShotTail              = { "iwp/tails/pkm/muzzle_pkm_stereo.ogg", "iwp/tails/pkm/muzzle_pkm_stereo1.ogg", "iwp/tails/pkm/muzzle_pkm_stereo10.ogg", "iwp/tails/pkm/muzzle_pkm_stereo2.ogg", "iwp/tails/pkm/muzzle_pkm_stereo3.ogg", "iwp/tails/pkm/muzzle_pkm_stereo4.ogg", "iwp/tails/pkm/muzzle_pkm_stereo5.ogg", "iwp/tails/pkm/muzzle_pkm_stereo6.ogg", "iwp/tails/pkm/muzzle_pkm_stereo7.ogg", "iwp/tails/pkm/muzzle_pkm_stereo8.ogg", "iwp/tails/pkm/muzzle_pkm_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo1.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo10.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo2.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo3.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo4.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo5.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo6.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo7.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo8.ogg", "iwp/shots/pkm/indoor/stereo/pkm_shoot_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo1.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo10.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo2.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo3.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo4.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo5.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo6.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo7.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo8.ogg", "iwp/tails/pkm/indoor/stereo/pkm_shoot_indoor_stereo9.ogg" },
    Distant               = { "iwp/pkm/mono/muzzle_pkm_mono_distant.ogg", "iwp/pkm/mono/muzzle_pkm_mono_distant1.ogg", "iwp/pkm/mono/muzzle_pkm_mono_distant2.ogg", "iwp/pkm/mono/muzzle_pkm_mono_distant3.ogg", "iwp/pkm/mono/muzzle_pkm_mono_distant4.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.pkm.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/pkm/pkm_draw.ogg", "iwp/pkm/pkm_draw1.ogg", "iwp/pkm/pkm_draw2.ogg", "iwp/pkm/pkm_draw3.ogg", "iwp/pkm/pkm_draw4.ogg", "iwp/pkm/pkm_draw5.ogg", "iwp/pkm/pkm_draw6.ogg" } })
sound.Add({ name = "IWP.pkm.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/pkm/pkm_empty.ogg" })
sound.Add({ name = "IWP.pkm.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pkm/pkm_holster.ogg" })
sound.Add({ name = "IWP.pkm.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pkm/pkm_misfire.ogg" })
sound.Add({ name = "IWP.pkm.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pkm/pkm_reload.ogg" })
sound.Add({ name = "IWP.pkm.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pkm/pkm_reload_empty.ogg" })
sound.Add({ name = "IWP.pkm.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
