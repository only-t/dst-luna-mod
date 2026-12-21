_G.shepherds_staff_init_fn = function(inst, build_name)
	_G.basic_init_fn(inst, build_name, "shepherds_staff")
end

_G.shepherds_staff_clear_fn = function(inst)
	_G.basic_clear_fn(inst, "shepherds_staff")
end

_G.witchs_carrat_init_fn = function(inst, build_name)
	_G.basic_init_fn(inst, build_name, "witchs_carrat")
end

_G.witchs_carrat_clear_fn = function(inst)
	_G.basic_clear_fn(inst, "witchs_carrat")
end

ModdedCurios = {
	ms_luna_rabbit = {
		type = "loading",
		skin_tags = { "LUNA", "LOADING" },
		rarity = "ModMade",
		assets = {
			Asset("ATLAS", "images/bg_loading_ms_luna_rabbit.xml"),
			Asset("IMAGE", "images/bg_loading_ms_luna_rabbit.tex"),
			
			Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_rabbit.zip"),
			Asset("PKGREF", "anim/dynamic/ms_luna_rabbit.dyn")
		}
	},
	
	ms_luna_wardrobe = {
		type = "loading",
		skin_tags = { "LUNA", "LOADING" },
		rarity = "ModMade",
		assets = {
			Asset("ATLAS", "images/bg_loading_ms_luna_wardrobe.xml"),
			Asset("IMAGE", "images/bg_loading_ms_luna_wardrobe.tex"),
			
			Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_wardrobe.zip"),
			Asset("PKGREF", "anim/dynamic/ms_luna_wardrobe.dyn")
		}
	},
	
	ms_luna_moth = {
		type = "loading",
		skin_tags = { "LUNA", "LOADING" },
		rarity = "ModMade",
		assets = {
			Asset("ATLAS", "images/bg_loading_ms_luna_moth.xml"),
			Asset("IMAGE", "images/bg_loading_ms_luna_moth.tex"),
			
			Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_moth.zip"),
			Asset("PKGREF", "anim/dynamic/ms_luna_moth.dyn")
		}
	},
	
	ms_luna_flute = {
		type = "loading",
		skin_tags = { "LUNA", "LOADING" },
		rarity = "ModMade",
		assets = {
			Asset("ATLAS", "images/bg_loading_ms_luna_flute.xml"),
			Asset("IMAGE", "images/bg_loading_ms_luna_flute.tex"),
			
			Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_flute.zip"),
			Asset("PKGREF", "anim/dynamic/ms_luna_flute.dyn")
		}
	},
	
	ms_luna_friends = {
		type = "loading",
		skin_tags = { "LUNA", "LOADING" },
		rarity = "ModMade",
		assets = {
			Asset("ATLAS", "images/bg_loading_ms_luna_friends.xml"),
			Asset("IMAGE", "images/bg_loading_ms_luna_friends.tex"),
			
			Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_friends.zip"),
			Asset("PKGREF", "anim/dynamic/ms_luna_friends.dyn")
		}
	},
	
	ms_luna_transform = {
		type = "loading",
		skin_tags = { "LUNA", "LOADING" },
		rarity = "ModMade",
		assets = {
			Asset("ATLAS", "images/bg_loading_ms_luna_transform.xml"),
			Asset("IMAGE", "images/bg_loading_ms_luna_transform.tex"),
			
			Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_transform.zip"),
			Asset("PKGREF", "anim/dynamic/ms_luna_transform.dyn")
		}
	}
}