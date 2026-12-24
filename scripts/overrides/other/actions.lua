local old_TILL_fn = _G.ACTIONS.TILL.fn
_G.ACTIONS.TILL.fn = function(act)
	if act.doer:HasTag("bunnyman_luna") then
		act.doer:AddTag("merm")
	end

	local old_ret = old_TILL_fn(act)

	if act.doer:HasTag("bunnyman_luna") then
		act.doer:RemoveTag("merm")
	end
	
	return old_ret
end

local old_RUMMAGE_strfn = _G.ACTIONS.RUMMAGE.strfn
_G.ACTIONS.RUMMAGE.strfn = function(act)
	if act.target and act.target:HasTag("bunnyman_luna") then
		return "DECORATE"
	end

	return old_RUMMAGE_strfn(act)
end