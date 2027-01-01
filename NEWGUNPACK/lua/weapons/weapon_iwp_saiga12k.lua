AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Saiga-12K"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: BSG, reloads anims: Roozban, other anims: Strifer; adapted by Roozban"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_saiga12k.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_saiga12k.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 296

SWEP.Primary.ClipSize       = 5
SWEP.Primary.DefaultClip    = 5
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 280
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.saiga12k.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.saiga12k.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-0.72, -10.11, 2.23), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.758, -2.959, 1.258), Ang = Angle(0.000, -0.000, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.2, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.76, 9.11, -2.76),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
    optic = {
        Name = "Optic", NoneName = "Iron Sights",
        Attachments = { "iwp_okp", "iwp_ekp", "iwp_rakurs" },
        Offsets = {
            iwp_okp = { Bone = "b_wpn", Pos = Vector(0.277, -3.255, 2.773), Ang = Angle(-0.000, 0.000, 0.000) },
            iwp_ekp = { Bone = "b_wpn", Pos = Vector(0.086, -2.095, 3.489), Ang = Angle(0.000, -0.000, 0.000) },
            iwp_rakurs = { Bone = "b_wpn", Pos = Vector(0.144, -1.136, 3.103), Ang = Angle(0.000, 0.000, 0.000) },
        },
    },
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_gexagon" } },
}

SWEP.AttachmentOverrides = {
    iwp_okp = { Model = "models/weapons/iwp/attachments/okp_a108.mdl", Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.494, -4.015, 0.302), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", W = 1.532, H = 1.532 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 9.922 } } } },
    iwp_ekp = { Model = "models/weapons/iwp/attachments/ekp_a99.mdl", Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.685, -2.771, -0.415), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.008 } } } },
    iwp_rakurs = { Model = "models/weapons/iwp/attachments/rakurs_a93.mdl", Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.627, -3.329, -0.029), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.677 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 10.589 } } } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet_red" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/saiga/saiga_muzzle_stereo.ogg", "iwp/shots/saiga/saiga_muzzle_stereo1.ogg", "iwp/shots/saiga/saiga_muzzle_stereo2.ogg", "iwp/shots/saiga/saiga_muzzle_stereo3.ogg", "iwp/shots/saiga/saiga_muzzle_stereo4.ogg", "iwp/shots/saiga/saiga_muzzle_stereo5.ogg", "iwp/shots/saiga/saiga_muzzle_stereo6.ogg", "iwp/shots/saiga/saiga_muzzle_stereo7.ogg" },
    ShotTail              = { "iwp/tails/saiga/saiga_muzzle_stereo.ogg", "iwp/tails/saiga/saiga_muzzle_stereo1.ogg", "iwp/tails/saiga/saiga_muzzle_stereo2.ogg", "iwp/tails/saiga/saiga_muzzle_stereo3.ogg", "iwp/tails/saiga/saiga_muzzle_stereo4.ogg", "iwp/tails/saiga/saiga_muzzle_stereo5.ogg", "iwp/tails/saiga/saiga_muzzle_stereo6.ogg", "iwp/tails/saiga/saiga_muzzle_stereo7.ogg" },
    CloseIndoor           = { "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo1.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo2.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo3.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo4.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo5.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo6.ogg", "iwp/shots/saiga/indoor/stereo/saiga_muzzle_indoor_stereo7.ogg" },
    ShotTailIndoor        = { "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo1.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo2.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo3.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo4.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo5.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo6.ogg", "iwp/tails/saiga/indoor/stereo/saiga_muzzle_indoor_stereo7.ogg" },
    CloseSuppressed       = { "iwp/shots/saiga/saiga_silencer_stereo.ogg", "iwp/shots/saiga/saiga_silencer_stereo1.ogg", "iwp/shots/saiga/saiga_silencer_stereo2.ogg", "iwp/shots/saiga/saiga_silencer_stereo3.ogg", "iwp/shots/saiga/saiga_silencer_stereo4.ogg", "iwp/shots/saiga/saiga_silencer_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/saiga/saiga_silencer_stereo.ogg", "iwp/tails/saiga/saiga_silencer_stereo1.ogg", "iwp/tails/saiga/saiga_silencer_stereo2.ogg", "iwp/tails/saiga/saiga_silencer_stereo3.ogg", "iwp/tails/saiga/saiga_silencer_stereo4.ogg", "iwp/tails/saiga/saiga_silencer_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo1.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo2.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo3.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo4.ogg", "iwp/shots/saiga/indoor/stereo/saiga_silencer_indoor_stereo5.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo1.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo2.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo3.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo4.ogg", "iwp/tails/saiga/indoor/stereo/saiga_silencer_indoor_stereo5.ogg" },
    Distant               = { "iwp/saiga/saiga_muzzle_mono_distant.ogg", "iwp/saiga/saiga_muzzle_mono_distant1.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.saiga12k.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_acgc.ogg" })
sound.Add({ name = "IWP.saiga12k.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/ak_empty.ogg" })
sound.Add({ name = "IWP.saiga12k.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_acgc.ogg" })
sound.Add({ name = "IWP.saiga12k.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/saiga/saiga_misfire.ogg" })
sound.Add({ name = "IWP.saiga12k.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/saiga/saiga_reload.ogg" })
sound.Add({ name = "IWP.saiga12k.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/saiga/saiga_reload_empty.ogg" })
sound.Add({ name = "IWP.saiga12k.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
