local rabbitsounds = {
    scream = "dontstarve/rabbit/scream",
    hurt = "dontstarve/rabbit/scream_short"
}

local wintersounds = {
    scream = "dontstarve/rabbit/winterscream",
    hurt = "dontstarve/rabbit/winterscream_short"
}

local rabbit_lunarbrain = require("brains/rabbit_lunarbrain")
local rabbitbrain = require("brains/rabbitbrain")

local function OnPlayerDespawn(inst, data)
    if data.userid ~= nil then
        if inst.bond_target == data then
            inst.components.lunartransmutable:Detransmute()
        end
    else
        if inst.bond_target == data.player then
            inst.components.lunartransmutable:Detransmute()
        end
    end
end

local function OnLeaderChangedTransmutated(inst)
    if not inst.components.health:IsDead() then
        inst.components.lunartransmutable:Detransmute()
    end
end

local function Transmute(inst, doer)
    if inst.transmutated then
        return
    end

    inst.transmutated = true

    inst:RemoveTag("nightmarecorruptable")

    inst.AnimState:SetBuild("luna_rabbit_build")

    inst:SetBrain(rabbit_lunarbrain)

    inst.sounds = rabbitsounds
    inst.sounds.scream = ""
    if inst.components.inventoryitem then
        inst.components.inventoryitem:ChangeImageName("rabbit")
    end

    inst.components.follower:KeepLeaderOnAttacked()
    inst.components.follower.neverexpire = true
    inst.components.follower:SetLeader(doer)
    inst.bond_target = doer
    
    inst:ListenForEvent("leaderchanged", OnLeaderChangedTransmutated)
    inst:ListenForEvent("ms_playerdespawn", inst.OnPlayerDespawn, TheWorld)
    inst:ListenForEvent("ms_playerdespawnanddelete", inst.OnPlayerDespawn, TheWorld)
    inst:ListenForEvent("ms_playerdespawnandmigrate", inst.OnPlayerDespawn, TheWorld)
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
        inst.sounds = rabbitsounds
        inst.AnimState:SetBuild("rabbit_build")
    end

    inst:SetBrain(rabbitbrain)

    inst.components.follower:LoseLeaderOnAttacked()
    inst.components.follower.neverexpire = nil
    inst.components.follower:SetLeader(nil)

    inst:RemoveEventCallback("leaderchanged", OnLeaderChangedTransmutated)
    inst:RemoveEventCallback("ms_playerdespawn", inst.OnPlayerDespawn, TheWorld)
    inst:RemoveEventCallback("ms_playerdespawnanddelete", inst.OnPlayerDespawn, TheWorld)
    inst:RemoveEventCallback("ms_playerdespawnandmigrate", inst.OnPlayerDespawn, TheWorld)
end

AddPrefabPostInit("rabbit", function(inst)
    if not _G.TheWorld.ismastersim then
        return
    end

    inst:AddComponent("follower")
    local old_Follower_OnSave = inst.components.follower.OnSave
    inst.components.follower.OnSave = function(self, ...)
        local data = old_Follower_OnSave(self, ...)

        if data ~= nil and inst.transmutated then
            data.cached_player_leader_userid = nil
            data.cached_player_leader_timeleft = nil
        end

        return data
    end

    inst:AddComponent("lunartransmutable")

    inst:AddComponent("inventory")
    inst.components.inventory.maxslots = 1

    inst.transmutated = false

    inst.Transmute = Transmute
    inst.Detransmute = Detransmute

    inst.OnPlayerDespawn = function(_, data) OnPlayerDespawn(inst, data) end

    local old_OnEntityWake = inst.OnEntityWake
    inst.OnEntityWake = function(inst)
        old_OnEntityWake(inst)

        -- Editing the latest added world state watcher
        local watchnum = #inst.worldstatewatching["iswinter"]
        local old_OnIsWinter = inst.worldstatewatching["iswinter"][watchnum]
        inst.worldstatewatching["iswinter"][watchnum] = function(inst, ...)
            if inst.transmutated then
                -- do nothing
            else
                old_OnIsWinter(inst, ...)
            end
        end
    end
end)