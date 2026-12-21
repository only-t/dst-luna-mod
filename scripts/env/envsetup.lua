-- Defined this way to make reusing for different mods easier
local ID = "LUN"
local MOD_NAME = "Luna"

-- Good to define your entire environment in a special table.
-- Eliminates any potential mod incompatability with mods that use the same global names.
-- Unless they define a global of the same name as `ID` i guess...
_G.LUN = {
    ID = ID,
    MOD_NAME = MOD_NAME
}

local env = _G.LUN

---
--- Created specifically to print lines with a clear source, that being, the mod.
--- Functionally, it's a simple print with a prefix which can be defined either as a `PRINT`, a `WARN` or an `ERROR`.
---
--- Any additional parameters after `mainline` will be printed with an indentation.
---@param print_type int
---@param mainline any
---@vararg any
---@return void
local function modprint(print_type, mainline, ...)
    if mainline == nil then
        return
    end

    mainline = tostring(mainline)

    if print_type == env.PRINT then
        print(env.PRINT_PREFIX..mainline)
    elseif print_type == env.WARN then
        print(env.WARN_PREFIX..mainline)
    elseif print_type == env.ERROR then
        print(env.ERROR_PREFIX..mainline)
    end

    for _, line in ipairs({...}) do
        print("    "..tostring(line))
    end

    print("")
end

---
--- A custom assert that prints the mods special error message with the `ERROR` prefix.
--- The assertion fails after all provided lines are printed, assuming `cond` is `false`.
---
--- Any additional parameters after `mainline` will be printed with an indentation.
---@param cond bool
---@param mainline any
---@vararg any
---@return void
local function modassert(cond, mainline, ...)
    if not cond then
        modprint(env.ERROR, mainline, ...)

        _G.error("Assertion failed!")
    end
end

-- [[ Disable for live builds ]]
env.DEV = true

-- [[ Universal Constants ]]
env.PRINT = 0
env.WARN = 1
env.ERROR = 2
env.PRINT_PREFIX = "["..ID.."] "..MOD_NAME.." - "
env.WARN_PREFIX = "["..ID.."] "..MOD_NAME.." - WARNING! "
env.ERROR_PREFIX = "["..ID.."] "..MOD_NAME.." - ERROR! "

env.modprint = modprint
env.modassert = modassert


-- [[                                             ]] --
-- [[ Here is where mod specific env variables go ]] --
-- [[                                             ]] --

-- [[ Constants ]]


-- [[ Mod Settings ]] -- Not to be confused with configuration_options.
                      -- These show up in Game Options and can be updated during gameplay.

env.CURRENT_SETTINGS = {  }

env.CURRENT_SETTINGS.LUNA_HEALTH = GetModConfigData("LUNA_HEALTH") 
env.CURRENT_SETTINGS.LUNA_HUNGER = GetModConfigData("LUNA_HUNGER") 
env.CURRENT_SETTINGS.LUNA_DAMAGE_MULT = GetModConfigData("LUNA_DAMAGE_MULT") 
env.CURRENT_SETTINGS.LUNA_DEFENSE_MULT = GetModConfigData("LUNA_DEFENSE_MULT")
env.CURRENT_SETTINGS.LUNA_HUNGER_DRAIN = GetModConfigData("LUNA_HUNGER_DRAIN")
env.CURRENT_SETTINGS.LUNA_SPEED_MULT = GetModConfigData("LUNA_SPEED_MULT")
env.CURRENT_SETTINGS.SHEPHERDS_STAFF_DAMAGE = GetModConfigData("SHEPHERDS_STAFF_DAMAGE")
env.CURRENT_SETTINGS.SHEPHERDS_STAFF_PLANAR_DAMAGE = GetModConfigData("SHEPHERDS_STAFF_PLANAR_DAMAGE")


-- [[ Misc. Variables ]]

