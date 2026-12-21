local EarAdornable = Class(function(self, inst)
    self.inst = inst

    inst:AddTag("earadornable")
end)

function EarAdornable:OnRemoveFromEntity()
    self.inst:RemoveTag("earadornable")
end

return EarAdornable