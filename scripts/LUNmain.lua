-- [[ Overrides ]]
local overrides = {
    prefabs = {
        "petals",
        "razor",
        "lunarthrall_plant",
        "bunnyman",
        "rabbit",
        "carrot",
        "carrot_cooked"
    },
    components = {
        "playeractionpicker",
        "health"
    },
    stategraphs = {
        "wilson",
        "wilson_client",
        "rabbit"
    },
    widgets = {
        "skinspuppet",
        "skilltreebuilder"
    },
    screens = {
        "playerinfopopupscreen"
    },
    other = {
        "actions"
    }
}

modimport("scripts/core/strings")
modimport("scripts/core/tuning")
modimport("scripts/core/constants")
modimport("scripts/core/img_registration")
modimport("scripts/core/recipes")
modimport("scripts/core/skins")
modimport("scripts/core/actions")
modimport("scripts/core/containers")

for type, names in pairs(overrides) do
    for _, name in ipairs(names) do
        modimport("scripts/overrides/"..type.."/"..name)
        _G.LUN.modprint(_G.LUN.PRINT, "Overriding...",
                                    "filepath - ".."scripts/overrides/"..type.."/"..name)
    end
end

-- The skins shown in the cycle view window on the character select screen.
-- A good place to see what you can put in here is in skinutils.lua, in the function GetSkinModes
local skin_modes = {
	{ type = "lunar_monster_skin", play_emotes = true },
	{ type = "ghost_skin", anim_bank = "ghost", idle_anim = "idle", scale = 0.75, offset = { 0, -25 } }
}

-- Add mod character to mod character list. Also specify a gender. Possible genders are MALE, FEMALE, ROBOT, NEUTRAL, and PLURAL.
AddModCharacter("luna", "FEMALE", skin_modes)

-- Skilltree
local SkillTreeDefs = require("prefabs/skilltree_defs")
local BuildSkillsData = require("prefabs/skilltree_luna")

local CreateSkillTree = function()
    if BuildSkillsData then
        local data = BuildSkillsData(SkillTreeDefs.FN)

        if data then
            SkillTreeDefs.CreateSkillTreeFor("luna", data.SKILLS)
            SkillTreeDefs.SKILLTREE_ORDERS["luna"] = data.ORDERS
            SkillTreeDefs.SKILLTREE_METAINFO["luna"].BACKGROUND_SETTINGS = data.BACKGROUND_SETTINGS
        end
    end
end

CreateSkillTree()