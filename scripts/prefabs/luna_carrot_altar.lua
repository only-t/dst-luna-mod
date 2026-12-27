local assets = {
    Asset("ANIM", "anim/luna_carrot_altar.zip")
}

local offerings = {
    ["carrot"] = {
        build = "carrot",
        symbol = "carrot01",
        possible_gifts = {
            { chance = 0.6,  prefab = "carrot" },
            { chance = 0.2,  prefab = "nightmarefuel" },
            { chance = 0.15, prefab = "log" },
            { chance = 0.05, prefab = "gem" }
        }
    },
    ["carrot_cooked"] = {
        build = "carrot",
        symbol = "carrot01",
        possible_gifts = {
            { chance = 0.6,  prefab = "carrot" },
            { chance = 0.2,  prefab = "nightmarefuel" },
            { chance = 0.15, prefab = "log" },
            { chance = 0.05, prefab = "gem" }
        }
    },
    ["carrot_cake"] = {
        build = "carrot_cake",
        symbol = "carrot_cake",
        possible_gifts = {
            { chance = 0.35, prefab = "carrot" },
            { chance = 0.25, prefab = "nightmarefuel" },
            { chance = 0.25, prefab = "log" },
            { chance = 0.15, prefab = "gem" }
        }
    },
    ["buttery_carrot"] = {
        build = "buttery_carrot",
        symbol = "buttery_carrot",
        possible_gifts = {
            { chance = 0.35, prefab = "carrot" },
            { chance = 0.25, prefab = "nightmarefuel" },
            { chance = 0.25, prefab = "log" },
            { chance = 0.15, prefab = "gem" }
        }
    },
    ["carrotshake"] = {
        build = "carrotshake",
        symbol = "carrotshake",
        possible_gifts = {
            { chance = 0.35, prefab = "carrot" },
            { chance = 0.25, prefab = "nightmarefuel" },
            { chance = 0.25, prefab = "log" },
            { chance = 0.15, prefab = "gem" }
        }
    },
    ["carrot_cookies"] = {
        build = "carrot_cookies",
        symbol = "carrot_cookies",
        possible_gifts = {
            { chance = 0.35, prefab = "carrot" },
            { chance = 0.25, prefab = "nightmarefuel" },
            { chance = 0.25, prefab = "log" },
            { chance = 0.15, prefab = "gem" }
        }
    }
}

local gems = {
    "purplegem",
    "bluegem",
    "redgem",
    "orangegem",
    "yellowgem",
    "greengem",
    "opalpreciousgem"
}

local function HideOffering(inst)
    inst.AnimState:PlayAnimation("idle_empty")
end

local function ShowOffering(inst, build, symbol)
    inst.AnimState:OverrideSymbol("swap_offering", build, symbol)

    -- Special cases for carrots and cooked carrots
    if inst.offering == "carrot" then
        inst.AnimState:PlayAnimation("idle_food_carrot")
    elseif inst.offering == "carrot_cooked" then
        inst.AnimState:PlayAnimation("idle_food_cooked_carrot")
    else
        inst.AnimState:PlayAnimation("idle_food")
    end
end

local function CancelCooldown(inst)
    if inst.gift_task then
        inst.gift_task:Cancel()
        inst.gift_task = nil
    end
end

local function ResetCooldown(inst, time)
    CancelCooldown(inst)

    inst.gift_task = inst:DoTaskInTime(time or TUNING.LUNA_CARROT_ALTAR_GIFT_PERIOD, function(inst)
        inst.gift_task = nil
    end)
end

local function CatAcceptItem(inst, item)
    return item and item:HasTag("luna_altar_acceptable")
end

local function OnAcceptItem(inst, giver, item)
    if offerings[item.prefab] ~= nil then
        inst.possible_gifts = offerings[item.prefab].possible_gifts
        inst.offering = item.prefab

        ShowOffering(inst, offerings[item.prefab].build, offerings[item.prefab].symbol)

        inst.components.trader:Disable()
        inst.components.pickable.caninteractwith = true
        inst.components.pickable:SetUp(item.prefab)

        inst.owner = giver

        inst:ResetCooldown()
    end
