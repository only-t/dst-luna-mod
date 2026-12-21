AddPrefabPostInit(function(inst)
    if not _G.TheWorld.ismastersim then
        return
    end

    local old_targetfn = inst.components.combat.targetfn
    inst.components.combat:SetRetargetFunction(function(self, ...)
        local is_pacified = false
        for i, player in ipairs(_G.AllPlayers) do
            if player.components.skilltreeupdater and player.components.skilltreeupdater:IsActivated("extra_blessings_2") then
                is_pacified = true
                break
            end
        end

        local target = old_targetfn(self, ...)
        local is_player = target:HasTag("player")
        local leader = inst.components.follower and inst.components.follower:GetLeader()
        local leader_is_pacifier = leader and leader:HasTag("bunnyman_pacifier") or false

        if is_player and (leader_is_pacifier or is_pacified) then
            return nil
        end
    end)
end)