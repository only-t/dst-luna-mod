local function OnEquip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_hat", inst.prefab, "swap_hat")

	owner.AnimState:Show("HAT")
	owner.AnimState:Show("HAIR_HAT")
	owner.AnimState:Hide("HAIR_NOHAT")
	owner.AnimState:Hide("HAIR")
	
	local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner.AnimState:OverrideItemSkinSymbol("swap_hat", skin_build, "swap_hat", inst.GUID, inst.prefab)
    else
        owner.AnimState:OverrideSymbol("swap_hat", inst.prefab, "swap_hat")
    end
	
	if owner:HasTag("player") then
		owner.AnimState:Hide("HEAD")
		owner.AnimState:Show("HEAD_HAT")
	end
	
	if inst.components.fueled then
		inst.components.fueled:StartConsuming()
	end
end

local function OnUnequip(inst, owner) 
	owner.AnimState:ClearOverrideSymbol("swap_hat")
	
	owner.AnimState:Hide("HAT")
	owner.AnimState:Hide("HAIR_HAT")
	owner.AnimState:Show("HAIR_NOHAT")
	owner.AnimState:Show("HAIR")

	if owner:HasTag("player") then
		owner.AnimState:Show("HEAD")
		owner.AnimState:Hide("HEAD_HAT")
	end
	
	if inst.components.fueled then
		inst.components.fueled:StopConsuming()
	end
end

local function OnEquipToModel(inst)
	if inst.components.fueled then
		inst.components.fueled:StopConsuming()
	end
end

local TICK_PERIOD = 0.5
local ATTACK_SLEEP_DELAY = 2
local CHAIN_SLEEP_DELAY = 4

local TICK_VALUE = 10
local MAX_SLEEP_TIME = 5
local MIN_SLEEP_TIME = 1.5

local PLAYER_TICK_VALUE = 1
local PLAYER_MAX_SLEEP_TIME = 4
local PLAYER_MIN_SLEEP_TIME = 1

local TARGET_PVP_ONEOF_TAGS = { "sleeper", "player" }
local TARGET_PVP_CANT_TAGS = { "playerghost", "FX", "DECOR", "INLIMBO" }
local TARGET_MUST_TAGS = { "sleeper" }
local TARGET_CANT_TAGS = { "player", "FX", "DECOR", "INLIMBO" }
local function DoAreaDrowsy(inst, sleeptimecache, sleepdelaycache)
    local x, y, z = inst.Transform:GetWorldPosition()
    local range = 3.5
    local t = GetTime()
    local ents =
        TheNet:GetPVPEnabled() and
        TheSim:FindEntities(x, y, z, range, nil, TARGET_PVP_CANT_TAGS, TARGET_PVP_ONEOF_TAGS) or
        TheSim:FindEntities(x, y, z, range, TARGET_MUST_TAGS, TARGET_CANT_TAGS)
    for i, v in ipairs(ents) do
		if v ~= inst.owner and
		(v.components.follower == nil or v.components.follower:GetLeader() == nil or v.components.follower:GetLeader() ~= inst.owner) then
			local delayed = false
			if (sleepdelaycache[v] or 0) > TICK_PERIOD then
				if v.components.sleeper ~= nil then
					if not v.components.sleeper:IsAsleep() then
						sleepdelaycache[v] = sleepdelaycache[v] - TICK_PERIOD
						delayed = true
					end
				elseif v.components.grogginess ~= nil
					and not v.components.grogginess:IsKnockedOut() then
					sleepdelaycache[v] = sleepdelaycache[v] - TICK_PERIOD
					delayed = true
				end
			end
			if not delayed and
				not (v.components.combat ~= nil and v.components.combat:GetLastAttackedTime() + ATTACK_SLEEP_DELAY > t) and
				not (v.components.burnable ~= nil and v.components.burnable:IsBurning()) and
				not (v.components.freezable ~= nil and v.components.freezable:IsFrozen()) and
				not (v.components.pinnable ~= nil and v.components.pinnable:IsStuck()) and
				not (v.components.fossilizable ~= nil and v.components.fossilizable:IsFossilized()) then
				local mount = v.components.rider ~= nil and v.components.rider:GetMount() or nil
				if mount ~= nil then
					mount:PushEvent("ridersleep", { sleepiness = TICK_VALUE, sleeptime = MAX_SLEEP_TIME })
				end
				if v.components.sleeper ~= nil then
					local sleeptime = sleeptimecache[v] or MAX_SLEEP_TIME
					v.components.sleeper:AddSleepiness(TICK_VALUE, sleeptime / v.components.sleeper:GetSleepTimeMultiplier())
					if v.components.sleeper:IsAsleep() then
						sleeptimecache[v] = math.max(MIN_SLEEP_TIME, sleeptime - TICK_PERIOD)
						sleepdelaycache[v] = CHAIN_SLEEP_DELAY
					else
						sleeptimecache[v] = nil
					end
				elseif v.components.grogginess ~= nil then
					local sleeptime = sleeptimecache[v] or PLAYER_MAX_SLEEP_TIME
					if v.components.grogginess:IsKnockedOut() then
						v.components.grogginess:ExtendKnockout(sleeptime)
						sleeptimecache[v] = math.max(PLAYER_MIN_SLEEP_TIME, sleeptime - TICK_PERIOD)
						sleepdelaycache[v] = CHAIN_SLEEP_DELAY
					else
						v.components.grogginess:AddGrogginess(PLAYER_TICK_VALUE, sleeptime)
						if v.components.grogginess:IsKnockedOut() then
							sleeptimecache[v] = math.max(PLAYER_MIN_SLEEP_TIME, sleeptime - TICK_PERIOD)
							sleepdelaycache[v] = CHAIN_SLEEP_DELAY
						else
							sleeptimecache[v] = nil
						end
					end
				else
					v:PushEvent("knockedout")
				end
			else
				sleeptimecache[v] = nil
			end
		end
    end
