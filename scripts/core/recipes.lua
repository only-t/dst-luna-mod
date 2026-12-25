AddRecipe2(
    "transmutation_armor",
    { _G.Ingredient("livinglog", 1), _G.Ingredient("redgem", 1), _G.Ingredient("houndstooth", 4) },
    _G.TECH.SCIENCE_ONE,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "transmutation_armor.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "ARMOUR" }
)

AddRecipe2(
    "pestilence_wings",
    { _G.Ingredient("lunarplant_husk", 10), _G.Ingredient("plantmeat", 10) },
    _G.TECH.LUNARFORGING_ONE,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "pestilence_wings.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "ARMOUR", "MAGIC" }
)

AddRecipe2(
    "pestilence_wings_upg",
    { _G.Ingredient("pestilence_wings", 1), _G.Ingredient("boneshard", 10) },
    _G.TECH.LUNARFORGING_ONE,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "pestilence_wings_upg.tex",
        builder_tag = "witch",
        builder_skill = "alter_arrangements_1"
    },
    { "CHARACTER", "ARMOUR", "MAGIC" }
)

AddRecipe2(
    "witchs_carrat",
    { _G.Ingredient("carrot", 8), _G.Ingredient("rope", 1), _G.Ingredient("petals", 1) },
    _G.TECH.SCIENCE_ONE,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "witchs_carrat.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "ARMOUR" }
)

AddRecipe2(
	"witchs_carrat_upg",
	{ _G.Ingredient("witchs_carrat", 1), _G.Ingredient("moonglass", 5) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "witchs_carrat_upg.tex",
		builder_tag = "witch",
        builder_skill = "lunar_upgrades_2"
	},
	{ "CHARACTER", "MAGIC", "ARMOR" }
)

AddRecipe2(
    "sacred_crown",
    { _G.Ingredient("lunarplant_husk", 8), _G.Ingredient("alterguardianhat", 1), _G.Ingredient("moon_tree_blossom", 8) },
    _G.TECH.LUNARFORGING_ONE,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "sacred_crown.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "ARMOUR", "MAGIC" }
)

AddRecipe2(
    "sacred_crown_upg",
    { _G.Ingredient("sacred_crown", 1), _G.Ingredient("purebrilliance", 5) },
    _G.TECH.LUNARFORGING_ONE,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "sacred_crown_upg.tex",
        builder_tag = "witch",
        builder_skill = "alter_arrangements_3"
    },
    { "CHARACTER", "MAGIC" }
)

AddRecipe2(
    "shepherds_staff",
    { _G.Ingredient("rope", 4), _G.Ingredient("livinglog", 1), _G.Ingredient("carrot", 10) },
    _G.TECH.MAGIC_TWO,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "shepherds_staff.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "WEAPONS", "MAGIC" }
)

AddRecipe2(
	"shepherds_staff_upg",
	{ _G.Ingredient("shepherds_staff", 1), _G.Ingredient("moonglass", 5) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "shepherds_staff_upg.tex",
		builder_tag = "witch",
        builder_skill = "lunar_upgrades_1"
	},
	{ "CHARACTER", "WEAPONS", "MAGIC" }
)

AddRecipe2(
    "leap_cane",
    { _G.Ingredient("purebrilliance", 8), _G.Ingredient("security_pulse_cage_full", 1), _G.Ingredient("cane", 1) },
    _G.TECH.LUNARFORGING_TWO,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "leap_cane.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "MAGIC" }
)

AddRecipe2(
    "leap_cane_upg",
    { _G.Ingredient("leap_cane", 1), _G.Ingredient("lunar_seed", 1) },
    _G.TECH.LUNARFORGING_TWO,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "leap_cane_upg.tex",
        builder_tag = "witch",
        builder_skill = "alter_arrangements_2"
    },
    { "CHARACTER", "MAGIC", "TOOLS" }
)

AddRecipe2(
    "sweet_flute",
    { _G.Ingredient("rope", 4), _G.Ingredient("moon_tree_blossom", 1), _G.Ingredient("carrot", 5), _G.Ingredient("feather_crow", 5) },
    _G.TECH.MAGIC_TWO,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "sweet_flute.tex",
        builder_tag = "witch"
    },
    { "CHARACTER", "MAGIC" }
)

AddRecipe2(
    "sweet_flute_upg",
    { _G.Ingredient("sweet_flute", 1), _G.Ingredient("blue_cap", 10), _G.Ingredient("moonglass", 5) },
    _G.TECH.MAGIC_TWO,
    {
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
        image = "sweet_flute_upg.tex",
        builder_tag = "witch",
        builder_skill = "lunar_upgrades_3"
    },
    { "CHARACTER", "MAGIC", "TOOLS" }
)

