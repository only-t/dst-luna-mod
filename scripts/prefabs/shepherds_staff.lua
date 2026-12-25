local function OnOwnerLocomote(inst)
	local staff = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
	if staff and staff.swing_fx then
		if inst.components.locomotor:WantsToMoveForward() then
			if not (staff.swing_fx.AnimState:IsCurrentAnimation("swing_loop") or staff.swing_fx.AnimState:IsCurrentAnimation("swing_pre")) then
				staff.swing_fx.AnimState:PlayAnimation("swing_pre")
				staff.swing_fx.AnimState:PushAnimation("swing_loop")
			end
		elseif not staff.swing_fx.AnimState:IsCurrentAnimation("swing_pst") then
			staff.swing_fx.AnimState:PlayAnimation("swing_pst")
		end
	end
end

local function OnEquip(inst, owner)
	owner.AnimState:OverrideSymbol("swap_object", inst.prefab, "swap_object")

	local skin_build = inst:GetSkinBuild()
	if skin_build ~= nil then
		owner.AnimState:OverrideItemSkinSymbol("swap_object", skin_build, "swap_object", inst.GUID, inst.prefab)
	else
		owner.AnimState:OverrideSymbol("swap_object", inst.prefab, "swap_object")

		if inst.swing_fx == nil then
			inst.swing_fx = SpawnPrefab("shepherds_staff_swing_fx")
			inst.swing_fx.AnimState:SetBuild(inst.swing_build)
			inst.swing_fx.entity:SetParent(owner.entity)

			if inst.swing_offset then
				inst.swing_fx.Follower:FollowSymbol(owner.GUID, "swap_object", inst.swing_offset[1], inst.swing_offset[2], inst.swing_offset[3])
			else
				inst.swing_fx.Follower:FollowSymbol(owner.GUID, "swap_object", 0, 0, 0)
			end

			inst:ListenForEvent("locomote", OnOwnerLocomote, owner)
		end
	end

	owner.AnimState:Show("ARM_carry")
	owner.AnimState:Hide("ARM_normal")
end

local function OnUnequip(inst, owner)
	if inst.swing_fx then
		inst.swing_fx:Remove()
		inst.swing_fx = nil

		inst:RemoveEventCallback("locomote", OnOwnerLocomote, owner)
	end

	owner.AnimState:Hide("ARM_carry")
	owner.AnimState:Show("ARM_normal")
end

local function MakeStaff(prefab, data, assets, prefabs)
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

		inst:AddTag("weapon")

		MakeInventoryFloatable(inst, "small", 0.05, { 1.2, 0.75, 1.2 })

		inst.entity:SetPristine()

		if not TheWorld.ismastersim then
			return inst
		end

		inst:AddComponent("inspectable")

		inst:AddComponent("inventoryitem")

		inst:AddComponent("equippable")
		inst.components.equippable.restrictedtag = "witch"
		inst.components.equippable:SetOnEquip(OnEquip)
		inst.components.equippable:SetOnUnequip(OnUnequip)

		inst:AddComponent("weapon")
		inst.components.weapon:SetDamage(data.damage)
		inst.components.weapon:SetRange(8, 10)
		inst.components.weapon:SetProjectile(prefab.."_proj")

		inst:AddComponent("finiteuses")
		inst.components.finiteuses:SetMaxUses(data.uses)
		inst.components.finiteuses:SetUses(data.uses)
		inst.components.finiteuses:SetOnFinished(inst.Remove)

		inst:AddComponent("planardamage")
		inst.components.planardamage:SetBaseDamage(data.planar_damage)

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

		inst.swing_build = data.swing_build
		inst.swing_offset = data.swing_offset

		return inst
	end

	return Prefab(prefab, fn, assets, prefabs)
end

local function swing_fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddFollower()
	inst.entity:AddNetwork()

	inst:AddTag("FX")

	inst.AnimState:SetBank("shepherds_staff_swing")
	inst.AnimState:PlayAnimation("idle", true)

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst.persists = false

	return inst
end

local basic_assets = { 
    Asset("ANIM", "anim/shepherds_staff.zip")
}

local basic_prefabs = {
	"shepherds_staff_proj"
}

local upgraded_assets = { 
    Asset("ANIM", "anim/shepherds_staff_upg.zip")
}

local upgraded_prefabs = {
	"shepherds_staff_upg_proj"
}

local basic_data = {
	damage = TUNING.SHEPHERDS_STAFF_DAMAGE,
	planar_damage = TUNING.SHEPHERDS_STAFF_PLANAR_DAMAGE,
	uses = TUNING.SHEPHERDS_STAFF_USES,
	swing_build = "shepherds_staff_swing_carrot",
	swing_offset = { 64, -145, 0 }
}

local upgraded_data = {
	damage = TUNING.SHEPHERDS_STAFF_UPG_DAMAGE,
	planar_damage = TUNING.SHEPHERDS_STAFF_UPG_PLANAR_DAMAGE,
	uses = TUNING.SHEPHERDS_STAFF_UPG_USES,
	swing_build = "shepherds_staff_swing",
	swing_offset = { 46, -145, 0 }
}

local swing_assets = {
    Asset("ANIM", "anim/shepherds_staff_swing.zip"),
    Asset("ANIM", "anim/shepherds_staff_swing_carrot.zip")
}

return MakeStaff("shepherds_staff", basic_data, basic_assets, basic_prefabs),
	MakeStaff("shepherds_staff_upg", upgraded_data, upgraded_assets, upgraded_prefabs),
	Prefab("shepherds_staff_swing_fx", swing_fn, swing_assets)