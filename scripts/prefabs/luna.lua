local MakePlayerCharacter = require("prefabs/player_common")

local assets = {
    Asset("SCRIPT", "scripts/prefabs/player_common.lua"),
	Asset("SCRIPT", "scripts/prefabs/skilltree_luna.lua"),
	Asset("ANIM", "anim/lunar_monster.zip")
}

local prefabs = {
    "halloween_moonpuff"
}

local MAX_TARGET_SHARES = 5
local SHARE_TARGET_DIST = 30

local start_inv = {   }
for k, v in pairs(TUNING.GAMEMODE_STARTING_ITEMS) do
	start_inv[string.lower(k)] = v.LUNA
end
prefabs = FlattenTree(start_inv, true)

local function LunarMonsterDamage(inst)
	local sanity = inst.components.sanity and inst.components.sanity:GetPercent() or 1
	if sanity ~= nil and not inst.components.health:IsDead() then
		if inst.components.sanity.current > 100 then  
			inst.components.combat.damagemultiplier = 1.2 *	TUNING.LUNA_DAMAGE_MULT
		else
			if inst.components.sanity.current < 100 then  
				inst.components.combat.damagemultiplier = 0.7 *	TUNING.LUNA_DAMAGE_MULT
			end
		end
	end
end

local function LunarMonsterSanity(inst)
	local sanity = inst.components.sanity and inst.components.sanity:GetPercent() or 1
	if sanity ~= nil and not inst.components.health:IsDead() then
		if inst.components.sanity.current > 100 then
			inst.components.sanity.dapperness = -0.1
		else
			if inst.components.sanity.current < 100 then
				inst.components.sanity.dapperness = -0.1
			end
		end
	end
end

local function LunarMonsterSpeed(inst)
	local sanity = inst.components.sanity and inst.components.sanity:GetPercent() or 1
	if sanity ~= nil and not inst.components.health:IsDead() then
		if inst.components.sanity.current > 100 then
			inst.components.locomotor:SetExternalSpeedMultiplier(inst, "lunaspeedmult", 1.2 * TUNING.LUNA_SPEED_MULT)
		else
			if inst.components.sanity.current < 100 then
				inst.components.locomotor:SetExternalSpeedMultiplier(inst, "lunaspeedmult", 1 * TUNING.LUNA_SPEED_MULT)
			end
		end
	end
end

local function LunarMonster(inst, data)
	if inst.prefab == nil or inst:HasTag("playerghost") or inst.components.health:IsDead() then
		return
	end
	
	local percent = inst.components.sanity and inst.components.sanity:GetPercent() or 0
	if percent <= 0.5 and inst:HasTag("lunarmonster_idle") then
		inst.components.skinner:SetSkinMode("normal_skin")
		inst:RemoveTag("lunarmonster_idle")
		
		SpawnPrefab("halloween_moonpuff").Transform:SetPosition(inst.Transform:GetWorldPosition())
	elseif percent > 0.5 and not inst:HasTag("lunarmonster_idle") then
		inst.components.skinner:SetSkinMode("lunar_monster_skin")
		inst:AddTag("lunarmonster_idle")
		
		SpawnPrefab("halloween_moonpuff").Transform:SetPosition(inst.Transform:GetWorldPosition())
	end
end

local function IsBunnyMan(dude)
	return dude:HasTag("regular_bunnyman")
end

local function OnAttacked(inst, data)
    inst.components.combat:ShareTarget(data.attacker, SHARE_TARGET_DIST, IsBunnyMan, MAX_TARGET_SHARES)
end

local function OnSanityDelta(inst)
	LunarMonster(inst)
	LunarMonsterDamage(inst)
	LunarMonsterSanity(inst)
	LunarMonsterSpeed(inst)
end

