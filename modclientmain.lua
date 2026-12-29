-- Convert GLOBAL to _G for easier writing
env._G = GLOBAL._G
GLOBAL.setfenv(1, env)

Assets = {
	Asset("IMAGE", "images/saveslot_portraits/luna.tex"),
	Asset("ATLAS", "images/saveslot_portraits/luna.xml"),

	Asset("IMAGE", "images/selectscreen_portraits/luna.tex"),
	Asset("ATLAS", "images/selectscreen_portraits/luna.xml"),
	
	Asset("IMAGE", "images/selectscreen_portraits/luna_silho.tex"),
	Asset("ATLAS", "images/selectscreen_portraits/luna_silho.xml"),
	
	Asset("IMAGE", "bigportraits/luna.tex"),
	Asset("ATLAS", "bigportraits/luna.xml"),
	
	Asset("IMAGE", "bigportraits/luna_none.tex"),
	Asset("ATLAS", "bigportraits/luna_none.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_triumphant.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_triumphant.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_hallowed.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_hallowed.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_verdant.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_verdant.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_moonbound.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_moonbound.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_snowfallen.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_snowfallen.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_roseate.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_roseate.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_formal.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_formal.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_survivor.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_survivor.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_victorian.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_victorian.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_costume.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_costume.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_equinor.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_equinor.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_swashbuckler.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_swashbuckler.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_gladiator.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_gladiator.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_masquerade.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_masquerade.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_stampeder.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_stampeder.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_merrymaker.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_merrymaker.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_archaic.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_archaic.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_hazard.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_hazard.xml"),
	
	Asset("IMAGE", "bigportraits/ms_luna_confectioned.tex"),
	Asset("ATLAS", "bigportraits/ms_luna_confectioned.xml"),
	
	Asset("DYNAMIC_ANIM", "anim/dynamic/ms_luna_hazard.zip"),
	Asset("PKGREF", "anim/dynamic/ms_luna_hazard.dyn"),
	
	Asset("IMAGE", "images/avatars/avatar_luna.tex"),
	Asset("ATLAS", "images/avatars/avatar_luna.xml"),
	
	Asset("IMAGE", "images/avatars/avatar_ghost_luna.tex"),
	Asset("ATLAS", "images/avatars/avatar_ghost_luna.xml"),
	
	Asset("IMAGE", "images/avatars/self_inspect_luna.tex"),
	Asset("ATLAS", "images/avatars/self_inspect_luna.xml"),
	
	Asset("IMAGE", "images/names_luna.tex"),
	Asset("ATLAS", "images/names_luna.xml"),
	
	Asset("IMAGE", "images/names_gold_luna.tex"),
	Asset("ATLAS", "images/names_gold_luna.xml"),
	
	Asset("IMAGE", "images/map_icons/luna_map_icons.tex"),
	Asset("ATLAS", "images/map_icons/luna_map_icons.xml"),

	Asset("IMAGE", "images/inv_slot_carrot.tex"),
	Asset("ATLAS", "images/inv_slot_carrot.xml"),
	
	Asset("IMAGE", "images/inventoryimages/luna_inventoryimages.tex"),
	Asset("ATLAS", "images/inventoryimages/luna_inventoryimages.xml"),
	
    Asset("ATLAS", "images/skilltree/luna_skilltree_icons.xml"),
    Asset("IMAGE", "images/skilltree/luna_skilltree_icons.tex"),

    Asset("ATLAS", "images/skilltree/luna_skilltree.xml"),
    Asset("IMAGE", "images/skilltree/luna_skilltree.tex"),

	Asset("SOUNDPACKAGE", "sound/luna.fev"),
	Asset("SOUND", "sound/luna.fsb"),
	
	Asset("SOUNDPACKAGE", "sound/lunasounds.fev"),
	Asset("SOUND", "sound/lunasounds.fsb"),

	-- Luna skins
	Asset("ANIM", "anim/luna.zip"),
	Asset("ANIM", "anim/ms_luna_archaic.zip"),
	Asset("ANIM", "anim/ms_luna_costume.zip"),
	Asset("ANIM", "anim/ms_luna_equinor.zip"),
	Asset("ANIM", "anim/ms_luna_formal.zip"),
	Asset("ANIM", "anim/ms_luna_gladiator.zip"),
	Asset("ANIM", "anim/ms_luna_hallowed.zip"),
	Asset("ANIM", "anim/ms_luna_hazard.zip"),
	Asset("ANIM", "anim/ms_luna_masquerade.zip"),
	Asset("ANIM", "anim/ms_luna_merrymaker.zip"),
	Asset("ANIM", "anim/ms_luna_moonbound.zip"),
    Asset("ANIM", "anim/ms_luna_roseate.zip"),
    Asset("ANIM", "anim/ms_luna_snowfallen.zip"),
    Asset("ANIM", "anim/ms_luna_stampeder.zip"),
    Asset("ANIM", "anim/ms_luna_survivor.zip"),
    Asset("ANIM", "anim/ms_luna_swashbuckler.zip"),
    Asset("ANIM", "anim/ms_luna_triumphant.zip"),
    Asset("ANIM", "anim/ms_luna_verdant.zip"),
    Asset("ANIM", "anim/ms_luna_victorian.zip"),
    Asset("ANIM", "anim/ms_luna_confectioned.zip"),

	-- Luna monster skins
    Asset("ANIM", "anim/lunar_monster.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_archaic.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_costume.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_equinor.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_formal.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_gladiator.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_hallowed.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_hazard.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_masquerade.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_merrymaker.zip"),
	Asset("ANIM", "anim/ms_lunar_monster_moonbound.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_roseate.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_snowfallen.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_stampeder.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_survivor.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_swashbuckler.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_triumphant.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_verdant.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_victorian.zip"),
    Asset("ANIM", "anim/ms_lunar_monster_confectioned.zip"),

	-- Luna ghost skins
	Asset("ANIM", "anim/ghost_luna_build.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_archaic.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_costume.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_equinor.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_formal.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_gladiator.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_hallowed.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_masquerade.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_merrymaker.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_moonbound.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_roseate.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_snowfallen.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_stampeder.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_survivor.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_swashbuckler.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_triumphant.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_verdant.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_victorian.zip"),
    Asset("ANIM", "anim/ms_ghost_luna_build_confectioned.zip"),

	-- Shepherd's Staff skins
    Asset("ANIM", "anim/shepherds_staff.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_archaic.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_costume.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_equinor.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_formal.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_gladiator.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_hallowed.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_masquerade.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_merrymaker.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_moonbound.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_roseate.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_snowfallen.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_stampeder.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_survivor.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_swashbuckler.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_triumphant.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_verdant.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_victorian.zip"),
    Asset("ANIM", "anim/ms_shepherds_staff_confectioned.zip"),

	-- Witch's Carrat skins
    Asset("ANIM", "anim/witchs_carrat.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_archaic.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_costume.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_equinor.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_formal.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_gladiator.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_hallowed.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_masquerade.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_merrymaker.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_moonbound.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_roseate.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_snowfallen.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_stampeder.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_survivor.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_swashbuckler.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_triumphant.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_verdant.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_victorian.zip"),
    Asset("ANIM", "anim/ms_witchs_carrat_confectioned.zip"),
	
    Asset("ANIM", "anim/player_idles_luna.zip"),
    Asset("ANIM", "anim/player_leap.zip"),

    Asset("ANIM", "anim/luna_cursor.zip"),

    Asset("ANIM", "anim/luna_manrabbit_work.zip"),
    Asset("ANIM", "anim/luna_manrabbit_build.zip"),
    Asset("ANIM", "anim/luna_manrabbit_clothes.zip"),
    Asset("ANIM", "anim/luna_manrabbit_flower.zip"),
    Asset("ANIM", "anim/luna_manrabbit_hairstyles.zip"),
    Asset("ANIM", "anim/luna_manrabbit_hat_hairstyles.zip"),

    Asset("ANIM", "anim/luna_moon_manrabbit_build.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_clothes.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_flower.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_hairstyles.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_hat_hairstyles.zip"),

    Asset("ANIM", "anim/luna_rabbit_build.zip"),

    Asset("ANIM", "anim/bunnyman_luna_clothes.zip"),
	Asset("ANIM", "anim/buttery_carrot.zip"),
	Asset("ANIM", "anim/carrot_cake.zip"),
	Asset("ANIM", "anim/carrot_cookies.zip"),
	Asset("ANIM", "anim/carrotshake.zip"),
	Asset("ANIM", "anim/leap_cane.zip"),
    Asset("ANIM", "anim/luna_rabbithouse.zip"),
    Asset("ANIM", "anim/pestilence_wings.zip"),
    Asset("ANIM", "anim/sacred_crown.zip"),
    Asset("ANIM", "anim/sweet_flute.zip"),
    Asset("ANIM", "anim/sweet_flute_upg.zip"),
    Asset("ANIM", "anim/sweet_flute_fx.zip"),
    Asset("ANIM", "anim/transmutation_armor.zip"),
    Asset("ANIM", "anim/shepherds_staff_upg.zip"),
    Asset("ANIM", "anim/shepherds_staff_swing.zip"),
    Asset("ANIM", "anim/shepherds_staff_swing_carrot.zip"),
    Asset("ANIM", "anim/shepherds_staff_proj.zip"),
    Asset("ANIM", "anim/shepherds_staff_proj_build.zip"),
    Asset("ANIM", "anim/shepherds_staff_upg_proj_build.zip"),
    Asset("ANIM", "anim/witchs_carrat_upg.zip"),
    Asset("ANIM", "anim/pestilence_wings_upg.zip"),
    Asset("ANIM", "anim/luna_fertilizer.zip"),
    Asset("ANIM", "anim/bunnyman_lunatool.zip"),
    Asset("ANIM", "anim/bunnyman_luna_toolshed.zip"),
    Asset("ANIM", "anim/luna_transmutation.zip"),
    Asset("ANIM", "anim/leap_cane_fx.zip"),
    Asset("ANIM", "anim/luna_menu_adorn.zip")
}

