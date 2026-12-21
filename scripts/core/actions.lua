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

AddAction("SUPERLEAP", "Leap", function(act)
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

_G.ACTIONS.GROOM.canforce = true

AddAction("ADORN", "Adorn", function(act)
	local has_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("to_the_saloon_2")

	if has_skill and
	act.target and act.target:IsValid() and
	(act.target.components.health == nil or not act.target.components.health:IsDead()) then
		local item = (act.invobject and act.invobject.components.stackable) and act.invobject.components.stackable:Get()
		return act.target:Adorn(act.doer, item)
	end

	return false
end)

_G.ACTIONS.ADORN.priority = 1
_G.ACTIONS.ADORN.canforce = true

AddAction("REMOVE_ADORNMENT", "Remove Adornment", function(act)
	if act.target and act.target:IsValid() and act.target:HasTag("adorned") and (act.target.components.health == nil or not act.target.components.health:IsDead()) then
		act.target:RemoveAdornment(act.doer)

		return true
	end

	return false
end)

_G.ACTIONS.REMOVE_ADORNMENT.canforce = true

AddAction("CLOTHE", "Clothe", function(act)
	local has_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("to_the_saloon_3")

	if has_skill and
	act.target and act.target:IsValid() and
	(act.target.components.health == nil or not act.target.components.health:IsDead()) then
		return act.target:Clothe(act.doer, act.invobject)
	end

	return false
end)

_G.ACTIONS.CLOTHE.priority = 1
_G.ACTIONS.CLOTHE.canforce = true

AddAction("REMOVE_CLOTHES", "Remove Clothes", function(act)
	if act.target and act.target:IsValid() and act.target:HasTag("clothed") and (act.target.components.health == nil or not act.target.components.health:IsDead()) then
		act.target:RemoveClothes(act.doer)

		return true
	end

	return false
end)

_G.ACTIONS.REMOVE_CLOTHES.canforce = true

AddAction("TRANSMUTE", "Bond", function(act)
	local has_bunnyman_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("transmutation")
	local has_rabbit_skill = act.doer.components.skilltreeupdater and act.doer.components.skilltreeupdater:IsActivated("no_rabbit_will_be_forgotten")

	if act.target and act.target:IsValid() then
		if (has_bunnyman_skill and act.target:HasTag("bunnyman_luna")) or
		(has_rabbit_skill and act.target:HasTag("rabbit") and not act.target.components.timer:TimerExists("forcenightmare")) then
			if (act.target.components.health == nil or not act.target.components.health:IsDead()) and not act.target.sg:HasStateTag("busy") then
				return act.target.components.lunartransmutable:Transmute(act.doer)
			end
		end
	end

	return false
end)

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

AddComponentAction("USEITEM", "earadorner", function(inst, doer, target, actions, right)
	local has_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("to_the_saloon_2")

	if has_skill and
	not right and target:HasTag("earadornable") and not target:HasTag("adorned") and
	(target.replica.health == nil or not target.replica.health:IsDead()) then
		table.insert(actions, _G.ACTIONS.ADORN)
	end
end)

AddComponentAction("SCENE", "earadornable", function(inst, doer, actions, right)
	local has_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("to_the_saloon_2")

	if has_skill and
	right and inst:HasTag("adorned") then
		table.insert(actions, _G.ACTIONS.REMOVE_ADORNMENT)
	end
end)

AddComponentAction("USEITEM", "bunnyman_clothes", function(inst, doer, target, actions, right)
	local has_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("to_the_saloon_3")

	if has_skill and
	not right and target:HasTag("clothable") and not target:HasTag("clothed") and
	(target.replica.health == nil or not target.replica.health:IsDead()) then
		table.insert(actions, _G.ACTIONS.CLOTHE)
	end
end)

AddComponentAction("SCENE", "clothable", function(inst, doer, actions, right)
	local has_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("to_the_saloon_3")

	if has_skill and right and inst:HasTag("clothed") then
		table.insert(actions, _G.ACTIONS.REMOVE_CLOTHES)
	end
end)

AddComponentAction("SCENE", "lunartransmutable", function(inst, doer, actions, right)
	local has_bunnyman_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("transmutation")
	local has_rabbit_skill = doer.components.skilltreeupdater and doer.components.skilltreeupdater:IsActivated("no_rabbit_will_be_forgotten")

	if right then
		if (inst.replica.health == nil or not inst.replica.health:IsDead()) and
		(has_bunnyman_skill and inst:HasTag("bunnyman_luna")) or
		(has_rabbit_skill and inst:HasTag("rabbit")) then
			if inst:HasTag("lunar_transmutation") then
				table.insert(actions, _G.ACTIONS.DETRANSMUTE)
			else
				table.insert(actions, _G.ACTIONS.TRANSMUTE)
			end
		end
	end
end)