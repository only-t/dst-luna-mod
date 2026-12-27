AddPrefabPostInit("lunarthrall_plant", function(inst)
    if not _G.TheWorld.ismastersim then
        return
    end

    local old_targetfn = inst.components.combat.targetfn
    inst.components.combat.targetfn = function(inst, ...)
        local old_target = old_targetfn(inst, ...)
        if old_target and old_target.components.inventory:EquipHasTag("lunarthrall_plant_pacifier") then
            return nil
        end

        return old_target
    end
end)