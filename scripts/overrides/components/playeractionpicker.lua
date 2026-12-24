local PlayerActionPicker = require("components/playeractionpicker")
local old_GetSceneActions = PlayerActionPicker.GetSceneActions
PlayerActionPicker.GetSceneActions = function(self, useitem, ...)
    local actions =  old_GetSceneActions(self, useitem, ...)

    if useitem:HasTag("bunnyman_luna") and
    (not self.inst:HasTag("witch") or not self.inst.components.skilltreeupdater:IsActivated("to_the_saloon_2")) then
        local leader = useitem.replica.follower:GetLeader()
        if leader ~= nil and leader ~= self.inst then
            for i, act in ipairs(actions) do
                if act.action == _G.ACTIONS.RUMMAGE then
                    table.remove(actions, i)
                    break
                end
            end
        end
    end

    return actions
end