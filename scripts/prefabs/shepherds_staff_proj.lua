local SPEED = 15
local BOUNCE_RANGE = 12
local BOUNCE_SPEED = 10

local function PlayAnimAndRemove(inst, anim)
	inst.AnimState:PlayAnimation(anim, false)

	if not inst.removing then
		inst.removing = true
		inst:ListenForEvent("animover", inst.Remove)
	end
end

local function OnThrownUpgraded(inst, owner, target, attacker)
	inst.owner = owner
	if inst.bounces == nil then
		inst.bounces = TUNING.SHEPHERDS_STAFF_UPG_BOUNCES

		if attacker.components.inventory:EquipHasTag("sacred_crown_empowerment") then
			inst.bounces = inst.bounces + TUNING.SACRED_CROWN_UPG_BONUS_STAFF_BOUNCES
		end

		inst.initial_hostile = target ~= nil and target:IsValid() and target:HasTag("hostile")
	end
end

local BOUNCE_MUST_TAGS = { "_combat" }
local BOUNCE_NO_TAGS = { "INLIMBO", "wall", "notarget", "player", "companion", "flight", "invisible", "noattack", "hiding" }
local function TryBounce(inst, x, z, attacker, target)
	if attacker.components.combat == nil or not attacker:IsValid() then
		inst:Remove()
		return
	end

	local newtarget, newrecentindex, newhostile
	for i, v in ipairs(TheSim:FindEntities(x, 0, z, BOUNCE_RANGE, BOUNCE_MUST_TAGS, BOUNCE_NO_TAGS)) do
		if v ~= target and v.entity:IsVisible() and
		not (v.components.health ~= nil and v.components.health:IsDead()) and
		attacker.components.combat:CanTarget(v) and not attacker.components.combat:IsAlly(v) then
			local vhostile = v:HasTag("hostile")
			local vrecentindex
			if inst.recenttargets ~= nil then
				for i1, v1 in ipairs(inst.recenttargets) do
					if v == v1 then
						vrecentindex = i1
						break
					end
				end
			end
			if inst.initial_hostile and not vhostile and vrecentindex == nil and v.components.locomotor == nil then
				-- Attack was initiated against a hostile target
				-- Skip if non-hostile, can't move, and has never been targeted
			elseif newtarget == nil then
				newtarget = v
				newrecentindex = vrecentindex
				newhostile = vhostile
			elseif vhostile and not newhostile then
				newtarget = v
				newrecentindex = vrecentindex
				newhostile = vhostile
			elseif vhostile or not newhostile then
				if vrecentindex == nil then
					if newrecentindex ~= nil or (newtarget.prefab ~= target.prefab and v.prefab == target.prefab) then
						newtarget = v
						newrecentindex = vrecentindex
						newhostile = vhostile
					end
				elseif newrecentindex ~= nil and vrecentindex < newrecentindex then
					newtarget = v
					newrecentindex = vrecentindex
					newhostile = vhostile
				end
			end
		end
	end

	if newtarget ~= nil then
		inst.Physics:Teleport(x, 0, z)
		inst:Show()
		inst.components.projectile:SetSpeed(BOUNCE_SPEED)
		if inst.recenttargets ~= nil then
			if newrecentindex ~= nil then
				table.remove(inst.recenttargets, newrecentindex)
			end

			table.insert(inst.recenttargets, target)
		else
			inst.recenttargets = { target }
		end

		inst.components.projectile:SetBounced(true)
		inst.components.projectile.overridestartpos = Vector3(x, 0, z)
		inst.components.projectile:Throw(inst.owner, newtarget, attacker)
	else
		inst:Remove()
	end
end

