AddMinimapAtlas("images/map_icons/luna_map_icons.xml")
RegisterSkilltreeBGForCharacter("images/skilltree/luna_skilltree.xml", "luna")

local item_images = {
    "witchs_carrat",
    "ms_witchs_carrat_triumphant",
    "ms_witchs_carrat_hallowed",
    "ms_witchs_carrat_moonbound",
    "ms_witchs_carrat_verdant",
    "ms_witchs_carrat_snowfallen",
    "ms_witchs_carrat_roseate",
    "ms_witchs_carrat_formal",
    "ms_witchs_carrat_survivor",
    "ms_witchs_carrat_victorian",
    "ms_witchs_carrat_costume",
    "ms_witchs_carrat_equinor",
    "ms_witchs_carrat_swashbuckler",
    "ms_witchs_carrat_gladiator",
    "ms_witchs_carrat_masquerade",
    "ms_witchs_carrat_stampeder",
    "ms_witchs_carrat_merrymaker",
    "ms_witchs_carrat_archaic",
    "ms_witchs_carrat_confectioned",

    "shepherds_staff",
    "ms_shepherds_staff_triumphant",
    "ms_shepherds_staff_hallowed",
    "ms_shepherds_staff_moonbound",
    "ms_shepherds_staff_verdant",
    "ms_shepherds_staff_snowfallen",
    "ms_shepherds_staff_roseate",
    "ms_shepherds_staff_formal",
    "ms_shepherds_staff_survivor",
    "ms_shepherds_staff_victorian",
    "ms_shepherds_staff_costume",
    "ms_shepherds_staff_equinor",
    "ms_shepherds_staff_swashbuckler",
    "ms_shepherds_staff_gladiator",
    "ms_shepherds_staff_masquerade",
    "ms_shepherds_staff_stampeder",
    "ms_shepherds_staff_merrymaker",
    "ms_shepherds_staff_archaic",
    "ms_shepherds_staff_confectioned",

    "sacred_crown",
    "sweet_flute",
    "sweet_flute_upg",
    "transmutation_armor",
    "transmutation_armor_open",
    "pestilence_wings",
    "carrot_cake",
    "buttery_carrot",
    "carrotshake",
    "carrot_cookies",
    "leap_cane",
    "bunnyman_luna_clothes",
    "rabbithouse_luna",
    "shepherds_staff_upg",
    "witchs_carrat_upg",
    "pestilence_wings_upg",
    "leap_cane_upg",
    "sacred_crown_upg",
    "luna_fertilizer",
    "bunnyman_lunatool",
    "luna_carrot_altar"
}

for i, image in ipairs(item_images) do
    RegisterInventoryItemAtlas("images/inventoryimages/luna_inventoryimages.xml", image..".tex")
end

local skilltree_icons = {
    "to_the_saloon_1",
    "to_the_saloon_2",
    "to_the_saloon_3",
    "home_renovation_1",
    "home_renovation_2",
    "home_renovation_3",
    "lunar_upgrades_1",
    "lunar_upgrades_2",
    "lunar_upgrades_3",
    "alter_arrangements_1",
    "alter_arrangements_2",
    "alter_arrangements_3",
    "extra_blessings_1",
    "extra_blessings_2",
    "new_powers_1",
    "new_powers_2",
    "transmutation",
    "no_rabbit_will_be_forgotten",
    "adrenaline",
    "civilization"
}

for i, image in ipairs(skilltree_icons) do
    RegisterSkilltreeIconsAtlas(_G.resolvefilepath("images/skilltree/luna_skilltree_icons.xml"), image..".tex")
end