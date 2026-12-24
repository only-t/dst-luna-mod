local prefabs = {  }

table.insert(prefabs, CreatePrefabSkin("luna_none", {
	assets = {
		Asset("ANIM", "anim/luna.zip"),
		Asset("ANIM", "anim/ghost_luna_build.zip"),
		Asset("ANIM", "anim/player_idles_luna.zip")
	},
	skins = {
		normal_skin = "luna",
		lunar_monster_skin = "lunar_monster",
		ghost_skin = "ghost_luna_build"
	},

	base_prefab = "luna",
	build_name_override = "luna",

	type = "base",
	rarity = "Character",

	skin_tags = { "BASE", "LUNA" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_triumphant", {
	assets = {
		Asset("ANIM", "anim/ms_luna_triumphant.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_triumphant.zip"),
        Asset("ANIM", "anim/ms_ghost_luna_build_triumphant.zip")
	},
	skins = {
		normal_skin = "ms_luna_triumphant",
		lunar_monster_skin = "ms_lunar_monster_triumphant",
		ghost_skin = "ms_ghost_luna_build_triumphant"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_triumphant",

	torso_untuck_builds = { "ms_luna_triumphant" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "SHADOW" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_hallowed", {
	assets = {
		Asset("ANIM", "anim/ms_luna_hallowed.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_hallowed.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_hallowed.zip")
	},
	skins = {
		normal_skin = "ms_luna_hallowed",
		lunar_monster_skin = "ms_lunar_monster_hallowed",
		ghost_skin = "ms_ghost_luna_build_hallowed"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_hallowed",

	torso_untuck_builds = { "ms_luna_hallowed" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "COSTUME" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_verdant", {
	assets = {
		Asset("ANIM", "anim/ms_luna_verdant.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_verdant.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_verdant.zip")
	},
	skins = {
		normal_skin = "ms_luna_verdant",
		lunar_monster_skin = "ms_lunar_monster_verdant",
		ghost_skin = "ms_ghost_luna_build_verdant"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_verdant",

	torso_untuck_builds = { "ms_luna_verdant" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "VARG" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_moonbound", {
	assets = {
		Asset("ANIM", "anim/ms_luna_moonbound.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_moonbound.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_moonbound.zip")
	},
	skins = {
		normal_skin = "ms_luna_moonbound",
		lunar_monster_skin = "ms_lunar_monster_moonbound",
		ghost_skin = "ms_ghost_luna_build_moonbound"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_moonbound",

	torso_untuck_builds = { "ms_luna_moonbound" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "LUNAR" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_snowfallen", {
	assets = {
		Asset("ANIM", "anim/ms_luna_snowfallen.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_snowfallen.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_snowfallen.zip")
	},
	skins = {
		normal_skin = "ms_luna_snowfallen",
		lunar_monster_skin = "ms_lunar_monster_snowfallen",
		ghost_skin = "ms_ghost_luna_build_snowfallen"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_snowfallen",

	torso_untuck_builds = { "ms_luna_snowfallen" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "ICE" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_roseate", {
	assets = {
		Asset("ANIM", "anim/ms_luna_roseate.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_roseate.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_roseate.zip")
	},
	skins = {
		normal_skin = "ms_luna_roseate",
		lunar_monster_skin = "ms_lunar_monster_roseate",
		ghost_skin = "ms_ghost_luna_build_roseate"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_roseate",

	torso_untuck_builds = { "ms_luna_roseate" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "ROSE"}
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_formal", {
	assets = {
		Asset("ANIM", "anim/ms_luna_formal.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_formal.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_formal.zip")
	},
	skins = {
		normal_skin = "ms_luna_formal",
		lunar_monster_skin = "ms_lunar_monster_formal",
		ghost_skin = "ms_ghost_luna_build_formal"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_formal",

	torso_untuck_builds = { "ms_luna_formal" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "FORMAL" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_survivor", {
	assets = {
		Asset("ANIM", "anim/ms_luna_survivor.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_survivor.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_survivor.zip")
	},
	skins = {
		normal_skin = "ms_luna_survivor",
		lunar_monster_skin = "ms_lunar_monster_survivor",
		ghost_skin = "ms_ghost_luna_build_survivor",
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_survivor",

	torso_untuck_builds = { "ms_luna_survivor" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "SURVIVOR" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_victorian", {
	assets = {
		Asset("ANIM", "anim/ms_luna_victorian.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_victorian.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_victorian.zip")
	},
	skins = {
		normal_skin = "ms_luna_victorian",
		lunar_monster_skin = "ms_lunar_monster_victorian",
		ghost_skin = "ms_ghost_luna_build_victorian"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_victorian",

	torso_untuck_builds = { "ms_luna_victorian" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "VICTORIAN" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_costume", {
	assets = {
		Asset("ANIM", "anim/ms_luna_costume.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_costume.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_costume.zip")
	},
	skins = {
		normal_skin = "ms_luna_costume",
		lunar_monster_skin = "ms_lunar_monster_costume",
		ghost_skin = "ms_ghost_luna_build_costume"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_costume",

	torso_untuck_builds = { "ms_luna_costume" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "HALLOWED" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_equinor", {
	assets = {
		Asset("ANIM", "anim/ms_luna_equinor.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_equinor.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_equinor.zip")
	},
	skins = {
		normal_skin = "ms_luna_equinor",
		lunar_monster_skin = "ms_lunar_monster_equinor",
		ghost_skin = "ms_ghost_luna_build_equinor"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_equinor",

	torso_untuck_builds = { "ms_luna_equinor" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "SPRING" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_swashbuckler", {
	assets = {
		Asset("ANIM", "anim/ms_luna_swashbuckler.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_swashbuckler.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_swashbuckler.zip")
	},
	skins = {
		normal_skin = "ms_luna_swashbuckler",
		lunar_monster_skin = "ms_lunar_monster_swashbuckler",
		ghost_skin = "ms_ghost_luna_build_swashbuckler"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_swashbuckler",

	torso_untuck_builds = { "ms_luna_swashbuckler" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "PIRATE" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_gladiator", {
	assets = {
		Asset("ANIM", "anim/ms_luna_gladiator.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_gladiator.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_gladiator.zip")
	},
	skins = {
		normal_skin = "ms_luna_gladiator",
		lunar_monster_skin = "ms_lunar_monster_gladiator",
		ghost_skin = "ms_ghost_luna_build_gladiator"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_gladiator",

	torso_untuck_builds = { "ms_luna_gladiator" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "LAVA" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_masquerade", {
	assets = {
		Asset("ANIM", "anim/ms_luna_masquerade.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_masquerade.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_masquerade.zip")
	},
	skins = {
		normal_skin = "ms_luna_masquerade",
		lunar_monster_skin = "ms_lunar_monster_masquerade",
		ghost_skin = "ms_ghost_luna_build_masquerade"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_masquerade",

	torso_untuck_builds = { "ms_luna_masquerade" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA", "MASQUERADE" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_stampeder", {
	assets = {
		Asset("ANIM", "anim/ms_luna_stampeder.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_stampeder.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_stampeder.zip")
	},
	skins = {
		normal_skin = "ms_luna_stampeder",
		lunar_monster_skin = "ms_lunar_monster_stampeder",
		ghost_skin = "ms_ghost_luna_build_stampeder"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_stampeder",

	torso_untuck_builds = { "ms_luna_stampeder" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_merrymaker", {
	assets = {
		Asset("ANIM", "anim/ms_luna_merrymaker.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_merrymaker.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_merrymaker.zip")
	},
	skins = {
		normal_skin = "ms_luna_merrymaker",
		lunar_monster_skin = "ms_lunar_monster_merrymaker",
		ghost_skin = "ms_ghost_luna_build_merrymaker"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_merrymaker",

	torso_untuck_builds = { "ms_luna_merrymaker" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA"  }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_archaic", {
	assets = {
		Asset("ANIM", "anim/ms_luna_archaic.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_archaic.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_archaic.zip")
	},
	skins = {
		normal_skin = "ms_luna_archaic",
		lunar_monster_skin = "ms_lunar_monster_archaic",
		ghost_skin = "ms_ghost_luna_build_archaic"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_archaic",

	torso_untuck_builds = { "ms_luna_archaic" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_confectioned", {
	assets = {
		Asset("ANIM", "anim/ms_luna_confectioned.zip"),
		Asset("ANIM", "anim/ms_lunar_monster_confectioned.zip"),
		Asset("ANIM", "anim/ms_ghost_luna_build_confectioned.zip")
	},
	skins = {
		normal_skin = "ms_luna_confectioned",
		lunar_monster_skin = "ms_lunar_monster_confectioned",
		ghost_skin = "ms_ghost_luna_build_confectioned"
	},

	base_prefab = "luna",
	build_name_override = "ms_luna_confectioned",

	torso_untuck_builds = { "ms_luna_confectioned" },
	type = "base",
	rarity = "ModMade",

	skin_tags = { "BASE", "LUNA" }
}))

table.insert(prefabs, CreatePrefabSkin("ms_luna_hazard", {
	assets = {
		Asset("ANIM", "anim/ms_lunar_monster_hazard.zip")
	},
	base_prefab = "luna",
	type = "base",
	build_name_override = "ms_luna_hazard",
	rarity = "ModMade",
	skin_tags = {  },
	required_skin = "wilson_hazard",
	bigportrait_anim = {build = "bigportraits/ms_luna_hazard.xml", symbol = "ms_luna_hazard_oval.tex" },
	skins = { ghost_skin = "ghost_luna_build", lunar_monster_skin = "ms_lunar_monster_hazard", normal_skin = "ms_luna_hazard" }
}))

return unpack(prefabs)