PrefabFiles = {
	"luna_none",
	"shepherds_staff_none",
	"witchs_carrat_none"
}

modimport("scripts/env/envsetup")
modimport("scripts/env/util")

modimport("scripts/core/strings")
modimport("scripts/core/tuning")
modimport("scripts/core/img_registration")
modimport("scripts/core/skins")

-- The skins shown in the cycle view window on the character select screen.
-- A good place to see what you can put in here is in skinutils.lua, in the function GetSkinModes
local skin_modes = {
	{ type = "lunar_monster_skin", play_emotes = true },
	{ type = "ghost_skin", anim_bank = "ghost", idle_anim = "idle", scale = 0.75, offset = { 0, -25 } }
}

-- Add mod character to mod character list. Also specify a gender. Possible genders are MALE, FEMALE, ROBOT, NEUTRAL, and PLURAL.
AddModCharacter("luna", "FEMALE", skin_modes)

require("screens/redux/multiplayermainscreen")
local UIAnim = require("widgets/uianim")
local old_MakeBanner = _G.MakeBanner
_G.MakeBanner = function(self, ...)
    local banner_root = old_MakeBanner(self, ...) 
    for child, child in pairs(banner_root.children) do
        if child and UIAnim.is_instance(child) then -- We're expecting only 1 UIAnim widget
            child:GetAnimState():SetBank("luna_menu_adorn")
            child:GetAnimState():SetBuild("luna_menu_adorn")
            child:GetAnimState():PlayAnimation("loop", true)
            child:SetScale(1.45, 1.45)
            
            return banner_root
        end
    end

    return banner_root
end