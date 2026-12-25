require "behaviours/wander"
require "behaviours/follow"
require "behaviours/faceentity"
require "behaviours/chaseandattack"
require "behaviours/runaway"
require "behaviours/doaction"
require "behaviours/findlight"
require "behaviours/panic"
require "behaviours/chattynode"
require "behaviours/leash"

local BrainCommon = require("brains/braincommon")

local MIN_FOLLOW_DIST = 2
local TARGET_FOLLOW_DIST = 5
local MAX_FOLLOW_DIST = 9
local MAX_WANDER_DIST = 20

local RUN_AWAY_DIST = 5
local STOP_RUN_AWAY_DIST = 8

local LEASH_RETURN_DIST = 10
local LEASH_MAX_DIST = 30

local STOP_RUN_DIST = 30
local MAX_CHASE_TIME = 10
local MAX_CHASE_DIST = 30
local TRADE_DIST = 20
local TRADE_DIST_SQ = TRADE_DIST * TRADE_DIST
local SEE_FOOD_DIST = 10

local SEE_BURNING_HOME_DIST_SQ = 20*20

local SEE_PLAYER_DIST = 6

local SEE_SCARER_DIST = TUNING.RABBITKINGSPEAR_SCARE_RADIUS
local STOP_SCARER_DIST = SEE_SCARER_DIST + 6

local FIND_SHED_RANGE = 15

local FINDFOOD_CANT_TAGS = { "INLIMBO", "outofreach" }

local function GetTraderFn(inst)
    if inst.components.trader ~= nil then
        local x, y, z = inst.Transform:GetWorldPosition()
        local players = FindPlayersInRangeSq(x, y, z, TRADE_DIST_SQ, true)
        for _, player in ipairs(players) do
            if inst.components.trader:IsTryingToTradeWithMe(player) then
                return player
            end
        end
    end
end

local function KeepTraderFn(inst, target)
    return inst.components.trader:IsTryingToTradeWithMe(target)
end

