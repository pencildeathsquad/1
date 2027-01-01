-- S.T.A.L.K.E.R. the Local Project
Schema.name = "S.T.A.L.K.E.R. the Local Project"
Schema.author = "Dentsonnes"
Schema.description = "Локальная Зона. Своя история — свои правила."
Schema.logo = "materials/stalker_local_project/logo.png"

ix.faction.LoadFromDir("schema/factions")

ix.util.Include("cl_schema.lua")
ix.util.Include("cl_total_ui.lua")
ix.util.Include("cl_tab_ui.lua")
ix.util.Include("cl_pda.lua")
ix.util.Include("sv_schema.lua")

-- Persistent rank progression and private rank-up notifications.
ix.util.Include("ranks/sh_ranks.lua")
ix.util.Include("ranks/sv_ranks.lua")
ix.util.Include("ranks/cl_ranks.lua")
ix.util.Include("sv_legacy_item_cleanup.lua")

-- Faction voice phrase registry and spatial voice playback.
ix.util.Include("voices/sh_voices.lua")
ix.util.Include("voices/sv_voices.lua")
ix.util.Include("voices/cl_voices.lua")

-- Random faction-specific spatial death voice audio.
ix.util.Include("sv_death_voices.lua")
ix.util.Include("cl_death_voices.lua")

-- Spatial player damage reactions (initial audio pack: Monolith).
ix.util.Include("sv_player_hurt_sounds.lua")
ix.util.Include("cl_player_hurt_sounds.lua")

-- Reputation core (stage 09.1).
ix.util.Include("reputation/sh_reputation.lua")
ix.util.Include("reputation/sh_faction_relations.lua")
ix.util.Include("reputation/sh_npc_factions.lua")
ix.util.Include("reputation/sv_npc_factions.lua")
ix.util.Include("reputation/sv_reputation.lua")
ix.util.Include("reputation/sv_reputation_events.lua")
ix.util.Include("reputation/sh_mutants.lua")
ix.util.Include("reputation/sv_mutants.lua")
ix.util.Include("ranks/sv_rank_kills.lua")
ix.util.Include("reputation/cl_reputation.lua")
ix.util.Include("sv_pda.lua")
ix.util.Include("cl_hooks.lua")
ix.util.Include("sh_hooks.lua")
ix.util.Include("sv_hooks.lua")
ix.util.Include("meta/sh_character.lua")
ix.util.Include("meta/sh_player.lua")

-- Anomaly TFA arsenal: Helix weapon and ammunition inventory items.
ix.util.Include("weaponry/sh_anomaly_weights.lua")
ix.util.Include("weaponry/sh_anomaly_catalog.lua")
-- Artifacts and handheld detectors are native Helix items; belt effects remain inactive.
ix.util.Include("weaponry/sh_artifacts_detectors.lua")
ix.util.Include("weaponry/sh_anomaly_interaction.lua")
-- Additive magazine unloading; leaves the working arsenal interaction layer untouched.
ix.util.Include("weaponry/sh_anomaly_unload.lua")
-- Description-only data layer; does not modify arsenal spawning or interactions.
ix.util.Include("weaponry/sh_anomaly_descriptions.lua")
ix.util.Include("weaponry/sv_weight.lua")
-- Weapon-only movement penalties; armor capacity bonuses are supported for later use.
ix.util.Include("weaponry/sv_weight_movement.lua")
ix.util.Include("weaponry/sv_weapon_audit.lua")
ix.util.Include("weaponry/sh_inventory_setup.lua")
-- Replaced the artwork-aligned Helix grid with the independent SLP inventory renderer.
ix.util.Include("weaponry/cl_inventory_grid.lua")
ix.util.Include("weaponry/cl_weight.lua")

-- Additive IWP/Sandstorm item framework. The legacy Anomaly arsenal remains active.
-- Register exact Anomaly calibre/variant mappings before generating IWP item definitions.
ix.util.Include("weaponry/iwp/sh_iwp_ammo_registry.lua")
ix.util.Include("weaponry/iwp/sh_iwp_registry.lua")
ix.util.Include("weaponry/iwp/sh_iwp_ammo_actions.lua")
ix.util.Include("weaponry/iwp/sh_iwp_gl.lua")
ix.util.Include("weaponry/iwp/sv_iwp_state.lua")
ix.util.Include("weaponry/iwp/sv_iwp_equip.lua")
ix.util.Include("weaponry/iwp/sv_iwp_ammo.lua")
ix.util.Include("weaponry/iwp/sv_iwp_gl.lua")
-- Override the packed IWP PDA from the server schema; do not edit the GMA.
ix.util.Include("weaponry/iwp/sh_iwp_pda_override.lua")
