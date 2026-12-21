local SGwilson_client = require("stategraphs/SGwilson_client")

SGwilson_client.states["leap_pre"] = _G.State({
	name = "leap_pre",
	tags = { "doing", "busy", "canrotate" },

	onenter = function(inst)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("jump_pre")
		inst.AnimState:PushAnimation("jump_lag", false)

		inst:PerformPreviewBufferedAction()
		inst.sg:SetTimeout(2)
	end,

	onupdate = function(inst)
		if inst:HasTag("doing") then
			if inst.entity:FlattenMovementPrediction() then
				inst.sg:GoToState("idle", "noanim")
			end
		elseif inst.bufferedaction == nil then
			inst.sg:GoToState("idle")
		end
	end,

	ontimeout = function(inst)
		inst:ClearBufferedAction()
		inst.sg:GoToState("idle")
	end
})

SGwilson_client.states["super_leap_pre"] = _G.State({
	name = "super_leap_pre",
	tags = { "doing", "busy", "canrotate" },

	onenter = function(inst)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("atk_leap_pre")
		inst.AnimState:PushAnimation("atk_leap_lag", false)

		inst:PerformPreviewBufferedAction()
		inst.sg:SetTimeout(2)
	end,

	onupdate = function(inst)
		if inst:HasTag("doing") then
			if inst.entity:FlattenMovementPrediction() then
				inst.sg:GoToState("idle", "noanim")
			end
		elseif inst.bufferedaction == nil then
			inst.sg:GoToState("idle")
		end
	end,

	ontimeout = function(inst)
		inst:ClearBufferedAction()
		inst.sg:GoToState("idle")
	end
})

SGwilson_client.actionhandlers[_G.ACTIONS.GROOM] = _G.ActionHandler(_G.ACTIONS.GROOM, "dolongaction")
SGwilson_client.actionhandlers[_G.ACTIONS.ADORN] = _G.ActionHandler(_G.ACTIONS.ADORN, "doshortaction")
SGwilson_client.actionhandlers[_G.ACTIONS.REMOVE_ADORNMENT] = _G.ActionHandler(_G.ACTIONS.REMOVE_ADORNMENT, "doshortaction")
SGwilson_client.actionhandlers[_G.ACTIONS.CLOTHE] = _G.ActionHandler(_G.ACTIONS.CLOTHE, "dolongaction")
SGwilson_client.actionhandlers[_G.ACTIONS.REMOVE_CLOTHES] = _G.ActionHandler(_G.ACTIONS.REMOVE_CLOTHES, "dolongaction")
SGwilson_client.actionhandlers[_G.ACTIONS.LEAP] = _G.ActionHandler(_G.ACTIONS.LEAP, function(inst)
	return not (inst.sg:HasStateTag("busy") or inst:HasTag("busy")) and
	inst.entity:CanPredictMovement() and
	(inst.sg:HasStateTag("moving") or inst.sg:HasStateTag("idle")) and "leap_pre" or nil
end)
SGwilson_client.actionhandlers[_G.ACTIONS.SUPERLEAP] = _G.ActionHandler(_G.ACTIONS.SUPERLEAP, function(inst)
	return not (inst.sg:HasStateTag("busy") or inst:HasTag("busy")) and
	inst.entity:CanPredictMovement() and
	(inst.sg:HasStateTag("moving") or inst.sg:HasStateTag("idle")) and "super_leap_pre" or nil
end)

SGwilson_client.actionhandlers[_G.ACTIONS.TRANSMUTE] = _G.ActionHandler(_G.ACTIONS.TRANSMUTE, "dolongaction")
SGwilson_client.actionhandlers[_G.ACTIONS.DETRANSMUTE] = _G.ActionHandler(_G.ACTIONS.DETRANSMUTE, "dolongaction")