local function GetFacingTargetFn(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local players = FindPlayersInRangeSq(x, y, z, TRADE_DIST_SQ, true)
    for _, player in ipairs(players) do
        local target = nil
        local act = player:GetBufferedAction()
        if act then
            target = act.target
            act = act.action
        elseif player.components.playercontroller then
            act, target = player.components.playercontroller:GetRemoteInteraction()
        end

        return (target == inst and
        (act == ACTIONS.GROOM or
        act == ACTIONS.RUMMAGE or act == ACTIONS.STORE or
        act == ACTIONS.TRANSMUTE or act == ACTIONS.DETRANSMUTE))
        and player or nil
    end
end

local function KeepFacingTargetFn(inst, doer)
    local act = doer:GetBufferedAction()
    local target = nil
    if act then
        target = act.target
        act = act.action
    elseif doer.components.playercontroller then
        act, target = doer.components.playercontroller:GetRemoteInteraction()
    end

    return (target == inst and
    (act == ACTIONS.GROOM or
    act == ACTIONS.RUMMAGE or act == ACTIONS.STORE or
    act == ACTIONS.TRANSMUTE or act == ACTIONS.DETRANSMUTE)) or
    inst.replica.container:IsOpenedBy(doer)
end

local function FindFoodAction(inst)
    if inst.sg:HasStateTag("busy") then
        return
    end

    inst._can_eat_test = inst._can_eat_test or function(item)
        return inst.components.eater:CanEat(item)
    end

    local target =
        (inst.components.inventory ~= nil and
        inst.components.eater ~= nil and
        inst.components.inventory:FindItem(inst._can_eat_test)) or
        nil

    if not target then
        local time_since_eat = inst.components.eater:TimeSinceLastEating()
        if not time_since_eat or (time_since_eat > 2 * TUNING.PIG_MIN_POOP_PERIOD) then
            local noveggie = time_since_eat ~= nil and time_since_eat < TUNING.PIG_MIN_POOP_PERIOD * 4
            target = FindEntity(inst,
                SEE_FOOD_DIST,
                function(item)
                    return item.prefab ~= "mandrake"
                        and item.components.edible ~= nil
                        and (not noveggie or item.components.edible.foodtype == FOODTYPE.MEAT)
                        and inst.components.eater:CanEat(item)
                        and item:GetTimeAlive() >= 8
                        and item:IsOnPassablePoint()
                end,
                nil,
                FINDFOOD_CANT_TAGS
            )
        end
    end

    return (target ~= nil and BufferedAction(inst, target, ACTIONS.EAT)) or nil
end

local function HasValidHome(inst)
    local home = (inst.components.homeseeker ~= nil and inst.components.homeseeker.home.house) or nil
    return home ~= nil
        and home:IsValid()
        and not (home.components.burnable ~= nil and home.components.burnable:IsBurning())
        and not home:HasTag("burnt")
end

local function GetLeader(inst)
    return inst.components.follower and inst.components.follower:GetLeader()
end

local function GoHomeAction(inst)
    local leader = GetLeader(inst)
    if not leader and
    not inst.components.combat.target and
    HasValidHome(inst) then
        local buffaction = BufferedAction(inst, inst.components.homeseeker.home, ACTIONS.GOHOME)
        buffaction.distance = inst.components.homeseeker.home.house.interaction_radius
        return buffaction
    end
end

local function IsHomeOnFire(inst)
    local homeseeker = inst.components.homeseeker
    return homeseeker ~= nil
        and homeseeker.home ~= nil
        and homeseeker.home.house ~= nil
        and homeseeker.home.house.components.burnable ~= nil
        and homeseeker.home.house.components.burnable:IsBurning()
        and inst:GetDistanceSqToInst(homeseeker.home) < SEE_BURNING_HOME_DIST_SQ
end

local function GetHomePos(inst)
    return HasValidHome(inst) and inst.components.homeseeker:GetHomePos()
end

local function GetNoLeaderHomePos(inst)
    if GetLeader(inst) then
        return nil
    else
        return GetHomePos(inst)
    end
end

local function ShouldRetreat(inst)
    return not inst:HasTag("clothed") and not inst.adrenalined and inst.components.health:GetPercent() < TUNING.BUNNYMAN_PANIC_THRESH
end

local function IsHandEquip(item)
    return item.components.equippable and item.components.equippable.equipslot == EQUIPSLOTS.HANDS
end

local function NeedsTool(inst)
    local tool = inst.components.inventory and inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS) or nil

    if tool then
        return false
    elseif inst.components.inventory ~= nil then
        tool = inst.components.inventory:FindItem(IsHandEquip)

        if tool then
            return false
        end
    end

    return true
end

local TOOLSHED_ONEOF_TAGS = { "bunnyman_luna_toolshed" }
local function GetClosestToolShed(inst, dist)
    dist = dist or FIND_SHED_RANGE

    local x, y, z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, 0, z, dist, nil, nil, TOOLSHED_ONEOF_TAGS)

    if #ents <= 0 then
        return nil
    end

    -- local shed = nil
    for _, ent in ipairs(ents) do
        if ent:CanSupply() then
            return ent
            -- if ent:HasTag("merm_toolshed_upgraded") then
            --     return ent -- High priority.
            -- end

            -- if shed == nil then
            --     shed = ent
            -- end
        end
    end

    -- return shed
end

local function GetClosestToolShedPosition(inst, dist)
    local shed = GetClosestToolShed(inst, dist)

    if shed ~= nil then
        local distance = shed:GetPhysicsRadius(0)

        return inst:GetPositionAdjacentTo(shed, distance)
    end
end

local function NeedsToolAndFoundTool(inst)
    if not NeedsTool(inst) then
        return false
    end

    return GetClosestToolShed(inst) ~= nil
end

local function CollectTool(inst)
    if not NeedsTool(inst) then
        return
    end

    local shed = GetClosestToolShed(inst, 2.5)
    if shed ~= nil then
        inst:PushEvent("bunnyman_use_building", { target = shed })
    end
