require "prefabutil"

local prefabs = {
    "collapse_small",
    "bunnyman_lunatool"
}

local assets = {
    Asset("ANIM", "anim/merm_toolshed.zip"),
    Asset("ANIM", "anim/bunnyman_luna_toolshed.zip"),
    Asset("ANIM", "anim/ui_chest_1x2.zip")
}

local NUM_INITIAL_RESOURCES = 5
local CACHED_RECIPE_COST = {  }

local function CacheRecipeCost(inst, recname)
    local recipe = AllRecipes[recname]

    if recipe ~= nil then
        local ingredients = {  }

        for _, v in pairs(recipe.ingredients) do
            if v.amount > 0 then
                ingredients[v.type] = v.amount
            end
        end

        return ingredients
    end
end

local FUNNY_IDLE_TIME = 4
local FUNNY_IDLE_RAND_TIME = 8
local function PlayFunnyIdle(inst)
    local tasktime = FUNNY_IDLE_RAND_TIME * math.random() + FUNNY_IDLE_TIME

    if inst.AnimState:IsCurrentAnimation("idle") or inst.AnimState:IsCurrentAnimation("idle_empty") then
        local extraloop = math.random() <= 0.5

        local sufix = inst._closed and "" or "_empty"

        inst.AnimState:PlayAnimation("idle2"..sufix)
        inst.AnimState:PushAnimation("idle2"..sufix)

        if extraloop then
            inst.AnimState:PushAnimation("idle2"..sufix)

            tasktime = tasktime * 1.25
        end

        inst.AnimState:PushAnimation("idle"..sufix)
    end

    inst._funnyidletask = inst:DoTaskInTime(tasktime, inst.PlayFunnyIdle)
end

local function OnEntityWake(inst)
    if inst:IsAsleep() then
        return
    end

    if inst._funnyidletask then
        inst._funnyidletask:Cancel()
        inst._funnyidletask = nil
    end

    local tasktime = FUNNY_IDLE_RAND_TIME * math.random() + FUNNY_IDLE_TIME
    inst._funnyidletask = inst:DoTaskInTime(tasktime, inst.PlayFunnyIdle)
end

local function OnEntitySleep(inst)
    if inst._funnyidletask ~= nil then
        inst._funnyidletask:Cancel()
        inst._funnyidletask = nil
    end
end

local function OnUpdatePlacerHelper(helperinst)
    if not helperinst.placerinst:IsValid() then
        helperinst.components.updatelooper:RemoveOnUpdateFn(OnUpdatePlacerHelper)
        helperinst.AnimState:SetAddColour(0, 0, 0, 0)
    elseif helperinst:IsNear(helperinst.placerinst, TUNING.WURT_OFFERING_POT_RANGE) then
        helperinst.AnimState:SetAddColour(helperinst.placerinst.AnimState:GetAddColour())

    else
        helperinst.AnimState:SetAddColour(0, 0, 0, 0)
    end
end

local PLACER_SCALE = 1.9
local function CreatePlacerRing()
    local inst = CreateEntity()

    inst.entity:SetCanSleep(false)
    inst.persists = false

    inst.entity:AddTransform()
    inst.entity:AddAnimState()

    inst:AddTag("CLASSIFIED")
    inst:AddTag("NOCLICK")
    inst:AddTag("placer")

    inst.AnimState:SetBank("winona_battery_placement")
    inst.AnimState:SetBuild("winona_battery_placement")
    inst.AnimState:PlayAnimation("idle")
    inst.AnimState:SetAddColour(0, 0.2, 0.5, 0)
    inst.AnimState:SetLightOverride(1)
    inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)
    inst.AnimState:SetLayer(LAYER_BACKGROUND)
    inst.AnimState:SetSortOrder(1)
    inst.AnimState:SetScale(PLACER_SCALE, PLACER_SCALE)

    inst.AnimState:Hide("inner")

    return inst
end

local function OnEnableHelper(inst, enabled, recipename, placerinst)
    if enabled then
        inst.helper = CreatePlacerRing()
        inst.helper.entity:SetParent(inst.entity)

        inst.helper:AddComponent("updatelooper")
        inst.helper.components.updatelooper:AddOnUpdateFn(OnUpdatePlacerHelper)
        inst.helper.placerinst = placerinst
        OnUpdatePlacerHelper(inst.helper)
    elseif inst.helper ~= nil then
        inst.helper:Remove()
        inst.helper = nil
    end
end

local function OnStartHelper(inst)
    if inst.AnimState:IsCurrentAnimation("place") then
        inst.components.deployhelper:StopHelper()
    end
end

local function OnHammered(inst)
    if inst.components.burnable ~= nil and inst.components.burnable:IsBurning() then
        inst.components.burnable:Extinguish()
    end

    local recipe = AllRecipes[inst.prefab]
    if recipe ~= nil then
        local recipeloot = inst.components.lootdropper:GetRecipeLoot(recipe)

        for _, prefab in ipairs(recipeloot) do
            if not inst.supply_cost[prefab] then
                inst.components.lootdropper:SpawnLootPrefab(prefab)
            end
        end
    end

    if inst.components.container ~= nil then
        inst.components.container:DropEverything()
    end

    local fx = SpawnPrefab("collapse_small")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("wood")

    inst:Remove()
end

local function OnHit(inst, worker, workleft)
    if workleft > 0 and not inst:HasTag("burnt") then
        local suffix = inst._closed and "" or "_empty"

        inst.AnimState:PlayAnimation("hit" ..suffix)
        inst.AnimState:PushAnimation("idle"..suffix)
    end
end

