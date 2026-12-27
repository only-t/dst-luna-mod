-- Actions
AddAction("LEAP", "Leap", function(act)
	if act.doer and act.doer.sg and act.doer.sg.currentstate.name == "leap_pre" then
		act.doer.sg:GoToState("leap", { pos = act.pos })
		return true
	end
end)

_G.ACTIONS.LEAP.priority = 10
_G.ACTIONS.LEAP.rmb = true
_G.ACTIONS.LEAP.distance = 1024

AddAction("SUPERLEAP", "Smash", function(act)
	if act.doer and act.doer.sg and act.doer.sg.currentstate.name == "super_leap_pre" then
		act.doer.sg:GoToState("super_leap", { pos = act.pos })
		return true
	end
end)

_G.ACTIONS.SUPERLEAP.priority = 10
_G.ACTIONS.SUPERLEAP.rmb = true
_G.ACTIONS.SUPERLEAP.distance = 1024

AddAction("GROOM", "Style",  function(act)
	local has_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("to_the_saloon_1")

	if has_skill and
	act.target and act.target:IsValid() and
	(act.target.components.health == nil or not act.target.components.health:IsDead()) then
		act.target.components.hairgroomable:Groom(act.doer)

		return true
	end

	return false
end)

_G.ACTIONS.GROOM.priority = 1

AddAction("TRANSMUTE", "Bond", function(act)
	local has_bunnyman_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("transmutation")
	local has_rabbit_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("no_rabbit_will_be_forgotten")

	if act.target and act.target:IsValid() then
		if (has_bunnyman_skill and act.target:HasTag("bunnyman_luna")) or
		(has_rabbit_skill and act.target:HasTag("rabbit") and not act.target.components.timer:TimerExists("forcenightmare")) then
    		local leader = act.target.components.follower and act.target.components.follower:GetLeader() or nil

			if (act.target.components.health == nil or not act.target.components.health:IsDead()) and
			not act.target.sg:HasStateTag("sleeping") and 
			(leader == nil or leader == act.doer) and
			(act.doer.components.health == nil or act.doer.components.health:GetPenaltyPercent() < _G.TUNING.MAXIMUM_HEALTH_PENALTY) then
				return act.target.components.lunartransmutable:Transmute(act.doer)
			end
		end
	end

	return false
end)

_G.ACTIONS.TRANSMUTE.priority = 2

AddAction("DETRANSMUTE", "Sever The Bond", function(act)
	local has_bunnyman_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("transmutation")
	local has_rabbit_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("no_rabbit_will_be_forgotten")

	if act.target and act.target:IsValid() then
		if (has_bunnyman_skill and act.target:HasTag("bunnyman_luna")) or (has_rabbit_skill and act.target:HasTag("rabbit")) then
			if (act.target.components.health == nil or not act.target.components.health:IsDead()) and not act.target.sg:HasStateTag("busy") then
				return act.target.components.lunartransmutable:Detransmute()
			end
		end
	end

	return false
end)

-- Component Actions
AddComponentAction("POINT", "leapstaff", function(inst, doer, pos, actions, right)
	if right and
	doer:HasTag("witch") and
	_G.TheWorld.Map:IsPassableAtPoint(pos:Get()) then
		table.insert(actions, _G.ACTIONS.LEAP)
	end
end)

AddComponentAction("POINT", "superleapstaff", function(inst, doer, pos, actions, right)
	if right and
	doer:HasTag("witch") and
	_G.TheWorld.Map:IsPassableAtPoint(pos:Get()) then
		table.insert(actions, _G.ACTIONS.SUPERLEAP)
	end
end)

AddComponentAction("USEITEM", "hairgroomer", function(inst, doer, target, actions, right)
	local has_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("to_the_saloon_1")

	if has_skill and not right and
	target:HasTag("hairgroomable") and
	(target.replica.health == nil or not target.replica.health:IsDead()) then
		table.insert(actions, _G.ACTIONS.GROOM)
	end
end)

AddComponentAction("SCENE", "lunartransmutable", function(inst, doer, actions, right)
	local has_bunnyman_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("transmutation")
	local has_rabbit_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("no_rabbit_will_be_forgotten")
    local leader = inst.replica.follower and inst.replica.follower:GetLeader() or nil

	if right then
		if (inst.replica.health == nil or not inst.replica.health:IsDead()) and
		((has_bunnyman_skill and inst:HasTag("bunnyman_luna")) or
		(has_rabbit_skill and inst:HasTag("rabbit"))) then
			if leader == nil or leader == doer then
				if inst:HasTag("lunar_transmutation") then
					table.insert(actions, _G.ACTIONS.DETRANSMUTE)
				else
					table.insert(actions, _G.ACTIONS.TRANSMUTE)
				end
			end
		end
	end
end)