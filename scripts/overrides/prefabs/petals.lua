AddPrefabPostInit("petals", function(inst)
	if not GLOBAL.TheWorld.ismastersim then
		return
	end

	inst:AddComponent("earadorner")
end)