require("behaviours/wander")
require("behaviours/doaction")
require("behaviours/follow")

local BrainCommon = require("brains/braincommon")

local MIN_FOLLOW_DIST = 2
local TARGET_FOLLOW_DIST = 5
local MAX_FOLLOW_DIST = 9

local MAX_WANDER_DIST = 20

local SEE_BAIT_MAXDIST = 12

local IGNORE_PICKUP_PREFABS = {  }

local function PickUpFilter(inst, target, leader)
    return target:HasTag("pickable") or target.prefab == "berries_juicy"
end

local function GetLeader(inst)
    return inst.components.follower and inst.components.follower:GetLeader()
end

local function GetLeaderLocation(inst)
    local leader = GetLeader(inst)
    if leader == nil then
        return nil
    end

    return leader:GetPosition()
end

local pickupparams = {
    range = SEE_BAIT_MAXDIST,
    custom_pickup_filter = PickUpFilter,
    ignorethese = IGNORE_PICKUP_PREFABS,
    allowpickables = true
}

local RabbitBrain = Class(Brain, function(self, inst)
    Brain._ctor(self, inst)
end)

function RabbitBrain:OnStart()
    local root = PriorityNode({
		BrainCommon.PanicTrigger(self.inst),
        BrainCommon.ElectricFencePanicTrigger(self.inst),
        WhileNode(function() return GetLeader(self.inst) ~= nil end, "Has Leader",
            BrainCommon.NodeAssistLeaderPickUps(self, pickupparams)),
        Follow(self.inst, GetLeader, MIN_FOLLOW_DIST, TARGET_FOLLOW_DIST, MAX_FOLLOW_DIST, true),
        Wander(self.inst, GetLeaderLocation, MAX_WANDER_DIST)
    }, 0.25)
    
    self.bt = BT(self.inst, root)
end

return RabbitBrain
