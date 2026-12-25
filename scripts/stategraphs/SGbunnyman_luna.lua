require("stategraphs/commonstates")

local function tool_or_chop(inst)
    local hand_item = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
    return (hand_item ~= nil and hand_item.components.tool ~= nil and "use_tool") or "chop"
end

local function tool_or_mine(inst)
    local hand_item = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)
    return (hand_item ~= nil and hand_item.components.tool ~= nil and "use_tool") or "mine"
end

local actionhandlers = {
    ActionHandler(ACTIONS.GOHOME, "gohome"),
    ActionHandler(ACTIONS.EAT, "eat"),
    ActionHandler(ACTIONS.PICKUP, "pickup"),
    ActionHandler(ACTIONS.EQUIP, "pickup"),
    ActionHandler(ACTIONS.ADDFUEL, "pickup"),
    ActionHandler(ACTIONS.CHOP, tool_or_chop),
    ActionHandler(ACTIONS.MINE, tool_or_mine),
    ActionHandler(ACTIONS.DIG, tool_or_chop),
    ActionHandler(ACTIONS.TILL, "use_tool"),
    ActionHandler(ACTIONS.GIVE, "give")
}

local events = {
    CommonHandlers.OnStep(),
    CommonHandlers.OnSleep(),
    CommonHandlers.OnFreeze(),
	CommonHandlers.OnElectrocute(),
	CommonHandlers.OnKnockback(),
    CommonHandlers.OnAttacked(nil, TUNING.BUNNYMAN_LUNA_MAX_STUN_LOCKS),
    CommonHandlers.OnDeath(),
    CommonHandlers.OnHop(),
	CommonHandlers.OnSink(),
    CommonHandlers.OnFallInVoid(),
    EventHandler("death", function(inst, data)
        if not inst.sg:HasStateTag("dead") then
            inst.sg:GoToState(inst.adrenalined and "explode" or "death", data)
        end
    end),
	EventHandler("doattack", function(inst)
		if inst.components.health and not inst.components.health:IsDead() and
        (not inst.sg:HasStateTag("busy") or
        (inst.sg:HasStateTag("hit") and not inst.sg:HasStateTag("electrocute")))
		then
			inst.sg:GoToState(inst.transmutated and "attack_transmutated" or "attack")
		end
	end),
	EventHandler("locomote", function(inst)
		local is_moving = inst.sg:HasStateTag("moving")
		local is_running = inst.sg:HasStateTag("running")
		local is_idling = inst.sg:HasStateTag("idle")

		local should_move = inst.components.locomotor:WantsToMoveForward()
		local should_run = inst.components.locomotor:WantsToRun()

		if is_moving and not should_move then
			inst.sg:GoToState(is_running and "run_stop" or "walk_stop")
		elseif (is_idling and should_move) or (is_moving and should_move and is_running ~= should_run) then
			inst.sg:GoToState(should_run and "run_start" or "walk_start")
		end
	end),
    EventHandler("cheer", function(inst, data)
        if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
            inst.sg:GoToState("cheer")
        end
    end),
    EventHandler("groomed", function(inst)
        if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
            inst.sg:GoToState("groomed")
        end
    end),
    EventHandler("home_upgraded", function(inst)
        if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
            inst.sg:GoToState("cheer")
        end
    end),
    EventHandler("adorned", function(inst)
        if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
            inst.sg:GoToState("idle_creepy")
        end
    end),
    EventHandler("bunnyman_use_building", function(inst, data)
        if not (inst.sg:HasStateTag("busy") or inst.components.health:IsDead()) then
            inst.sg:GoToState("use_building", data)
        end
    end),
    EventHandler("transmute", function(inst, doer)
        if not inst.components.health:IsDead() then
            inst.sg:GoToState("transmute", doer)
        end
    end),
    EventHandler("detransmute", function(inst)
        if not inst.components.health:IsDead() then
            inst.sg:GoToState("detransmute")
        end
    end)
}

