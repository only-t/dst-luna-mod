local HairGroomable = Class(function(self, inst)
    self.inst = inst

    self.reward = {  }
    self.cooldown = 30 * 16 -- 1 day
    self.cooldown_task = nil

    self.ongroom = nil

    inst:AddTag("hairgroomable")
end)

function HairGroomable:OnRemoveFromEntity()
    if self.cooldown_task ~= nil then
        self.cooldown_task:Cancel()
        self.cooldown_task = nil
    end

    self.inst:RemoveTag("hairgroomable")
end

function HairGroomable:OnSave()
    local timeleft = 0
    if self.cooldown_task ~= nil then
        timeleft = GetTaskRemaining(self.cooldown_task)
    end

    return {
        cooldown = self.cooldown,
        timeleft = timeleft
    }
end

function HairGroomable:OnLoad(data)
    if data then
        if data.cooldown then
            self.cooldown = data.cooldown
        end

        if data.timeleft and data.timeleft > 0 then
            self.cooldown_task = self.inst:DoTaskInTime(data.timeleft, function() self.cooldown_task = nil end)
        end
    end
end

function HairGroomable:SetReward(loot)
    if type(loot) == "table" then
        self.reward = loot
    else
        self.reward = { loot }
    end
end

function HairGroomable:SetRewardCooldown(cooldown)
    if cooldown < 0 then
        cooldown = 0
    end

    self.cooldown = cooldown
end

function HairGroomable:SetOnGroomFn(fn)
    self.ongroom = fn
end

function HairGroomable:Groom(groomer)
    if self.inst.components.lootdropper and self.cooldown_task == nil then
        for _, loot in ipairs(self.reward) do
            self.inst.components.lootdropper:SpawnLootPrefab(loot)
        end

        self.cooldown_task = self.inst:DoTaskInTime(self.cooldown, function() self.cooldown_task = nil end)
    end

    self.inst:PushEvent("groomed", { groomer = groomer })
    groomer:PushEvent("groom", { target = self.inst })

    if self.ongroom then
        self.ongroom(self.inst, groomer)
    end
end

return HairGroomable
