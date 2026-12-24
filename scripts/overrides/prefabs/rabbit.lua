local rabbitsounds = {
    scream = "dontstarve/rabbit/scream",
    hurt = "dontstarve/rabbit/scream_short"
}

local wintersounds = {
    scream = "dontstarve/rabbit/winterscream",
    hurt = "dontstarve/rabbit/winterscream_short"
}

local function Transmute(inst, doer)
    if inst.transmutated then
        return
    end

    inst.transmutated = true

    inst:RemoveTag("nightmarecorruptable")

    inst.AnimState:SetBuild("luna_rabbit_build")

    inst.sounds = rabbitsounds
    if inst.components.inventoryitem then
        inst.components.inventoryitem:ChangeImageName("rabbit")
    end
end

local function Detransmute(inst)
    if not inst.transmutated then
        return
    end

    inst.transmutated = false

    inst:AddTag("nightmarecorruptable")

    if _G.TheWorld.state.iswinter then
        inst.AnimState:SetBuild("rabbit_winter_build")

        inst.sounds = wintersounds
        if inst.components.inventoryitem then
            inst.components.inventoryitem:ChangeImageName("rabbit_winter")
        end
    else
        inst.AnimState:SetBuild("rabbit_build")
    end
end

AddPrefabPostInit("rabbit", function(inst)
    if not _G.TheWorld.ismastersim then
        return
    end

    -- inst:AddComponent("lunartransmutable")

    inst.transmutated = false

    inst.Transmute = Transmute
    inst.Detransmute = Detransmute

    local old_OnEntityWake = inst.OnEntityWake
    inst.OnEntityWake = function(inst)
        old_OnEntityWake(inst)

        -- Editing the latest added world state watcher
        local watchnum = #inst.worldstatewatching["iswinter"]
        local old_OnIsWinter = inst.worldstatewatching["iswinter"][watchnum]
        inst.worldstatewatching["iswinter"][watchnum] = function(inst, ...)
            if inst.transmutated then

            else
                old_OnIsWinter(inst, ...)
            end
        end
    end
end)