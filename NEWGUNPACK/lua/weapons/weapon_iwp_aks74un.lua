AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "AKS-74UN"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_aks74un.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_aks74un.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 204

SWEP.Primary.ClipSize       = 30
SWEP.Primary.DefaultClip    = 30
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 700
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.aks74un.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.aks74un.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-0.89, -9.82, 2.03), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.765, -2.957, 0.864), Ang = Angle(-0.014, -0.043, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(2.76, 7.5, -4.5),
    AimPivot       = Vector(2.76, 5.5, -3.5),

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
        Attachments = { "iwp_okp", "iwp_ekp", "iwp_rakurs", "iwp_1p78" },
        Offsets = {
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.362, -2.225, 2.681), Ang = Angle(-0.000, -0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.120, -1.967, 3.588), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.084, -1.306, 3.492), Ang = Angle(-0.000, -0.000, -0.000) },
            iwp_1p78 = { Bone = "b_wpn", Pos = Vector(0.109, 4.551, 3.183), Ang = Angle(-0.000, -0.000, -0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_pbs_4" } },
}

SWEP.AttachmentOverrides = {
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a99.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.409, -2.899, 0.394), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 9.012 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.651, -2.844, -0.515), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.146 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a99.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.687, -3.136, -0.418), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 10.743 } } } },
    iwp_1p78 = { Model = "models/weapons/iwp/attachments/1p78_a111.mdl", Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.662, -1.033, -0.109), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.663, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_ak74" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "545x39"
SWEP.MuzzleVelocity         = 735

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/ak74u/ak74u_muzzle_stereo.ogg", "iwp/shots/ak74u/ak74u_muzzle_stereo1.ogg", "iwp/shots/ak74u/ak74u_muzzle_stereo2.ogg", "iwp/shots/ak74u/ak74u_muzzle_stereo3.ogg", "iwp/shots/ak74u/ak74u_muzzle_stereo4.ogg", "iwp/shots/ak74u/ak74u_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/ak74u/ak74u_muzzle_stereo.ogg", "iwp/tails/ak74u/ak74u_muzzle_stereo1.ogg", "iwp/tails/ak74u/ak74u_muzzle_stereo2.ogg", "iwp/tails/ak74u/ak74u_muzzle_stereo3.ogg", "iwp/tails/ak74u/ak74u_muzzle_stereo4.ogg", "iwp/tails/ak74u/ak74u_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo1.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo2.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo3.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo4.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo1.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo2.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo3.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo4.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_muzzle_indoor_stereo5.ogg" },
    CloseSuppressed       = { "iwp/shots/ak74u/ak74u_silencer_stereo.ogg", "iwp/shots/ak74u/ak74u_silencer_stereo1.ogg", "iwp/shots/ak74u/ak74u_silencer_stereo2.ogg", "iwp/shots/ak74u/ak74u_silencer_stereo3.ogg", "iwp/shots/ak74u/ak74u_silencer_stereo4.ogg", "iwp/shots/ak74u/ak74u_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/ak74u/ak74u_silencer_stereo.ogg", "iwp/tails/ak74u/ak74u_silencer_stereo1.ogg", "iwp/tails/ak74u/ak74u_silencer_stereo2.ogg", "iwp/tails/ak74u/ak74u_silencer_stereo3.ogg", "iwp/tails/ak74u/ak74u_silencer_stereo4.ogg", "iwp/tails/ak74u/ak74u_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo1.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo10.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo2.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo3.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo4.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo5.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo6.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo7.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo8.ogg", "iwp/shots/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo9.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo1.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo10.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo2.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo3.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo4.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo5.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo6.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo7.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo8.ogg", "iwp/tails/ak74u/indoor/stereo/ak74u_silencer_indoor_stereo9.ogg" },
    Distant               = { "iwp/ak74u/mono/ak74u_muzzle_mono_distant.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant1.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant10.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant2.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant3.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant4.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant5.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant6.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant7.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant8.ogg", "iwp/ak74u/mono/ak74u_muzzle_mono_distant9.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.aks74un.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_acgc.ogg" })
sound.Add({ name = "IWP.aks74un.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.aks74un.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_acgc.ogg" })
sound.Add({ name = "IWP.aks74un.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak74u/ak74u_misfire.ogg" })
sound.Add({ name = "IWP.aks74un.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak74u/ak74u_reload.ogg" })
sound.Add({ name = "IWP.aks74un.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak74u/ak74u_reload_empty.ogg" })
sound.Add({ name = "IWP.aks74un.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
