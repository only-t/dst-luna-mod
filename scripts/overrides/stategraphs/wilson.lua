local SGwilson = require("stategraphs/SGwilson")

local old_funnyidle_onenter = SGwilson.states["funnyidle"].onenter
SGwilson.states["funnyidle"].onenter = function(inst, ...)
    old_funnyidle_onenter(inst, ...)

    if inst:HasTag("lunarmonster_idle") and inst.AnimState:IsCurrentAnimation("idle_inaction_lunacy") then
        inst.AnimState:PlayAnimation("idle_luna")
    end
end

SGwilson.states["leap_pre"] = _G.State({
	name = "leap_pre",
	tags = { "doing", "busy", "canrotate" },

	onenter = function(inst)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("jump_pre")
	end,

	events = {
		_G.EventHandler("animover", function(inst)
			if inst.AnimState:AnimDone() then
				if inst.bufferedaction then
					inst:PerformBufferedAction()
				else
					inst.sg:GoToState("idle")
				end
			end
		end)
	}
})

local function ToggleOffPhysics(inst)
	inst.sg.statemem.isphysicstoggle = true
	inst.Physics:ClearCollisionMask()
	inst.Physics:CollidesWith(_G.COLLISION.GROUND)
end

local function ToggleOnPhysics(inst)
	inst.sg.statemem.isphysicstoggle = nil
	inst.Physics:ClearCollisionMask()
	inst.Physics:CollidesWith(_G.COLLISION.WORLD)
	inst.Physics:CollidesWith(_G.COLLISION.OBSTACLES)
	inst.Physics:CollidesWith(_G.COLLISION.SMALLOBSTACLES)
	inst.Physics:CollidesWith(_G.COLLISION.CHARACTERS)
	inst.Physics:CollidesWith(_G.COLLISION.GIANTS)
end

local LEAP_MAX_DIST = 10
local LEAP_MIN_DIST = 3
local LEAP_MAX_SPEED = 16
local LEAP_MIN_SPEED = LEAP_MAX_SPEED * LEAP_MIN_DIST / LEAP_MAX_DIST
local LEAP_MAX_DIST_SQ = LEAP_MAX_DIST * LEAP_MAX_DIST
local LEAP_MIN_DIST_SQ = LEAP_MIN_DIST * LEAP_MIN_DIST
SGwilson.states["leap"] = _G.State({
	name = "leap",
	tags = { "doing", "busy", "canrotate", "nopredict", "nomorph" },

	onenter = function(inst, data)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("leap")
		inst.AnimState:SetFrame(5)

		local dist
		if data and data.pos then
            local pos = data.pos:GetPosition()
            inst:ForceFacePoint(pos.x, 0, pos.z)
		
			local distsq = inst:GetDistanceSqToPoint(pos)
			if distsq <= LEAP_MIN_DIST_SQ then
				dist = LEAP_MIN_DIST
				inst.sg.statemem.speed = LEAP_MIN_SPEED
			elseif distsq >= LEAP_MAX_DIST_SQ then
				dist = LEAP_MAX_DIST
				inst.sg.statemem.speed = LEAP_MAX_SPEED
			else
				dist = math.sqrt(distsq)
				inst.sg.statemem.speed = LEAP_MAX_SPEED * dist / LEAP_MAX_DIST
			end
		else
			inst.sg.statemem.speed = LEAP_MAX_SPEED
			dist = LEAP_MAX_DIST
		end

		local item = inst.components.inventory:GetEquippedItem(_G.EQUIPSLOTS.HANDS)
		if inst.components.hunger then
			if item and item.leap_cost then
				inst.components.hunger:DoDelta(-item.leap_cost)
			else
				inst.components.hunger:DoDelta(-dist / LEAP_MAX_DIST, true)
			end
		end

		local x, y, z = inst.Transform:GetWorldPosition()
		local angle = inst.Transform:GetRotation() * _G.DEGREES
		if _G.TheWorld.Map:IsPassableAtPoint(x + dist * math.cos(angle), 0, z - dist * math.sin(angle)) then
			ToggleOffPhysics(inst)
		end

		inst.Physics:SetMotorVel(inst.sg.statemem.speed * 0.5, 0, 0)

		local fx = _G.SpawnPrefab("halloween_firepuff_cold_1")
		if fx then
			fx.Transform:SetScale(1, 1, 1)
			fx.Transform:SetPosition(x, 0, z)
		end

		_G.PlayFootstep(inst)

		if inst.components.playercontroller then
			inst.components.playercontroller:Enable(false)
		end
	end,

	onupdate = function(inst)
		if inst.sg.statemem.isphysicstoggle then
			local x, y, z = inst.Transform:GetWorldPosition()
			local angle = inst.Transform:GetRotation() * _G.DEGREES
			local radius = 0.5
			x = x + 0.75 * radius * math.cos(angle)
			z = z - 0.75 * radius * math.sin(angle)

			local ents = _G.TheSim:FindEntities(x, 0, z, radius, { "wall" })
			for i, v in ipairs(ents) do
				if v.components.health ~= nil and v.components.health:GetPercent() > 0.5 then
					ToggleOnPhysics(inst)

					return
				end
			end
		end
	end,

	timeline = {
		_G.TimeEvent(0.5 * _G.FRAMES, function(inst)
			inst.Physics:SetMotorVel(inst.sg.statemem.speed * 0.75, 0, 0)
		end),
		_G.TimeEvent(1 * _G.FRAMES, function(inst)
			inst.Physics:SetMotorVel(inst.sg.statemem.speed, 0, 0)
		end),
		_G.TimeEvent(19 * _G.FRAMES, function(inst)
			inst.Physics:SetMotorVel(inst.sg.statemem.speed * 0.25, 0, 0)
			inst.SoundEmitter:PlaySound("dontstarve/movement/bodyfall_dirt")

			local fx = _G.SpawnPrefab("halloween_firepuff_cold_1")
			if fx then
				fx.Transform:SetScale(1, 1, 1)
				local x, y, z = inst.Transform:GetWorldPosition()
				local angle = inst.Transform:GetRotation() * _G.DEGREES
				fx.Transform:SetPosition(x + 0.25 * math.cos(angle), 0, z - 0.25 * math.sin(angle))
			end
		end)
	},

	events = {
		_G.EventHandler("animover", function(inst)
			inst.Physics:Stop()
			inst.sg:GoToState("leap_pst")
		end)
	},

	onexit = function(inst)
		if inst.sg.statemem.isphysicstoggle then
			ToggleOnPhysics(inst)
		end

		if inst.components.playercontroller then
			inst.components.playercontroller:Enable(true)
		end
	end
})

