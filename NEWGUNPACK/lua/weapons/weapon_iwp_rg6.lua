AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "RG-6 Gnome"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Caliber, reloads, draw, hide, idle, shoots anims: Molphar, other anims: Strifer, open anim and adaptation: VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Launchers"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_rg6.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_rg6.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 4
SWEP.SlotPos        = 304

SWEP.Primary.ClipSize       = 6
SWEP.Primary.DefaultClip    = 6
SWEP.Primary.Ammo           = "SMG1_Grenade"
SWEP.Primary.Damage         = 0
SWEP.Primary.NumShots       = 1
SWEP.Primary.Spread         = 0.01
SWEP.Primary.RPM            = 100
SWEP.Primary.Recoil         = 3.0
SWEP.Primary.DryFireSound   = "IWP.rg6.dryfire"

SWEP.StartingMags           = 3
SWEP.ChamberRound           = false
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.rg6.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1
SWEP.InsertReload           = true
SWEP.TubeFed                = true
SWEP.RotaryInsert           = true
SWEP.SoundEvents = { insert = { { t = 0, s = "IWP.rg6.insert" } }, insert_first = { { t = 0, s = "IWP.rg6.insert" } } }

SWEP.Launcher               = true
SWEP.ShellModel             = ""
SWEP.Grenade = { Velocity = 2600, AlongBarrel = true, Damage = 150, Radius = 312.5, ArmDistance = 262, DudDamage = 35, Model = "models/weapons/iwp/attachments/vog25.mdl" }

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.990, -4.491, -5.911), Ang = Angle(14.868, -1.676, -7.448), Zoom = 1.1 },
}
SWEP.AimTime                = 0.35
SWEP.CameraAnimScale        = 0.5
SWEP.AimMoveSpeed           = 0.7
SWEP.VMRecoil = {
    Model          = "spring",
    Curve          = "rifle",
    CurveScale     = 0.85,
    CurveAimPosScale = 0.35,
    CurveSpeed     = 0.92,
    FirstShotCurve = 0.85,

    Pivot          = Vector(3.99, 7.5, -4.5),
    AimPivot       = Vector(3.99, 5.5, -3.5),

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


SWEP.MagRoundBones          = { "b_wpn_grenade_1", "b_wpn_grenade_2", "b_wpn_grenade_3", "b_wpn_grenade_4", "b_wpn_grenade_5", "b_wpn_grenade_6" }
SWEP.ParkedBones = {
    { Bone = "b_wpn_grenade1", Show = { "^base_insert" }, Window = { ["^base_insert_cyl1$"] = { 0, 0.647 }, ["^base_insert_first_cyl1$"] = { 0, 0.647 }, ["^base_insert_cyl2$"] = { 0, 0.706 }, ["^base_insert_first_cyl2$"] = { 0, 0.706 }, ["^base_insert_cyl3$"] = { 0, 0.686 }, ["^base_insert_first_cyl3$"] = { 0, 0.686 }, ["^base_insert_cyl4$"] = { 0, 0.725 }, ["^base_insert_first_cyl4$"] = { 0, 0.725 }, ["^base_insert_cyl5$"] = { 0, 0.647 }, ["^base_insert_first_cyl5$"] = { 0, 0.647 }, ["^base_insert_cyl6$"] = { 0, 0.667 }, ["^base_insert_first_cyl6$"] = { 0, 0.667 } } },
}

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_m79" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }

SWEP.FireSounds = {
    Close                 = { "iwp/gp25_shoot_stereo.ogg", "iwp/gp25_shoot_stereo1.ogg", "iwp/gp25_shoot_stereo2.ogg" },
    CloseIndoor           = { "iwp/gp25_shoot_indoor_stereo.ogg" },
    Mech                  = { "iwp/rg6/rg6_empty.ogg" },
    LastMech              = { "iwp/rg6/rg6_empty.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
}

sound.Add({ name = "IWP.rg6.close", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rg6/rg6_close.ogg" })
sound.Add({ name = "IWP.rg6.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/pkm/pkm_draw.ogg" })
sound.Add({ name = "IWP.rg6.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rg6/rg6_empty.ogg" })
sound.Add({ name = "IWP.rg6.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/assault_holster.ogg" })
sound.Add({ name = "IWP.rg6.insert", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = { "iwp/rg6/rg6_reload.ogg", "iwp/rg6/rg6_reload1.ogg", "iwp/rg6/rg6_reload2.ogg", "iwp/rg6/rg6_reload3.ogg", "iwp/rg6/rg6_reload4.ogg" } })
sound.Add({ name = "IWP.rg6.open", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/rg6/rg6_open.ogg" })
sound.Add({ name = "IWP.rg6.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
