AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "FN F2000"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Hired Ops, reloads anims: VOIN, on and off launcher anims: VOIN, Roozban, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_f2000.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_f2000.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 209

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.006
SWEP.Primary.RPM            = 850
SWEP.Primary.Recoil         = 0.75
SWEP.Primary.DryFireSound   = "IWP.f2000.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.f2000.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.44, -24.02, 2.76), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-2.876, -6.684, 0.705), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Bone = "b_wpn", Pos = Vector(-0.000, 1.682, 3.625), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.385, Overscan = 1.03 }, PIP = { Magnification = 1.6 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_crosshair_fn2000", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_crosshair_fn2000.mdl" } },
    { Name = "BACKUP", Pos = Vector(-2.872, -3.680, -0.371), Ang = Angle(0.003, -0.000, -0.000), Zoom = 1.1 },
}
SWEP.AimTime                = 0.3
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.88,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(2.88, 7.5, -4.5),
    AimPivot       = Vector(2.88, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.4,
    SemiPitch      = 3.2,
    PitchVar       = 0.35,
    PitchVarSmooth = 0.45,
    PitchWander    = 0.25,

    Punch          = 2,
    Roll           = 1.9,
    Yaw            = 0.85,
    FlipChance     = 0.55,
    Side           = 0.8,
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

SWEP.Bodygroups = { gl = 0, guard = 0, supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_nato" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_f2000_gl" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet", "b_wpn_bullet1" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_wpn_launcher_shell", Show = { "^glsetup_reload" } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_famas" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "556x45"
SWEP.MuzzleVelocity         = 900

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/fn2000/muzzle_fn2000_stereo.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo1.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo2.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo3.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo4.ogg", "iwp/shots/fn2000/muzzle_fn2000_stereo5.ogg" },
    ShotTail              = { "iwp/tails/fn2000/muzzle_fn2000_stereo.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo1.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo2.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo3.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo4.ogg", "iwp/tails/fn2000/muzzle_fn2000_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo1.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo2.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo3.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo4.ogg", "iwp/shots/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo1.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo2.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo3.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo4.ogg", "iwp/tails/fn2000/indoor/stereo/muzzle_fn2000_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/fn2000/silencer_fn2000_stereo.ogg", "iwp/shots/fn2000/silencer_fn2000_stereo1.ogg", "iwp/shots/fn2000/silencer_fn2000_stereo2.ogg" },
    ShotTailSuppressed    = { "iwp/tails/fn2000/silencer_fn2000_stereo.ogg", "iwp/tails/fn2000/silencer_fn2000_stereo1.ogg", "iwp/tails/fn2000/silencer_fn2000_stereo2.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo.ogg", "iwp/shots/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo1.ogg", "iwp/shots/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo2.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo.ogg", "iwp/tails/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo1.ogg", "iwp/tails/fn2000/indoor/stereo/silencer_fn2000_indoor_stereo2.ogg" },
    Distant               = { "iwp/aug/aug_muzzle_mono_distant.ogg", "iwp/aug/aug_muzzle_mono_distant1.ogg", "iwp/aug/aug_muzzle_mono_distant2.ogg", "iwp/aug/aug_muzzle_mono_distant3.ogg", "iwp/aug/aug_muzzle_mono_distant4.ogg", "iwp/aug/aug_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.f2000.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_afgmr.ogg" })
sound.Add({ name = "IWP.f2000.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_empty.ogg" })
sound.Add({ name = "IWP.f2000.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/m203_shoot_stereo.ogg" })
sound.Add({ name = "IWP.f2000.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_gl_deactivate.ogg" })
sound.Add({ name = "IWP.f2000.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_gl_activate.ogg" })
sound.Add({ name = "IWP.f2000.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_gl_reload.ogg" })
sound.Add({ name = "IWP.f2000.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_afgmr.ogg" })
sound.Add({ name = "IWP.f2000.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_misfire.ogg" })
sound.Add({ name = "IWP.f2000.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_reload.ogg" })
sound.Add({ name = "IWP.f2000.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_reload_empty.ogg" })
sound.Add({ name = "IWP.f2000.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/fn2000/fn2000_firemode.ogg" })
