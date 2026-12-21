require("worldsettingsutil")
require("prefabutil")

local assets = {
    Asset("ANIM", "anim/luna_rabbithouse.zip")
}

local prefabs = {
    "bunnyman_luna",
    "rabbithouse_luna_smoke"
}

local spawner_labels = {
    { "spawner1" },
    { "spawner1", "spawner2" },
    { "spawner1", "spawner2", "spawner3" },
    { "spawner1", "spawner2", "spawner3", "spawner4" }
}

local function GetStatus(inst)
    return inst:HasTag("burnt") and "BURNT" or nil
end

local function OnHammered(inst, worker)
    if inst.components.burnable ~= nil and inst.components.burnable:IsBurning() then
        inst.components.burnable:Extinguish()
    end

    for i, label in ipairs(spawner_labels[inst.level]) do
        local spawner = inst.components.entitytracker:GetEntity(label)
        
        if spawner ~= nil and spawner.components.spawner:IsOccupied() then
            spawner.components.spawner:ReleaseChild()
        end
    end

    inst.components.lootdropper:DropLoot()

    local fx = SpawnPrefab("collapse_big")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    fx:SetMaterial("wood")

    inst:Remove()
end

local function OnSave(inst, data)
    if inst:HasTag("burnt") or (inst.components.burnable ~= nil and inst.components.burnable:IsBurning()) then
        data.burnt = true
    end
end

local function OnLoad(inst, data)
    if data ~= nil and data.burnt then
        inst.components.burnable.onburnt(inst)
    end
end

local function OnBuilt(inst)
    inst.AnimState:PlayAnimation("build")
    inst.AnimState:PushAnimation("idle_lvl"..inst.level)
    inst.SoundEmitter:PlaySound("dontstarve/common/rabbit_hutch_craft")

    if inst.house1_smoke_fx ~= nil then
        inst.house1_smoke_fx.smoke_num_particles_to_emit = -25 -- Add some delay for the smoke
    end
end

local function OnBurntUp(inst)
    if inst.inittask ~= nil then
        inst.inittask:Cancel()
        inst.inittask = nil
    end

    for i, label in ipairs(spawner_labels[inst.level]) do
        local spawner = inst.components.entitytracker:GetEntity(label)

        if spawner then
            spawner:Remove()
        end
    end

    inst.AnimState:PlayAnimation("burnt_lvl"..inst.level)

    if inst.house1_smoke_fx ~= nil then
        inst.house1_smoke_fx:Remove()
        inst.house1_smoke_fx = nil
    end

    if inst.house4_smoke_fx ~= nil then
        inst.house4_smoke_fx:Remove()
        inst.house4_smoke_fx = nil
    end
end

local function OnIgnite(inst)
    for i, label in ipairs(spawner_labels[inst.level]) do
        local spawner = inst.components.entitytracker:GetEntity(label)

        if spawner ~= nil and spawner.components.spawner:IsOccupied() then
            spawner.components.spawner:ReleaseChild()
        end
    end
end

local function OnRemove(inst)
    if inst.keepspawnersonremove then
        return
    end

    for i, label in ipairs(spawner_labels[inst.level]) do
        local spawner = inst.components.entitytracker:GetEntity(label)

        if spawner then
            spawner:Remove()
        end
    end
end