-- Very specific conditions for this
local function OnSetOwner(inst)
	if inst.components.playeractionpicker then
		local old_GetLeftClickActions = inst.components.playeractionpicker.GetLeftClickActions
		inst.components.playeractionpicker.GetLeftClickActions = function(self, position, target, ...)
			local remove_construct_act = false

			local actions = old_GetLeftClickActions(self, position, target, ...)
			local has_skill1 = inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("home_renovation_1")
			local has_skill2 = inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("home_renovation_2")
			local has_skill3 = inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("home_renovation_3")

			if target and
			((target:HasTag("luna_rabbithouse_lvl1") and not has_skill1) or 
			(target:HasTag("luna_rabbithouse_lvl2") and not has_skill2) or
			(target:HasTag("luna_rabbithouse_lvl3") and not has_skill3)) then
				remove_construct_act = true
			end

			if remove_construct_act then
				for i, act in ipairs(actions) do
					if act.action == ACTIONS.CONSTRUCT then
						table.remove(actions, i)
						break
					end
				end
			end

			return actions
		end
		
		local old_GetRightClickActions = inst.components.playeractionpicker.GetRightClickActions
		inst.components.playeractionpicker.GetRightClickActions = function(self, position, target, ...)
			local remove_construct_act = false

			local actions = old_GetRightClickActions(self, position, target, ...)
			local has_skill1 = inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("home_renovation_1")
			local has_skill2 = inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("home_renovation_2")
			local has_skill3 = inst.components.skilltreeupdater and inst.components.skilltreeupdater:IsActivated("home_renovation_3")

			if target and
			((target:HasTag("luna_rabbithouse_lvl1") and not has_skill1) or 
			(target:HasTag("luna_rabbithouse_lvl2") and not has_skill2) or
			(target:HasTag("luna_rabbithouse_lvl3") and not has_skill3)) then
				remove_construct_act = true
			end

			if remove_construct_act then
				for i, act in ipairs(actions) do
					if act.action == ACTIONS.CONSTRUCT then
						table.remove(actions, i)
						break
					end
				end
			end

			return actions
		end
	end
end

local common_postinit = function(inst)
	inst.customidleanim = "player_idles_luna"
	inst.MiniMapEntity:SetIcon("luna.tex")
	inst:AddTag("witch")

	inst:ListenForEvent("setowner", OnSetOwner)
end

local function OnNewSpawn(inst)
	inst.components.sanity:SetPercent(0)
end

-- Broken code TODO
-- local function OnSave(inst, data)
--     data.shed_task_time = GetTaskRemaining(inst:AddTag("lunarmonster_idle"))

-- 	data.LunarMonsterDamage = inst.LunarMonsterDamage
-- end

-- local function OnLoad(inst, data)
-- 	data.shed_task_time = GetTaskRemaining(inst:AddTag("lunarmonster_idle"))
-- end

local master_postinit = function(inst)
	inst.starting_inventory = start_inv[TheNet:GetServerGameMode()] or start_inv.default

	inst.customidleanim = "idle_luna"
	inst.soundsname = "luna"
	inst.talker_path_override = "luna/"

	if inst:HasTag("scarytoprey") then
		inst:RemoveTag("scarytoprey")
	end

	inst.components.foodaffinity:AddFoodtypeAffinity(FOODTYPE.VEGGIE, TUNING.LUNA_VEGGIE_AFFINITY)
	inst.components.foodaffinity:AddPrefabAffinity("carrot", TUNING.LUNA_VEGGIE_CARROT)
	inst.components.foodaffinity:AddPrefabAffinity("carrot_cooked", TUNING.LUNA_VEGGIE_CAROT_COOKED)

	inst.components.eater:SetAbsorptionModifiers(1.3, 1, 1)
	inst.components.eater:SetDiet({ FOODGROUP.OMNI }, { FOODTYPE.VEGGIE, FOODTYPE.SEEDS, FOODTYPE.GOODIES, FOODTYPE.GENERIC })

	inst.components.health:SetMaxHealth(TUNING.LUNA_HEALTH)
	inst.components.health:SetAbsorptionAmount(1 - TUNING.LUNA_DEFENSE_MULT)

	inst.components.hunger:SetMax(TUNING.LUNA_HUNGER)
	inst.components.hunger.hungerrate = TUNING.WILSON_HUNGER_RATE * TUNING.LUNA_HUNGER_DRAIN

	inst.components.sanity:SetMax(TUNING.LUNA_SANITY)
	inst.components.sanity:EnableLunacy(true)

	inst.components.combat.damagemultiplier = TUNING.LUNA_DAMAGE_MULT	

	inst.components.locomotor:SetExternalSpeedMultiplier(inst, "lunaspeedmult", TUNING.LUNA_SPEED_MULT)	

	inst:ListenForEvent("sanitydelta", OnSanityDelta)
	inst:ListenForEvent("attacked", OnAttacked)

	inst.lunar_rabbit_num = 0

	inst.OnNewSpawn = OnNewSpawn
end

return MakePlayerCharacter("luna", prefabs, assets, common_postinit, master_postinit, prefabs)