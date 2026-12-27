local col1_root = { -177, 130 }
local col2_root = { -133, 130 }
local col3_root = {  141, 130 }
local col4_root = {  183, 130 }

local TILE_Y_OFFSET = 43

local eye_pos = { 0, 112 }
local left_paw_pos = { 75, 58 }
local right_paw_pos = { -75, 58 }
local stomach_pos = { 0, 9 }

local ORDERS = {
    { "to_the_saloon", { 0, 0 } },
    { "home_renovation", { 0, 0 } },
    { "new_powers", { 0, 0 } },
    { "lunar_upgrades", { 0, 0 } },
    { "extra_blessings", { 0, 0 } },
    { "alter_arrangements", { 0, 0 } },
    { "lunar_power", { 0, 0 } }
}

local function TransmutationDecorInit(button, midlay, fromfrontend, characterprefab, activatedskills)
    local UIAnim = require("widgets/uianim")
    button.decor = button:AddChild(UIAnim())
    button.decor:GetAnimState():SetBank("brightmare_gestalt_head_evolved")
    button.decor:GetAnimState():SetBuild("brightmare_gestalt_head_evolved")
    button.decor:GetAnimState():PushAnimation("idle", true)
    button.decor:GetAnimState():SetMultColour(1, 1, 1, 0.3)
    button.decor:SetScale(0, 0)
	button.decor:GetAnimState():SetBloomEffectHandle("shaders/ui_anim.ksh")
    button.decor:SetClickable(false)
    button.decor:MoveToBack()
    button.decor:Hide()

    if activatedskills and activatedskills["transmutation"] then
        button.decor:Show()
        button.decor:SetScale(0.22, 0.22)
    end
end

local function TransmutationDecorOnLocked(button, instant, fromfrontend)
    if not button.decor:IsVisible() then
        return
    end

    button.decor:ScaleTo(0.22, 0, 0.5, function() button.decor:Hide() end)
end

local function TransmutationDecorOnUnlocked(button, instant, fromfrontend)
    if button.decor:IsVisible() then
        return
    end

    button.decor:Show()

    button.decor:ScaleTo(0, 0.22, 0.5)
end

