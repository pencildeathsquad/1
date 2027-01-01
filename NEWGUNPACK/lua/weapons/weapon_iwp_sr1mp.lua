AddCSLuaFile()

SWEP.Base           = "weapon_iwp_base"
SWEP.PrintName      = "SR-1MP Gyurza"
SWEP.Author         = "rtx"
SWEP.Purpose        = "I.W.P. - Model: SAM61, Textures: r0tzbua, silencer model/texture: SAM61, anims: Strifer; adapted by VOIN"
SWEP.Category       = "Sandstorm - IWP"
SWEP.SubCategory    = "Pistols"
SWEP.Spawnable      = true

SWEP.ViewModel      = "models/weapons/v_iwp_sr1mp.mdl"
SWEP.WorldModel     = "models/weapons/w_iwp_sr1mp.mdl"
SWEP.UseHands       = true
SWEP.HandScaleMul   = 1
SWEP.NoHandScale    = true
SWEP.ViewModelFOV   = 75
SWEP.HoldType       = "pistol"
SWEP.Slot           = 1
SWEP.SlotPos        = 250

SWEP.Primary.ClipSize       = 18
SWEP.Primary.DefaultClip    = 18
SWEP.Primary.Ammo           = "Pistol"
SWEP.Primary.Damage         = 42
SWEP.Primary.Spread         = 0.011
SWEP.Primary.RPM            = 310
SWEP.Primary.Recoil         = 0.8
SWEP.Primary.DryFireSound   = "IWP.sr1mp.dryfire"

SWEP.StartingMags           = 5
SWEP.ChamberRound           = true
SWEP.FireModes              = { "semi" }
SWEP.DefaultFireMode        = "semi"
SWEP.BurstCount             = 3
SWEP.FireModeSound          = "IWP.sr1mp.selector"
SWEP.FireModeSoundLevel     = 70
SWEP.FireModeSoundVolume    = 1

SWEP.Ejects = {
    { Model = "models/weapons/sandswep/casings/9x19.mdl", Attachment = "shell", Pos = Vector(0.11, -13.84, 8.16), Velocity = Vector(-10, 100, 120), WorldScale = 2.19 },
}

SWEP.Sights = {
    { Name = "IRONS", Pos = Vector(-3.248, -0.002, 1.604), Ang = Angle(0.029, -0.042, 0.003), Zoom = 1.15 },
}
SWEP.AimTime                = 0.22
SWEP.CameraAnimScale        = 0.25
SWEP.VMRecoil            = { Curve = "pistol", Scale = 1.0, PosScale = 1.0, AimPosScale = 0.07, AimRotScale = 1.2, Bounce = 0.75, Speed = 1.4, Shake = { Pitch = 0.7, Yaw = 0.9, Roll = 2.2, Freq = 24, Decay = 13 }, Pivot = Vector(3.25, 16.53, -3.10),
    Accumulate = { Back = 0.4, Pitch = 1.3, Yaw = 0.4, Max = 5, Decay = 3 } }

SWEP.Bodygroups = { supp = 0 }

SWEP.AttachmentSlots = {
    muzzle = { Name = "Muzzle", NoneName = "None", Attachments = { "iwp_supp_9x21" } },
}

SWEP.MagRoundBones          = { "b_wpn_bullet2", "b_wpn_bullet3", "b_wpn_bullet4", "b_wpn_bullet5", "b_wpn_bullet6", "b_wpn_bullet7", "b_wpn_bullet8", "b_wpn_bullet9", "b_wpn_bullet10", "b_wpn_bullet11", "b_wpn_bullet12", "b_wpn_bullet13", "b_wpn_bullet14", "b_wpn_bullet15", "b_wpn_bullet16", "b_wpn_bullet17", "b_wpn_bullet18", "b_wpn_bullet19" }

SWEP.AnimConvention         = true

SWEP.MuzzleFX               = { fp = { "iwp_fas_pistol_red" }, supp = "iwp_fas_suppressed" }
SWEP.Calibre                = "9x21"
SWEP.MuzzleVelocity         = 435

SWEP.ReloadSpeed            = 1
SWEP.Malfunctions           = { Chance = 0.0015, Weights = { misfire = 50, feed = 50, shell = 0, softslide = 0, hardslide = 0 } }
SWEP.MalfunctionBodygroups  = { chamber = { default = 1 } }