local states = {
	State({
		name = "idle",
		tags = { "idle", "canrotate" },

		onenter = function(inst, pushanim)
			inst.components.locomotor:StopMoving()

			if pushanim then
				if type(pushanim) == "string" then
					inst.AnimState:PlayAnimation(pushanim)
				end

				inst.AnimState:PushAnimation("idle_loop", true)
			else
				if not inst.AnimState:IsCurrentAnimation("idle_loop") then
					inst.AnimState:PlayAnimation("idle_loop", true)
				end

				inst.sg:SetTimeout(inst.AnimState:GetCurrentAnimationLength())
			end
		end,

		ontimeout = function(inst)
			inst.sg:GoToState(math.random() < 0.1 and "funnyidle" or "idle")
		end,

		events = {
			EventHandler("animqueueover", function(inst)
				if inst.AnimState:AnimDone() then
					inst.sg:GoToState(math.random() < 0.1 and "funnyidle" or "idle")
				end
			end)
		}
	}),

    State({
        name = "funnyidle",
        tags = { "idle" },

        onenter = function(inst)
            inst.Physics:Stop()

            local leader = inst.components.follower:GetLeader()
            local is_roll_called = leader ~= nil and leader.components.leader ~= nil and leader.components.leader:IsRollCalling() or nil
            if inst.components.health:GetPercent() < TUNING.BUNNYMAN_LUNA_PANIC_THRESH then
                inst.AnimState:PlayAnimation("idle_angry")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/angry_idle")
            elseif leader ~= nil and inst.components.follower:GetLoyaltyPercent() < .05 and not is_roll_called and not inst:HasTag("adorned") then
                inst.AnimState:PlayAnimation("hungry")
                inst.SoundEmitter:PlaySound("dontstarve/wilson/hungry")
            elseif inst.components.combat:HasTarget() then
                inst.AnimState:PlayAnimation("idle_angry")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/angry_idle")
            elseif leader ~= nil and (inst.components.follower:GetLoyaltyPercent() > .3 or is_roll_called) then
                inst.AnimState:PlayAnimation("idle_happy")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/happy")
            else
                inst.AnimState:PlayAnimation("idle_creepy")
                inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/idle_med")
            end
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "idle_creepy",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()

            inst.AnimState:PlayAnimation("idle_creepy")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/idle_med")
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "cheer",
        tags =  { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("idle_happy")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/happy")
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "give",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("pig_take")
        end,

        timeline = {
            TimeEvent(12 * FRAMES, function(inst)
                inst:PerformBufferedAction()
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("cheer")
            end)
        }
    }),

    State({
        name = "death",
        tags = { "busy" },

        onenter = function(inst, data)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("death")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/death")
          
            inst.causeofdeath = data ~= nil and data.afflicter or nil

            RemovePhysicsColliders(inst)
            inst:DropDeathLoot()
            inst.components.container:DropEverything()
        end
    }),

    State({
        name = "adrenaline_death",
        tags = { "busy" },

        onenter = function(inst)
            inst.Light:Enable(false)

            if inst.lunar_fx then
                inst.lunar_fx:Hide()
            end

            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("death")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/death")

            inst.components.health:StopRegen()
        end,

        timeline = {
            TimeEvent(75 * FRAMES, function(inst)
                inst.sg:GoToState("revive")
            end)
        }
    }),

    State({
        name = "revive",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("trans_beard_pre")
            inst.AnimState:PushAnimation("trans_rabbit_pst", false)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/happy")
        end,

        timeline = {
            TimeEvent(5 * FRAMES, function(inst)
                if inst.TransmutatedRevive then
                    inst:TransmutatedRevive()
                end
            end)
        },

        events = {
            EventHandler("animqueueover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "explode",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("trans_beard_pre", false)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/death")
        end,

        events = {
            EventHandler("animover", function(inst)
                if inst.TransmutatedExplosion then
                    inst:TransmutatedExplosion()
                end
            end)
        }
    }),

    State({
        name = "abandon",
        tags = { "busy" },

        onenter = function(inst, leader)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("abandon")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/angry_idle")
            if leader ~= nil and leader:IsValid() then
                inst:FacePoint(leader:GetPosition())
            end
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "attack",
        tags = { "attack", "busy" },

        onenter = function(inst)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/attack")
            inst.components.combat:StartAttack()
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("atk")
        end,

        timeline = {
            TimeEvent(13 * FRAMES, function(inst)
                inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/bite")
                inst.components.combat:DoAttack()
                inst.sg:RemoveStateTag("attack")
                inst.sg:RemoveStateTag("busy")
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "attack_transmutated",
        tags = { "attack", "busy" },

        onenter = function(inst)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/attack")
            inst.components.combat:StartAttack()
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("atk")
            inst.AnimState:SetDeltaTimeMultiplier(2)
        end,

        timeline = {
            TimeEvent(6 * FRAMES, function(inst)
                inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/bite")
                inst.components.combat:DoAttack()
                inst.sg:RemoveStateTag("attack")
                inst.sg:RemoveStateTag("busy")
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        },

        onexit = function(inst)
            inst.AnimState:SetDeltaTimeMultiplier(1)
        end
    }),

    State({
        name = "eat",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("eat")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/eat")
        end,

        timeline = {
            TimeEvent(20 * FRAMES, function(inst)
                inst:PerformBufferedAction()
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "hit",
        tags = { "busy" },

        onenter = function(inst)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/hurt")
            inst.AnimState:PlayAnimation("hit")
            inst.Physics:Stop()
			CommonHandlers.UpdateHitRecoveryDelay(inst)
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "cheer",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("idle_happy")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/happy")
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "groomed",
        tags = { "busy" },

        onenter =  function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("idle_earrub")
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/idle_med")
        end,

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "use_building",
        tags = { "busy" },

        onenter = function(inst, data)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("pig_take")
            inst.sg.statemem.target = data.target

            inst:ForceFacePoint(data.target.Transform:GetWorldPosition())
        end,

        timeline = {
            TimeEvent(13 * FRAMES, function(inst)
                if inst.sg.statemem.target and inst.sg.statemem.target:IsValid() then
                    inst.sg.statemem.target:OnSupply(inst)
                end
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "chop",
        tags = { "chopping" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("atk")
        end,

        timeline = {
            TimeEvent(13 * FRAMES, function(inst)
                inst:PerformBufferedAction()
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "mine",
        tags = { "mining" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("atk")
        end,

        timeline = {
            TimeEvent(13 * FRAMES, function(inst)
                if inst.bufferedaction then
                    PlayMiningFX(inst, inst.bufferedaction.target)
                end

                inst:PerformBufferedAction()
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "use_tool",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("work")
        end,

        timeline = {
            TimeEvent(14 * FRAMES, function(inst)
                local act = inst:GetBufferedAction()
                local target = act.target
                local tool = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS)

                if tool ~= nil and target ~= nil and target:IsValid() and target.components.workable ~= nil and target.components.workable:CanBeWorked() then
                    target.components.workable:WorkedBy(inst,tool.components.tool:GetEffectiveness(act.action))
                    tool:OnUsedAsItem(act.action, inst, target)
                end

                if target ~= nil and act.action == ACTIONS.MINE then
                    PlayMiningFX(inst, target)
                end

                if target ~= nil and  target:HasTag("farm_debris") and act.action == ACTIONS.DIG then
                    inst.SoundEmitter:PlaySound("dontstarve/wilson/dig")
                end

                if act.action == ACTIONS.TILL then
                    inst.SoundEmitter:PlaySound("dontstarve/wilson/dig")
                end

                if target ~= nil and target:HasTag("stump") and act.action == ACTIONS.DIG then
                    inst.SoundEmitter:PlaySound("dontstarve/wilson/use_axe_tree")
                end

                inst:PerformBufferedAction()
            end)
        },

        events = {
            EventHandler("animover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "transmute",
        tags = { "busy" },

        onenter = function(inst, doer)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("trans_beard_pre")
            inst.AnimState:PushAnimation("trans_rabbit_pst", false)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/happy")

            inst.sg.statemem.transmutator = doer
        end,

        timeline = {
            TimeEvent(9 * FRAMES, function(inst)
                if inst.Transmute then
                    inst:Transmute(inst.sg.statemem.transmutator)
                end
            end)
        },

        events = {
            EventHandler("animqueueover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    }),

    State({
        name = "detransmute",
        tags = { "busy" },

        onenter = function(inst)
            inst.Physics:Stop()
            inst.AnimState:PlayAnimation("trans_beard_pre")
            inst.AnimState:PushAnimation("trans_rabbit_pst", false)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/happy")
        end,

        timeline = {
            TimeEvent(9 * FRAMES, function(inst)
                if inst.Detransmute then
                    inst:Detransmute()
                end
            end)
        },

        events = {
            EventHandler("animqueueover", function(inst)
                inst.sg:GoToState("idle")
            end)
        }
    })
}

CommonStates.AddWalkStates(states, {
    walktimeline = {
        TimeEvent(0, function(inst) inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/hop") end),
        TimeEvent(4 * FRAMES, function(inst)
            inst.components.locomotor:WalkForward()
        end),
        TimeEvent(12 * FRAMES, function(inst)
            PlayFootstep(inst)
            inst.Physics:Stop()
        end)
    }
}, nil, true)

CommonStates.AddRunStates(states, {
    runtimeline = {
        TimeEvent(0, function(inst) inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/hop") end),
        TimeEvent(4 * FRAMES, function(inst)
            inst.components.locomotor:RunForward()
        end),
        TimeEvent(8 * FRAMES, function(inst)
            PlayFootstep(inst)
            inst.Physics:Stop()
        end)
    }
}, nil, true)

CommonStates.AddSleepStates(states,
{
    sleeptimeline = {
        TimeEvent(35 * FRAMES, function(inst) inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/sleep") end),
    }
})

CommonStates.AddSimpleState(states, "refuse", "pig_reject", { "busy" })
CommonStates.AddFrozenStates(states)
CommonStates.AddElectrocuteStates(states)
CommonStates.AddKnockbackStates(states)
CommonStates.AddSimpleActionState(states, "pickup", "pig_pickup", 10 * FRAMES, { "busy" })
CommonStates.AddSimpleActionState(states, "gohome", "pig_pickup", 4 * FRAMES, { "busy" })
CommonStates.AddHopStates(states, true, { pre = "boat_jump_pre", loop = "boat_jump_loop", pst = "boat_jump_pst"})
CommonStates.AddSinkAndWashAshoreStates(states)
CommonStates.AddVoidFallStates(states)
CommonStates.AddInitState(states, "idle")

return StateGraph("bunnyman_luna", states, events, "init", actionhandlers)