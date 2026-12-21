local SHIELD_DURATION = 10 * FRAMES

 -- NOTES(JBK): Keep in sync in skilltree_wortox. [ASRPS]
local RESISTANCES = {
    "_combat",
    "explosive",
    "quakedebris",
    "lunarhaildebris",
    "caveindebris",
    "trapdamage",
    "rock_tree"
}

local function OnShieldOver(inst, OnResistDamage)
    inst.task = nil

    for i, v in ipairs(RESISTANCES) do
        inst.components.resistance:RemoveResistance(v)
    end

    inst.components.resistance:SetOnResistDamageFn(OnResistDamage)
end

local function OnResistDamage(inst)
    local owner = inst.components.inventoryitem ~= nil and inst.components.inventoryitem:GetGrandOwner() or nil
    if owner ~= nil then
        local fx = SpawnPrefab("slingshotammo_hitfx_lunarplanthusk")
        if fx ~= nil then
            fx.entity:SetParent(owner.entity)
            fx.Transform:SetPosition(0, 0, 0)
        end
    end

    if inst.task ~= nil then
        inst.task:Cancel()
    end

    inst.task = inst:DoTaskInTime(SHIELD_DURATION, OnShieldOver, OnResistDamage)
    inst.components.resistance:SetOnResistDamageFn(nil)

    inst.components.fueled:DoDelta(-inst.cost)

    if inst.components.cooldown.onchargedfn then
        inst.components.cooldown:StartCharging()
    end
end

local function ShouldResistFn(inst)
    if not inst.components.equippable:IsEquipped() then
        return false
    end

    local owner = inst.components.inventoryitem.owner
    return owner and not (owner.components.inventory and owner.components.inventory:EquipHasTag("forcefield"))
end

local function OnChargedFn(inst)
    if inst.task then
        inst.task:Cancel()
        inst.task = nil

        inst.components.resistance:SetOnResistDamageFn(OnResistDamage)
    end

    for i, v in ipairs(RESISTANCES) do
        inst.components.resistance:AddResistance(v)
    end
end

local function CLIENT_PlayFuelSound(inst)
	local parent = inst.entity:GetParent()
	local container = parent ~= nil and (parent.replica.inventory or parent.replica.container) or nil
	if container ~= nil and container:IsOpenedBy(ThePlayer) then
		TheFocalPoint.SoundEmitter:PlaySound("dontstarve/common/nightmareAddFuel")
	end
end

local function SERVER_PlayFuelSound(inst)
	local owner = inst.components.inventoryitem.owner
	if owner == nil then
		inst.SoundEmitter:PlaySound("dontstarve/common/nightmareAddFuel")
	elseif inst.components.equippable:IsEquipped() and owner.SoundEmitter ~= nil then
		owner.SoundEmitter:PlaySound("dontstarve/common/nightmareAddFuel")
	else
		inst.playfuelsound:push()
		if not TheNet:IsDedicated() then
			CLIENT_PlayFuelSound(inst)
		end
	end
end

local function OnTakeFuel(inst)
    if inst.components.equippable:IsEquipped() and
    not inst.components.fueled:IsEmpty() and
    inst.components.cooldown.onchargedfn == nil then
        inst.components.cooldown.onchargedfn = OnChargedFn
        inst.components.cooldown:StartCharging(inst.first_cooldown)
    end

	SERVER_PlayFuelSound(inst)
end

local function OnEquip(inst, owner)
    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("equipskinneditem", inst:GetSkinName())
        owner.AnimState:OverrideItemSkinSymbol("swap_body", skin_build, "swap_body", inst.GUID, inst.prefab)
    else
		owner.AnimState:OverrideSymbol("swap_body", inst.prefab, "swap_body")
    end

    if not inst.components.fueled:IsEmpty() then
        inst.components.cooldown.onchargedfn = OnChargedFn
        inst.components.cooldown:StartCharging(math.max(inst.first_cooldown, inst.components.cooldown:GetTimeToCharged()))
    end
end

local function OnUnequip(inst, owner)
    owner.AnimState:ClearOverrideSymbol("swap_body")
    inst.components.cooldown.onchargedfn = nil

    if inst.task then
        inst.task:Cancel()
        inst.task = nil
        inst.components.resistance:SetOnResistDamageFn(OnResistDamage)
    end

    for i, v in ipairs(RESISTANCES) do
        inst.components.resistance:RemoveResistance(v)
    end

    local skin_build = inst:GetSkinBuild()
    if skin_build ~= nil then
        owner:PushEvent("unequipskinneditem", inst:GetSkinName())
    end
end

local function OnEquipToModel(inst)
    inst.components.cooldown.onchargedfn = nil

    if inst.task ~= nil then
        inst.task:Cancel()
        inst.task = nil
        inst.components.resistance:SetOnResistDamageFn(OnResistDamage)
    end

    for i, v in ipairs(RESISTANCES) do
        inst.components.resistance:RemoveResistance(v)
    end
end

local function OnRepaired(inst, doer, repair_item)