local function OnBuiltFn(inst)
    inst.SoundEmitter:PlaySound("meta4/mermery/lessshoddy_place")

    inst.AnimState:PlayAnimation("place")
    inst.AnimState:PushAnimation("idle")

    if inst.supply_cost == nil then
        return
    end

    for prefab, count in pairs(inst.supply_cost) do
        local item = SpawnPrefab(prefab)

        if item.components.stackable then
            item.components.stackable:SetStackSize(NUM_INITIAL_RESOURCES)
        end

        inst.components.container:GiveItem(item)
    end
end

local function OnBurnt(inst, ...)
    DefaultBurntStructureFn(inst, ...)

    if inst._funnyidletask then
        inst._funnyidletask:Cancel()
        inst._funnyidletask = nil
    end

    inst.OnEntityWake = nil
    inst.OnEntitySleep = nil
end

local function OnSave(inst, data)
    if inst:HasTag("burnt") or (inst.components.burnable and inst.components.burnable:IsBurning()) then
        data.burnt = true
    end
end

local function OnLoad(inst, data)
    if data and data.burnt and inst.components.burnable then
        inst.components.burnable.onburnt(inst)
    end
end

local function CanSupply(inst)
    if inst.components.container == nil or (inst.components.burnable ~= nil and inst.components.burnable:IsBurning()) then
        return false
    end

    if inst.supply_cost == nil then
        return false
    end

    for prefab, count in pairs(inst.supply_cost) do
        if not inst.components.container:Has(prefab, count, false) then
            return false
        end
    end

    return true
end

local function OnSupply(inst, bunny)
    if not inst:CanSupply() then
        return
    end

    bunny.components.inventory:GiveItem(SpawnPrefab(inst.supply_prefab))

    for prefab, count in pairs(inst.supply_cost) do
        inst.components.container:ConsumeByName(prefab, count)
    end

    if inst:CanSupply() then
        inst.AnimState:PlayAnimation("use")
        inst.AnimState:PushAnimation("idle")

        inst.SoundEmitter:PlaySound("meta4/mermery/use")

        inst._closed = true
    else
        if not inst:HasTag("burnt") then
            inst.AnimState:PlayAnimation("idle_pre_empty")
            inst.AnimState:PushAnimation("idle_empty")
        end

        inst._closed = nil
    end
end

local function OnContainerStateChanged(inst)
    if inst.AnimState:IsCurrentAnimation("place") then
        return
    end

    if inst:CanSupply() then
        if not inst._closed then
            inst.AnimState:PlayAnimation("use")
            inst.AnimState:SetFrame(5)
            inst.AnimState:PushAnimation("idle")

            inst._closed = true
        end

    elseif inst._closed then
        if not inst:HasTag("burnt") then
            inst.AnimState:PlayAnimation("idle_pre_empty")
            inst.AnimState:PushAnimation("idle_empty")
        end


        inst._closed = nil
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    inst.MiniMapEntity:SetIcon("bunnyman_luna_toolshed.tex")

    MakeObstaclePhysics(inst, 0.5)

    inst:AddTag("structure")
    inst:AddTag("bunnyman_luna_toolshed")

    inst.AnimState:SetBank("merm_toolshed")
    inst.AnimState:SetBuild("bunnyman_luna_toolshed")
    inst.AnimState:PlayAnimation("idle")

    inst.AnimState:Hide("NOUPGRADED")

    if not TheNet:IsDedicated() then
        inst:AddComponent("deployhelper")
        inst.components.deployhelper:AddRecipeFilter("mermhouse_crafted")
        inst.components.deployhelper.onenablehelper = OnEnableHelper
        inst.components.deployhelper.onstarthelper = OnStartHelper
    end

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")

    inst:AddComponent("lootdropper")
    inst.components.lootdropper.droprecipeloot = false

    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
    inst.components.workable:SetOnFinishCallback(OnHammered)
    inst.components.workable:SetOnWorkCallback(OnHit)
    inst.components.workable:SetWorkLeft(4)

    inst:AddComponent("container")
    inst.components.container:WidgetSetup("bunnyman_luna_toolshed")

    inst.scrapbook_hide = { "NOUPGRADED" }

    inst._closed = true

    inst.supply_prefab = "bunnyman_lunatool"

    inst.OnBuiltFn = OnBuiltFn
    inst.OnSupply = OnSupply
    inst.CanSupply = CanSupply
    inst.OnContainerStateChanged = OnContainerStateChanged
    inst.PlayFunnyIdle  = PlayFunnyIdle
    inst.CacheRecipeCost = CacheRecipeCost

    if CACHED_RECIPE_COST["bunnyman_lunatool"] == nil then
        CACHED_RECIPE_COST["bunnyman_lunatool"] = inst:CacheRecipeCost("bunnyman_lunatool")
    end

    inst.supply_cost = CACHED_RECIPE_COST["bunnyman_lunatool"]

    inst:DoTaskInTime(0, inst.OnContainerStateChanged)

    inst:ListenForEvent("itemget",  inst.OnContainerStateChanged)
    inst:ListenForEvent("itemlose", inst.OnContainerStateChanged)

    MakeMediumBurnable(inst, nil, nil, true)
    inst.components.burnable:SetOnBurntFn(OnBurnt)
    MakeMediumPropagator(inst)
    MakeHauntableWork(inst)

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad

    inst.OnEntityWake  = OnEntityWake
    inst.OnEntitySleep = OnEntitySleep

    return inst
end

local placer_postinit_fn = function(inst) inst.AnimState:Hide("NOUPGRADED") end or nil
return Prefab("bunnyman_luna_toolshed", fn, assets, prefabs),
    MakePlacer("bunnyman_luna_toolshed_placer", "merm_toolshed", "bunnyman_luna_toolshed", "placer", nil, nil, nil, nil, nil, nil, placer_postinit_fn)