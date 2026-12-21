local prefabs = {
    "luna_bunnyman"
}

local function OnVacate(inst, child)
    if not inst.house:HasTag("burnt") then
        if child then
            if child.components.health ~= nil then
                child.components.health:SetPercent(1)
            end

            child:PushEvent("onvacatehome")

            local drownable = child.components.drownable
            if drownable then
                drownable:CheckDrownable()
            end

            if child.transmutated then
                child.Light:Enable(true)
            else
                child.Light:Enable(false)
            end
        end
    end
end

local function OnStopCaveDayDoorTask(inst)
    inst.doortask = nil
    inst.components.spawner:ReleaseChild()
end

local function OnStopCaveDay(inst)
    if not inst.house:HasTag("burnt") and inst.components.spawner:IsOccupied() then
        if inst.doortask ~= nil then
            inst.doortask:Cancel()
        end

        inst.doortask = inst:DoTaskInTime(1 + math.random() * 2, OnStopCaveDayDoorTask)
    end
end

local function OnAcidRainingChanged(inst, isacidraining)
    if not isacidraining and not TheWorld.state.iscaveday then
        OnStopCaveDay(inst)
    end
end

local function SpawnCheckCaveDay(inst)
    inst.inittask = nil
    inst:WatchWorldState("stopcaveday", OnStopCaveDay)
    inst:WatchWorldState("isacidraining", OnAcidRainingChanged)

    if inst.components.spawner ~= nil and inst.components.spawner:IsOccupied() then
        if not TheWorld.state.iscaveday or (inst.components.burnable ~= nil and inst.components.burnable:IsBurning()) then
            inst.components.spawner:ReleaseChild()
        end
    end
end

local function OnInit(inst)
    inst.inittask = inst:DoTaskInTime(math.random(), SpawnCheckCaveDay)

    if inst.components.spawner ~= nil and inst.components.spawner.child == nil and
    inst.components.spawner.childname ~= nil and not inst.components.spawner:IsSpawnPending() then
        local child = SpawnPrefab(inst.components.spawner.childname)
        if child then
            inst.components.spawner:TakeOwnership(child)
            inst.components.spawner:GoHome(child)
        end
    end
end

local function OnPreLoad(inst, data)
    WorldSettings_Spawner_PreLoad(inst, data, TUNING.LUNA_RABBITHOUSE_SPAWN_TIME)
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()

    inst:AddTag("NOCLICK")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("spawner")
    WorldSettings_Spawner_SpawnDelay(inst, TUNING.LUNA_RABBITHOUSE_SPAWN_TIME, TUNING.LUNA_RABBITHOUSE_ENABLED)
    inst.components.spawner:Configure("bunnyman_luna", TUNING.LUNA_RABBITHOUSE_SPAWN_TIME)
    inst.components.spawner:SetOnVacateFn(OnVacate)
    inst.components.spawner:CancelSpawning()

    inst:DoTaskInTime(0.2, function()
        if inst.house == nil then
            inst:Remove()

            return
        end

        OnInit(inst)
    end)

    inst.OnPreLoad = OnPreLoad

    return inst
end

return Prefab("rabbithouse_luna_spawner", fn, nil, prefabs)