AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "HK G28"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, misfire anim: VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Marksman Rifles"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_g28.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_g28.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "ar2"
SWEP.Slot           = 3
SWEP.SlotPos        = 257

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "AR2"
SWEP.Primary.Damage         = 72
SWEP.Primary.Spread         = 0.005
SWEP.Primary.RPM            = 500
SWEP.Primary.Recoil         = 1.4
SWEP.Primary.DryFireSound   = "IWP.g28.dryfire"

SWEP.StartingMags           = 6
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.g28.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/762x51.mdl", Attachment = "shell", Pos = Vector(-0.91, 1.16, 5.43), Velocity = Vector(-15, 150, 60), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "SCOPE", Zoom = 1.1, Pos = Vector(-2.958, -1.396, 0.631), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", Bone = "b_wpn", Pos = Vector(-0.026, 8.473, 4.840), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.610, Overscan = 1.03 }, PIP = { Magnification = 12, Min = 1.11, Max = 12, Start = 12, Step = 1.6095 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_crosshair_g28", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_crosshair_g28.mdl" } },
    { Name = "BACKUP", Zoom = 1.1, Pos = Vector(-2.958, -1.066, -1.296), Ang = Angle(0.091, -0.057, 0.000), Lens = { Attachment = "lens", Bone = "b_wpn", Pos = Vector(-0.020, 2.485, 6.758), Ang = Angle(0.000, -180.000, -90.000), Radius = 0.293 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.372 } },
}
SWEP.AimTime                = 0.34
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    Scale          = 2.0,
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(2.96, 7.5, -4.5),
    AimPivot       = Vector(2.96, 5.5, -3.5),

    Freq           = 0.70,
    FirstShotFreq  = 0.92,
    FirstShotKick  = 0.80,
    AttackFreq     = 1.45,
    AttackDamp     = 0.90,
    DampScale      = 0.86,
    Snap           = 0,

    Pitch          = 4.0,
    SemiPitch      = 3.0,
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
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_g28" } },
}

SWEP.MagRoundBones          = { "b_wpn_ammo1", "b_wpn_ammo2" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_mag30", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo1", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_ammo2", Gone = { ["^base_reload$"] = { 0.69231, 0.70192 }, ["^base_reloadempty$"] = { 0.60504, 0.61345 } } },
    { Bone = "b_wpn_mag30_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo1_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
    { Bone = "b_wpn_ammo2_2", Show = { "_reload$", "_reloadempty$" }, Window = { ["^base_reload$"] = { 0, 0.70192 }, ["^base_reloadempty$"] = { 0, 0.61345 } } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_sr25" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "762x51"
SWEP.MuzzleVelocity         = 860

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/g28/hk417_shoot_stereo.ogg", "iwp/shots/g28/hk417_shoot_stereo1.ogg", "iwp/shots/g28/hk417_shoot_stereo2.ogg", "iwp/shots/g28/hk417_shoot_stereo3.ogg" },
    ShotTail              = { "iwp/tails/g28/hk417_shoot_stereo.ogg", "iwp/tails/g28/hk417_shoot_stereo1.ogg", "iwp/tails/g28/hk417_shoot_stereo2.ogg", "iwp/tails/g28/hk417_shoot_stereo3.ogg" },
    CloseIndoor           = { "iwp/shots/g28/indoor/stereo/hk417_shoot_indoor_stereo.ogg", "iwp/shots/g28/indoor/stereo/hk417_shoot_indoor_stereo1.ogg", "iwp/shots/g28/indoor/stereo/hk417_shoot_indoor_stereo2.ogg", "iwp/shots/g28/indoor/stereo/hk417_shoot_indoor_stereo3.ogg" },
    ShotTailIndoor        = { "iwp/tails/g28/indoor/stereo/hk417_shoot_indoor_stereo.ogg", "iwp/tails/g28/indoor/stereo/hk417_shoot_indoor_stereo1.ogg", "iwp/tails/g28/indoor/stereo/hk417_shoot_indoor_stereo2.ogg", "iwp/tails/g28/indoor/stereo/hk417_shoot_indoor_stereo3.ogg" },
    CloseSuppressed       = { "iwp/shots/g28/hk417_silencer_stereo.ogg", "iwp/shots/g28/hk417_silencer_stereo1.ogg", "iwp/shots/g28/hk417_silencer_stereo2.ogg", "iwp/shots/g28/hk417_silencer_stereo3.ogg", "iwp/shots/g28/hk417_silencer_stereo4.ogg", "iwp/shots/g28/hk417_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/g28/hk417_silencer_stereo.ogg", "iwp/tails/g28/hk417_silencer_stereo1.ogg", "iwp/tails/g28/hk417_silencer_stereo2.ogg", "iwp/tails/g28/hk417_silencer_stereo3.ogg", "iwp/tails/g28/hk417_silencer_stereo4.ogg", "iwp/tails/g28/hk417_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/g28/indoor/stereo/hk417_silencer_indoor_stereo.ogg", "iwp/shots/g28/indoor/stereo/hk417_silencer_indoor_stereo1.ogg", "iwp/shots/g28/indoor/stereo/hk417_silencer_indoor_stereo2.ogg", "iwp/shots/g28/indoor/stereo/hk417_silencer_indoor_stereo3.ogg", "iwp/shots/g28/indoor/stereo/hk417_silencer_indoor_stereo4.ogg", "iwp/shots/g28/indoor/stereo/hk417_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/g28/indoor/stereo/hk417_silencer_indoor_stereo.ogg", "iwp/tails/g28/indoor/stereo/hk417_silencer_indoor_stereo1.ogg", "iwp/tails/g28/indoor/stereo/hk417_silencer_indoor_stereo2.ogg", "iwp/tails/g28/indoor/stereo/hk417_silencer_indoor_stereo3.ogg", "iwp/tails/g28/indoor/stereo/hk417_silencer_indoor_stereo4.ogg", "iwp/tails/g28/indoor/stereo/hk417_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/scar/scar_muzzle_mono_distant.ogg", "iwp/scar/scar_muzzle_mono_distant1.ogg", "iwp/scar/scar_muzzle_mono_distant2.ogg", "iwp/scar/scar_muzzle_mono_distant3.ogg", "iwp/scar/scar_muzzle_mono_distant4.ogg", "iwp/scar/scar_muzzle_mono_distant5.ogg" },
    LastClick             = { "iwp/scar/scar_click.ogg" },
    LastClickIndoor       = { "iwp/scar/scar_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.g28.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_a.ogg" })
sound.Add({ name = "IWP.g28.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/scar/scar_empty.ogg" })
sound.Add({ name = "IWP.g28.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_a.ogg" })
sound.Add({ name = "IWP.g28.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/g28/g28_misfire.ogg" })
sound.Add({ name = "IWP.g28.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/g28/g28_reload.ogg" })
sound.Add({ name = "IWP.g28.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/g28/g28_reload_empty.ogg" })
sound.Add({ name = "IWP.g28.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/l85/l85_firemode.ogg" })
