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

SGrabbit.events["transmute"] = _G.EventHandler("transmute", function(inst, doer)
    if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
        inst.sg:GoToState("transmute", doer)
    end
end)

SGrabbit.events["detransmute"] = _G.EventHandler("detransmute", function(inst)
    if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
        inst.sg:GoToState("detransmute")
    end
end)