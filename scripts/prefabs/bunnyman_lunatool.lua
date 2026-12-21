local assets = {
    Asset("ANIM", "anim/bunnyman_lunatool.zip")
}

local function OnEquip(inst, owner)
    local skin_build = inst:GetSkinBuild()

    if skin_build ~= nil then
        owner:PushEvent("equipskinneditem", inst:GetSkinName())
        owner.AnimState:OverrideItemSkinSymbol("swap_object", skin_build, "swap_object", inst.GUID, "bunnyman_lunatool")
    else
        owner.AnimState:OverrideSymbol("swap_object", "bunnyman_lunatool", "swap_object")
    end

    owner.AnimState:Show("ARM_carry")
    owner.AnimState:Hide("ARM_normal")
end

local function OnUnequip(inst, owner)
    local skin_build = inst:GetSkinBuild()

    if skin_build ~= nil then
        owner:PushEvent("unequipskinneditem", inst:GetSkinName())
    end

    owner.AnimState:Hide("ARM_carry")
    owner.AnimState:Show("ARM_normal")
end

local function getDamage(inst, attacker, target)
    if attacker:HasTag("merm_npc") then
        return inst.non_merm_damage < attacker.components.combat.defaultdamage and attacker.components.combat.defaultdamage or inst.non_merm_damage
    else
        return inst.non_merm_damage
    end
end

local swap_data = { sym_name = "swap_object", sym_build = "bunnyman_lunatool", bank = "bunnyman_lunatool" }

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("bunnyman_lunatool")
    inst.AnimState:SetBuild("bunnyman_lunatool")
    inst.AnimState:PlayAnimation("idle")

    MakeInventoryFloatable(inst, "small", 0.05, { 1.3, 0.75, 1.3 }, true, -11, swap_data)

    inst:AddTag("bunnyman_lunatool")
    inst:AddTag("tool")
    inst:AddTag("weapon")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst:AddComponent("weapon")
    inst.components.weapon:SetDamage(getDamage)

    inst:AddComponent("tool")
    inst.components.tool:SetAction(ACTIONS.CHOP, TUNING.BUNNYMAN_LUNATOOL_EFFICIENCY)
    inst.components.tool:SetAction(ACTIONS.MINE, TUNING.BUNNYMAN_LUNATOOL_EFFICIENCY)
    inst.components.tool:SetAction(ACTIONS.DIG, TUNING.BUNNYMAN_LUNATOOL_EFFICIENCY)

    inst:AddInherentAction(ACTIONS.TILL)

    inst:AddComponent("farmtiller")

    inst:AddComponent("equippable")
    inst.components.equippable:SetOnEquip(OnEquip)
    inst.components.equippable:SetOnUnequip(OnUnequip)
    inst.components.equippable.restrictedtag = "bunnyman_luna"

    inst:AddComponent("finiteuses")
    inst.components.finiteuses:SetMaxUses(TUNING.BUNNYMAN_LUNATOOL_USES)
    inst.components.finiteuses:SetUses(TUNING.BUNNYMAN_LUNATOOL_USES)
    inst.components.finiteuses:SetConsumption(ACTIONS.CHOP, TUNING.BUNNYMAN_LUNATOOL_CONSUPTION_CHOP)
    inst.components.finiteuses:SetConsumption(ACTIONS.MINE, TUNING.BUNNYMAN_LUNATOOL_CONSUPTION_MINE)
    inst.components.finiteuses:SetConsumption(ACTIONS.DIG,  TUNING.BUNNYMAN_LUNATOOL_CONSUPTION_DIG)
    inst.components.finiteuses:SetConsumption(ACTIONS.TILL, TUNING.BUNNYMAN_LUNATOOL_CONSUPTION_TILL)
    inst.components.finiteuses:SetOnFinished(inst.Remove)

    MakeHauntableLaunch(inst)

    inst.scrapbook_weapondamage = TUNING.BUNNYMAN_LUNATOOL_DAMAGE
    inst.non_merm_damage = TUNING.BUNNYMAN_LUNATOOL_DAMAGE

    return inst
end

return Prefab("bunnyman_lunatool", fn, assets)