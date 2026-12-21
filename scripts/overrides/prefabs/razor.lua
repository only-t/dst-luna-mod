AddPrefabPostInit("razor", function(inst)
	if not GLOBAL.TheWorld.ismastersim then
		return
	end

	inst:AddComponent("hairgroomer")
end)