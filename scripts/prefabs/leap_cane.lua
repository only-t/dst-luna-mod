local function OnEquip(inst, owner)
	owner.AnimState:OverrideSymbol("swap_object", inst.prefab, "swap_object")
	
	local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner.AnimState:OverrideItemSkinSymbol("swap_object", skin_build, "swap_object", inst.GUID, inst.prefab)
    else
        owner.AnimState:OverrideSymbol("swap_object", inst.prefab, "swap_object")
    end
	
	owner.AnimState:Show("ARM_carry")
	owner.AnimState:Hide("ARM_normal")
end

local function OnUnequip(inst, owner)
	owner.AnimState:Hide("ARM_carry")
	owner.AnimState:Show("ARM_normal")
end

local function OnEquipUpgraded(inst, owner)
	OnEquip(inst, owner)
	
	if inst.fx == nil then
		inst.fx = SpawnPrefab("leap_cane_fx")
        inst.fx.entity:SetParent(inst.entity)
        inst.fx.Follower:FollowSymbol(owner.GUID, "swap_object", 72, -18, 0, true)
	end
end

local function OnUnequipUpgraded(inst, owner)
	OnUnequip(inst, owner)

	if inst.fx then
		inst.fx:Remove()
		inst.fx = nil
	end
end

local LEAP_MAX_DIST = 10
local LEAP_MIN_DIST = 3
local function ReticuleTargetFn()
	local player = ThePlayer
	local ground = TheWorld.Map
	local x, y, z
	for r = LEAP_MAX_DIST * 0.6, LEAP_MAX_DIST, 0.25 do
		x, y, z = player.entity:LocalToWorldSpace(r, 0, 0)
		if ground:IsPassableAtPoint(x, y, z) then
			return Vector3(x, y, z)
		end
	end

	for r = LEAP_MAX_DIST * 0.6 - 0.25, LEAP_MIN_DIST, -0.25 do
		x, y, z = player.entity:LocalToWorldSpace(r, 0, 0)
		if ground:IsPassableAtPoint(x, y, z) then
			return Vector3(x, y, z)
		end
	end

	return Vector3(x, y, z)
end

local function Upgraded_MasterPostInit(inst)
	inst.components.equippable:SetOnEquip(OnEquipUpgraded)
	inst.components.equippable:SetOnUnequip(OnUnequipUpgraded)

	inst:AddComponent("superleapstaff")
end

local function MakeCane(prefab, data, assets)
	local function fn()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()
		inst.entity:AddNetwork()
		inst.entity:AddSoundEmitter()

		MakeInventoryPhysics(inst)
		
		inst.AnimState:SetBank("leap_cane")
		inst.AnimState:SetBuild("leap_cane")
		inst.AnimState:PlayAnimation("idle")

		inst:AddTag("weapon")
		
		MakeInventoryFloatable(inst, "small", 0.05, { 1.2, 0.75, 1.2 })

		inst.entity:SetPristine()

		inst:AddComponent("reticule")
		inst.components.reticule.targetfn = ReticuleTargetFn
		inst.components.reticule.ease = true

		if not TheWorld.ismastersim then
			return inst
		end

		inst:AddComponent("weapon")
		inst.components.weapon:SetDamage(data.damage)

		inst:AddComponent("inspectable")

		inst:AddComponent("inventoryitem")

		inst:AddComponent("equippable")
		inst.components.equippable.restrictedtag = "witch"
		inst.components.equippable:SetOnEquip(OnEquip)
		inst.components.equippable:SetOnUnequip(OnUnequip)
		inst.components.equippable.walkspeedmult = data.speedmult

		inst:AddComponent("planardamage")
		inst.components.planardamage:SetBaseDamage(0)

		local old_planardamage_GetDamage = inst.components.planardamage.GetDamage
		inst.components.planardamage.GetDamage = function(...)
			local dmg = old_planardamage_GetDamage(...)

			local owner = inst.components.inventoryitem:GetGrandOwner()
			if owner and owner.components.inventory:EquipHasTag("sacred_crown_empowerment") then
				dmg = dmg + TUNING.SACRED_CROWN_UPG_BONUS_PLANAR_DAMAGE
			end

			return dmg
		end

		MakeHauntableLaunch(inst)

		if data.master_postinit then
			data.master_postinit(inst)
		end

		inst.leap_cost = data.leap_cost

		return inst
	end

	return Prefab(prefab, fn, assets)
end

local function fx_fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddFollower()
    inst.entity:AddNetwork()

	inst.AnimState:SetBank("leap_cane_fx")
	inst.AnimState:SetBuild("leap_cane_fx")
	inst.AnimState:PlayAnimation("idle", true)

	inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
	inst.AnimState:SetMultColour(1, 1, 1, 0.5)
	inst.AnimState:SetLightOverride(0.1)

	inst:AddTag("DECOR")
	inst:AddTag("NOCLICK")
	inst:AddTag("FX")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

	inst.persists = false

	return inst
end

local basic_assets = {
    Asset("ANIM", "anim/leap_cane.zip"),
    Asset("ANIM", "anim/leap_cane_fx.zip")
}

local upgraded_assets = {
    Asset("ANIM", "anim/leap_cane_upg.zip"),
    Asset("ANIM", "anim/leap_cane_fx.zip")
}

local basic_data = {
	damage = TUNING.LEAP_CANE_DAMAGE,
	speedmult = TUNING.LEAP_CANE_SPEED_MULT,
	master_postinit = function(inst) inst:AddComponent("leapstaff") end
}

local upgraded_data = {
	damage = TUNING.LEAP_CANE_UPG_DAMAGE,
	speedmult = TUNING.LEAP_CANE_UPG_SPEED_MULT,
	leap_cost = TUNING.LEAP_CANE_LEAP_COST,
	master_postinit = Upgraded_MasterPostInit
}

local fx_assets = {
    Asset("ANIM", "anim/leap_cane_fx.zip")
}

return MakeCane("leap_cane", basic_data, basic_assets),
	MakeCane("leap_cane_upg", upgraded_data, upgraded_assets),
	Prefab("leap_cane_fx", fx_fn, fx_assets)