local function OnConstructed(inst, doer)
    local concluded = true
    for _, ingredient in ipairs(CONSTRUCTION_PLANS[inst.prefab] or {  }) do
        if inst.components.constructionsite:GetMaterialCount(ingredient.type) < ingredient.amount then
            concluded = false
            break
        end
    end

	if concluded then
        local old_level = inst.level
        local old_spawners = {  }

        for i, label in ipairs(spawner_labels[old_level]) do
            table.insert(old_spawners, inst.components.entitytracker:GetEntity(label))
        end

        inst.keepspawnersonremove = true
		local new_house = ReplacePrefab(inst, inst.construction_product)
        new_house.AnimState:PlayAnimation("levelup"..old_level)
        new_house.AnimState:PushAnimation("idle_lvl"..new_house.level)
        new_house.SoundEmitter:PlaySound("dontstarve/common/rabbit_hutch_craft")

        -- Attach existing spawners
        for i, spawner in ipairs(old_spawners) do
            new_house.components.entitytracker:TrackEntity(spawner_labels[old_level][i], spawner)
            spawner.house = new_house
            spawner.components.spawner.child:PushEvent("home_upgraded", { doer = doer })
        end

        -- Add a new spawner
        local new_spawner = SpawnPrefab("rabbithouse_luna_spawner")
        new_spawner.Transform:SetPosition(inst.Transform:GetWorldPosition())
        inst.components.entitytracker:TrackEntity(spawner_labels[inst.level][inst.level], new_spawner)
    end
end

local function GetSpawners(inst)
    local spawners = {  }
    for i, label in ipairs(spawner_labels[inst.level]) do
        table.insert(spawners, inst.components.entitytracker:GetEntity(label))
    end

    return spawners
end

local function MasterPostInitLvl1(inst)
    inst:AddTag("luna_rabbithouse_lvl1")

    inst:AddComponent("constructionsite")
    inst.components.constructionsite:SetConstructionPrefab("construction_container")
    inst.components.constructionsite:SetOnConstructedFn(OnConstructed)

    MakeMediumBurnable(inst, nil, nil, true)
    inst.Physics:SetCapsule(1, 2)
    inst.interaction_radius = 1.8

    if inst.house1_smoke_fx == nil then
        inst.house1_smoke_fx = SpawnPrefab("rabbithouse_luna_smoke")
        inst.house1_smoke_fx.entity:AddFollower()
        inst.house1_smoke_fx.entity:SetParent(inst.entity)
        inst.house1_smoke_fx.Follower:FollowSymbol(inst.GUID, "chimney_short", 15, -160, 0)
    end
end

local function MasterPostInitLvl2(inst)
    inst:AddTag("luna_rabbithouse_lvl2")

    MasterPostInitLvl1(inst)
end

local function MasterPostInitLvl3(inst)
    inst:AddTag("luna_rabbithouse_lvl3")

    inst:AddComponent("constructionsite")
    inst.components.constructionsite:SetConstructionPrefab("construction_container")
    inst.components.constructionsite:SetOnConstructedFn(OnConstructed)

    MakeLargeBurnable(inst, nil, nil, true)
    inst.Physics:SetCapsule(1.8, 2)
    inst.interaction_radius = 2.5

    if inst.house1_smoke_fx == nil then
        inst.house1_smoke_fx = SpawnPrefab("rabbithouse_luna_smoke")
        inst.house1_smoke_fx.entity:AddFollower()
        inst.house1_smoke_fx.entity:SetParent(inst.entity)
        inst.house1_smoke_fx.Follower:FollowSymbol(inst.GUID, "chimney_short", 15, -160, 0)
    end
end

local function MasterPostInitLvl4(inst)
    inst:AddTag("luna_rabbithouse_lvl4")

    MakeLargeBurnable(inst, nil, nil, true)
    inst.Physics:SetCapsule(1.8, 2)
    inst.interaction_radius = 2.5

    inst.onupgrade = function(inst)
        for i, label in ipairs(spawner_labels[inst.level]) do
            local spawner = inst.components.entitytracker:TrackEntity(label)
            spawner.components.spawner.delay = TUNING.LUNA_RABBITHOUSE_LVL4_SPAWN_TIME
        end
    end

    if inst.house1_smoke_fx == nil then
        inst.house1_smoke_fx = SpawnPrefab("rabbithouse_luna_smoke")
        inst.house1_smoke_fx.entity:AddFollower()
        inst.house1_smoke_fx.entity:SetParent(inst.entity)
        inst.house1_smoke_fx.Follower:FollowSymbol(inst.GUID, "chimney_short", 15, -160, 0)
    end

    if inst.house4_smoke_fx == nil then
        inst.house4_smoke_fx = SpawnPrefab("rabbithouse_luna_smoke")
        inst.house4_smoke_fx.entity:AddFollower()
        inst.house4_smoke_fx.entity:SetParent(inst.entity)
        inst.house4_smoke_fx.Follower:FollowSymbol(inst.GUID, "chimney_tall", -125, -240, 0)
        inst.house4_smoke_fx.smoke_num_particles_to_emit = -25
    end
