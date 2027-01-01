AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Mosin Rifle"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: NWI, silencer: NWI, reloads anims: NWI, shoots and misfire anims: VOIN, Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Sniper Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_mosin.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_mosin.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 271

SWEP.Primary.ClipSize       = 5
SWEP.Primary.DefaultClip    = 5
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 88
SWEP.Primary.Spread         = 0.003
SWEP.Primary.RPM            = 60
SWEP.Primary.Recoil         = 1.5
SWEP.Primary.DryFireSound   = "IWP.mosin.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.mosin.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BoltAction             = true
SWEP.InsertReload           = true
SWEP.ClipRounds             = 5

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x54r.mdl", Attachment = "shell", Pos = Vector(-0.63, 12.51, 4.49), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}
SWEP.LiveEjects = SWEP.Ejects

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.084, -2.962, 1.380), Ang = Angle(0.201, -0.029, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(3.08, 7.5, -4.5),
    AimPivot       = Vector(3.08, 5.5, -3.5),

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

SWEP.Bodygroups = { supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_pu" },
        Offsets = {
            iwp_pu = { Bone = "b_wpn", Pos = Vector(0.144, 10.620, 3.479), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_mosin" } },
}

SWEP.AttachmentOverrides = {
    iwp_pu = { Model = "models/weapons/iwp/attachments/pu_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "PU", Zoom = 1.1, Pos = Vector(-3.101, -5.299, 0.347), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.373, Overscan = 1.03 }, PIP = { Magnification = 3.5 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_crosshair_pu", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_crosshair_pu.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet_5", "b_wpn_bullet_4", "b_wpn_bullet_3", "b_wpn_bullet_2", "b_wpn_bullet_1" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_m24" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x54r"
SWEP.MuzzleVelocity         = 690

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/mosin/mosin_muzzle_stereo.ogg", "iwp/mosin/mosin_muzzle_stereo1.ogg", "iwp/mosin/mosin_muzzle_stereo2.ogg", "iwp/mosin/mosin_muzzle_stereo3.ogg" },
    CloseIndoor           = { "iwp/mosin/indoor/stereo/mosin_muzzle_indoor_stereo.ogg", "iwp/mosin/indoor/stereo/mosin_muzzle_indoor_stereo1.ogg", "iwp/mosin/indoor/stereo/mosin_muzzle_indoor_stereo2.ogg", "iwp/mosin/indoor/stereo/mosin_muzzle_indoor_stereo3.ogg" },
    CloseSuppressed       = { "iwp/mosin/mosin_silencer_stereo.ogg", "iwp/mosin/mosin_silencer_stereo1.ogg", "iwp/mosin/mosin_silencer_stereo2.ogg", "iwp/mosin/mosin_silencer_stereo3.ogg", "iwp/mosin/mosin_silencer_stereo4.ogg" },
    CloseSuppressedIndoor = { "iwp/mosin/indoor/stereo/mosin_silencer_indoor_stereo.ogg" },
    Distant               = { "iwp/mosin/mosin_muzzle_mono_distant.ogg", "iwp/mosin/mosin_muzzle_mono_distant1.ogg", "iwp/mosin/mosin_muzzle_mono_distant2.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.mosin.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mosin/mosin_reload_end.ogg" })
sound.Add({ name = "IWP.mosin.cycle", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mosin/mosin_zatvor_mosin.ogg" })
sound.Add({ name = "IWP.mosin.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_bcv.ogg" })
sound.Add({ name = "IWP.mosin.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/g36/g36_empty.ogg" })
sound.Add({ name = "IWP.mosin.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_bcv.ogg" })
sound.Add({ name = "IWP.mosin.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/mosin/mosin_load_ammo.ogg", "iwp/mosin/mosin_load_ammo1.ogg", "iwp/mosin/mosin_load_ammo2.ogg", "iwp/mosin/mosin_load_ammo3.ogg", "iwp/mosin/mosin_load_ammo4.ogg" } })
sound.Add({ name = "IWP.mosin.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mosin/mosin_misfire.ogg" })
sound.Add({ name = "IWP.mosin.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mosin/mosin_reload_start.ogg" })
sound.Add({ name = "IWP.mosin.open_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mosin/mosin_reload_full_start.ogg" })
sound.Add({ name = "IWP.mosin.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/mosin/mosin_reload_full.ogg" })
sound.Add({ name = "IWP.mosin.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
