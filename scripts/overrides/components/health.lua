local Health = require("components/health")
local old_ctor = Health._ctor
Health._ctor = function(self, ...)
    old_ctor(self, ...)

    self.lunar_penalty = 0
    self._non_lunar_penalty = 0
end

local old_SetPenalty = Health.SetPenalty
Health.SetPenalty = function(self, penalty, ...)
	if not self.disable_penalty then
        penalty = math.clamp(penalty, 0, TUNING.MAXIMUM_HEALTH_PENALTY)
        self._non_lunar_penalty = math.max(0, penalty - self.lunar_penalty)
    end

    return old_SetPenalty(self, self._non_lunar_penalty + self.lunar_penalty, ...)
end

Health.SetLunarPenalty = function(self, penalty)
	if not self.disable_penalty then
        self.lunar_penalty = math.clamp(penalty, 0, TUNING.MAXIMUM_HEALTH_PENALTY - self._non_lunar_penalty)
    end

    self:SetPenalty(self._non_lunar_penalty + self.lunar_penalty)
end

local old_DeltaPenalty = Health.DeltaPenalty
Health.DeltaPenalty = function(self, delta, ...)
    return old_DeltaPenalty(self, delta - self.lunar_penalty)
end

Health.DeltaLunarPenalty = function(self, delta)
    self:SetLunarPenalty(self.lunar_penalty + delta)
    self:ForceUpdateHUD(false)
end

local old_OnSave = Health.OnSave
Health.OnSave = function(self, ...)
    local data = old_OnSave(self, ...)
    -- data.lunar_penalty = self.lunar_penalty > 0 and self.lunar_penalty or nil
    data.penalty = self._non_lunar_penalty > 0 and self._non_lunar_penalty or nil
    
    return data
end

local old_OnLoad = Health.OnLoad
Health.OnLoad = function(self, data, ...)
    -- local haspenalty = data.penalty ~= nil and data.penalty > 0 and data.penalty < 1
    -- local has_lunar_penalty = data.lunar_penalty ~= nil and data.lunar_penalty > 0 and data.lunar_penalty < 1
    -- if has_lunar_penalty then
    --     self:SetLunarPenalty(data.lunar_penalty)

    --     if not haspenalty then
    --         self:ForceUpdateHUD(true)
    --     end
    -- end

    return old_OnLoad(self, data, ...)
end