local function OnHitUpgraded(inst, attacker, target)
	local blast = SpawnPrefab("shepherds_staff_proj_blastfx")
	blast.AnimState:SetBuild("shepherds_staff_upg_proj")
	blast.AnimState:SetSymbolMultColour("light_bar", 1, 1, 1, 0.5)
	blast.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
	blast.AnimState:SetLightOverride(0.5)

	if math.random() < 0.5 then
		blast.AnimState:PlayAnimation("blast2", false)
	else
		blast.AnimState:PlayAnimation("blast1", false)
	end

	local x, y, z
	if target:IsValid() then
		local radius = target:GetPhysicsRadius(0) + 0.2
		local angle = (inst.Transform:GetRotation() + 180) * DEGREES
		x, y, z = target.Transform:GetWorldPosition()
		x = x + math.cos(angle) * radius + GetRandomMinMax(-0.2, 0.2)
		y = GetRandomMinMax(0.1, 0.3)
		z = z - math.sin(angle) * radius + GetRandomMinMax(-0.2, 0.2)
		blast:PushFlash(target)
	else
		x, y, z = inst.Transform:GetWorldPosition()
	end

	blast.Transform:SetPosition(x, y, z)

	if target.components.locomotor and not target:HasAnyTag("flying", "playerghost") then
		if inst.components.projectile:IsBounced() then
			if target.shepherds_staff_upg_slower_task then
				target.components.locomotor:RemoveExternalSpeedMultiplier(target, "shepherds_staff_upg_secondary_hit")

				if target.shepherds_staff_upg_slow_task then
					target.shepherds_staff_upg_slow_task:Cancel()
					target.shepherds_staff_upg_slow_task = nil
				end

				return
			end

			if target.shepherds_staff_upg_slow_task then
				target.shepherds_staff_upg_slow_task:Cancel()
				target.shepherds_staff_upg_slow_task = nil
			else
				target.components.locomotor:SetExternalSpeedMultiplier(target, "shepherds_staff_upg_secondary_hit", TUNING.SHEPHERDS_STAFF_UPG_SECONDARY_SLOW)
			end

			target.shepherds_staff_upg_slow_task = target:DoTaskInTime(TUNING.SHEPHERDS_STAFF_UPG_SLOW_DURATION, function()
				target.components.locomotor:RemoveExternalSpeedMultiplier(target, "shepherds_staff_upg_secondary_hit")
				target.shepherds_staff_upg_slow_task = nil
			end)
		else
			if target.shepherds_staff_upg_slow_task then
				target.components.locomotor:RemoveExternalSpeedMultiplier(target, "shepherds_staff_upg_secondary_hit")

				if target.shepherds_staff_upg_slow_task then
					target.shepherds_staff_upg_slow_task:Cancel()
					target.shepherds_staff_upg_slow_task = nil
				end
			end

			if target.shepherds_staff_upg_slower_task then
				target.shepherds_staff_upg_slower_task:Cancel()
				target.shepherds_staff_upg_slower_task = nil
			else
				target.components.locomotor:SetExternalSpeedMultiplier(target, "shepherds_staff_upg_primary_hit", TUNING.SHEPHERDS_STAFF_UPG_PRIMARY_SLOW)
			end

			target.shepherds_staff_upg_slower_task = target:DoTaskInTime(TUNING.SHEPHERDS_STAFF_UPG_SLOW_DURATION, function()
				target.components.locomotor:RemoveExternalSpeedMultiplier(target, "shepherds_staff_upg_primary_hit")
				target.shepherds_staff_upg_slower_task = nil
			end)
		end
	end

	if inst.bounces ~= nil and inst.bounces > 1 and attacker ~= nil and attacker.components.combat ~= nil and attacker:IsValid() then
		inst.bounces = inst.bounces - 1
		inst.Physics:Stop()
		inst:Hide()
		inst:DoTaskInTime(0.1, TryBounce, x, z, attacker, target)
	else
		inst:Remove()
	end
end

local function OnHitBasic(inst, attacker, target)
	local blast = SpawnPrefab("shepherds_staff_proj_blastfx")
	blast.AnimState:SetBuild("shepherds_staff_proj")
	blast.AnimState:SetSymbolMultColour("light_bar", 1, 1, 1, 0.5)
	blast.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
	blast.AnimState:SetLightOverride(0.5)

	if math.random() < 0.5 then
		blast.AnimState:PlayAnimation("blast2", false)
	else
		blast.AnimState:PlayAnimation("blast1", false)
	end

	local x, y, z
	if target:IsValid() then
		local radius = target:GetPhysicsRadius(0) + 0.2
		local angle = (inst.Transform:GetRotation() + 180) * DEGREES
		x, y, z = target.Transform:GetWorldPosition()
		x = x + math.cos(angle) * radius + GetRandomMinMax(-0.2, 0.2)
		y = GetRandomMinMax(0.1, 0.3)
		z = z - math.sin(angle) * radius + GetRandomMinMax(-0.2, 0.2)
		blast:PushFlash(target)
	else
		x, y, z = inst.Transform:GetWorldPosition()
	end

	blast.Transform:SetPosition(x, y, z)
	inst:Remove()
end

local function OnMiss(inst, attacker, target)
	if not inst.AnimState:IsCurrentAnimation("disappear") then
		PlayAnimAndRemove(inst, "disappear")
	end
end