end

local BUNNYMAN_TOOL_CANT_TAGS  = { "INLIMBO" }
local BUNNYMAN_TOOL_ONEOF_TAGS = { "bunnyman_lunatool" }
local function PickupTool(inst)
    if inst.sg:HasStateTag("busy") then
        return nil
    end

    if NeedsTool(inst) then
        local x, y, z = inst.Transform:GetWorldPosition()
        local ents = TheSim:FindEntities(x, 0, z, FIND_SHED_RANGE, nil, BUNNYMAN_TOOL_CANT_TAGS, BUNNYMAN_TOOL_ONEOF_TAGS)

        if #ents <= 0 then
            return nil
        end

        local tool = ents[1]
        -- for _, ent in ipairs(ents) do
        --     if ent:HasTag("merm_tool_upgraded") then
        --         return BufferedAction(inst, ent, ACTIONS.PICKUP)
        --     end

        --     tool = ent
        -- end

        return tool ~= nil and BufferedAction(inst, tool, ACTIONS.PICKUP) or nil
    end
end

local function IsDeciduousTreeMonster(guy)
    return guy.monster and guy.prefab == "deciduoustree"
end

local function FindDeciduousTreeMonster(inst, finddist)
    return FindEntity(inst, finddist / 3, IsDeciduousTreeMonster, { "CHOP_workable" })
end

local function HasDigTool(inst)
    local tool = inst.components.inventory and inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS) or nil
    return tool and tool.components.tool and tool.components.tool:CanDoAction(ACTIONS.DIG)
end

local function TILL_starterfn(inst, finddist)
    local leader = GetLeader(inst)
    return leader and
    leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("new_powers_2") and
    leader.sg and leader.sg:HasStateTag("tilling")
end

local function DIG_starterfn(inst, finddist)
    local leader = GetLeader(inst)
    return leader and
    leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("new_powers_2") and
    leader.sg and leader.sg:HasStateTag("digging")
end

local function CHOP_starterfn(inst, finddist)
    if inst.tree_target then
        return true
    end

    local leader = GetLeader(inst)
    return (leader and
    leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("new_powers_1") and
    leader.sg and leader.sg:HasAnyStateTag("chopping", "spinning"))
    or FindDeciduousTreeMonster(inst, finddist) ~= nil
end

local function MINE_starterfn(inst, finddist)
    local leader = GetLeader(inst)
    return leader and
    leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("new_powers_1") and
    leader.sg and leader.sg:HasStateTag("mining")
end

local function GetRunAwayTarget(inst)
	return inst.components.combat.target
end

local function ShouldChaseAndAttack(inst)
    return (not inst.transmutated and inst.components.combat.target ~= nil) or
    (inst.transmutated and not inst.components.combat:InCooldown()) or
    inst.adrenalined
end

local hunterparams_scarer = {
    tags = { "manrabbitscarer" },
    notags = { "NOCLICK" },
    seeequipped = true
}

local BunnymanLunaBrain = Class(Brain, function(self, inst)
    Brain._ctor(self, inst)
end)

