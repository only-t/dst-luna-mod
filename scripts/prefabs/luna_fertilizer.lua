local assets = {
    Asset("ANIM", "anim/luna_fertilizer.zip"),
	Asset("SCRIPT", "scripts/prefabs/fertilizer_nutrient_defs.lua")
}

local prefabs = {
    "gridplacer_farmablesoil",
    "poopcloud"
}

local function FuelTaken(inst, taker)
    local fx = taker.components.burnable and taker.components.burnable.fxchildren[1] or nil
    local x, y, z
    if fx ~= nil and fx:IsValid() then
        x, y, z = fx.Transform:GetWorldPosition()
    else
        x, y, z = taker.Transform:GetWorldPosition()
    end

    SpawnPrefab("poopcloud").Transform:SetPosition(x, y + 1, z)
end

local function GetFertilizerKey(inst)
    return inst.prefab
end

local function OnDeployedFertilizerExtraFn(inst, pt, deployer)
    local x, y, z = pt:Get()
    TheWorld.components.farming_manager:AddSoilMoistureAtPoint(x, y, z, TUNING.SOIL_MAX_MOISTURE_VALUE)
    TheWorld.components.farming_manager:AddSoilMoistureAtPoint(x + 4, y, z, TUNING.SOIL_MAX_MOISTURE_VALUE)
    TheWorld.components.farming_manager:AddSoilMoistureAtPoint(x - 4, y, z, TUNING.SOIL_MAX_MOISTURE_VALUE)
    TheWorld.components.farming_manager:AddSoilMoistureAtPoint(x, y, z + 4, TUNING.SOIL_MAX_MOISTURE_VALUE)
    TheWorld.components.farming_manager:AddSoilMoistureAtPoint(x, y, z - 4, TUNING.SOIL_MAX_MOISTURE_VALUE)

    local nutrients = inst.components.fertilizer.nutrients
    local tile_x, tile_y = TheWorld.Map:GetTileCoordsAtPoint(x, y, z)
    TheWorld.components.farming_manager:AddTileNutrients(tile_x + 1, tile_y, nutrients[1], nutrients[2], nutrients[3])
    TheWorld.components.farming_manager:AddTileNutrients(tile_x - 1, tile_y, nutrients[1], nutrients[2], nutrients[3])
    TheWorld.components.farming_manager:AddTileNutrients(tile_x, tile_y + 1, nutrients[1], nutrients[2], nutrients[3])
    TheWorld.components.farming_manager:AddTileNutrients(tile_x, tile_y - 1, nutrients[1], nutrients[2], nutrients[3])
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)

    inst.AnimState:SetBank("luna_fertilizer")
    inst.AnimState:SetBuild("luna_fertilizer")
    inst.AnimState:PlayAnimation("idle")

    MakeInventoryFloatable(inst, "med", 0.1, 0.73)
    MakeDeployableFertilizerPristine(inst)

    inst:AddTag("fertilizerresearchable")

    inst.GetFertilizerKey = GetFertilizerKey

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst.scrapbook_anim = "idle"

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")

    inst:AddComponent("stackable")

    inst:AddComponent("fertilizerresearchable")
    inst.components.fertilizerresearchable:SetResearchFn(GetFertilizerKey)

    inst:AddComponent("fertilizer")
    inst.components.fertilizer.fertilizervalue = TUNING.POOP_FERTILIZE
    inst.components.fertilizer.soil_cycles = TUNING.POOP_SOILCYCLES
    inst.components.fertilizer.withered_cycles = TUNING.POOP_WITHEREDCYCLES
    inst.components.fertilizer:SetNutrients(TUNING.LUNA_FERTILIZER_NUTRIENTS)

    inst:AddComponent("smotherer")

    inst:AddComponent("fuel")
    inst.components.fuel.fuelvalue = TUNING.MED_FUEL
    inst.components.fuel:SetOnTakenFn(FuelTaken)

    MakeSmallBurnable(inst, TUNING.MED_BURNTIME)
    MakeSmallPropagator(inst)
    MakeHauntableLaunch(inst)
    MakeDeployableFertilizer(inst)

    inst.ondeployed_fertilzier_extra_fn = OnDeployedFertilizerExtraFn

    return inst
end

return Prefab("luna_fertilizer", fn, assets, prefabs)