AddRecipe2(
	"carrot_cake",
	{ _G.Ingredient("carrot", 2), _G.Ingredient("honey", 1), _G.Ingredient("red_cap", 1) },
	_G.TECH.SCIENCE_TWO,
	{
        atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "carrot_cake.tex",
		builder_tag = "witch"
    },
	{ "CHARACTER", "COOKING" }
)

AddRecipe2(
	"buttery_carrot",
	{ _G.Ingredient("carrot", 2), _G.Ingredient("kelp", 1), _G.Ingredient("butter", 1) },
	_G.TECH.SCIENCE_TWO,
	{	atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "buttery_carrot.tex",
		builder_tag = "witch"
    },
	{ "CHARACTER", "COOKING" }
)

AddRecipe2(
	"carrotshake",
	{ _G.Ingredient("carrot", 1), _G.Ingredient("ice", 2), _G.Ingredient("glommerfuel", 1) },
	_G.TECH.SCIENCE_TWO,
	{	atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "carrotshake.tex",
		builder_tag = "witch"
    },
	{ "CHARACTER", "COOKING" }
)

AddRecipe2(
	"carrot_cookies",
	{ _G.Ingredient("carrot", 2), _G.Ingredient("ice", 1), _G.Ingredient("honey", 1) },
	_G.TECH.SCIENCE_TWO,
	{	atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "carrot_cookies.tex",
		builder_tag = "witch"
    },
	{ "CHARACTER", "COOKING" }
)

AddRecipe2(
	"rabbithouse_luna_lvl1",
	{ _G.Ingredient("boards", 4), _G.Ingredient("carrot", 5), _G.Ingredient("manrabbit_tail", 4) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "rabbithouse_luna.tex",
		placer = "rabbithouse_luna_placer",
		builder_tag = "witch"
	},
	{ "CHARACTER", "STRUCTURES" }
)

AddRecipe2(
	"bunnyman_luna_clothes",
	{ _G.Ingredient("silk", 5), _G.Ingredient("rope", 2), _G.Ingredient("moon_tree_blossom", 2) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "bunnyman_luna_clothes.tex",
		builder_tag = "witch",
        builder_skill = "to_the_saloon_3"
	},
	{ "CHARACTER", "CLOTHING" }
)

AddRecipe2(
	"bunnyman_luna_toolshed",
	{ _G.Ingredient("carrot", 5), _G.Ingredient("boards", 5), _G.Ingredient("rope", 2) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "bunnyman_luna_toolshed.tex",
		placer = "bunnyman_luna_toolshed_placer",
		builder_tag = "witch",
        builder_skill = "new_powers_2"
	},
	{ "CHARACTER", "STRUCTURES" }
)

AddRecipe2(
	"luna_fertilizer",
	{ _G.Ingredient("moonglass", 1), _G.Ingredient("poop", 1), _G.Ingredient("spoiled_food", 2) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "luna_fertilizer.tex",
		builder_tag = "witch",
        builder_skill = "extra_blessings_1"
	},
	{ "CHARACTER", "GARDENING" }
)

AddRecipe2(
	"rabbit",
	{ _G.Ingredient(_G.CHARACTER_INGREDIENT.HEALTH, 20), _G.Ingredient("carrot", 5) },
	_G.TECH.SCIENCE_TWO,
	{
		builder_tag = "witch",
        builder_skill = "no_rabbit_will_be_forgotten"
	},
	{ "CHARACTER" }
)

AddRecipe2(
	"luna_carrot_altar",
	{ _G.Ingredient("moonglass", 5), _G.Ingredient("rocks", 5), _G.Ingredient("petals", 5) },
	_G.TECH.SCIENCE_TWO,
	{
		atlas = "images/inventoryimages/luna_inventoryimages.xml",
		image = "luna_carrot_altar.tex",
		placer = "luna_carrot_altar_placer",
		builder_tag = "witch",
        builder_skill = "civilization"
	},
	{ "CHARACTER", "STRUCTURES" }
)

_G.DeconstructRecipe("rabbithouse_luna_lvl2", { _G.Ingredient("boards", 6), _G.Ingredient("carrot", 7), _G.Ingredient("manrabbit_tail", 6) })
_G.DeconstructRecipe("rabbithouse_luna_lvl3", { _G.Ingredient("boards", 8), _G.Ingredient("carrot", 9), _G.Ingredient("manrabbit_tail", 8) })
_G.DeconstructRecipe("rabbithouse_luna_lvl4", { _G.Ingredient("boards", 10), _G.Ingredient("carrot", 11), _G.Ingredient("manrabbit_tail", 10) })
_G.DeconstructRecipe("bunnyman_lunatool", { _G.Ingredient("twigs", 1), _G.Ingredient("carrot", 1) })