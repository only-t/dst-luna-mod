local LunarTransmutable = Class(function(self, inst)
    self.inst = inst
end)

function LunarTransmutable:OnRemoveFromEntity()
    if not self.inst:HasTag("lunar_transmutation") then
        return
    end

    self:Detransmute()
end

function LunarTransmutable:Transmute(doer)
    if self.inst:HasTag("lunar_transmutation") then
        return false
    end

    self.inst:AddTag("lunar_transmutation")

    self.inst:PushEvent("transmute", doer)

    return true
end

function LunarTransmutable:Detransmute()
    if not self.inst:HasTag("lunar_transmutation") then
        return false
    end

    self.inst:RemoveTag("lunar_transmutation")

    self.inst:PushEvent("detransmute")

    return true
end

return LunarTransmutable