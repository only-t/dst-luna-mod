local Clothable = Class(function(self, inst)
    self.inst = inst

    inst:AddTag("clothable")
end)

return Clothable