end

local function OnOfferingTaken(inst)
    inst.possible_gifts = nil
    inst.offering = nil

    inst.components.trader:Enable()
    inst.components.pickable.caninteractwith = false
    HideOffering(inst)

    CancelCooldown(inst)
end

local function PickGift(inst)
    if inst.gift_task or inst.possible_gifts == nil then
        return nil
    end

    local giftprefab
    local rnd = math.random()
    for i, gift in ipairs(inst.possible_gifts) do
        rnd = rnd - gift.chance

        if rnd <= 0 then
            giftprefab = gift.prefab
            break
        end
    end

    if giftprefab then
        if giftprefab == "gem" then
            return gems[math.random(1, #gems)]
        end

        return giftprefab
    end
end

local function OnPlayerJoined(inst, player)
    if player.userid == inst.owner_userid then
        inst.owner_userid = nil
        inst:RemoveEventCallback("ms_playerjoined", inst.OnPlayerJoined, TheWorld)
        inst:RemoveEventCallback("ms_newplayerspawned", inst.OnNewPlayerSpawned, TheWorld)

        inst.owner = player
    end
end

local function OnNewPlayerSpawned(inst, player)
    if player.userid == inst.owner_userid then
        inst.owner_userid = nil
        inst:RemoveEventCallback("ms_playerjoined", inst.OnPlayerJoined, TheWorld)
        inst:RemoveEventCallback("ms_newplayerspawned", inst.OnNewPlayerSpawned, TheWorld)

        inst.owner = player
    end
end

local function OnSave(inst, data)
    data.offering = inst.offering
    data.gift_timeleft = inst.gift_task and GetTaskRemaining(inst.gift_task) or nil
    data.owner_userid = inst.owner and inst.owner.userid or nil
end

local function OnLoad(inst, data)
    if data and data.owner_userid then
        inst:ListenForEvent("ms_playerjoined", inst.OnPlayerJoined, TheWorld)
        inst:ListenForEvent("ms_newplayerspawned", inst.OnNewPlayerSpawned, TheWorld)

        if data.offering then
            inst.possible_gifts = offerings[data.offering].possible_gifts

            ShowOffering(inst, offerings[data.offering].build, offerings[data.offering].symbol)

            inst.components.trader:Disable()
            inst.components.pickable.caninteractwith = true
            inst.components.pickable:SetUp(data.offering)
        end

        if data.gift_timeleft then
            inst:ResetCooldown(data.gift_timeleft)
        end
    end
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddNetwork()

    MakeObstaclePhysics(inst, 0.5)

    inst.AnimState:SetBank("luna_carrot_altar")
    inst.AnimState:SetBuild("luna_carrot_altar")
    inst.AnimState:PlayAnimation("idle_empty")

    inst.MiniMapEntity:SetIcon("luna_carrot_altar.tex")

    inst:AddTag("luna_altar")
    inst:AddTag("structure")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("inspectable")
    
    inst:AddComponent("trader")
    inst.components.trader:SetAcceptTest(CatAcceptItem)
    inst.components.trader.deleteitemonaccept = true
    inst.components.trader:SetOnAccept(OnAcceptItem)

    inst:AddComponent("pickable")
    inst.components.pickable.caninteractwith = false
    inst.components.pickable.onpickedfn = OnOfferingTaken

    MakeHauntable(inst)

    inst.PickGift = PickGift
    inst.ResetCooldown = ResetCooldown

    inst.OnPlayerJoined = function(_, player) OnPlayerJoined(inst, player) end
    inst.OnNewPlayerSpawned = function(_, player) OnNewPlayerSpawned(inst, player) end

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad

    return inst
end

return Prefab("luna_carrot_altar", fn, assets),
    MakePlacer("luna_carrot_altar_placer", "luna_carrot_altar", "luna_carrot_altar", "idle_empty")