SGwilson.states["leap_pst"] = _G.State({
	name = "leap_pst",
	tags = { "doing", "busy", "canrotate" },

	onenter = function(inst)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("land")
	end,

	timeline = {
		_G.TimeEvent(5 * _G.FRAMES, function(inst)
			inst.sg:RemoveStateTag("busy")
		end)
	},

	events = {
		_G.EventHandler("animover", function(inst)
			inst.sg:GoToState("idle")
		end)
	}
})

local SUPERLEAP_MAX_DIST = 13
local SUPERLEAP_MIN_DIST = 3
local SUPERLEAP_MAX_SPEED = 20
local SUPERLEAP_MIN_SPEED = SUPERLEAP_MAX_SPEED * SUPERLEAP_MIN_DIST / SUPERLEAP_MAX_DIST
local SUPERLEAP_MAX_DIST_SQ = SUPERLEAP_MAX_DIST * SUPERLEAP_MAX_DIST
local SUPERLEAP_MIN_DIST_SQ = SUPERLEAP_MIN_DIST * SUPERLEAP_MIN_DIST
SGwilson.states["super_leap_pre"] = _G.State({
	name = "super_leap_pre",
	tags = { "doing", "busy", "canrotate" },

	onenter = function(inst)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("atk_leap_pre")
	end,

	timeline = {
		_G.TimeEvent(3 *_G.FRAMES, function(inst)
			if inst.bufferedaction then
				inst:PerformBufferedAction()
			else
				inst.sg:GoToState("idle")
			end
		end)
	}
})

