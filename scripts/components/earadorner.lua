local function OnPerish(inst)
    local owner = inst.components.inventoryitem:GetGrandOwner()
    if owner and owner:HasTag("adorned") then
        owner.components.container:DropItem(inst)
    end
end

local EarAdorner = Class(function(self, inst)
    self.inst = inst

    self.inst:AddTag("earadorner")
    self.inst:ListenForEvent("perished", OnPerish)
end)

function EarAdorner:OnRemoveFromEntity()
    self.inst:RemoveEventCallback("perished", OnPerish)
end

return EarAdorner