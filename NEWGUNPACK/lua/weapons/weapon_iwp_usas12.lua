AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "Daewoo USAS-12"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model/Textures: Luchador, reloads and misfire anims: NWI, VOIN, other anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Shotguns"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_usas12.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_usas12.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "shotgun"
SWEP.Slot           = 3
SWEP.SlotPos        = 300

SWEP.Primary.ClipSize       = 20
SWEP.Primary.DefaultClip    = 20
SWEP.Primary.Ammo           = "Buckshot"
SWEP.Primary.Damage         = 24
SWEP.Primary.NumShots       = 8
SWEP.Primary.Spread         = 0.044
SWEP.Primary.RPM            = 360
SWEP.Primary.Recoil         = 3.2
SWEP.Primary.DryFireSound   = "IWP.usas12.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "auto" }
SWEP.DefaultFireMode        = "auto"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.usas12.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/iwp/casings/12ga.mdl", Attachment = "shell", Pos = Vector(-0.89, -8.37, 5.77), Velocity = Vector(-15, 150, 60), WorldScale = 2.19, Sounds = { "player/pl_shell1.wav", "player/pl_shell2.wav", "player/pl_shell3.wav" } },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-2.727, -2.488, 0.710), Ang = Angle(0.043, -0.014, 0.001), Zoom = 1.15 },
}
SWEP.AimTime                = 0.32
SWEP.CameraAnimScale        = 0.5
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.4, AimPosScale = 0.21, AimRotScale = 1.2, Bounce = 0.75, Speed = 0.95, Shake = { Pitch = 0.5, Yaw = 0.6, Roll = 1.5, Freq = 18, Decay = 13 }, Pivot = Vector(2.73, 8.54, -2.21),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }


SWEP.AttachmentSlots = {
    ammo = { Name = "Ammo", NoneName = "Buckshot", Attachments = { "iwp_ammo_slug" }, MenuAnchor = "b_wpn" },
}

SWEP.MagRoundBones          = { "b_wpn_bullet1_red", "b_wpn_bullet2_red" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_shotgun" }, supp = "iwp_fas_suppressed" }

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/aa12/aa12_muzzle_stereo.ogg", "iwp/shots/aa12/aa12_muzzle_stereo1.ogg", "iwp/shots/aa12/aa12_muzzle_stereo2.ogg", "iwp/shots/aa12/aa12_muzzle_stereo3.ogg", "iwp/shots/aa12/aa12_muzzle_stereo4.ogg", "iwp/shots/aa12/aa12_muzzle_stereo5.ogg" },
    ShotTail              = { "iwp/tails/aa12/aa12_muzzle_stereo.ogg", "iwp/tails/aa12/aa12_muzzle_stereo1.ogg", "iwp/tails/aa12/aa12_muzzle_stereo2.ogg", "iwp/tails/aa12/aa12_muzzle_stereo3.ogg", "iwp/tails/aa12/aa12_muzzle_stereo4.ogg", "iwp/tails/aa12/aa12_muzzle_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/aa12/indoor/stereo/aa12_muzzle_indoor_stereo.ogg", "iwp/shots/aa12/indoor/stereo/aa12_muzzle_indoor_stereo1.ogg", "iwp/shots/aa12/indoor/stereo/aa12_muzzle_indoor_stereo2.ogg", "iwp/shots/aa12/indoor/stereo/aa12_muzzle_indoor_stereo3.ogg", "iwp/shots/aa12/indoor/stereo/aa12_muzzle_indoor_stereo4.ogg", "iwp/shots/aa12/indoor/stereo/aa12_muzzle_indoor_stereo5.ogg" },
    ShotTailIndoor        = { "iwp/tails/aa12/indoor/stereo/aa12_muzzle_indoor_stereo.ogg", "iwp/tails/aa12/indoor/stereo/aa12_muzzle_indoor_stereo1.ogg", "iwp/tails/aa12/indoor/stereo/aa12_muzzle_indoor_stereo2.ogg", "iwp/tails/aa12/indoor/stereo/aa12_muzzle_indoor_stereo3.ogg", "iwp/tails/aa12/indoor/stereo/aa12_muzzle_indoor_stereo4.ogg", "iwp/tails/aa12/indoor/stereo/aa12_muzzle_indoor_stereo5.ogg" },
    LastClick             = { "iwp/aa12/aa12_click.ogg" },
    LastClickIndoor       = { "iwp/aa12/aa12_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.usas12.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/aa12/aa12_draw.ogg" })
sound.Add({ name = "IWP.usas12.dryfire", channel = CHAN_AUTO, volume = 0.5, level = 70, pitch = 100, sound = "iwp/aa12/aa12_empty.ogg" })
sound.Add({ name = "IWP.usas12.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/aa12/aa12_holster.ogg" })
sound.Add({ name = "IWP.usas12.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usas12/usas12_misfire.ogg" })
sound.Add({ name = "IWP.usas12.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usas12/usas12_reload.ogg" })
sound.Add({ name = "IWP.usas12.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usas12/usas12_reload_empty.ogg" })
sound.Add({ name = "IWP.usas12.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