local function BuildSkillsData()
    local skills = {
        to_the_saloon_1 = {
            title = STRINGS.SKILLTREE.LUNA.TO_THE_SALOON_1_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.TO_THE_SALOON_1_DESC,
            icon = "to_the_saloon_1",
            tags = {  },
            pos = { col3_root[1], col3_root[2] },
            group = "to_the_saloon",
            root = true,
            defaultfocus = true,
            connects = {
                "to_the_saloon_2"
            }
        },
        to_the_saloon_2 = {
            title = STRINGS.SKILLTREE.LUNA.TO_THE_SALOON_2_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.TO_THE_SALOON_2_DESC,
            icon = "to_the_saloon_2",
            tags = {  },
            pos = { col3_root[1], col3_root[2] - TILE_Y_OFFSET },
            group = "to_the_saloon",
            connects = {
                "to_the_saloon_3",
            },
        },
        to_the_saloon_3 = {
            title = STRINGS.SKILLTREE.LUNA.TO_THE_SALOON_3_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.TO_THE_SALOON_3_DESC,
            icon = "to_the_saloon_3",
            tags = {  },
            pos = { col3_root[1], col3_root[2] - 2 * TILE_Y_OFFSET },
            group = "to_the_saloon"
        },
        home_renovation_1 = {
            title = STRINGS.SKILLTREE.LUNA.HOME_RENOVATION_1_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.HOME_RENOVATION_1_DESC,
            icon = "home_renovation_1",
            tags = {  },
            pos = { col4_root[1], col4_root[2] },
            group = "home_renovation",
            root = true,
            connects = {
                "home_renovation_2"
            }
        },
        home_renovation_2 = {
            title = STRINGS.SKILLTREE.LUNA.HOME_RENOVATION_2_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.HOME_RENOVATION_2_DESC,
            icon = "home_renovation_2",
            tags = {  },
            pos = { col4_root[1], col4_root[2] - TILE_Y_OFFSET },
            group = "home_renovation",
            connects = {
                "home_renovation_3"
            }
        },
        home_renovation_3 = {
            title = STRINGS.SKILLTREE.LUNA.HOME_RENOVATION_3_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.HOME_RENOVATION_3_DESC,
            icon = "home_renovation_3",
            tags = {  },
            pos = { col4_root[1], col4_root[2] - 2 * TILE_Y_OFFSET },
            group = "home_renovation"
        },
        new_powers_1 = {
            title = STRINGS.SKILLTREE.LUNA.NEW_POWERS_1_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.NEW_POWERS_1_DESC,
            icon = "new_powers_1",
            tags = {  },
            pos = { col3_root[1], col3_root[2] - 3 * TILE_Y_OFFSET },
            group = "new_powers",
            root = true,
            connects = {
                "new_powers_2"
            }
        },
        new_powers_2 = {
            title = STRINGS.SKILLTREE.LUNA.NEW_POWERS_2_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.NEW_POWERS_2_DESC,
            icon = "new_powers_2",
            tags = {  },
            pos = { col4_root[1], col4_root[2] - 3 * TILE_Y_OFFSET },
            group = "new_powers"
        },
        lunar_upgrades_1 = {
            title = STRINGS.SKILLTREE.LUNA.LUNAR_UPGRADES_1_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.LUNAR_UPGRADES_1_DESC,
            icon = "lunar_upgrades_1",
            tags = {  },
            pos = { col1_root[1], col1_root[2] },
            group = "lunar_upgrades",
            root = true,
            connects = {
                "lunar_upgrades_2"
            }
        },
        lunar_upgrades_2 = {
            title = STRINGS.SKILLTREE.LUNA.LUNAR_UPGRADES_2_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.LUNAR_UPGRADES_2_DESC,
            icon = "lunar_upgrades_2",
            tags = {  },
            pos = { col1_root[1], col1_root[2] - TILE_Y_OFFSET },
            group = "lunar_upgrades",
            connects = {
                "lunar_upgrades_3"
            }
        },
        lunar_upgrades_3 = {
            title = STRINGS.SKILLTREE.LUNA.LUNAR_UPGRADES_3_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.LUNAR_UPGRADES_3_DESC,
            icon = "lunar_upgrades_3",
            tags = {  },
            pos = { col1_root[1], col1_root[2] - 2 * TILE_Y_OFFSET },
            group = "lunar_upgrades"
        },
        alter_arrangements_1 = {
            title = STRINGS.SKILLTREE.LUNA.ALTER_ARRENGEMENTS_1_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.ALTER_ARRENGEMENTS_1_DESC,
            icon = "alter_arrangements_1",
            tags = {  },
            pos = { col2_root[1], col2_root[2] },
            group = "alter_arrangements",
            root = true,
            connects = {
                "alter_arrangements_2"
            }
        },
        alter_arrangements_2 = {
            title = STRINGS.SKILLTREE.LUNA.ALTER_ARRENGEMENTS_2_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.ALTER_ARRENGEMENTS_2_DESC,
            icon = "alter_arrangements_2",
            tags = {  },
            pos = { col2_root[1], col2_root[2] - TILE_Y_OFFSET },
            group = "alter_arrangements",
            connects = {
                "alter_arrangements_3"
            }
        },
        alter_arrangements_3 = {
            title = STRINGS.SKILLTREE.LUNA.ALTER_ARRENGEMENTS_3_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.ALTER_ARRENGEMENTS_3_DESC,
            icon = "alter_arrangements_3",
            tags = {  },
            pos = { col2_root[1], col2_root[2] - 2 * TILE_Y_OFFSET },
            group = "alter_arrangements"
        },
        extra_blessings_1 = {
            title = STRINGS.SKILLTREE.LUNA.EXTRA_BLESSINGS_1_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.EXTRA_BLESSINGS_1_DESC,
            icon = "extra_blessings_1",
            tags = {  },
            pos = { col1_root[1], col1_root[2] - 3 * TILE_Y_OFFSET },
            group = "extra_blessings",
            root = true,
            connects = {
                "extra_blessings_2"
            }
        },
        extra_blessings_2 = {
            title = STRINGS.SKILLTREE.LUNA.EXTRA_BLESSINGS_2_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.EXTRA_BLESSINGS_2_DESC,
            icon = "extra_blessings_2",
            tags = {  },
            pos = { col2_root[1], col2_root[2] - 3 * TILE_Y_OFFSET },
            group = "extra_blessings"
        },
        transmutation = {
            title = STRINGS.SKILLTREE.LUNA.TRANSMUTATION_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.TRANSMUTATION_DESC,
            icon = "transmutation",
            tags = {  },
            pos = { eye_pos[1], eye_pos[2] },
            group = "lunar_power",
            root = true,
            button_decorations = {
                init = TransmutationDecorInit,
                onlocked = TransmutationDecorOnLocked,
                onunlocked = TransmutationDecorOnUnlocked,
            },
            connects = {
                "no_rabbit_will_be_forgotten",
                "adrenaline",
                "civilization",
            }
        },
        no_rabbit_will_be_forgotten = {
            title = STRINGS.SKILLTREE.LUNA.NO_RABBIT_WILL_BE_FORGOTTEN_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.NO_RABBIT_WILL_BE_FORGOTTEN_DESC,
            icon = "no_rabbit_will_be_forgotten",
            tags = {  },
            pos = { left_paw_pos[1], left_paw_pos[2] },
            group = "lunar_power"
        },
        adrenaline = {
            title = STRINGS.SKILLTREE.LUNA.ADRENALINE_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.ADRENALINE_DESC,
            icon = "adrenaline",
            tags = {  },
            pos = { right_paw_pos[1], right_paw_pos[2] },
            group = "lunar_power"
        },
        civilization = {
            title = STRINGS.SKILLTREE.LUNA.CIVILIZATION_TITLE,
            desc = STRINGS.SKILLTREE.LUNA.CIVILIZATION_DESC,
            icon = "civilization",
            tags = {  },
            pos = { stomach_pos[1], stomach_pos[2] },
            group = "lunar_power"
        }
    }

    return {
        SKILLS = skills,
        ORDERS = ORDERS,
        BACKGROUND_SETTINGS = { tint_bright = { 1, 1, 1 }, tint_dim = { 1, 1, 1 }, tint_bright_alpha = 0.5, tint_dim_alpha = 0.5 }
    }
end

return BuildSkillsData