function BunnymanLunaBrain:OnStart()
    local root =
        PriorityNode({
            IfNode(function() return not self.inst:HasTag("clothed") end, "NoClothes", 
                BrainCommon.PanicWhenScared(self.inst, 0.25, "RABBIT_PANICBOSS")),
            WhileNode( function() return self.inst.components.hauntable and self.inst.components.hauntable.panic end, "PanicHaunted",
                ChattyNode(self.inst, "RABBIT_PANICHAUNT",
                    Panic(self.inst))),
            WhileNode(function() return self.inst.components.health.takingfiredamage end, "OnFire",
                ChattyNode(self.inst, "RABBIT_PANICFIRE",
                    Panic(self.inst))),
            WhileNode(function() return BrainCommon.ShouldAvoidElectricFence(self.inst) end, "Shocked",
                ChattyNode(self.inst, "RABBIT_PANICELECTRICITY",
                    AvoidElectricFence(self.inst))),
            WhileNode(function() return ShouldRetreat(self.inst) end, "LowHealth",
                ChattyNode(self.inst, "RABBIT_RETREAT",
                    RunAway(self.inst, "scarytoprey", SEE_PLAYER_DIST, STOP_RUN_DIST))),
            WhileNode(function() return ShouldChaseAndAttack(self.inst) end, "Attack Momentarily",
                ChaseAndAttack(self.inst, MAX_CHASE_TIME, MAX_CHASE_DIST)),
            WhileNode(function() return self.inst.transmutated and self.inst.components.combat.target ~= nil and self.inst.components.combat:InCooldown() end, "Dodge",
                RunAway(self.inst, { getfn = GetRunAwayTarget }, RUN_AWAY_DIST, STOP_RUN_AWAY_DIST)),
            ChattyNode(self.inst, "RABBIT_RETREAT",
                RunAway(self.inst, hunterparams_scarer, SEE_SCARER_DIST, STOP_SCARER_DIST)),
            FaceEntity(self.inst, GetFacingTargetFn, KeepFacingTargetFn),
            DoAction(self.inst, PickupTool, "collect tool", true),
            IfNode(function() return NeedsToolAndFoundTool(self.inst) end, "needs a tool",
            PriorityNode({
                Leash(self.inst, GetClosestToolShedPosition, 2.1, 2, true),
                DoAction(self.inst, CollectTool, "collect tool", true)
            }, 0.25)),
            WhileNode(function() return HasDigTool(self.inst) end, "Garden with tool",
            BrainCommon.NodeAssistLeaderDoAction(self, {
                starter = TILL_starterfn,
                action = "TILL",
                chatterstring = "BUNNYMAN_LUNA_TALK_HELP_TILL",
            })),
            WhileNode(function() return HasDigTool(self.inst) end, "dig stump with tool",
            BrainCommon.NodeAssistLeaderDoAction(self, {
                starter = DIG_starterfn,
                action = "DIG",
                chatterstring = "BUNNYMAN_LUNA_TALK_HELP_DIG",
            })),
            BrainCommon.NodeAssistLeaderDoAction(self, {
                starter = CHOP_starterfn,
                action = "CHOP",
                chatterstring = "BUNNYMAN_LUNA_TALK_HELP_CHOP",
                shouldrun = true
            }),
            BrainCommon.NodeAssistLeaderDoAction(self, {
                starter = MINE_starterfn,
                action = "MINE",
                chatterstring = "BUNNYMAN_LUNA_TALK_HELP_MINE",
                shouldrun = true
            }),
            WhileNode(function() return IsHomeOnFire(self.inst) end, "OnFire",
                ChattyNode(self.inst, "RABBIT_PANICHOUSEFIRE",
                    Panic(self.inst))),
            WhileNode(function() return TheWorld.state.isacidraining end, "IsAcidRaining",
                DoAction(self.inst, GoHomeAction, "go home", true), 1),
            FaceEntity(self.inst, GetTraderFn, KeepTraderFn),
            DoAction(self.inst, FindFoodAction),
            Follow(self.inst, GetLeader, MIN_FOLLOW_DIST, TARGET_FOLLOW_DIST, MAX_FOLLOW_DIST, true),
            WhileNode(function() return TheWorld.state.iscaveday end, "IsDay",
                DoAction(self.inst, GoHomeAction, "go home", true), 1),
            Leash(self.inst, GetNoLeaderHomePos, LEASH_MAX_DIST, LEASH_RETURN_DIST),
            WhileNode(function() return self.inst.adrenalined end, "adrenaline_panic",
                Panic(self.inst)),
            Wander(self.inst, GetNoLeaderHomePos, MAX_WANDER_DIST)
        }, 0.5)

    self.bt = BT(self.inst, root)
end

return BunnymanLunaBrain