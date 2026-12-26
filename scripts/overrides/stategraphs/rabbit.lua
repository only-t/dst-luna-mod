local SGrabbit = require("stategraphs/SGrabbit")
SGrabbit.states["transmute"] = _G.State({
    name = "transmute",
    tags = { "busy" },

    onenter = function(inst, doer)
        inst.Physics:Stop()
        inst.AnimState:PlayAnimation("hit")

        inst.sg.statemem.transmutator = doer
    end,

    timeline = {
        _G.TimeEvent(2 * _G.FRAMES, function(inst)
            if inst.Transmute then
                inst:Transmute(inst.sg.statemem.transmutator)
            end
        end)
    },

    events = {
        _G.EventHandler("animover", function(inst)
            inst.sg:GoToState("idle")
        end)
    }
})

SGrabbit.states["detransmute"] = _G.State({
    name = "detransmute",
    tags = { "busy" },

    onenter = function(inst)
        inst.Physics:Stop()
        inst.AnimState:PlayAnimation("hit")
    end,

    timeline = {
        _G.TimeEvent(4 * _G.FRAMES, function(inst)
            if inst.Detransmute then
                inst:Detransmute()
            end
        end)
    },

    events = {
        _G.EventHandler("animover", function(inst)
            inst.sg:GoToState("idle")
        end)
    }
})

SGrabbit.states["pickup"] = _G.State({
    name = "pickup",
    tags = { "busy" },

    onenter = function(inst)
        inst.Physics:SetActive(false)
        inst.Physics:Stop()

        inst.AnimState:PlayAnimation("rabbit_eat_pre")
        inst.AnimState:PushAnimation("rabbit_eat_pst", false)
    end,

    timeline = {
        _G.TimeEvent(10 * _G.FRAMES, function(inst)
            inst:PerformBufferedAction()
        end)
    },

    events = {
        _G.EventHandler("animqueueover", function(inst)
            inst.sg:GoToState("idle")
        end)
    },

    onexit = function(inst)
        inst.Physics:SetActive(true)
    end
})

SGrabbit.states["give"] = _G.State({
    name = "give",
    tags = { "busy" },

    onenter = function(inst)
        inst.Physics:SetActive(false)
        inst.Physics:Stop()
        inst.AnimState:PlayAnimation("trade", false)
    end,

    timeline = {
        _G.TimeEvent(20 * _G.FRAMES, function(inst)
            inst:PerformBufferedAction()
        end)
    },

    events = {
        _G.EventHandler("animover", function(inst)
            inst.sg:GoToState("idle")
        end)
    },

    onexit = function(inst)
        inst.Physics:SetActive(true)
    end
})

SGrabbit.events["transmute"] = _G.EventHandler("transmute", function(inst, doer)
    if not inst.components.health:IsDead() then
        inst.sg:GoToState("transmute", doer)
    end
end)
SGrabbit.events["detransmute"] = _G.EventHandler("detransmute", function(inst)
    if not inst.components.health:IsDead() then
        inst.sg:GoToState("detransmute")
    end
end)

SGrabbit.actionhandlers[_G.ACTIONS.GIVE] = _G.ActionHandler(_G.ACTIONS.GIVE, "give")
SGrabbit.actionhandlers[_G.ACTIONS.GIVEALLTOPLAYER] = _G.ActionHandler(_G.ACTIONS.GIVEALLTOPLAYER, "give")
SGrabbit.actionhandlers[_G.ACTIONS.DROP] = _G.ActionHandler(_G.ACTIONS.DROP, "give")
SGrabbit.actionhandlers[_G.ACTIONS.PICKUP] = _G.ActionHandler(_G.ACTIONS.PICKUP, "pickup")
SGrabbit.actionhandlers[_G.ACTIONS.PICK] = _G.ActionHandler(_G.ACTIONS.PICK, "pickup")