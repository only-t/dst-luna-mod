-- This information tells other players more about the mod
name = "Luna DEV"
description = "A magical bunnygirl"
author = "Luna"
version = "1.1.4" -- This is the version of the template. Change it to your own number.

-- This is the URL name of the mod's thread on the forum; the part after the ? and before the first & in the url
forumthread = ""

-- This lets other players know if your mod is out of date, update it to match the current version in the game
api_version = 10

-- Compatible with Don't Starve Together
dst_compatible = true

-- Not compatible with Don't Starve
dont_starve_compatible = false
reign_of_giants_compatible = false
shipwrecked_compatible = false

-- Character mods are required by all clients
all_clients_require_mod = true 

-- Icon data
icon_atlas = "modicon.xml"
icon = "modicon.tex"

-- The mod's tags displayed on the server list
server_filter_tags = {
	"character",
	"luna"
}

-- Configuration options
local labeltext = {
	HEALTH = "Max Health",
	HUNGER = "Max Hunger",
	DAMAGE_MULT = "Damage Multiplier",
	DEFENSE_MULT = "Damage Reduction",
	HUNGER_DRAIN = 	 "Hunger Drain",
	SPEED_MULT =  "Speed Multiplier",
	SHEPHERDS_STAFF_DAMAGE = "Staff Damage",
	SHEPHERDS_STAFF_PLANAR_DAMAGE = "Planar Staff Damage"
}

local hovertext = {
	LUNA_HEALTH = "Change Luna's Health.", 
	LUNA_HUNGER= "Change Luna's Hunger.", 
	LUNA_DAMAGE_MULT = "Change Luna's Damage.", 
	LUNA_DEFENSE_MULT = "Change Luna's Damage Taken.", 
	LUNA_HUNGER_DRAIN = "Change Luna's Hunger Drain.",	
	LUNA_SPEED_MULT = "Change Luna's Run Speed.",
	SHEPHERDS_STAFF_DAMAGE = "Change Luna's Default Staff Damage",
	SHEPHERDS_STAFF_PLANAR_DAMAGE = "Change Luna's Planar Staff Damage"
}

local function Title(title, hover)
	return {
		name    = title,
		hover   = "",
		options = { { description = "", data = 0 } },
		default = 0
	}
end

local function MakeIntegers(start_num, end_num, interval, default, prefix, suffix, disable)
	if disable then end_num = end_num + interval end
	prefix = prefix or ""
	suffix = suffix or ""
	
	local numtable = {  }
	local counter = 1
	for i = start_num, end_num, interval or 1 do
		if disable and start_num == i then
			numtable[counter] = { description = misctext.DISABLED, data = false }
		elseif disable then
			numtable[counter] = { description = prefix..(i - interval)..suffix, data = i - interval }
		else
			numtable[counter] = { description = prefix..i..suffix, data = i }
		end

		counter = counter + 1		
	end

	return numtable
end

local multiplier = {
	{ description = "-100%", data = 0    },
	{ description = "-95%",  data = 0.05 },
	{ description = "-90%",  data = 0.1  },
	{ description = "-85%",  data = 0.15 },
	{ description = "-80%",  data = 0.2  },
	{ description = "-75%",  data = 0.25 },
	{ description = "-70%",  data = 0.3  },
	{ description = "-65%",  data = 0.35 },
	{ description = "-60%",  data = 0.4  },
	{ description = "-55%",  data = 0.45 },
	{ description = "-50%",  data = 0.5  },
	{ description = "-45%",  data = 0.55 },
	{ description = "-40%",  data = 0.6  },
	{ description = "-35%",  data = 0.65 },
	{ description = "-30%",  data = 0.7  },
	{ description = "-25%",  data = 0.75 },
	{ description = "-20%",  data = 0.8  },
	{ description = "-15%",  data = 0.85 },
	{ description = "-10%",  data = 0.9  },
	{ description = "-5%",   data = 0.95 },
	{ description = "+/-0%", data = 1    },
	{ description = "+5%",   data = 1.05 },
	{ description = "+10%",  data = 1.1  },
	{ description = "+15%",  data = 1.15 },
	{ description = "+20%",  data = 1.2  },
	{ description = "+25%",  data = 1.25 },
	{ description = "+30%",  data = 1.3  },
	{ description = "+35%",  data = 1.35 },
	{ description = "+40%",  data = 1.4  },
	{ description = "+45%",  data = 1.45 },
	{ description = "+50%",  data = 1.5  },
	{ description = "+55%",  data = 1.55 },
	{ description = "+60%",  data = 1.6  },
	{ description = "+65%",  data = 1.65 },
	{ description = "+70%",  data = 1.7  },
	{ description = "+75%",  data = 1.75 },
	{ description = "+80%",  data = 1.8  },
	{ description = "+85%",  data = 1.85 },
	{ description = "+90%",  data = 1.9  },
	{ description = "+95%",  data = 1.95 },
	{ description = "+100%", data = 2    }
}

configuration_options = {
	Title("Crescent Moon"),
	{
		name = "LUNA_HEALTH", label = labeltext.HEALTH, hover = hovertext.LUNA_HEALTH,
		options = MakeIntegers(50, 250, 5, 150), default = 100
	},
	{
		name = "LUNA_HUNGER",	label = labeltext.HUNGER, hover = hovertext.LUNA_HUNGER,	
		options = MakeIntegers(50, 250, 5, 150), default = 150
	},
	{
		name = "LUNA_DAMAGE_MULT", label = labeltext.DAMAGE_MULT, hover = hovertext.LUNA_DAMAGE_MULT,
		options = multiplier, default = 1
	},	
	{
		name = "LUNA_DEFENSE_MULT", label = labeltext.DEFENSE_MULT, hover = hovertext.LUNA_DEFENSE_MULT,
		options = multiplier, default = 1
	},
	{
		name = "LUNA_HUNGER_DRAIN", label = labeltext.HUNGER_DRAIN, hover = hovertext.LUNA_HUNGER_DRAIN,
		options = multiplier, default = 1
	},
	{
		name = "LUNA_SPEED_MULT", label = labeltext.SPEED_MULT, hover = hovertext.LUNA_SPEED_MULT,
		options = multiplier, default = 1
	},

	Title("Moon Rise"),
	{
		name = "SHEPHERDS_STAFF_DAMAGE", label = labeltext.SHEPHERDS_STAFF_DAMAGE, hover = hovertext.SHEPHERDS_STAFF_DAMAGE,
		options = MakeIntegers(20, 60, 1), default = 25
	},
	{
		name = "SHEPHERDS_STAFF_PLANAR_DAMAGE", label = labeltext.SHEPHERDS_STAFF_PLANAR_DAMAGE, hover = hovertext.SHEPHERDS_STAFF_PLANAR_DAMAGE,
		options = MakeIntegers(20, 60, 1), default = 25
	}
}