end

local function OnAttacked(owner)
	if math.random() <= TUNING.WITCHS_CARRAT_UPG_SLEEP_CHANCE then
		local cloud = SpawnPrefab("sleepcloud_lunar")
		-- local old_drowsytask = cloud._drowsytask
		if cloud._drowsytask then
			cloud._drowsytask.fn = DoAreaDrowsy
		end

		cloud.Transform:SetPosition(owner.Transform:GetWorldPosition())
		cloud:SetOwner(owner)
	end
end

local function OnEquipUpgraded(inst, owner)
	OnEquip(inst, owner)

	if owner.components.damagetypebonus then
		owner.components.damagetypebonus:AddBonus("lunar_aligned", inst, TUNING.WITCHS_CARRAT_UPG_LUNAR_DMG_MULT, "witchs_carrat_lunar_mult")
	end

	if owner.components.grogginess then
		owner.components.grogginess:AddImmunitySource(inst)
	end

    inst:ListenForEvent("blocked", OnAttacked, owner)
    inst:ListenForEvent("attacked", OnAttacked, owner)
end

local function OnUnequipUpgraded(inst, owner)
	OnUnequip(inst, owner)

	if owner.components.damagetypebonus then
		owner.components.damagetypebonus:RemoveBonus("lunar_aligned", inst, "witchs_carrat_lunar_mult")
	end

	if owner.components.grogginess then
		owner.components.grogginess:RemoveImmunitySource(inst)
	end

    inst:RemoveEventCallback("blocked", OnAttacked, owner)
    inst:RemoveEventCallback("attacked", OnAttacked, owner)
end

local function Upgraded_MasterPostInit(inst)
	inst.components.equippable:SetOnEquip(OnEquipUpgraded)
	inst.components.equippable:SetOnUnequip(OnUnequipUpgraded)

	inst:ListenForEvent("onblocked")
end

local function MakeHat(prefab, data, assets)
	local function fn()
		local inst = CreateEntity()
		
		inst.entity:AddTransform()
		inst.entity:AddAnimState()
		inst.entity:AddNetwork()
		inst.entity:AddSoundEmitter()

		MakeInventoryPhysics(inst)

		inst.AnimState:SetBank(prefab)
		inst.AnimState:SetBuild(prefab)
		inst.AnimState:PlayAnimation("idle")

		inst:AddTag("waterproofer")
		
		MakeInventoryFloatable(inst, "small", 0.1, 1.12)
		
		inst.entity:SetPristine()

		if not TheWorld.ismastersim then
			return inst
		end
		
		inst:AddComponent("inspectable")

		inst:AddComponent("tradable")

		inst:AddComponent("inventoryitem")
		
		inst:AddComponent("equippable")
		inst.components.equippable.restrictedtag = "witch"
		inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
		inst.components.equippable:SetOnEquip(OnEquip)
		inst.components.equippable:SetOnUnequip(OnUnequip)
        inst.components.equippable:SetOnEquipToModel(OnEquipToModel)
		inst.components.equippable.dapperness = TUNING.DAPPERNESS_MED -- gives 3.3 sanity per minute

		inst:AddComponent("armor")
		inst.components.armor:InitCondition(data.armor, data.absorb)

		inst:AddComponent("waterproofer")
		inst.components.waterproofer:SetEffectiveness(data.waterproofness)

		if data.master_postinit then
			data.master_postinit(inst)
		end

		MakeHauntableLaunch(inst)

		return inst
	end

	return Prefab(prefab, fn, assets)
end

local basic_assets = {
    Asset("ANIM", "anim/witchs_carrat.zip")
}

local upgraded_assets = {
    Asset("ANIM", "anim/witchs_carrat_upg.zip")
}

local basic_data = {
	armor = TUNING.WITCHS_CARRAT_ARMOR,
	absorb = TUNING.WITCHS_CARRAT_ARMOR_ABSORPTION,
	waterproofness = TUNING.WITCHS_CARRAT_WATERPROOFNESS
}

local upgraded_data = {
	armor = TUNING.WITCHS_CARRAT_UPG_ARMOR,
	absorb = TUNING.WITCHS_CARRAT_UPG_ARMOR_ABSORPTION,
	waterproofness = TUNING.WITCHS_CARRAT_UPG_WATERPROOFNESS,
	master_postinit = Upgraded_MasterPostInit
}

return MakeHat("witchs_carrat", basic_data, basic_assets),
	MakeHat("witchs_carrat_upg", upgraded_data, upgraded_assets)