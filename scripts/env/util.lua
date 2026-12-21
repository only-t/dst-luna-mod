local env = _G.LUN
env.LunaUpvalueHacker = function(fn, upvalue_name, set_upvalue)
	if fn == nil or upvalue_name == nil then
		return
	end
	
	local i = 1
	while true do
		local val, v = _G.debug.getupvalue(fn, i)
		
		if not val then
			break
		end

		if val == upvalue_name then
			if set_upvalue then
				_G.debug.setupvalue(fn, i, set_upvalue)
			end
			
			return v, i
		end

		i = i + 1
	end
end

-- [[ Skin patches ]] --

require("skinsutils")

--	Lunar Monster skin mode viewing
table.insert(_G.SKIN_TYPES_THAT_RECEIVE_CLOTHING, "lunar_monster_skin")

local OldGetSkinModes = GetSkinModes
function GetSkinModes(character, ...)
	if character == "luna" then
		return {
			{ type = "normal_skin", play_emotes = true },
			{ type = "lunar_monster_skin", play_emotes = true },
			{ type = "ghost_skin", anim_bank = "ghost", idle_anim = "idle", scale = 0.75, offset = { 0, -25 } }
		}
	end
	
	return OldGetSkinModes(character, ...)
end

--	Item blacklist
local OldShouldDisplayItemInCollection = ShouldDisplayItemInCollection
function ShouldDisplayItemInCollection(item_type, ...)
	if item_type == "ms_luna_hazard" then
		return TheInventory:CheckOwnership("wilson_hazard")
	end
	
	return OldShouldDisplayItemInCollection(item_type, ...)
end

--	Item rarity override
local RARITY_OVERRIDES = {
	ms_luna_hazard = "Loyal"
}

local ModdedSkins_g = env.LunaUpvalueHacker(_G.ModManager.InitializeModMain, "g")

if ModdedSkins_g and type(ModdedSkins_g) == "table" then
	local old_g = ModdedSkins_g["😢🤏😭😃😸🦵😂🥴"]
	ModdedSkins_g["😢🤏😭😃😸🦵😂🥴"] = function(skin_id, data, ...)
		if old_g then
			old_g(skin_id, data, ...)
		end
		
		data.rarity = RARITY_OVERRIDES[skin_id] or data.rarity
	end
end

env.LunaUpvalueHacker(_G.ModManager.InitializeModMain, "g", ModdedSkins_g)

--	Force mod into whitelist (no longer needed but you never know)
local function IsWhiteListedMod(...)
	return true
end

env.LunaUpvalueHacker(_G.TheSim.ReskinEntity, "IsWhiteListedMod", IsWhiteListedMod)

--	Rarity icons fix
local AccountItemFrame = require("widgets/redux/accountitemframe")
local OldSetEventIcon = AccountItemFrame._SetEventIcon
function AccountItemFrame:_SetEventIcon(item_key, ...)
	OldSetEventIcon(self, item_key, ...)
	
	if RARITY_OVERRIDES[item_key] then
		self.hide_dlc_icon = true
	end
end

local OldActivityState = AccountItemFrame.SetActivityState
function AccountItemFrame:SetActivityState(is_active, is_owned, is_unlockable, is_dlc_owned, ...)
	OldActivityState(self, is_active, is_owned, is_unlockable, is_dlc_owned, ...)
	
	if self.hide_dlc_icon then
		self:GetAnimState():Hide("DLC")
	end
end