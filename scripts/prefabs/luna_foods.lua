local function MakeFood(prefab, foodtype, values, extradata)
	local assets = {
		Asset("ANIM", "anim/"..prefab..".zip")
	}

	local function fn()
		local inst = CreateEntity()

		inst.entity:AddTransform()
		inst.entity:AddAnimState()
		inst.entity:AddNetwork()
		inst.entity:SetPristine()
		
		local scale = extradata.scale or 1
		inst.Transform:SetScale(scale, scale, scale)
		
		MakeInventoryPhysics(inst)
		MakeInventoryFloatable(inst)

		inst.AnimState:SetBank(prefab)
		inst.AnimState:SetBuild(prefab)
		inst.AnimState:PlayAnimation("idle")
		
		inst:AddTag("carrot")
		inst:AddTag("preparedfood")
		inst:AddTag("luna_altar_acceptable")

		if extradata.tags then
			for i, tag in ipairs(extradata.tags) do
				inst:AddTag(tag)
			end
		end

		if not TheWorld.ismastersim then
			return inst
		end
		
		inst:AddComponent("inspectable")
		
		inst:AddComponent("tradable")

		inst:AddComponent("inventoryitem")
		
		inst:AddComponent("edible")
		inst.components.edible.healthvalue = values.health
		inst.components.edible.hungervalue = values.hunger
		inst.components.edible.sanityvalue = values.sanity
		inst.components.edible.foodtype = foodtype
		
		inst:AddComponent("perishable")
		inst.components.perishable:SetPerishTime(values.perishtime)
		inst.components.perishable:StartPerishing()
		inst.components.perishable.onperishreplacement = "spoiled_food"
		
		inst:AddComponent("stackable")
		inst.components.stackable.maxsize = values.stacksize

		MakeHauntableLaunch(inst)

		return inst
	end

	return Prefab(prefab, fn, assets)
end


local foods = {
	{
		prefab = "carrot_cake",
		foodtype = FOODTYPE.VEGGIE,
		values = {
			health = TUNING.CARROT_CAKE_HEALTH_VALUE,
			hunger = TUNING.CARROT_CAKE_HUNGER_VALUE,
			sanity = TUNING.CARROT_CAKE_SANITY_VALUE,
			perishtime = TUNING.PERISH_SUPERSLOW,
			stacksize = TUNING.STACK_SIZE_SMALLITEM
		},
		extradata = {
			scale = 2.5,
			tags = { "sloweat" }
		}
	},
	{
		prefab = "buttery_carrot",
		foodtype = FOODTYPE.VEGGIE,
		values = {
			health = TUNING.BUTTERY_CARROT_HEALTH_VALUE,
			hunger = TUNING.BUTTERY_CARROT_HUNGER_VALUE,
			sanity = TUNING.BUTTERY_CARROT_SANITY_VALUE,
			perishtime = TUNING.PERISH_SUPERSLOW,
			stacksize = TUNING.STACK_SIZE_SMALLITEM
		},
		extradata = {
			scale = 1
		}
	},
	{
		prefab = "carrotshake",
		foodtype = FOODTYPE.VEGGIE,
		values = {
			health = TUNING.CARROTSHAKE_HEALTH_VALUE,
			hunger = TUNING.CARROTSHAKE_HUNGER_VALUE,
			sanity = TUNING.CARROTSHAKE_SANITY_VALUE,
			perishtime = TUNING.PERISH_SUPERSLOW,
			stacksize = TUNING.STACK_SIZE_SMALLITEM
		},
		extradata = {
			scale = 2,
			tags = { "fooddrink" }
		}
	},
	{
		prefab = "carrot_cookies",
		foodtype = FOODTYPE.VEGGIE,
		values = {
			health = TUNING.CARROT_COOKIES_HEALTH_VALUE,
			hunger = TUNING.CARROT_COOKIES_HUNGER_VALUE,
			sanity = TUNING.CARROT_COOKIES_SANITY_VALUE,
			perishtime = TUNING.PERISH_SUPERSLOW,
			stacksize = TUNING.STACK_SIZE_SMALLITEM
		},
		extradata = {
			scale = 2.5
		}
	}
}

local ret = {  }
for i, data in ipairs(foods) do
	table.insert(ret, MakeFood(data.prefab, data.foodtype, data.values, data.extradata))
end

return unpack(ret)