end

local function OnAttacked(inst, data)
    local attacker = data and data.attacker or nil
    if attacker and attacker.components.combat then
        attacker.components.combat:GetAttacked(attacker, TUNING.PESTILENCE_WINGS_UPG_REFLECT_DAMAGE)
    end
end

local function OnEquipUpgraded(inst, owner)
    OnEquip(inst, owner)

    owner:ListenForEvent("blocked", OnAttacked, owner)
    owner:ListenForEvent("onattacked", OnAttacked, owner)
end

local function OnUnequipUpgraded(inst, owner)
    OnUnequip(inst, owner)

    owner:RemoveEventCallback("blocked", OnAttacked, owner)
    owner:RemoveEventCallback("onattacked", OnAttacked, owner)
end

local function Upgraded_MasterPostInit(inst)
    inst:AddTag("lunarthrall_plant_pacifier")

    inst.components.equippable:SetOnEquip(OnEquipUpgraded)
    inst.components.equippable:SetOnUnequip(OnUnequipUpgraded)

    inst:AddComponent("forgerepairable")
    inst.components.forgerepairable:SetRepairMaterial(FORGEMATERIALS.LUNARPLANT)
    inst.components.forgerepairable:SetRepairable(true)
    inst.components.forgerepairable:SetOnRepaired(OnRepaired)
end

local function MakeWings(prefab, data, assets, prefabs)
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

        inst.foleysound = "test_walk/test_walk/walk"

        inst.playfuelsound = net_event(inst.GUID, "pestilence_wings.playfuelsound")

        MakeInventoryFloatable(inst, "small", 0.2, 0.80)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            inst:DoTaskInTime(0, inst.ListenForEvent, "pestilence_wings.playfuelsound", CLIENT_PlayFuelSound)

            return inst
        end

        inst.scrapbook_fueled_rate = data.cost
        inst.scrapbook_fueled_uses = true

        inst:AddComponent("inspectable")

        inst:AddComponent("inventoryitem")

        inst:AddComponent("resistance")
        inst.components.resistance:SetShouldResistFn(ShouldResistFn)
        inst.components.resistance:SetOnResistDamageFn(OnResistDamage)

        inst:AddComponent("fueled")
        inst.components.fueled:InitializeFuelLevel(data.fuel)
        inst.components.fueled:SetDepletedFn(inst.Remove)
        inst.components.fueled:SetTakeFuelFn(OnTakeFuel)
        inst.components.fueled.accepting = true

        inst:AddComponent("equippable")
        inst.components.equippable.restrictedtag = "witch"
        inst.components.equippable.equipslot = EQUIPSLOTS.BODY
        inst.components.equippable:SetOnEquip(OnEquip)
        inst.components.equippable:SetOnUnequip(OnUnequip)
        inst.components.equippable:SetOnEquipToModel(OnEquipToModel)

        inst:AddComponent("cooldown")
        inst.components.cooldown.cooldown_duration = data.cooldown

        MakeHauntableLaunch(inst)

        inst.first_cooldown = data.first_cooldown
        inst.cost = data.cost

        if data.master_postinit then
            data.master_postinit(inst)
        end

        inst.task = nil

        return inst
    end

    return Prefab(prefab, fn, assets, prefabs)
end

local basic_assets = {
    Asset("ANIM", "anim/pestilence_wings.zip"),
	
	Asset("SOUNDPACKAGE", "sound/test_walk.fev"),
    Asset("SOUND", "sound/test_walk.fsb")
}

local upgraded_assets = {
    Asset("ANIM", "anim/pestilence_wings_upg.zip"),
	
	Asset("SOUNDPACKAGE", "sound/test_walk.fev"),
    Asset("SOUND", "sound/test_walk.fsb")
}

local basic_data = {
    cooldown = TUNING.PESTILENCE_WINGS_COOLDOWN,
    first_cooldown = TUNING.PESTILENCE_WINGS_FIRST_COOLDOWN,
    fuel = TUNING.PESTILENCE_WINGS_FUEL,
    cost = TUNING.PESTILENCE_WINGS_FUEL_COST
}

local upgraded_data = {
    cooldown = TUNING.PESTILENCE_WINGS_UPG_COOLDOWN,
    first_cooldown = TUNING.PESTILENCE_WINGS_UPG_FIRST_COOLDOWN,
    fuel = TUNING.PESTILENCE_WINGS_UPG_FUEL,
    cost = TUNING.PESTILENCE_WINGS_UPG_FUEL_COST,
    master_postinit = Upgraded_MasterPostInit
}

local prefabs = {  }
local SHIELD_VARIATIONS = 3
for j = 0, 3, 3 do
    for i = 1, SHIELD_VARIATIONS do
        table.insert(prefabs, "slingshotammo_hitfx_lunarplanthusk"..tostring(j + i))
    end
end

return MakeWings("pestilence_wings", basic_data, basic_assets, prefabs),
    MakeWings("pestilence_wings_upg", upgraded_data, upgraded_assets, prefabs)