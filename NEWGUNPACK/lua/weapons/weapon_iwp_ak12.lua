AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "AK-12"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: BIS, Textures: Mortan, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Assault Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_ak12.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_ak12.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 2
SWEP.SlotPos        = 202

SWEP.Primary.ClipSize       = 45
SWEP.Primary.DefaultClip    = 45
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.007
SWEP.Primary.RPM            = 650
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.ak12.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi", "burst", "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 2
SWEP.FireModeSound          = "IWP.ak12.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/556x45.mdl", Attachment = "shell", Pos = Vector(-1.27, 12.30, 1.48), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.918, -2.184, 0.979), Ang = Angle(-0.100, -0.043, 0.001), Zoom = 1.15 },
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

    Pivot          = Vector(2.92, 7.5, -4.5),
    AimPivot       = Vector(2.92, 5.5, -3.5),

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

SWEP.Bodygroups = { gl = 0, guard = 0, supp = 0, mount = 0 }

SWEP.AttachmentSlots = {
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_ac10632", "iwp_acog", "iwp_eot", "iwp_microt1", "iwp_specter" },
        Offsets = {
            iwp_ac10632 = { Bone = "b_wpn", Pos = Vector(-0.002, 4.532, 2.930), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_acog = { Bone = "b_wpn", Pos = Vector(-0.016, 11.811, 2.922), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_eot = { Bone = "b_wpn", Pos = Vector(0.010, 6.019, 2.983), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_microt1 = { Bone = "b_wpn", Pos = Vector(-0.016, 4.778, 3.072), Ang = Angle(0.000, 0.000, 0.000) },
            iwp_specter = { Bone = "b_wpn", Pos = Vector(-0.000, 11.865, 2.982), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_tgp_a" } },
    underbarrel = { Name = "Underbarrel", Attachments = { "iwp_ak12_gl" } },
}

SWEP.AttachmentOverrides = {
    iwp_ac10632 = { Model = "models/weapons/iwp/attachments/ac10632_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.917, -4.454, 0.143), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.004 } } } },
    iwp_acog = { Model = "models/weapons/iwp/attachments/acog_a99.mdl", Bodygroups = { mount = 2 }, Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.931, -4.347, 0.151), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.455, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } } },
    iwp_eot = { Model = "models/weapons/iwp/attachments/eot_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.905, -3.471, 0.090), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 8.380 } } } },
    iwp_microt1 = { Model = "models/weapons/iwp/attachments/microt1_a99.mdl", Bodygroups = { mount = 1 }, Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.931, -3.742, 0.001), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.417 } } } },
    iwp_specter = { Model = "models/weapons/iwp/attachments/specter_a99.mdl", Bodygroups = { mount = 3 }, Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.915, -3.218, 0.091), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.502, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } } },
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
    Close                 = { "iwp/shots/ak74/ak74_muzzle_stereo.ogg", "iwp/shots/ak74/ak74_muzzle_stereo1.ogg", "iwp/shots/ak74/ak74_muzzle_stereo10.ogg", "iwp/shots/ak74/ak74_muzzle_stereo2.ogg", "iwp/shots/ak74/ak74_muzzle_stereo3.ogg", "iwp/shots/ak74/ak74_muzzle_stereo4.ogg", "iwp/shots/ak74/ak74_muzzle_stereo5.ogg", "iwp/shots/ak74/ak74_muzzle_stereo6.ogg", "iwp/shots/ak74/ak74_muzzle_stereo7.ogg", "iwp/shots/ak74/ak74_muzzle_stereo8.ogg", "iwp/shots/ak74/ak74_muzzle_stereo9.ogg" },
    ShotTail              = { "iwp/tails/ak74/ak74_muzzle_stereo.ogg", "iwp/tails/ak74/ak74_muzzle_stereo1.ogg", "iwp/tails/ak74/ak74_muzzle_stereo10.ogg", "iwp/tails/ak74/ak74_muzzle_stereo2.ogg", "iwp/tails/ak74/ak74_muzzle_stereo3.ogg", "iwp/tails/ak74/ak74_muzzle_stereo4.ogg", "iwp/tails/ak74/ak74_muzzle_stereo5.ogg", "iwp/tails/ak74/ak74_muzzle_stereo6.ogg", "iwp/tails/ak74/ak74_muzzle_stereo7.ogg", "iwp/tails/ak74/ak74_muzzle_stereo8.ogg", "iwp/tails/ak74/ak74_muzzle_stereo9.ogg" },
    CloseIndoor           = { "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo1.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo10.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo2.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo3.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo4.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo5.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo6.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo7.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo8.ogg", "iwp/shots/ak74/indoor/stereo/ak74_muzzle_indoor_stereo9.ogg" },
    ShotTailIndoor        = { "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo1.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo10.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo2.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo3.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo4.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo5.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo6.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo7.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo8.ogg", "iwp/tails/ak74/indoor/stereo/ak74_muzzle_indoor_stereo9.ogg" },
    CloseSuppressed       = { "iwp/shots/ak74/ak74_silencer_stereo.ogg", "iwp/shots/ak74/ak74_silencer_stereo1.ogg", "iwp/shots/ak74/ak74_silencer_stereo2.ogg", "iwp/shots/ak74/ak74_silencer_stereo3.ogg", "iwp/shots/ak74/ak74_silencer_stereo4.ogg" },
    ShotTailSuppressed    = { "iwp/tails/ak74/ak74_silencer_stereo.ogg", "iwp/tails/ak74/ak74_silencer_stereo1.ogg", "iwp/tails/ak74/ak74_silencer_stereo2.ogg", "iwp/tails/ak74/ak74_silencer_stereo3.ogg", "iwp/tails/ak74/ak74_silencer_stereo4.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo1.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo10.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo2.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo3.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo4.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo5.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo6.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo7.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo8.ogg", "iwp/shots/ak74/indoor/stereo/ak74_silencer_indoor_stereo9.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo1.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo10.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo2.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo3.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo4.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo5.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo6.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo7.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo8.ogg", "iwp/tails/ak74/indoor/stereo/ak74_silencer_indoor_stereo9.ogg" },
    Distant               = { "iwp/ak74/mono/ak74_muzzle_mono_distant.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant1.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant10.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant2.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant3.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant4.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant5.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant6.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant7.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant8.ogg", "iwp/ak74/mono/ak74_muzzle_mono_distant9.ogg" },
    LastClick             = { "iwp/svu/svu_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.ak12.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_aanrms.ogg" })
sound.Add({ name = "IWP.ak12.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.ak12.gl_fire", channel = CHAN_WEAPON, volume = 1, level = 90, pitch = 100, sound = "iwp/gp25_shoot_stereo.ogg" })
sound.Add({ name = "IWP.ak12.gl_off", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_gl_deactivate.ogg" })
sound.Add({ name = "IWP.ak12.gl_on", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/abakan/abakan_gl_activate.ogg" })
sound.Add({ name = "IWP.ak12.gl_reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/gp25_grenload.ogg" })
sound.Add({ name = "IWP.ak12.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_aanrms.ogg" })
sound.Add({ name = "IWP.ak12.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak12/ak12_misfire.ogg" })
sound.Add({ name = "IWP.ak12.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak12/ak12_reload.ogg" })
sound.Add({ name = "IWP.ak12.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/ak12/ak12_reload_empty.ogg" })
sound.Add({ name = "IWP.ak12.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
