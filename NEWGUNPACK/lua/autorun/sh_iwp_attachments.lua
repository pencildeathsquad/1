AddCSLuaFile()

if not (SandSwep and SandSwep.RegisterAttachment) then include("autorun/sh_sandswep_attachments.lua") end
if not (SandSwep and SandSwep.RegisterAttachment) then return end

SandSwep.RegisterAttachment("iwp_1p78", {
    Name = "1P78 Kashtan (2.8x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/1p78_a99.mdl",
    Sights = { { Name = "1P78 KASHTAN", Zoom = 1.1, Pos = Vector(-2.900, -3.506, -0.069), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.591, Overscan = 1.03 }, PIP = { Magnification = 2.8 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_1p78_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_1p78_lens.mdl" } } },
    Stats = { AimTime = 1.12 },
})

SandSwep.RegisterAttachment("iwp_okp", {
    Name = "OKP-7", Slot = "optic",
    Model = "models/weapons/iwp/attachments/okp_a99.mdl",
    Sights = { { Name = "OKP-7", Zoom = 1.15, Pos = Vector(-2.735, -3.677, 0.100), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 1.404, H = 1.404 }, Reticle = { Texture = "models/weapons/iwp/reticles/okp7_scope_mark_okp7", Size = 8.177 } } },
    Stats = { AimTime = 1.04 },
})

SandSwep.RegisterAttachment("iwp_pso", {
    Name = "PSO-1M2-1 (4x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/pso_a99.mdl",
    Sights = { { Name = "PSO-1M2-1", Zoom = 1.1, Pos = Vector(-2.369, -1.828, 0.337), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.537, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso1m2_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso1m2_lens.mdl" } } },
    Stats = { AimTime = 1.18 },
})

SandSwep.RegisterAttachment("iwp_ekp", {
    Name = "EKP-8-02 Kobra", Slot = "optic",
    Model = "models/weapons/iwp/attachments/ekp_a99.mdl",
    Sights = { { Name = "EKP-8-02 KOBRA", Zoom = 1.15, Pos = Vector(-2.958, -3.695, -0.815), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 0.935, H = 0.935 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_kobra_ekp-8-02_mark", Size = 6.136 } } },
    Stats = { AimTime = 1.04 },
})

SandSwep.RegisterAttachment("iwp_rakurs", {
    Name = "1P76 Rakurs-A", Slot = "optic",
    Model = "models/weapons/iwp/attachments/rakurs_a99.mdl",
    Sights = { { Name = "1P76 RAKURS-A", Zoom = 1.15, Pos = Vector(-2.974, -4.377, -0.702), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.720 }, Reticle = { Texture = "models/weapons/iwp/reticles/1p76_rakurs_crosshair_rakurs", Size = 11.161 } } },
    Stats = { AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_ac10632", {
    Name = "Barska AC10632", Slot = "optic",
    Model = "models/weapons/iwp/attachments/ac10632_a99.mdl",
    Sights = { { Name = "BARSKA AC10632", Zoom = 1.15, Pos = Vector(-2.917, -4.454, 0.143), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.760 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 9.004 } } },
    Stats = { AimTime = 1.03 },
})

SandSwep.RegisterAttachment("iwp_acog", {
    Name = "Trijicon ACOG (4x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/acog_a99.mdl",
    Sights = { { Name = "TRIJICON ACOG", Zoom = 1.1, Pos = Vector(-2.931, -4.347, 0.151), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.455, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/acog_wpn_addon_scope_acog_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_acog_wpn_addon_scope_acog_lens.mdl" } } },
    Stats = { AimTime = 1.12 },
})

SandSwep.RegisterAttachment("iwp_eot", {
    Name = "EOTech XPS3-2", Slot = "optic",
    Model = "models/weapons/iwp/attachments/eot_a99.mdl",
    Sights = { { Name = "EOTECH XPS3-2", Zoom = 1.15, Pos = Vector(-2.905, -3.471, 0.090), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", W = 1.340, H = 0.997 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_eotech_mark", Size = 8.380 } } },
    Stats = { AimTime = 1.04 },
})

SandSwep.RegisterAttachment("iwp_microt1", {
    Name = "Aimpoint Micro T-1", Slot = "optic",
    Model = "models/weapons/iwp/attachments/microt1_a99.mdl",
    Sights = { { Name = "AIMPOINT MICRO T-1", Zoom = 1.15, Pos = Vector(-2.931, -3.742, 0.001), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.302 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_red_dot", Size = 3.417 } } },
    Stats = { AimTime = 1.03 },
})

SandSwep.RegisterAttachment("iwp_specter", {
    Name = "ELCAN SpecterDR (1-4x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/specter_a99.mdl",
    Sights = { { Name = "ELCAN SPECTERDR", Zoom = 1.1, Pos = Vector(-2.915, -3.218, 0.091), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.502, Overscan = 1.03 }, PIP = { Magnification = 4, Min = 1, Max = 4, Start = 4, Step = 4, Snap = true, Shutter = 0.45, Sound = "SandSwep.ElcanLever" }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_specterdr_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_specterdr_lens.mdl" } } },
    Stats = { AimTime = 1.14 },
})

SandSwep.RegisterAttachment("iwp_po4x34", {
    Name = "PO 4x34", Slot = "optic",
    Model = "models/weapons/iwp/attachments/po4x34_a99.mdl",
    Sights = { { Name = "PO 4X34", Zoom = 1.1, Pos = Vector(-3.012, -4.858, -0.472), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.534, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_crosshair_pu", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_crosshair_pu.mdl" } } },
    Stats = { AimTime = 1.16 },
})

SandSwep.RegisterAttachment("iwp_susat", {
    Name = "SUSAT (4x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/susat_a99.mdl",
    Sights = { { Name = "SUSAT", Zoom = 1.1, Pos = Vector(-3.180, -5.144, 0.544), Ang = Angle(0.003, -0.000, -0.013), Lens = { Attachment = "lens", Radius = 0.443, Overscan = 1.03, Offset = -0.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_susat", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_susat.mdl" } } },
    Stats = { AimTime = 1.15 },
})

SandSwep.RegisterAttachment("iwp_9x39scope", {
    Name = "PSO-1M2-1 9x39 (4x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/9x39scope_a99.mdl",
    Sights = { { Name = "PSO-1M2-1 9X39", Zoom = 1.1, Pos = Vector(-2.542, -2.084, 0.346), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.516, Overscan = 1.03 }, PIP = { Magnification = 4 }, Reticle = { Texture = "models/weapons/iwp/reticles/wpn_addon_scope_pso-1m2-1_lens", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_wpn_addon_scope_pso-1m2-1_lens.mdl" } } },
    Stats = { AimTime = 1.18 },
})

SandSwep.RegisterAttachment("iwp_pu", {
    Name = "PU (3.5x)", Slot = "optic",
    Model = "models/weapons/iwp/attachments/pu_a99.mdl",
    Sights = { { Name = "PU", Zoom = 1.1, Pos = Vector(-3.101, -5.299, 0.347), Ang = Angle(0, 0, 0), Lens = { Attachment = "lens", Radius = 0.373, Overscan = 1.03 }, PIP = { Magnification = 3.5 }, Reticle = { Texture = "models/weapons/iwp/reticles/crosshair_crosshair_pu", FillLens = true, Scale = 1.299, Mesh = "models/weapons/iwp/reticles/reticle_crosshair_crosshair_pu.mdl" } } },
    Stats = { AimTime = 1.12 },
})

SandSwep.RegisterAttachment("iwp_supp_45", {
    Name = ".45 ACP Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_57", {
    Name = "GEMTECH SFN57", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_9x18", {
    Name = "PBS 9x18", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_9x19", {
    Name = "GEMTECH Tundra-SV", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_9x21", {
    Name = "PBS 9x21", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_9x21_sr2m", {
    Name = "PBS 9x21 for SR-2MP", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_apb", {
    Name = "PBS for APB", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_ash12", {
    Name = "ASh-12 Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_g28", {
    Name = "B&T QD 7.62x51", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_gexagon", {
    Name = "Hexagon 12K", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_glock", {
    Name = "SilencerCo Osprey 9", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_groza", {
    Name = "Groza Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_mosin", {
    Name = "Mosin Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_mp9", {
    Name = "MP9 Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_nato", {
    Name = "SureFire SOCOM556-RC2", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_nato_762", {
    Name = "AAC 762-SDN-6", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_p90", {
    Name = "FN Attenuator", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_pbs1", {
    Name = "PBS-1", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_pbs_4", {
    Name = "PBS-4", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_sv98", {
    Name = "SV-98 Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_svd", {
    Name = "TGP-V", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_tgp_a", {
    Name = "TGP-A", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_vihr", {
    Name = "Vikhr Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_vityaz", {
    Name = "Vityaz Suppressor", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_supp_vpo", {
    Name = "Rotor 43", Slot = "muzzle",
    Bodygroups = { supp = 1 },
    MuzzleAttachment = "muzzle_supp",
    Suppressor = true,
    Stats = { Recoil = 0.9, AimTime = 1.05 },
})

SandSwep.RegisterAttachment("iwp_an94_gl", {
    Name = "GP-25 Kostyor", Slot = "underbarrel", GLName = "GP-25",
    Bodygroups = { gl = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GP-25 SIGHT", Pos = Vector(-1.379, -2.790, -9.653), Ang = Angle(26.870, -2.564, -4.333), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.an94.gl_fire", Model = "models/weapons/iwp/attachments/vog25.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_ak103_gl", {
    Name = "GP-25 Kostyor", Slot = "underbarrel", GLName = "GP-25",
    Bodygroups = { gl = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GP-25 SIGHT", Pos = Vector(-0.881, -0.656, -9.877), Ang = Angle(26.921, -2.576, -4.331), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.ak103.gl_fire", Model = "models/weapons/iwp/attachments/vog25.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_ak12_gl", {
    Name = "GP-25 Kostyor", Slot = "underbarrel", GLName = "GP-25",
    Bodygroups = { gl = 1, guard = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GP-25 SIGHT", Pos = Vector(-1.082, -2.798, -10.142), Ang = Angle(26.830, -2.518, -4.335), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.ak12.gl_fire", Model = "models/weapons/iwp/attachments/vog25.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_aks74n_gl", {
    Name = "GP-25 Kostyor", Slot = "underbarrel", GLName = "GP-25",
    Bodygroups = { gl = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GP-25 SIGHT", Pos = Vector(-0.881, -0.656, -9.877), Ang = Angle(26.921, -2.576, -4.331), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.aks74n.gl_fire", Model = "models/weapons/iwp/attachments/vog25.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_f2000_gl", {
    Name = "FN GL1", Slot = "underbarrel", GLName = "GL1",
    Bodygroups = { gl = 1, guard = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GL1 SIGHT", Pos = Vector(-4.635, -3.478, -3.371), Ang = Angle(11.743, -1.071, -5.299), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.f2000.gl_fire", Model = "models/weapons/iwp/attachments/m433.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_f2000t_gl", {
    Name = "FN GL1", Slot = "underbarrel", GLName = "GL1",
    Bodygroups = { gl = 1, guard = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GL1 SIGHT", Pos = Vector(-4.635, -3.478, -3.371), Ang = Angle(11.743, -1.071, -5.299), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.f2000t.gl_fire", Model = "models/weapons/iwp/attachments/m433.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_g36e_gl", {
    Name = "AG36", Slot = "underbarrel", GLName = "AG36",
    Bodygroups = { gl = 1, guard = 1 },
    AnimSet = "gl",
    GLSight = { Name = "AG36 SIGHT", Pos = Vector(-0.850, -2.415, -1.283), Ang = Angle(8.110, -0.199, -4.519), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.g36e.gl_fire", Model = "models/weapons/iwp/attachments/m433.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_groza_gl", {
    Name = "GP-5", Slot = "underbarrel", GLName = "GP-5",
    Bodygroups = { gl = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GP-5 SIGHT", Pos = Vector(-3.448, -3.209, -1.205), Ang = Angle(5.836, -0.937, -7.558), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.groza.gl_fire", Model = "models/weapons/iwp/attachments/vog25.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_storm_gl", {
    Name = "GP-5", Slot = "underbarrel", GLName = "GP-5",
    Bodygroups = { gl = 1, guard = 1 },
    AnimSet = "gl",
    GLSight = { Name = "GP-5 SIGHT", Pos = Vector(-3.448, -3.209, -1.205), Ang = Angle(5.836, -0.937, -7.558), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.storm.gl_fire", Model = "models/weapons/iwp/attachments/vog25.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_l85a2_gl", {
    Name = "L123A2 UGL", Slot = "underbarrel", GLName = "L123A2",
    Bodygroups = { gl = 1, guard = 1 },
    AnimSet = "gl",
    GLSight = { Name = "L123A2 SIGHT", Pos = Vector(-1.974, -3.180, -3.341), Ang = Angle(9.144, -0.209, -4.517), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.l85a2.gl_fire", Model = "models/weapons/iwp/attachments/m433.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_m4a1_gl", {
    Name = "M203", Slot = "underbarrel", GLName = "M203",
    Bodygroups = { gl = 1 },
    AnimSet = "gl",
    GLSight = { Name = "M203 SIGHT", Pos = Vector(-3.338, -2.090, -1.175), Ang = Angle(2.380, -0.487, -4.956), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.m4a1.gl_fire", Model = "models/weapons/iwp/attachments/m433.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_scarh_gl", {
    Name = "M203", Slot = "underbarrel", GLName = "M203",
    Bodygroups = { gl = 1 },
    AnimSet = "gl",
    GLSight = { Name = "M203 SIGHT", Pos = Vector(-3.322, -2.081, -1.206), Ang = Angle(2.440, -0.559, -4.627), Zoom = 1.1 },
    GL = { StartAmmo = 3, AlongBarrel = true, Sound = "IWP.scarh.gl_fire", Model = "models/weapons/iwp/attachments/m433.mdl" },
    Stats = { AimTime = 1.12, AimMoveSpeed = 0.94, Recoil = 0.92 },
})

SandSwep.RegisterAttachment("iwp_lr300_stock_folded", {
    Name = "Folded Stock", Slot = "stock",
    Model = "models/weapons/iwp/attachments/lr300_stock_folded.mdl",
    Bodygroups = { stock = 1 },
    AnimSet = "fold",
    Stats = { AimTime = 0.9, AimMoveSpeed = 1.08, Recoil = 1.2, RecoilLateral = 1.15 },
})

SandSwep.RegisterAttachment("iwp_lr300_irons_forward", {
    Name = "Forward Iron Sight", Slot = "optic",
    Model = "models/weapons/iwp/attachments/lr300_irons_forward.mdl",
    Bodygroups = { mount = 1 },
})

SandSwep.RegisterAttachment("iwp_gauss_mini", {
    Name = "Mini-IEMW Cartridge", Slot = "magazine",
    Bodygroups = { mag = 2 },
    Stats = { Wear = 2 },
})

SandSwep.RegisterAttachment("iwp_ammo_slug", {
    Name = "Slugs", Slot = "ammo", AmmoType = true,
    Pellets = 1,
    ViewSkin = 1,
    Tracer = 0,
    Stats = { Damage = 5.5, Spread = 0.074, Recoil = 1.167 },
    Force = 4,
})
