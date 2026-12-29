local function SpawnFluteFx(follower, owner)
    if follower.sweet_flute_fx == nil then
        follower.sweet_flute_fx = SpawnPrefab("sweet_flute_fx")
        follower.sweet_flute_fx:ListenForEvent("onremove", function() follower.sweet_flute_fx = nil end)
    end

    follower.sweet_flute_fx.entity:SetParent(follower.entity)
    follower.sweet_flute_fx.Follower:FollowSymbol(follower.GUID, "manrabbit_torso", 0, -100, 0)
end

local function OnHear(inst, musician, instrument)
    if inst ~= musician and
    (TheNet:GetPVPEnabled() or not inst:HasTag("player")) and
    not (inst.components.freezable and inst.components.freezable:IsFrozen()) and
    not (inst.components.pinnable and inst.components.pinnable:IsStuck()) and
    not (inst.components.fossilizable and inst.components.fossilizable:IsFossilized()) then
        
        local mount = inst.components.rider and inst.components.rider:GetMount() or nil
        if mount then
            mount:PushEvent("ridersleep", { sleepiness = 10, sleeptime = instrument.sleeptime })
        end
        
        if not inst:HasTag("manrabbit") then
            if inst.components.farmplanttendable then
                inst.components.farmplanttendable:TendTo(musician)
            elseif inst.components.sleeper then
                inst.components.sleeper:AddSleepiness(10, instrument.sleeptime)
            elseif inst.components.grogginess then
                inst.components.grogginess:AddGrogginess(10, instrument.sleeptime)
            else
                inst:PushEvent("knockedout")
            end
        end
    end

    if inst:HasTag("manrabbit") then
        if inst.components.combat:TargetIs(musician) then
            inst.components.combat:SetTarget(nil)
        elseif musician.components.leader then
            if musician.components.minigame_participator == nil and inst.components.follower.leader == nil then
                musician:PushEvent("makefriend")
                musician.components.leader:AddFollower(inst)

                SpawnFluteFx(inst, musician)
            end

            inst.components.follower:AddLoyaltyTime(
                musician:HasTag("polite") and TUNING.RABBIT_CARROT_LOYALTY + TUNING.RABBIT_POLITENESS_LOYALTY_BONUS or TUNING.RABBIT_CARROT_LOYALTY
            )
        end
    end
end

local function OnHearUpgraded(inst, musician, instrument)
    OnHear(inst, musician, instrument)

    if inst:HasTag("luna_rabbithouse") then
        for i, spawner in ipairs(inst:GetSpawners()) do
            if spawner.components.spawner then
                spawner.components.spawner:ReleaseChild()
            end

            local child = spawner.components.spawner.child
            if child then
                musician:PushEvent("makefriend")
                musician.components.leader:AddFollower(child)
                child.components.follower:AddLoyaltyTime(
                    musician:HasTag("polite") and TUNING.RABBIT_CARROT_LOYALTY + TUNING.RABBIT_POLITENESS_LOYALTY_BONUS or TUNING.RABBIT_CARROT_LOYALTY
                )
                
                SpawnFluteFx(child, musician)
            end
        end
    end

    if inst:HasTag("bunnyman_luna") then
        if inst.components.health:IsHurt() then
            inst.components.health:DoDelta(TUNING.SWEET_FLUTE_UPG_HEAL)
            SpawnFluteFx(inst, musician)
        end

        if inst.components.sleeper then
            inst.components.sleeper:WakeUp()
        end
    end
end

local function MakeFlute(prefab, data, assets)
    local function fn()
        local inst = CreateEntity()

        inst.entity:AddTransform()
        inst.entity:AddAnimState()
        inst.entity:AddNetwork()

        MakeInventoryPhysics(inst)

        inst.AnimState:SetBank(prefab)
        inst.AnimState:SetBuild(prefab)
        inst.AnimState:PlayAnimation("idle")

        inst:AddTag("flute")
        inst:AddTag("tool")

        MakeInventoryFloatable(inst, "small", 0.05, 0.8)

        inst.entity:SetPristine()

        if not TheWorld.ismastersim then
            return inst
        end

        inst:AddComponent("inventoryitem")

        inst:AddComponent("inspectable")

        inst:AddComponent("instrument")
        inst.components.instrument:SetRange(data.range)
        inst.components.instrument:SetOnHeardFn(data.onhear)
        inst.components.instrument:SetAssetOverrides(prefab, "pan_flute01", data.playsound)

        inst:AddComponent("tool")
        inst.components.tool:SetAction(ACTIONS.PLAY)

        inst:AddComponent("finiteuses")
        inst.components.finiteuses:SetMaxUses(data.uses)
        inst.components.finiteuses:SetUses(data.uses)
        inst.components.finiteuses:SetOnFinished(inst.Remove)
        inst.components.finiteuses:SetConsumption(ACTIONS.PLAY, 1)
        
        MakeHauntableLaunch(inst)

        inst.sleeptime = data.sleeptime

        inst:ListenForEvent("floater_startfloating", function(inst) inst.AnimState:PlayAnimation("float") end)
        inst:ListenForEvent("floater_stopfloating", function(inst) inst.AnimState:PlayAnimation("idle") end)

        return inst
    end

    return Prefab(prefab, fn, assets)
end

local function fx_fn()
    local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddFollower()
	inst.entity:AddNetwork()

	inst:AddTag("FX")

	inst.AnimState:SetBank("sweet_flute_fx")
	inst.AnimState:SetBuild("sweet_flute_fx")
	inst.AnimState:PlayAnimation("play_fx")

    inst:ListenForEvent("animover", inst.Remove)

	inst.persists = false

    return inst
end

local basic_assets = {
    Asset("ANIM", "anim/sweet_flute.zip")
}

local upgraded_assets = {
    Asset("ANIM", "anim/sweet_flute_upg.zip")
}

local fx_assets = {
    Asset("ANIM", "anim/sweet_flute_fx.zip")
}

local basic_data = {
    range = TUNING.SWEET_FLUTE_RANGE,
    uses = TUNING.SWEET_FLUTE_USES,
    sleeptime = TUNING.SWEET_FLUTE_SLEEPTIME,
    onhear = OnHear,
    playsound = "lunasounds/lunasounds/sweet_flute_play"
}

local upgraded_data = {
    range = TUNING.SWEET_FLUTE_UPG_RANGE,
    uses = TUNING.SWEET_FLUTE_UPG_USES,
    sleeptime = TUNING.SWEET_FLUTE_UPG_SLEEPTIME,
    onhear = OnHearUpgraded,
    playsound = "lunasounds/lunasounds/sweet_flute_upg_play"
}

return MakeFlute("sweet_flute", basic_data, basic_assets),
    MakeFlute("sweet_flute_upg", upgraded_data, upgraded_assets),
    Prefab("sweet_flute_fx", fx_fn, fx_assets)