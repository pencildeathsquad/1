AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "OTs-14-4A Groza"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: SAM61, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_groza.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_groza.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 214

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 66
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 700
SWEP.Primary.Recoil         = 0.7
SWEP.Primary.DryFireSound   = "IWP.groza.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.groza.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-1.30, 10.20, 1.97), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.012, -1.437, 0.388), Ang = Angle(0.003, -0.000, -0.000), Zoom = 1.15 },
}
SWEP.AimTime                = 0.3
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.01, 7.5, -4.5),
    AimPivot       = Vector(3.01, 5.5, -3.5),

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

SWEP.Bodygroups = { gl = 0, supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_po4x34" },
        Offsets = {
            iwp_po4x34 = { Bone = "b_wpn", Pos = Vector(0.001, 1.978, 4.223), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_groza" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_groza_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_po4x34 = { Model = "models/weapons/iwp/attachments/po4x34_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "PO 4X34", Zoom = 1.1, Pos = Vector(-3.012, -4.858, -0.472), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.534, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_crosshair_pu", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_crosshair_pu.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak47" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x39"
SWEP.MuzzleVelocity         = 300

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/groza/groza_muzzle_stereo.ogg", "iwp/shots/groza/groza_muzzle_stereo1.ogg", "iwp/shots/groza/groza_muzzle_stereo2.ogg", "iwp/shots/groza/groza_muzzle_stereo3.ogg", "iwp/shots/groza/groza_muzzle_stereo4.ogg", "iwp/shots/groza/groza_muzzle_stereo5.ogg", "iwp/shots/groza/groza_muzzle_stereo6.ogg", "iwp/shots/groza/groza_muzzle_stereo7.ogg", "iwp/shots/groza/groza_muzzle_stereo8.ogg", "iwp/shots/groza/groza_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/groza/groza_muzzle_stereo.ogg", "iwp/tails/groza/groza_muzzle_stereo1.ogg", "iwp/tails/groza/groza_muzzle_stereo2.ogg", "iwp/tails/groza/groza_muzzle_stereo3.ogg", "iwp/tails/groza/groza_muzzle_stereo4.ogg", "iwp/tails/groza/groza_muzzle_stereo5.ogg", "iwp/tails/groza/groza_muzzle_stereo6.ogg", "iwp/tails/groza/groza_muzzle_stereo7.ogg", "iwp/tails/groza/groza_muzzle_stereo8.ogg", "iwp/tails/groza/groza_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo1.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo10.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo2.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo3.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo4.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo5.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo6.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo7.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo8.ogg", "iwp/shots/groza/indoor/stereo/groza_muzzle_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo1.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo10.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo2.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo3.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo4.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo5.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo6.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo7.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo8.ogg", "iwp/tails/groza/indoor/stereo/groza_muzzle_indoor_stereo9.ogg" },
    CloseSuppressed       = { "iwp/shots/groza/groza_silencer_stereo.ogg", "iwp/shots/groza/groza_silencer_stereo1.ogg", "iwp/shots/groza/groza_silencer_stereo10.ogg", "iwp/shots/groza/groza_silencer_stereo2.ogg", "iwp/shots/groza/groza_silencer_stereo3.ogg", "iwp/shots/groza/groza_silencer_stereo4.ogg", "iwp/shots/groza/groza_silencer_stereo5.ogg", "iwp/shots/groza/groza_silencer_stereo6.ogg", "iwp/shots/groza/groza_silencer_stereo7.ogg", "iwp/shots/groza/groza_silencer_stereo8.ogg", "iwp/shots/groza/groza_silencer_stereo9.ogg" },
    ShotTailSuppressed    = { "iwp/tails/groza/groza_silencer_stereo.ogg", "iwp/tails/groza/groza_silencer_stereo1.ogg", "iwp/tails/groza/groza_silencer_stereo10.ogg", "iwp/tails/groza/groza_silencer_stereo2.ogg", "iwp/tails/groza/groza_silencer_stereo3.ogg", "iwp/tails/groza/groza_silencer_stereo4.ogg", "iwp/tails/groza/groza_silencer_stereo5.ogg", "iwp/tails/groza/groza_silencer_stereo6.ogg", "iwp/tails/groza/groza_silencer_stereo7.ogg", "iwp/tails/groza/groza_silencer_stereo8.ogg", "iwp/tails/groza/groza_silencer_stereo9.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo1.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo10.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo2.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo3.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo4.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo5.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo6.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo7.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo8.ogg", "iwp/shots/groza/indoor/stereo/groza_silencer_indoor_stereo9.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo1.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo10.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo2.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo3.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo4.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo5.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo6.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo7.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo8.ogg", "iwp/tails/groza/indoor/stereo/groza_silencer_indoor_stereo9.ogg" },
    Distant               = { "iwp/groza/groza_muzzle_mono_distant.ogg", "iwp/groza/groza_muzzle_mono_distant1.ogg", "iwp/groza/groza_muzzle_mono_distant2.ogg", "iwp/groza/groza_muzzle_mono_distant3.ogg", "iwp/groza/groza_muzzle_mono_distant4.ogg", "iwp/groza/groza_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.groza.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_afgmr.ogg" })
sound.Add({ name = "IWP.groza.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.groza.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = { "iwp/gp25_shoot_stereo.ogg", "iwp/gp25_shoot_stereo1.ogg", "iwp/gp25_shoot_stereo2.ogg" } })
sound.Add({ name = "IWP.groza.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/groza/groza_gl_deactivate.ogg" })
sound.Add({ name = "IWP.groza.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/groza/groza_gl_activate.ogg" })
sound.Add({ name = "IWP.groza.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gp25_grenload.ogg" })
sound.Add({ name = "IWP.groza.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_afgmr.ogg" })
sound.Add({ name = "IWP.groza.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/groza/groza_misfire.ogg" })
sound.Add({ name = "IWP.groza.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/groza/groza_reload.ogg" })
sound.Add({ name = "IWP.groza.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/groza/groza_reload_empty.ogg" })
sound.Add({ name = "IWP.groza.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
