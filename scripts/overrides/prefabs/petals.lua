AddPrefabPostInit("petals", function(inst)
    inst:AddTag("earadorner")
	
	if not GLOBAL.TheWorld.ismastersim then
		return
	end

	inst:AddComponent("earadorner")
end)