SGwilson.states["super_leap"] = _G.State({
	name = "super_leap",
	tags = { "doing", "busy", "canrotate", "nopredict", "nomorph" },

	onenter = function(inst, data)
		inst.components.locomotor:Stop()
		inst.AnimState:PlayAnimation("atk_leap")

		local dist
		if data and data.pos then
            local pos = data.pos:GetPosition()
            inst:ForceFacePoint(pos.x, 0, pos.z)
		
			local distsq = inst:GetDistanceSqToPoint(pos)
			if distsq <= SUPERLEAP_MIN_DIST_SQ then
				dist = SUPERLEAP_MIN_DIST
				inst.sg.statemem.speed = SUPERLEAP_MIN_SPEED
			elseif distsq >= SUPERLEAP_MAX_DIST_SQ then
				dist = SUPERLEAP_MAX_DIST
				inst.sg.statemem.speed = SUPERLEAP_MAX_SPEED
			else
				dist = math.sqrt(distsq)
				inst.sg.statemem.speed = SUPERLEAP_MAX_SPEED * dist / SUPERLEAP_MAX_DIST
			end
		else
			inst.sg.statemem.speed = SUPERLEAP_MAX_SPEED
			dist = SUPERLEAP_MAX_DIST
		end

		local item = inst.components.inventory:GetEquippedItem(_G.EQUIPSLOTS.HANDS)
		if inst.components.hunger then
			if item and item.leap_cost then
				inst.components.hunger:DoDelta(-item.leap_cost)
			else
				inst.components.hunger:DoDelta(-dist / SUPERLEAP_MAX_DIST, true)
			end
		end

		local x, y, z = inst.Transform:GetWorldPosition()
		local angle = inst.Transform:GetRotation() * _G.DEGREES
		if _G.TheWorld.Map:IsPassableAtPoint(x + dist * math.cos(angle), 0, z - dist * math.sin(angle)) then
			ToggleOffPhysics(inst)
		end

		inst.Physics:SetMotorVel(inst.sg.statemem.speed * 0.5, 0, 0)

		local fx = _G.SpawnPrefab("halloween_firepuff_cold_1")
		if fx then
			fx.Transform:SetScale(1, 1, 1)
			fx.Transform:SetPosition(x, 0, z)
		end

		_G.PlayFootstep(inst)

		if inst.components.playercontroller then
			inst.components.playercontroller:Enable(false)
		end
	end,

	onupdate = function(inst)
		if inst.sg.statemem.isphysicstoggle then
			local x, y, z = inst.Transform:GetWorldPosition()
			local angle = inst.Transform:GetRotation() * _G.DEGREES
			local radius = 0.5
			x = x + 0.75 * radius * math.cos(angle)
			z = z - 0.75 * radius * math.sin(angle)

			local ents = _G.TheSim:FindEntities(x, 0, z, radius, { "wall" })
			for i, v in ipairs(ents) do
				if v.components.health ~= nil and v.components.health:GetPercent() > 0.5 then
					ToggleOnPhysics(inst)

					return
				end
			end
		end
	end,

	timeline = {
		_G.TimeEvent(0.5 * _G.FRAMES, function(inst)
			inst.Physics:SetMotorVel(inst.sg.statemem.speed * 0.75, 0, 0)
		end),
		_G.TimeEvent(1 * _G.FRAMES, function(inst)
			inst.Physics:SetMotorVel(inst.sg.statemem.speed, 0, 0)
		end),
		_G.TimeEvent(14 * _G.FRAMES, function(inst)
			inst.Physics:SetMotorVel(inst.sg.statemem.speed * 0.25, 0, 0)
			inst.SoundEmitter:PlaySound("dontstarve/movement/bodyfall_dirt")

			local dmg = _G.TUNING.LEAP_CANE_UPG_LEAP_ATTACK_DAMAGE
			local weapon = inst.components.inventory:GetEquippedItem(_G.EQUIPSLOTS.HANDS)
			
			local spdmg = nil
			if inst.components.inventory:EquipHasTag("sacred_crown_empowerment") then
				spdmg = { planar = _G.TUNING.SACRED_CROWN_UPG_BONUS_PLANAR_DAMAGE }
			end

			local x, y, z = inst.Transform:GetWorldPosition()
			local ents = _G.TheSim:FindEntities(x, y, z, _G.TUNING.LEAP_CANE_UPG_LEAP_ATTACK_RADIUS, { "_combat", "_health" }, { "INLIMBO" })
			for i, ent in ipairs(ents) do
				if ent ~= inst and
				(ent.components.follower == nil or ent.components.follower:GetLeader() ~= inst) and
				(_G.TheNet:GetPVPEnabled() or not ent:HasTag("player")) then
					ent.components.combat:GetAttacked(inst, dmg, weapon, nil, spdmg)
				end
			end

			inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/bearger/groundpound")
			_G.SpawnPrefab("groundpound_fx").Transform:SetPosition(x, y, z)

			local fx = _G.SpawnPrefab("halloween_firepuff_cold_1")
			if fx then
				fx.Transform:SetScale(1, 1, 1)
				local x, y, z = inst.Transform:GetWorldPosition()
				local angle = inst.Transform:GetRotation() * _G.DEGREES
				fx.Transform:SetPosition(x + 0.25 * math.cos(angle), 0, z - 0.25 * math.sin(angle))
			end
		end),
		_G.TimeEvent(16 * _G.FRAMES, function(inst)
			inst.Physics:Stop()
		end),
		_G.TimeEvent(26 * _G.FRAMES, function(inst)
			inst.sg:RemoveStateTag("busy")
		end)
	},

	events = {
		_G.EventHandler("animover", function(inst)
			inst.sg:GoToState("idle")
		end)
	},

	onexit = function(inst)
		if inst.sg.statemem.isphysicstoggle then
			ToggleOnPhysics(inst)
		end

		if inst.components.playercontroller then
			inst.components.playercontroller:Enable(true)
		end
	end
})

SGwilson.actionhandlers[_G.ACTIONS.GROOM] = _G.ActionHandler(_G.ACTIONS.GROOM, "dolongaction")
SGwilson.actionhandlers[_G.ACTIONS.LEAP] = _G.ActionHandler(_G.ACTIONS.LEAP, function(inst)
	return not inst.sg:HasStateTag("busy") and
    (inst.sg:HasStateTag("moving") or inst.sg:HasStateTag("idle")) and "leap_pre" or nil
end)
SGwilson.actionhandlers[_G.ACTIONS.SUPERLEAP] = _G.ActionHandler(_G.ACTIONS.SUPERLEAP, function(inst)
	return not inst.sg:HasStateTag("busy") and
    (inst.sg:HasStateTag("moving") or inst.sg:HasStateTag("idle")) and "super_leap_pre" or nil
end)
SGwilson.actionhandlers[_G.ACTIONS.TRANSMUTE] = _G.ActionHandler(_G.ACTIONS.TRANSMUTE, "dolongaction")
SGwilson.actionhandlers[_G.ACTIONS.DETRANSMUTE] = _G.ActionHandler(_G.ACTIONS.DETRANSMUTE, "dolongaction")