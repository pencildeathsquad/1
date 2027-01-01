AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "PP-19 Bizon"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: Pavlov VR, Textures: Pavlov VR, Roozban, anims: Strifer; adapted by Roozban, VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Submachine Guns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_bizon.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_bizon.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "smg"
SWEP.Slot           = 2
SWEP.SlotPos        = 226

SWEP.Primary.ClipSize       = 64
SWEP.Primary.DefaultClip    = 64
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 32
SWEP.Primary.Spread         = 0.013
SWEP.Primary.RPM            = 680
SWEP.Primary.Recoil         = 0.55
SWEP.Primary.DryFireSound   = "IWP.bizon.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.bizon.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(-0.47, -7.85, 2.27), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.850, -2.993, 1.054), Ang = Angle(0.444, -0.072, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(2.85, 7.5, -4.5),
    AimPivot       = Vector(2.85, 5.5, -3.5),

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
        Attachments = { "iwp_okp", "iwp_ekp", "iwp_rakurs" },
        Offsets = {
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.329, -2.685, 2.712), Ang = Angle(0.001, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.150, -2.169, 3.394), Ang = Angle(0.000, -0.000, -0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.058, -1.376, 3.522), Ang = Angle(0.000, 0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_pbs1" } },
}

SWEP.AttachmentOverrides = {
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.521, -2.960, 0.632), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.664 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a93.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.700, -2.960, -0.050), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 0.878, H = 0.878 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 5.743 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.792, -2.668, -0.178), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 10.099 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo", "b_wpn_ammo2" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_smg_bizon" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x18"
SWEP.MuzzleVelocity         = 340

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/vityaz/pp1901_muzzle_stereo.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo1.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo2.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo3.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo4.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo5.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo6.ogg", "iwp/shots/vityaz/pp1901_muzzle_stereo7.ogg" },
    ShotTail              = { "iwp/tails/vityaz/pp1901_muzzle_stereo.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo1.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo2.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo3.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo4.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo5.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo6.ogg", "iwp/tails/vityaz/pp1901_muzzle_stereo7.ogg" },
    CloseIndoor           = { "iwp/shots/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo1.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo2.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo3.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo4.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo1.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo2.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo3.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo4.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/vityaz/pp1901_silencer_stereo.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo1.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo2.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo3.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo4.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo5.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo6.ogg", "iwp/shots/vityaz/pp1901_silencer_stereo7.ogg" },
    ShotTailSuppressed    = { "iwp/tails/vityaz/pp1901_silencer_stereo.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo1.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo2.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo3.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo4.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo5.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo6.ogg", "iwp/tails/vityaz/pp1901_silencer_stereo7.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo1.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo2.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo3.ogg", "iwp/shots/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo4.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo1.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo2.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo3.ogg", "iwp/tails/vityaz/indoor/stereo/pp1901_silencer_indoor_stereo4.ogg" },
    Distant               = { "iwp/vityaz/mono/pp1901_muzzle_mono_distant.ogg", "iwp/vityaz/mono/pp1901_muzzle_mono_distant1.ogg", "iwp/vityaz/mono/pp1901_muzzle_mono_distant2.ogg", "iwp/vityaz/mono/pp1901_muzzle_mono_distant3.ogg", "iwp/vityaz/mono/pp1901_muzzle_mono_distant4.ogg", "iwp/vityaz/mono/pp1901_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.bizon.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bvsm.ogg" })
sound.Add({ name = "IWP.bizon.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.bizon.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bvsm.ogg" })
sound.Add({ name = "IWP.bizon.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bizon/bizon_misfire.ogg" })
sound.Add({ name = "IWP.bizon.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bizon/bizon_reload.ogg" })
sound.Add({ name = "IWP.bizon.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bizon/bizon_reload_empty.ogg" })
sound.Add({ name = "IWP.bizon.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/bizon/bizon_firemode.ogg" })
