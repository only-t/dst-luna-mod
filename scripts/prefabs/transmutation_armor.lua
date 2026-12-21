local assets = {
	Asset("ANIM", "anim/transmutation_armor.zip")
}

local function OnEquip(inst, owner)
    if owner.components.sanity then
        owner.components.sanity:EnableLunacy(false) 
    end

    if owner.components.hunger then
        owner.components.hunger.burnratemodifiers:SetModifier(inst, TUNING.TRANSUMATION_ARMOR_HUNGER_BURN_MULT, "transmutation_burn_mult")
    end

    inst.components.inventoryitem:ChangeImageName(inst.prefab.."_open")

    owner.AnimState:OverrideSymbol("swap_body", "transmutation_armor", "swap_body")
end

local function OnUnequip(inst, owner)
    if owner.components.sanity then
        owner.components.sanity:EnableLunacy(true) 
    end

    if owner.components.hunger then
        owner.components.hunger.burnratemodifiers:RemoveModifier(inst, "transmutation_burn_mult")
    end

    inst.components.inventoryitem:ChangeImageName()

    owner.AnimState:ClearOverrideSymbol("swap_body")
end

local function OnEquipToModel(inst, owner)
    if owner.components.hunger then
        owner.components.hunger.burnratemodifiers:RemoveModifier(inst, "transmutation_burn_mult")
    end
end

local function fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddNetwork()
	inst.entity:AddSoundEmitter()

	inst.Transform:SetScale(1.2, 1.2, 1.2)

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("transmutation_armor")
    inst.AnimState:SetBuild("transmutation_armor")
    inst.AnimState:PlayAnimation("idle")

	MakeInventoryFloatable(inst, "small", 0.2, 1.1)

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
        return inst
    end

	inst:AddComponent("inspectable") 

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/luna_inventoryimages.xml"

    inst:AddComponent("equippable")
	inst.components.equippable.restrictedtag = "witch"
    inst.components.equippable.equipslot = EQUIPSLOTS.BODY
	inst.components.equippable:SetOnEquip(OnEquip)
    inst.components.equippable:SetOnUnequip(OnUnequip)
    inst.components.equippable:SetOnEquipToModel(OnEquipToModel)

	inst:AddComponent("armor")
    inst.components.armor:InitCondition(TUNING.TRANSUMATION_ARMOR, TUNING.TRANSUMATION_ARMOR_ABSORPTION)	

	MakeHauntableLaunch(inst)

    return inst
end

return Prefab("transmutation_armor", fn, assets) 