local function basic_fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddPhysics()
	inst.entity:AddNetwork()

	MakeInventoryPhysics(inst)
	RemovePhysicsColliders(inst)

	inst:AddTag("FX")
	inst:AddTag("NOCLICK")

	inst.AnimState:SetBank("shepherds_staff_proj")
	inst.AnimState:SetBuild("shepherds_staff_proj")
	inst.AnimState:PlayAnimation("idle_loop", true)
	inst.AnimState:SetSymbolMultColour("light_bar", 1, 1, 1, 0.5)
	inst.AnimState:SetSymbolBloom("light_bar")
	inst.AnimState:SetSymbolBloom("glow")
	inst.AnimState:SetLightOverride(0.5)

	inst:AddTag("projectile")

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("projectile")
	inst.components.projectile:SetSpeed(SPEED)
	inst.components.projectile:SetRange(25)
	inst.components.projectile:SetOnHitFn(OnHitBasic)
	inst.components.projectile:SetOnMissFn(OnMiss)

	inst.persists = false

	return inst
end

local function upg_fn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddPhysics()
	inst.entity:AddNetwork()

	MakeInventoryPhysics(inst)
	RemovePhysicsColliders(inst)

	inst:AddTag("FX")
	inst:AddTag("NOCLICK")

	inst.AnimState:SetBank("shepherds_staff_proj")
	inst.AnimState:SetBuild("shepherds_staff_upg_proj")
	inst.AnimState:PlayAnimation("idle_loop", true)
	inst.AnimState:SetSymbolMultColour("light_bar", 1, 1, 1, 0.5)
	inst.AnimState:SetSymbolBloom("light_bar")
	inst.AnimState:SetSymbolBloom("glow")
	inst.AnimState:SetLightOverride(0.5)

	inst:AddTag("projectile")

	inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst:AddComponent("projectile")
	inst.components.projectile:SetSpeed(SPEED)
	inst.components.projectile:SetRange(25)
	inst.components.projectile:SetOnThrownFn(OnThrownUpgraded)
	inst.components.projectile:SetOnHitFn(OnHitUpgraded)
	inst.components.projectile:SetOnMissFn(OnMiss)

	inst.persists = false

	return inst
end

local function PushColour(inst, r, g, b)
	if inst.target:IsValid() then
		if inst.target.components.colouradder == nil then
			inst.target:AddComponent("colouradder")
		end
		inst.target.components.colouradder:PushColour(inst, r, g, b, 0)
	end
end

local function PopColour(inst)
	inst.OnRemoveEntity = nil
	if inst.target.components.colouradder ~= nil and inst.target:IsValid() then
		inst.target.components.colouradder:PopColour(inst)
	end
end

local function PushFlash(inst, target)
	inst.target = target
	PushColour(inst, 0.1, 0.1, 0.1)
	inst:DoTaskInTime(4 * FRAMES, PushColour, 0.075, 0.075, 0.075)
	inst:DoTaskInTime(7 * FRAMES, PushColour, 0.05, 0.05, 0.05)
	inst:DoTaskInTime(9 * FRAMES, PushColour, 0.025, 0.025, 0.025)
	inst:DoTaskInTime(10 * FRAMES, PopColour)
	inst.OnRemoveEntity = PopColour
end

local function blastfn()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddNetwork()

	inst:AddTag("FX")
	inst:AddTag("NOCLICK")

	inst.AnimState:SetBank("shepherds_staff_proj")

    inst.entity:SetPristine()

	if not TheWorld.ismastersim then
		return inst
	end

	inst:ListenForEvent("animover", inst.Remove)
	inst.persists = false

	inst.PushFlash = PushFlash

	return inst
end

local proj_assets = {
	Asset("ANIM", "anim/shepherds_staff_proj.zip"),
	Asset("ANIM", "anim/shepherds_staff_proj_build.zip")
}

local proj_upg_assets = {
	Asset("ANIM", "anim/shepherds_staff_proj.zip"),
	Asset("ANIM", "anim/shepherds_staff_upg_proj_build.zip")
}

local basic_prefabs = {
	"shepherds_staff_proj_blastfx"
}

local upg_prefabs = {
	"shepherds_staff_upg_proj_blastfx"
}

return Prefab("shepherds_staff_proj", basic_fn, proj_assets, basic_prefabs),
	Prefab("shepherds_staff_upg_proj", upg_fn, proj_upg_assets, upg_prefabs),
	Prefab("shepherds_staff_proj_blastfx", blastfn, proj_assets)