SWEP.FireSounds = {
    Close                 = { "iwp/shots/sr1m/muzzle_sr1mp_stereo.ogg", "iwp/shots/sr1m/muzzle_sr1mp_stereo1.ogg", "iwp/shots/sr1m/muzzle_sr1mp_stereo2.ogg", "iwp/shots/sr1m/muzzle_sr1mp_stereo3.ogg", "iwp/shots/sr1m/muzzle_sr1mp_stereo4.ogg", "iwp/shots/sr1m/muzzle_sr1mp_stereo5.ogg" },
    ShotTail              = { "iwp/tails/sr1m/muzzle_sr1mp_stereo.ogg", "iwp/tails/sr1m/muzzle_sr1mp_stereo1.ogg", "iwp/tails/sr1m/muzzle_sr1mp_stereo2.ogg", "iwp/tails/sr1m/muzzle_sr1mp_stereo3.ogg", "iwp/tails/sr1m/muzzle_sr1mp_stereo4.ogg", "iwp/tails/sr1m/muzzle_sr1mp_stereo5.ogg" },
    CloseIndoor           = { "iwp/shots/sr1m/indoor/stereo/muzzle_sr1mp_indoor_stereo.ogg", "iwp/shots/sr1m/indoor/stereo/muzzle_sr1mp_indoor_stereo1.ogg" },
    ShotTailIndoor        = { "iwp/tails/sr1m/indoor/stereo/muzzle_sr1mp_indoor_stereo.ogg", "iwp/tails/sr1m/indoor/stereo/muzzle_sr1mp_indoor_stereo1.ogg" },
    CloseSuppressed       = { "iwp/shots/sr1m/silencer_sr1mp_stereo.ogg", "iwp/shots/sr1m/silencer_sr1mp_stereo1.ogg", "iwp/shots/sr1m/silencer_sr1mp_stereo2.ogg", "iwp/shots/sr1m/silencer_sr1mp_stereo3.ogg", "iwp/shots/sr1m/silencer_sr1mp_stereo4.ogg", "iwp/shots/sr1m/silencer_sr1mp_stereo5.ogg" },
    ShotTailSuppressed    = { "iwp/tails/sr1m/silencer_sr1mp_stereo.ogg", "iwp/tails/sr1m/silencer_sr1mp_stereo1.ogg", "iwp/tails/sr1m/silencer_sr1mp_stereo2.ogg", "iwp/tails/sr1m/silencer_sr1mp_stereo3.ogg", "iwp/tails/sr1m/silencer_sr1mp_stereo4.ogg", "iwp/tails/sr1m/silencer_sr1mp_stereo5.ogg" },
    CloseSuppressedIndoor = { "iwp/shots/sr1m/indoor/stereo/silencer_sr1mp_indoor_stereo.ogg", "iwp/shots/sr1m/indoor/stereo/silencer_sr1mp_indoor_stereo1.ogg" },
    ShotTailSuppressedIndoor = { "iwp/tails/sr1m/indoor/stereo/silencer_sr1mp_indoor_stereo.ogg", "iwp/tails/sr1m/indoor/stereo/silencer_sr1mp_indoor_stereo1.ogg" },
    Distant               = { "iwp/sr1m/mono/muzzle_sr1mp_mono_distant.ogg", "iwp/sr1m/mono/muzzle_sr1mp_mono_distant1.ogg", "iwp/sr1m/mono/muzzle_sr1mp_mono_distant2.ogg", "iwp/sr1m/mono/muzzle_sr1mp_mono_distant3.ogg", "iwp/sr1m/mono/muzzle_sr1mp_mono_distant4.ogg", "iwp/sr1m/mono/muzzle_sr1mp_mono_distant5.ogg" },
    LastClick             = { "iwp/sr1m/sr1m_click.ogg" },
    ClosePitch            = { 100, 100 },
    CloseLevel            = 95,
    ShotTailDelay         = 0.45,
}

sound.Add({ name = "IWP.sr1mp.draw", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/draw_ps.ogg" })
sound.Add({ name = "IWP.sr1mp.dryfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/usp45/usp45_empty.ogg" })
sound.Add({ name = "IWP.sr1mp.holster", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/hide_umv.ogg" })
sound.Add({ name = "IWP.sr1mp.misfire", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sr1m/sr1m_misfire.ogg" })
sound.Add({ name = "IWP.sr1mp.reload", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sr1m/sr1m_reload.ogg" })
sound.Add({ name = "IWP.sr1mp.reload_empty", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/sr1m/sr1m_reload_empty.ogg" })
sound.Add({ name = "IWP.sr1mp.selector", channel = CHAN_AUTO, volume = 1, level = 70, pitch = 100, sound = "iwp/firemode.ogg" })
