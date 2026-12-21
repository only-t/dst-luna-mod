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

local function OnAttacked(owner, data)
	if data and data.attacker then
		if math.random() > TUNING.WITCHS_CARRAT_UPG_SLEEP_CHANCE then
			return
		end

		if data.attacker.components.grogginess then
			data.attacker.components.sleeper:AddGrogginess(TUNING.WITCHS_CARRAT_UPG_SLEEPINESS, TUNING.WITCHS_CARRAT_UPG_KNOCKOUT_TIME)
		elseif data.attacker.components.sleeper then
			data.attacker.components.sleeper:AddSleepiness(TUNING.WITCHS_CARRAT_UPG_SLEEPINESS, TUNING.WITCHS_CARRAT_UPG_KNOCKOUT_TIME)
		end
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