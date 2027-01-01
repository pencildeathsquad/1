AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "AN-94"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Caliber, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_an94.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_an94.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 200

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 600
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.an94.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "burst", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 2
SWEP.FireModeSound          = "IWP.an94.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.BurstRPM               = 1800

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.63, 12.50, 1.26), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.199, -3.634, 1.433), Ang = Angle(0.000, -0.000, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(3.20, 7.5, -4.5),
    AimPivot       = Vector(3.20, 5.5, -3.5),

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

SWEP.Bodygroups = { gl = 0, supp = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_1p78", "iwp_okp", "iwp_pso", "iwp_ekp", "iwp_rakurs" },
        Offsets = {
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.303, 11.567, 2.998), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.468, 4.780, 2.827), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_pso = { Bone = "b_wpn", Pos = Vector(0.833, 13.529, 2.592), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.244, 5.864, 3.742), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.229, 6.440, 3.629), Ang = Angle(0.000, -0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_pbs_4" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_an94_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a99.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.900, -3.506, -0.069), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.591, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.735, -3.677, 0.100), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.177 } } } },
    iwp_pso = { Model = "models/weapons/iwp/attachments/pso_a99.mdl", Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.369, -1.828, 0.337), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.537, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.958, -3.695, -0.815), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.136 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.974, -4.377, -0.702), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 11.161 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak74" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "545x39"
SWEP.MuzzleVelocity         = 900

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/abakan/abakan_muzzle_stereo.ogg", "iwp/shots/abakan/abakan_muzzle_stereo1.ogg", "iwp/shots/abakan/abakan_muzzle_stereo10.ogg", "iwp/shots/abakan/abakan_muzzle_stereo2.ogg", "iwp/shots/abakan/abakan_muzzle_stereo3.ogg", "iwp/shots/abakan/abakan_muzzle_stereo4.ogg", "iwp/shots/abakan/abakan_muzzle_stereo5.ogg", "iwp/shots/abakan/abakan_muzzle_stereo6.ogg", "iwp/shots/abakan/abakan_muzzle_stereo7.ogg", "iwp/shots/abakan/abakan_muzzle_stereo8.ogg", "iwp/shots/abakan/abakan_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/abakan/abakan_muzzle_stereo.ogg", "iwp/tails/abakan/abakan_muzzle_stereo1.ogg", "iwp/tails/abakan/abakan_muzzle_stereo10.ogg", "iwp/tails/abakan/abakan_muzzle_stereo2.ogg", "iwp/tails/abakan/abakan_muzzle_stereo3.ogg", "iwp/tails/abakan/abakan_muzzle_stereo4.ogg", "iwp/tails/abakan/abakan_muzzle_stereo5.ogg", "iwp/tails/abakan/abakan_muzzle_stereo6.ogg", "iwp/tails/abakan/abakan_muzzle_stereo7.ogg", "iwp/tails/abakan/abakan_muzzle_stereo8.ogg", "iwp/tails/abakan/abakan_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo1.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo10.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo2.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo3.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo4.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo5.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo6.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo7.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo8.ogg", "iwp/shots/abakan/indoor/stereo/abakan_muzzle_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo1.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo10.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo2.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo3.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo4.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo5.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo6.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo7.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo8.ogg", "iwp/tails/abakan/indoor/stereo/abakan_muzzle_indoor_stereo9.ogg" },
    Distant               = { "iwp/abakan/mono/an94_muzzle_mono_distant.ogg", "iwp/abakan/mono/an94_muzzle_mono_distant1.ogg", "iwp/abakan/mono/an94_muzzle_mono_distant2.ogg", "iwp/abakan/mono/an94_muzzle_mono_distant3.ogg", "iwp/abakan/mono/an94_muzzle_mono_distant4.ogg", "iwp/abakan/mono/an94_muzzle_mono_distant5.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.an94.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.an94.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/abakan/abakan_empty.ogg" })
sound.Add({ name = "IWP.an94.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = { "iwp/gp25_shoot_stereo.ogg", "iwp/gp25_shoot_stereo1.ogg", "iwp/gp25_shoot_stereo2.ogg" } })
sound.Add({ name = "IWP.an94.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_gl_deactivate.ogg" })
sound.Add({ name = "IWP.an94.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_gl_activate.ogg" })
sound.Add({ name = "IWP.an94.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gp25_grenload.ogg" })
sound.Add({ name = "IWP.an94.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.an94.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_misfire.ogg" })
sound.Add({ name = "IWP.an94.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_reload.ogg" })
sound.Add({ name = "IWP.an94.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_reload_empty.ogg" })
sound.Add({ name = "IWP.an94.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
