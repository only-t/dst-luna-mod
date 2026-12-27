local function OnAttackedUpgraded(owner, data, inst)
	if owner == nil or not ShouldProcOnAttackedOrBlocked(inst, owner, data) then
		return
	end

    local attacker = data.attacker
    if not attacker or not attacker.components.locomotor or
	(attacker.components.health and attacker.components.health:IsDead()) then
        return
    end

	attacker:AddDebuff("wormwood_vined_debuff", "wormwood_vined_debuff")
end

local function OnEquip(inst, owner)
    owner.AnimState:OverrideSymbol("swap_hat", inst.prefab, "swap_hat")
	
	owner.AnimState:Show("HEAD")
	owner.AnimState:Hide("HEAD_HAT")
	owner.AnimState:Show("HEAD_HAT_NOHELM")
	owner.AnimState:Hide("HEAD_HAT_HELM")
	
	owner.AnimState:Show("HAT")
	owner.AnimState:Show("HAIR_HAT")
	owner.AnimState:Show("HAIR_NOHAT")
	owner.AnimState:Show("HAIR")
	
	local skin_build = inst:GetSkinBuild()
    if skin_build then
        owner.AnimState:OverrideItemSkinSymbol("swap_hat", skin_build, "swap_hat", inst.GUID, inst.prefab)
    else
        owner.AnimState:OverrideSymbol("swap_hat", inst.prefab, "swap_hat")
    end
	
	if owner:HasTag("player") then
		owner.AnimState:Show("HEAD")
		owner.AnimState:Hide("HEAD_HAT")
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

local function OnEquipUpgraded(inst, owner)
	OnEquip(inst, owner)

	if inst.crown_light_fx == nil then
		inst.crown_light_fx = SpawnPrefab("sacred_crown_light_fx")
		inst.crown_light_fx.entity:SetParent(owner.entity)
		inst.crown_light_fx.Follower:FollowSymbol(owner.GUID, "swap_hat", 0, 0, 0)
	end

	inst:ListenForEvent("attacked", inst._onblocked, owner)
	inst:ListenForEvent("blocked", inst._onblocked, owner)
end

local function OnUnequipUpgraded(inst, owner)
	OnUnequip(inst, owner)

	if inst.crown_light_fx then
		inst.crown_light_fx:Remove()
		inst.crown_light_fx = nil
	end

	inst:RemoveEventCallback("attacked", inst._onblocked, owner)
	inst:RemoveEventCallback("blocked", inst._onblocked, owner)
end

local function Upgraded_MasterPostInit(inst)
	inst.components.equippable:SetOnEquip(OnEquipUpgraded)
	inst.components.equippable:SetOnUnequip(OnUnequipUpgraded)

	inst._onblocked = function(owner, data) OnAttackedUpgraded(owner, data, inst) end
end

local function MakeCrown(prefab, data, assets, prefabs)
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

		inst:AddTag("gestaltprotection")
		inst:AddTag("waterproofer")
		inst:AddTag("sacred_crown_empowerment")

		MakeInventoryFloatable(inst, "small", 0.1, 1.12)

		inst.entity:SetPristine()

		if not TheWorld.ismastersim then
			return inst
		end

		inst:AddComponent("inspectable")

		inst:AddComponent("tradable")

		inst:AddComponent("inventoryitem")

		inst:AddComponent("equippable")
		inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
		inst.components.equippable.restrictedtag = "witch"
		inst.components.equippable:SetOnEquip(OnEquip)
		inst.components.equippable:SetOnUnequip(OnUnequip)
		inst.components.equippable:SetOnEquipToModel(OnEquipToModel)
		inst.components.equippable.dapperness = TUNING.DAPPERNESS_HUGE * 5 -- Gives 100 sanity per minute

		MakeHauntableLaunch(inst)

		if data.master_postinit then
			data.master_postinit(inst)
		end

		return inst
	end

	return Prefab(prefab, fn, assets, prefabs)
end

local function light_fn()
	local inst = CreateEntity()

    inst.entity:AddTransform()
	inst.entity:AddFollower()
    inst.entity:AddLight()
    inst.entity:AddNetwork()

    inst:AddTag("FX")

    inst.Light:SetFalloff(0.75)
    inst.Light:SetIntensity(0.5)
    inst.Light:SetRadius(0.8)
    inst.Light:SetColour(180 / 255, 195 / 255, 255 / 255)
	inst.Light:Enable(true)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.persists = false

	return inst
end

local basic_assets = {
    Asset("ANIM", "anim/sacred_crown.zip")
}

local upgraded_assets = {
    Asset("ANIM", "anim/sacred_crown_upg.zip")
}

local basic_data = {

}

local upgraded_data = {
	master_postinit = Upgraded_MasterPostInit
}

return MakeCrown("sacred_crown", basic_data, basic_assets),
	MakeCrown("sacred_crown_upg", upgraded_data, upgraded_assets),
	Prefab("sacred_crown_light_fx", light_fn)