end

local function MakeRabbitHouse(level, prefab, construction_product, master_postinit)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddSoundEmitter()
        inst.entity:AddMiniMapEntity()
        inst.entity:AddNetwork()

        MakeObstaclePhysics(inst, 1)

        inst.MiniMapEntity:SetIcon(prefab..".tex")

        inst.AnimState:SetBank("luna_rabbithouse")
        inst.AnimState:SetBuild("luna_rabbithouse")
        inst.AnimState:PlayAnimation("idle_lvl"..level, true)

        inst:AddTag("cavedweller")
        inst:AddTag("luna_rabbithouse")
        inst:AddTag("structure")

        if construction_product ~= nil then
            inst:AddTag("constructionsite")
        end

        MakeSnowCoveredPristine(inst)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end
            
        inst:AddComponent("lootdropper")

        inst:AddComponent("workable")
        inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
        inst.components.workable:SetWorkLeft(4)
        inst.components.workable:SetOnFinishCallback(OnHammered)

        inst:AddComponent("inspectable")
        inst.components.inspectable.getstatus = GetStatus

        inst:AddComponent("entitytracker")

        inst:DoTaskInTime(0, function()
            for i, label in ipairs(spawner_labels[level]) do
                local spawner = inst.components.entitytracker:GetEntity(label)
                if spawner == nil then
                    spawner = SpawnPrefab("rabbithouse_luna_spawner")
                    spawner.Transform:SetPosition(inst.Transform:GetWorldPosition())
                    inst.components.entitytracker:TrackEntity(label, spawner)
                end

                spawner.house = inst
            end
        end)

        MakeSnowCovered(inst)
        MakeLargePropagator(inst)
        MakeHauntable(inst)

        inst.keepspawnersonremove = false -- Special flag for when constructionsite replaces the prefab
        inst.construction_product = construction_product
        inst.level = level
        inst.interaction_radius = 1.8 -- For GOHOME action

        if master_postinit then
            master_postinit(inst)
        end

        inst:ListenForEvent("burntup", OnBurntUp)
        inst:ListenForEvent("onignite", OnIgnite)
        inst:ListenForEvent("onremove", OnRemove)
        inst:ListenForEvent("onbuilt", OnBuilt)

        inst.GetSpawners = GetSpawners
        inst.OnSave = OnSave
        inst.OnLoad = OnLoad

        return inst
    end

    return Prefab(prefab, fn, assets, prefabs)
end

local house_data = {
	{ level = 1, prefab = "rabbithouse_luna_lvl1", construction_product = "rabbithouse_luna_lvl2", master_postinit = MasterPostInitLvl1 },
	{ level = 2, prefab = "rabbithouse_luna_lvl2", construction_product = "rabbithouse_luna_lvl3", master_postinit = MasterPostInitLvl2 },
	{ level = 3, prefab = "rabbithouse_luna_lvl3", construction_product = "rabbithouse_luna_lvl4", master_postinit = MasterPostInitLvl3 },
	{ level = 4, prefab = "rabbithouse_luna_lvl4", construction_product = nil,                     master_postinit = MasterPostInitLvl4 },
}

local ret = {  }
for i, data in ipairs(house_data) do
    table.insert(ret, MakeRabbitHouse(data.level, data.prefab, data.construction_product, data.master_postinit))
end

table.insert(ret, MakePlacer("rabbithouse_luna_placer", "luna_rabbithouse", "luna_rabbithouse", "idle_lvl1"))

return unpack(ret)
