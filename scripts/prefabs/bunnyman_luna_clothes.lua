local assets = {
	Asset("ANIM", "anim/bunnyman_luna_clothes.zip")
}

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)
    MakeInventoryFloatable(inst, "med")

    inst.AnimState:SetBank("bunnyman_luna_clothes")
    inst.AnimState:SetBuild("bunnyman_luna_clothes")
    inst.AnimState:PlayAnimation("idle")

    inst:AddTag("bunnyman_clothes")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst:AddComponent("armor")
    inst.components.armor:InitCondition(TUNING.BUNNYMAN_LUNA_CLOTHES_ARMOR, 0) -- 0 cuz that's handled elsewhere

    inst:AddComponent("bunnyman_clothes")

    MakeSmallBurnable(inst, TUNING.SMALL_BURNTIME)
    MakeSmallPropagator(inst)
    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("bunnyman_luna_clothes", fn, assets)