AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "RPG-7"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: Mr.Rifleman, Textures: SAM61, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Launchers"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_rpg7.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_rpg7.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "rpg"
SWEP.Slot           = 4
SWEP.SlotPos        = 306

SWEP.Primary.ClipSize       = 1
SWEP.Primary.DefaultClip    = 1
SWEP.Primary.Ammo           = "RPG_Round"
SWEP.Primary.Damage         = 0
SWEP.Primary.NumShots       = 1
SWEP.Primary.Spread         = 0.01
SWEP.Primary.RPM            = 60
SWEP.Primary.Recoil         = 4.0
SWEP.Primary.DryFireSound   = "IWP.rpg7.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.rpg7.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.OpenChambers           = true

SWEP.Launcher               = true
SWEP.ShellModel             = ""
SWEP.Rocket = {
    Damage = 400, Radius = 350, ArmDistance = 262, DudDamage = 90,
    LaunchSpeed = 2400, MaxSpeed = 5800,
    Gravity = 320,
    BackBlast = { Range = 160, Damage = 45 },
    Model = "models/weapons/iwp/attachments/og7.mdl",
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.074, -4.175, -0.391), Ang = Angle(1.109, -0.060, 6.049), Zoom = 1.1 },
}
SWEP.AimTime                = 0.5
SWEP.CameraAnimScale        = 0.5
SWEP.AimMoveSpeed           = 0.7
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.07, 7.5, -4.5),
    AimPivot       = Vector(3.07, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 6.2,
    SemiPitch      = 4.6,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 2.8,
    Roll           = 2.3,
    Yaw            = 1.0,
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
    CamPitch       = 5.2,
    CamRoll        = 1.9,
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

    Jolt           = 1.8,
    JoltFreq       = 17,
    JoltDamp       = 0.35,
    JoltCam        = 0.08,
}


SWEP.MagRoundBones          = { "b_wpn_grenade" }

SWEP.AnimConvention         = true


SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/rpg7/rpg7_shoot_stereo.ogg" },
    CloseIndoor           = { "iwp/rpg7/rpg7_shoot_indoor_stereo.ogg" },
    Distant               = { "iwp/rpg7/rpg7_shoot_distant.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.rpg7.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_r.ogg" })
sound.Add({ name = "IWP.rpg7.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/rpg7/rpg7_empty.ogg" })
sound.Add({ name = "IWP.rpg7.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_r.ogg" })
sound.Add({ name = "IWP.rpg7.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rpg7/rpg7_reload.ogg" })
sound.Add({ name = "IWP.rpg7.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
