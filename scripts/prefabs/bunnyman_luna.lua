local assets = {
    Asset("ANIM", "anim/manrabbit_basic.zip"),
    Asset("ANIM", "anim/manrabbit_actions.zip"),
    Asset("ANIM", "anim/manrabbit_attacks.zip"),
    Asset("ANIM", "anim/manrabbit_boat_jump.zip"),
    
    Asset("ANIM", "anim/luna_manrabbit_work.zip"),

    Asset("ANIM", "anim/luna_manrabbit_build.zip"),
    Asset("ANIM", "anim/luna_manrabbit_clothes.zip"),
    Asset("ANIM", "anim/luna_manrabbit_flower.zip"),
    Asset("ANIM", "anim/luna_manrabbit_hairstyles.zip"),
    Asset("ANIM", "anim/luna_manrabbit_hat_hairstyles.zip"),

    Asset("ANIM", "anim/luna_moon_manrabbit_build.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_clothes.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_flower.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_hairstyles.zip"),
    Asset("ANIM", "anim/luna_moon_manrabbit_hat_hairstyles.zip"),

    Asset("SOUND", "sound/bunnyman.fsb")
}

local lunar_assets = {
	Asset("ANIM", "anim/wx78_lunar_affinity_fx.zip"),
	Asset("ANIM", "anim/brightmare_gestalt_head_evolved.zip"),
	Asset("ANIM", "anim/lunarthrall_plant_front.zip")
}

local prefabs = {
    "meat",
    "manrabbit_tail",
    "carrot"
}

local hairstyles = {
    "none",
    "teto",
    "wendy",
    "wilson",
    "star",
    "jojo"
}

local MAX_TARGET_SHARES = 5
local SHARE_TARGET_DIST = 30

local function SetClothesSymbols(inst, build)
    inst.AnimState:OverrideSymbol("manrabbit_arm", build, "clothed_arm")
    inst.AnimState:OverrideSymbol("manrabbit_leg", build, "clothed_leg")
    inst.AnimState:OverrideSymbol("manrabbit_torso", build, "clothed_torso")
end

local function ClearClothesSymbols(inst)
    inst.AnimState:ClearOverrideSymbol("manrabbit_arm")
    inst.AnimState:ClearOverrideSymbol("manrabbit_leg")
    inst.AnimState:ClearOverrideSymbol("manrabbit_torso")
end

local function SetFlowerSymbol(inst, build)
    inst.AnimState:OverrideSymbol("manrabbit_ear", build, "flower_ear")
end

local function ClearFlowerSymbol(inst)
    inst.AnimState:ClearOverrideSymbol("manrabbit_ear")
end

local function OnTalk(inst)
    inst.SoundEmitter:PlaySound("dontstarve/creatures/bunnyman/idle_med")
end

local function CalcSanityAura(inst, observer)
    if (inst.components.follower ~= nil and inst.components.follower:GetLeader() == observer) or
    inst:HasTag("adorned") then
        return TUNING.SANITYAURA_SMALL
    end

    return 0
end

local function ShouldAcceptItem(inst, item)
    return (item.components.equippable ~= nil and item.components.equippable.equipslot == EQUIPSLOTS.HEAD) or
    (inst.components.eater:CanEat(item) and (
            (item.prefab ~= "carrot" and item.prefab ~= "carrot_cooked") or
            inst.components.follower:GetLeader() == nil or
            inst.components.follower:GetLoyaltyPercent() <= 0.9
        )
    )
end

local function OnGetItemFromPlayer(inst, giver, item)
    if item.components.edible ~= nil then
        if (item.prefab == "carrot" or item.prefab == "carrot_cooked") and
        item.components.inventoryitem ~= nil and
        (item.components.inventoryitem:GetGrandOwner() == inst or
            (not item:IsValid() and inst.components.inventory:FindItem(function(obj)
                return obj.prefab == item.prefab
                    and obj.components.stackable ~= nil
                    and obj.components.stackable:IsStack()
                end) ~= nil
            )
        ) then
            if inst.components.combat:TargetIs(giver) then
                inst.components.combat:SetTarget(nil)
            elseif giver.components.leader ~= nil and not inst:HasTag("adorned") and not inst.transmutated then
				if giver.components.minigame_participator == nil then
	                giver:PushEvent("makefriend")
		            giver.components.leader:AddFollower(inst)
				end

                inst.components.follower:AddLoyaltyTime(
                    giver:HasTag("polite")
                    and TUNING.BUNNYMAN_LUNA_CARROT_LOYALTY + TUNING.BUNNYMAN_LUNA_POLITENESS_LOYALTY_BONUS
                    or TUNING.BUNNYMAN_LUNA_CARROT_LOYALTY
                )
            end
        end

        if inst.components.sleeper:IsAsleep() then
            inst.components.sleeper:WakeUp()
        end
    end

    if item.components.equippable ~= nil and item.components.equippable.equipslot == EQUIPSLOTS.HEAD then
        local current = inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HEAD)
        if current ~= nil then
            inst.components.inventory:DropItem(current)
        end

        inst.components.inventory:Equip(item)
        inst.AnimState:Show("hat")
    end
end

local function OnRefuseItem(inst)
    inst.sg:GoToState("refuse")

    if inst.components.sleeper:IsAsleep() then
        inst.components.sleeper:WakeUp()
    end
end

local function IsBunnyMan(dude, inst)
	return dude:HasTag("regular_bunnyman")
end

local function OnAttacked(inst, data)
    inst.components.combat:SetTarget(data.attacker)
    inst.components.combat:ShareTarget(data.attacker, SHARE_TARGET_DIST, IsBunnyMan, MAX_TARGET_SHARES)
end

local function OnNewTarget(inst, data)
    inst.components.combat:ShareTarget(data.target, SHARE_TARGET_DIST, IsBunnyMan, MAX_TARGET_SHARES)
end

local RETARGET_MUST_TAGS = { "_combat", "_health" }
local RETARGET_ONEOF_TAGS = { "monster", "player", "pirate" }
local function NormalRetargetFn(inst)
    local is_pacified = false
    for i, player in ipairs(AllPlayers) do
        if player.components.skilltreeupdater and player.components.skilltreeupdater:IsActivated("extra_blessings_2") then
            is_pacified = true
            break
        end
    end

    return not inst:IsInLimbo()
        and FindEntity(
            inst,
            inst.adrenalined and TUNING.BUNNYMAN_LUNA_TRANSMUTATED_ADRENALINE_TARGET_DIST or TUNING.PIG_TARGET_DIST,
            function(guy)
                local can_target = inst.components.combat:CanTarget(guy)
                local has_rabbit_scarer = guy.components.inventory and guy.components.inventory:EquipHasTag("manrabbitscarer")
                local is_monster = guy:HasAnyTag("monster", "wonkey", "pirate")
                local is_player = guy:HasTag("player")
                local has_meat = guy.components.inventory and guy:IsNear(inst, TUNING.BUNNYMAN_LUNA_SEE_MEAT_DIST) and HasMeatInInventoryFor(guy)
                local leader = inst.components.follower and inst.components.follower:GetLeader()
                local leader_is_pacifier = leader and leader:HasTag("bunnyman_pacifier") or false

                if is_player and (leader_is_pacifier or is_pacified) then
                    return false
                end

                return can_target and
                not has_rabbit_scarer and
                (is_monster or has_meat) and
                (not inst.transmutated or inst.adrenalined)
            end,
            RETARGET_MUST_TAGS,
            nil,
            RETARGET_ONEOF_TAGS
        ) or nil
end

local function NormalKeepTargetFn(inst, target)
    return not (target.sg ~= nil and target.sg:HasStateTag("hiding")) and inst.components.combat:CanTarget(target)
end

local function GiveUpString()
    return "RABBIT_GIVEUP", math.random(#STRINGS["RABBIT_GIVEUP"])
end

local function BattleCry(combatcmp, target)
    local strtbl = target ~= nil and HasMeatInInventoryFor(target) and "RABBIT_MEAT_BATTLECRY" or "RABBIT_BATTLECRY"
    return strtbl, math.random(#STRINGS[strtbl])
end

local function GetStatus(inst)
    return inst.components.follower:GetLeader() ~= nil and "FOLLOWER" or nil
end

local function LootSetupFunction(lootdropper)
    lootdropper:AddRandomLoot("carrot", 3)
    lootdropper:AddRandomLoot("meat", 3)
    lootdropper:AddRandomLoot("manrabbit_tail", 2)
    lootdropper.numrandomloot = 1
end

local function LunaBunnymanSleepTest(inst)
    if inst:HasTag("adorned") or inst.transmutated then
        return false
    end

    return NocturnalSleepTest(inst)
end

local function SwitchLeaderToRabbitKing(inst, rabbitking)
    if inst.transmutated then
        return
    end

    local follower = inst.components.follower
    if follower then
        follower:SetLeader(rabbitking)
        follower:AddLoyaltyTime(TUNING.RABBITKING_STOLEN_BUNNYMAN_LUNA_LOYALTY_TIME)

        local target = rabbitking.components.combat.target
        if target then
            inst.components.combat:SuggestTarget(target)
        end
    end
end
local function TryToSwitchLeader(inst, target)
    if target.components.follower == nil then
        return
    end

    local leader = target.components.follower:GetLeader()
    if leader == nil then
        return
    end

    if leader:HasTag("rabbitking") then
        SwitchLeaderToRabbitKing(inst, leader)
    else
        TryToSwitchLeader(inst, leader)
    end
end

local function ShouldAggro(inst, target)
    if (inst.transmutated or inst:HasTag("adorned")) and target:HasTag("player") then
        return false
    end

    if target:HasTag("rabbitking_manrabbit") then
        TryToSwitchLeader(inst, target)

        return false
	elseif target:HasTag("rabbitking") then
        SwitchLeaderToRabbitKing(inst, target)

        return false
    end

    return true
end

local function OnLeaderChanged(inst)
    if inst:HasTag("adorned") then
        local flower = inst.components.container:GetItemInSlot(1)
        if flower then
            inst.components.container:DropItem(flower)
        else
            inst:RemoveAdornment()
        end

        if not inst.transmutated then
            inst.components.follower:ClearCachedPlayerLeader()
        end
    end
end

local function Adorn(inst, doer)
    if inst:HasTag("adorned") then
        return
    end

    inst:AddTag("adorned")

    inst.Light:SetFalloff(0.5)
    inst.Light:SetIntensity(0.7)
    inst.Light:SetRadius(1)

    if not inst.transmutated then -- Transmutation has priority
        inst.components.follower.neverexpire = true
        inst.components.follower:SetLeader(doer)
    end

    inst.components.sleeper:WakeUp()

    inst:PushEvent("adorned")

    SetFlowerSymbol(inst, inst.transmutated and "luna_moon_manrabbit_flower" or "luna_manrabbit_flower")

    inst:ListenForEvent("leaderchanged", OnLeaderChanged)
end

local function RemoveAdornment(inst)
    if inst:HasTag("adorned") then
        inst:RemoveTag("adorned")
    else
        return
    end

    inst.Light:SetFalloff(0.7)
    inst.Light:SetIntensity(0.5)
    inst.Light:SetRadius(0.5)

    if not inst.transmutated then -- Transmutation has priority
        inst.components.follower.neverexpire = nil
        inst.components.follower:SetLeader(nil)
    end

    ClearFlowerSymbol(inst)
    
    inst:RemoveEventCallback("leaderchanged", OnLeaderChanged)
end

local function UpdateHairstyle(inst)
    local newstyle = hairstyles[inst.hairstyle]
    if newstyle == "none" then
        inst.AnimState:ClearOverrideSymbol("manrabbit_head")

        return
    end

    local build = inst.transmutated and "luna_moon_manrabbit_hairstyles" or "luna_manrabbit_hairstyles"
    if inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HEAD) then
        newstyle = newstyle.."_hat"
        build = inst.transmutated and "luna_moon_manrabbit_hat_hairstyles" or "luna_manrabbit_hat_hairstyles"
    end

    inst.AnimState:OverrideSymbol("manrabbit_head", build, newstyle.."_head")
end

local function OnGroom(inst)
    inst.hairstyle = inst.hairstyle + 1
    if #hairstyles < inst.hairstyle then
        inst.hairstyle = 1
    end

    UpdateHairstyle(inst)
end

local function OnAttackedClothed(inst, data)
    local clothes = inst.components.container:GetItemInSlot(2)
    clothes.components.armor:TakeDamage(data and data.original_damage or 0)
end

local function Clothe(inst)
    if inst:HasTag("clothed") then
        return
    end

    inst:AddTag("clothed")

    SetClothesSymbols(inst, inst.transmutated and "luna_moon_manrabbit_clothes" or "luna_manrabbit_clothes")

    inst:PushEvent("cheer")

    inst.components.health.externalabsorbmodifiers:SetModifier(inst, TUNING.BUNNYMAN_LUNA_CLOTHED_ABSORB, "clothed_absorb")
    inst.components.combat.panic_thresh = nil

    inst:ListenForEvent("attacked", OnAttackedClothed)
end

local function RemoveClothes(inst)
    if inst:HasTag("clothed") then
        inst:RemoveTag("clothed")
    else
        return
    end

    inst.components.health.externalabsorbmodifiers:RemoveModifier(inst, "clothed_absorb")
    inst.components.combat.panic_thresh = TUNING.BUNNYMAN_LUNA_PANIC_THRESH

    ClearClothesSymbols(inst)

    inst:RemoveEventCallback("attacked", OnAttackedClothed)
end

local function OnItemGet(inst, data)
    local tool = inst.components.inventory and inst.components.inventory:GetEquippedItem(EQUIPSLOTS.HANDS) or nil
    if not tool and data.item:HasTag("bunnyman_lunatool") then
        inst.components.inventory:Equip(data.item)
    end

    local doer = inst.components.container.currentuser
    if doer == nil then
        return
    end

    if data.item:HasTag("earadorner") then
        inst:Adorn(doer)
    elseif data.item:HasTag("bunnyman_clothes") then
        inst:Clothe()
    end
end

local function OnItemLose(inst, data)
    if data.prev_item:HasTag("earadorner") then
        inst:RemoveAdornment()
    elseif data.prev_item:HasTag("bunnyman_clothes") then
        inst:RemoveClothes()
    end
end

local EXPLODE_MUST_TAGS = { "_combat", "_health" }
local EXPLODE_CANT_TAGS = { "wall", "INLIMBO", "player" }
local function TransmutatedExplosion(inst)
    local x, y, z = inst.Transform:GetWorldPosition()
    local ents = TheSim:FindEntities(x, y, z, TUNING.BUNNYMAN_LUNA_TRANSMUTATED_EXPLOSION_RADIUS, EXPLODE_MUST_TAGS, EXPLODE_CANT_TAGS)

    for i, ent in ipairs(ents) do
        if ent:IsValid() and not ent.components.health:IsDead() and
        (ent.components.follower == nil or ent.components.follower:GetLeader() == nil or ent.components.follower:GetLeader() ~= inst.components.follower:GetLeader()) then
            ent.components.combat:GetAttacked(inst, TUNING.BUNNYMAN_LUNA_TRANSMUTATED_EXPLOSION_DAMAGE)
        end
    end

    if inst._lunarleader and inst._lunarleader.components.health then
        inst._lunarleader.components.health:DeltaLunarPenalty(-TUNING.BUNNYMAN_LUNA_TRANSMUTATION_COST / inst._lunarleader.components.health.maxhealth)
    end

    local explosion_fx = SpawnPrefab("explode_small")
    explosion_fx.Transform:SetPosition(x, y, z)

    inst:DropDeathLoot()
    inst.components.container:DropEverything()

    inst:Remove()
end

local function TransmutatedRevive(inst)
    inst.persists = false

    inst.Light:Enable(true)

    if inst.lunar_fx then
        inst.lunar_fx:Show()
        inst.lunar_fx.AnimState:SetBuild("brightmare_gestalt_head_evolved")
	    inst.lunar_fx.AnimState:PlayAnimation("wx78_lunar_affinity_fx_2", true)
        inst.lunar_fx.AnimState:SetMultColour(1, 1, 1, 0.35)
        inst.lunar_fx.AnimState:SetLightOverride(0.25)
		inst.lunar_fx.AnimState:SetFrame(math.random(inst.lunar_fx.AnimState:GetCurrentAnimationNumFrames()) - 1)
    end

    inst.components.combat.externaldamagemultipliers:SetModifier(inst, TUNING.BUNNYMAN_LUNA_TRANSMUTATED_REVIVE_DMG_MULT, "adrenaline_revive")
    inst.components.health:SetPercent(1)
    inst.components.health:SetMinHealth(nil)
    inst.components.health:SetInvincible(true)

    inst.adrenalined = true

    if inst.adrenaline_explosion_task then
        inst.adrenaline_explosion_task:Cancel()
        inst.adrenaline_explosion_task = nil
    end

    inst.adrenaline_explosion_task = inst:DoTaskInTime(TUNING.BUNNYMAN_LUNA_TRANSMUTATED_REVIVE_EXPLOSION_TIME, function(inst)
        inst.components.health:SetInvincible(false)
        inst.components.health:Kill()
        inst.adrenaline_explosion_task = nil
    end)
end

local function OnHitMinHealthTransmutated(inst)
    local leader = inst.components.follower:GetLeader()
    if leader and leader.components.skilltreeupdater and leader.components.skilltreeupdater:IsActivated("adrenaline") then
        if inst.components.freezable then
            inst.components.freezable:Unfreeze()
            inst:RemoveComponent("freezable")
        end
        
        if inst.components.burnable then
            inst.components.burnable:Extinguish()
            inst:RemoveComponent("burnable")
        end

        inst.sg:GoToState("adrenaline_death")
    else
        inst.components.health.nofadeout = false
        inst.components.health:SetMinHealth(nil)
        inst.components.health:Kill()

        if inst.lunar_fx then
            inst.lunar_fx:Remove()
            inst.lunar_fx = nil
        end
    end

    inst:RemoveEventCallback("minhealth", OnHitMinHealthTransmutated)
end

local function OnAttackOtherTransmutated(inst, data)
    if data then
        local target = data.target

        if math.random() <= TUNING.BUNNYMAN_LUNA_TRANSMUTATED_SLOW_CHANCE then
            if target.components.locomotor then
                if target.lunar_bunnyman_slow_task then
                    target.lunar_bunnyman_slow_task:Cancel()
                    target.lunar_bunnyman_slow_task = nil
                else
                    target.components.locomotor:SetExternalSpeedMultiplier(inst, "lunar_bunnyman_attack", TUNING.BUNNYMAN_LUNA_TRANSMUTATED_SLOW)
                end

                target.lunar_bunnyman_slow_task = target:DoTaskInTime(TUNING.BUNNYMAN_LUNA_TRANSMUTATED_SLOW_DURATION, function(otherinst)
                    otherinst.components.locomotor:RemoveExternalSpeedMultiplier(inst, "lunar_bunnyman_attack")
                    otherinst.lunar_bunnyman_slow_task = nil
                end)
            end
        end
    end
end

local TryDetransmutation

local function OnLeaderChangedTransmutated(inst, data)
    if not inst.components.health:IsDead() then
        TryDetransmutation(inst, true)
    end
end

local function OnPlayerDespawn(inst, data)
    if data.userid ~= nil then
        if inst._lunarleader == data then
            inst.components.lunartransmutable:Detransmute()
        end
    else
        if inst._lunarleader == data.player then
            inst.components.lunartransmutable:Detransmute()
        end
    end
end

local function OnRemove(inst)
    if inst._lunarleader and inst._lunarleader.components.health then
        inst._lunarleader.components.health:DeltaLunarPenalty(-TUNING.BUNNYMAN_LUNA_TRANSMUTATION_COST / inst._lunarleader.components.health.maxhealth)
        inst._lunarleader = nil
    end
end

local function Transmute(inst, doer)
    if inst.transmutated then
        return
    end

    inst.transmutated = true

    inst.AnimState:SetBuild("luna_moon_manrabbit_build")

    if inst:HasTag("clothed") then
        SetClothesSymbols(inst, "luna_moon_manrabbit_clothes")
    end

    if inst:HasTag("adorned") then
        SetFlowerSymbol(inst, "luna_moon_manrabbit_flower")
    end

    UpdateHairstyle(inst)

    inst.Light:Enable(true)

    if inst.lunar_fx == nil then
        inst.lunar_fx = SpawnPrefab("bunnyman_luna_lunar_fx")
        inst.lunar_fx.entity:SetParent(inst.entity)
        inst.lunar_fx.Follower:FollowSymbol(inst.GUID, "manrabbit_head", 33, 60, 0, true)

        inst.lunar_fx.AnimState:SetBuild("lunarthrall_plant_front")
	    inst.lunar_fx.AnimState:PlayAnimation("wx78_lunar_affinity_fx_1", true)
		inst.lunar_fx.AnimState:SetFrame(math.random(inst.lunar_fx.AnimState:GetCurrentAnimationNumFrames()) - 1)
    end

    inst.components.hairgroomable:SetReward(TUNING.BUNNYMAN_LUNA_TRANSMUTATED_GROOM_REWARD)

    inst.components.follower.neverexpire = true
    inst.components.follower:SetLeader(doer)
    inst._lunarleader = doer

    if doer.components.health then
        doer.components.health:DeltaLunarPenalty(TUNING.BUNNYMAN_LUNA_TRANSMUTATION_COST / doer.components.health.maxhealth)
    end

    inst.components.health:SetMaxHealth(TUNING.BUNNYMAN_LUNA_TRANSMUTATED_HEALTH)
    inst.components.health.nofadeout = true
    inst.components.health:SetMinHealth(1)

    inst.components.locomotor.runspeed = TUNING.BUNNYMAN_LUNA_TRANSMUTATED_RUN_SPEED
    inst.components.locomotor.walkspeed = TUNING.BUNNYMAN_LUNA_TRANSMUTATED_WALK_SPEED

	inst.components.planardamage:SetBaseDamage(TUNING.BUNNYMAN_LUNA_TRANSMUTATED_LUNAR_DAMAGE)

    inst.components.combat:SetAttackPeriod(TUNING.BUNNYMAN_LUNA_TRANSMUTATED_ATTACK_PERIOD)

    inst:ListenForEvent("onattackother", OnAttackOtherTransmutated)
    inst:ListenForEvent("leaderchanged", OnLeaderChangedTransmutated)
    inst:ListenForEvent("ms_playerdespawn", inst.OnPlayerDespawn, TheWorld)
    inst:ListenForEvent("ms_playerdespawnanddelete", inst.OnPlayerDespawn, TheWorld)
    inst:ListenForEvent("ms_playerdespawnandmigrate", inst.OnPlayerDespawn, TheWorld)
    inst:ListenForEvent("minhealth", OnHitMinHealthTransmutated)
    inst:ListenForEvent("onremove", OnRemove)
end

local function Detransmute(inst)
    if not inst.transmutated then
        return
    end

    inst.transmutated = false

    inst.AnimState:SetBuild("luna_manrabbit_build")

    if inst:HasTag("clothed") then
        SetClothesSymbols(inst, "luna_manrabbit_clothes")
    end

    if inst:HasTag("adorned") then
        SetFlowerSymbol(inst, "luna_manrabbit_flower")
    else
        inst.components.follower.neverexpire = nil
        inst.components.follower:SetLeader(nil)
    end

    if inst._lunarleader and inst._lunarleader.components.health then
        inst._lunarleader.components.health:DeltaLunarPenalty(-TUNING.BUNNYMAN_LUNA_TRANSMUTATION_COST / inst._lunarleader.components.health.maxhealth)
        inst._lunarleader = nil
    end

    UpdateHairstyle(inst)

    inst.Light:Enable(false)

    if inst.lunar_fx then
        inst.lunar_fx:Remove()
        inst.lunar_fx = nil
    end

    inst.components.hairgroomable:SetReward(TUNING.BUNNYMAN_LUNA_GROOM_REWARD)

    inst.components.health:SetMaxHealth(TUNING.BUNNYMAN_LUNA_HEALTH)
    inst.components.health.nofadeout = false
    inst.components.health:SetMinHealth(nil)

    inst.components.locomotor.runspeed = TUNING.BUNNYMAN_LUNA_RUN_SPEED
    inst.components.locomotor.walkspeed = TUNING.BUNNYMAN_LUNA_WALK_SPEED

	inst.components.planardamage:SetBaseDamage(0)

    inst.components.combat:SetAttackPeriod(TUNING.BUNNYMAN_LUNA_ATTACK_PERIOD)

    inst:RemoveEventCallback("onattackother", OnAttackOtherTransmutated)
    inst:RemoveEventCallback("leaderchanged", OnLeaderChangedTransmutated)
    inst:RemoveEventCallback("ms_playerdespawn", inst.OnPlayerDespawn, TheWorld)
    inst:RemoveEventCallback("ms_playerdespawnanddelete", inst.OnPlayerDespawn, TheWorld)
    inst:RemoveEventCallback("ms_playerdespawnandmigrate", inst.OnPlayerDespawn, TheWorld)
    inst:RemoveEventCallback("minhealth", OnHitMinHealthTransmutated)
    inst:RemoveEventCallback("onremove", OnRemove)
end

TryDetransmutation = function(inst, forcetask)
    if forcetask or inst.components.combat:HasTarget() or inst.sg:HasStateTag("busy") then
        if inst.detransmute_task then
            inst.detransmute_task:Cancel()
            inst.detransmute_task = nil
        end

        inst.detransmute_task = inst:DoTaskInTime(1, function(inst)
            TryDetransmutation(inst)
        end)
    else
        if inst.detransmute_task then
            inst.detransmute_task:Cancel()
            inst.detransmute_task = nil
        end

        inst.components.lunartransmutable:Detransmute()
    end
end

local function OnSave(inst, data)
    data.hairstyle = inst.hairstyle

    if inst:HasTag("clothed") then
        data.clothed = true
    end
end

local function OnLoad(inst, data)
    if data then
        if data.hairstyle then
            inst.hairstyle = data.hairstyle
            UpdateHairstyle(inst)
        end

        local flower = inst.components.container:GetItemInSlot(1)
        if flower then
            inst.components.container:DropItem(flower)
        end

        if data.clothed then
            inst:Clothe()
        end
    end
end

local SCRAPBOOK_HIDE_LAYERS = { "hat", "ARM_carry", "HAIR_HAT" }
local DIET = { FOODTYPE.VEGGIE, FOODTYPE.RAW }

local brain = require("brains/bunnyman_lunabrain")
local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddDynamicShadow()
    inst.entity:AddLight()
    inst.entity:AddNetwork()

    MakeCharacterPhysics(inst, 50, 0.5)

    inst.DynamicShadow:SetSize(1.5, 0.75)
    inst.Transform:SetFourFaced()
    inst.Transform:SetScale(1.25, 1.25, 1.25)

    inst.AnimState:SetBank("manrabbit")
    inst.AnimState:SetBuild("luna_manrabbit_build")
    inst.AnimState:PlayAnimation("idle_loop", true)
    inst.AnimState:Hide("hat")
    inst.AnimState:Hide("ARM_carry")
    inst.AnimState:Hide("HAIR_HAT")

    inst.Light:SetFalloff(0.7)
    inst.Light:SetIntensity(0.5)
    inst.Light:SetRadius(0.5)
    inst.Light:SetColour(237/255, 237/255, 209/255)
    inst.Light:Enable(false)

    inst:AddTag("cavedweller")
    inst:AddTag("character")
    inst:AddTag("pig")
    inst:AddTag("manrabbit")
    inst:AddTag("scarytoprey")
    inst:AddTag("regular_bunnyman")
    inst:AddTag("bunnyman_luna")
    inst:AddTag("hairgroomable")
    inst:AddTag("canwearhat")
    inst:AddTag("no_container_store")
    inst:AddTag("trader")
    inst:AddTag("_named")

    inst:AddComponent("talker")
    inst.components.talker.fontsize = 24
    inst.components.talker.font = TALKINGFONT
    inst.components.talker.offset = Vector3(0, -500, 0)
    inst.components.talker:MakeChatter()

    inst:AddComponent("spawnfader")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        inst:DoTaskInTime(0, function()
            inst.replica.container:WidgetSetup("bunnyman_luna_container")
        end)

        return inst
    end

	inst.scrapbook_hide = SCRAPBOOK_HIDE_LAYERS

    inst:RemoveTag("_named")

    inst.components.talker.OnTalk = OnTalk

    inst:AddComponent("locomotor")
    inst.components.locomotor.runspeed = TUNING.BUNNYMAN_LUNA_RUN_SPEED
    inst.components.locomotor.walkspeed = TUNING.BUNNYMAN_LUNA_WALK_SPEED
    inst.components.locomotor:SetAllowPlatformHopping(true)

    inst:AddComponent("embarker")

    inst:AddComponent("drownable")

    inst:AddComponent("bloomer")

    inst:AddComponent("eater")
    inst.components.eater:SetDiet(DIET, DIET)
    local old_Eater_TestFood = inst.components.eater.TestFood
    inst.components.eater.TestFood = function(self, food, ...)
        if food and food:HasTag("earadorner") then
            return false
        end

        return old_Eater_TestFood(self, food, ...)
    end

    inst:AddComponent("combat")
    inst.components.combat:SetDefaultDamage(TUNING.BUNNYMAN_LUNA_DAMAGE)
    inst.components.combat:SetAttackPeriod(TUNING.BUNNYMAN_LUNA_ATTACK_PERIOD)
    inst.components.combat:SetKeepTargetFunction(NormalKeepTargetFn)
    inst.components.combat:SetRetargetFunction(3, NormalRetargetFn)
	inst.components.combat:SetHitArc(TUNING.DEFAULT_HIT_ARC)
    inst.components.combat.hiteffectsymbol = "manrabbit_torso"
    inst.components.combat.panic_thresh = TUNING.BUNNYMAN_LUNA_PANIC_THRESH
    inst.components.combat.GetBattleCryString = BattleCry
    inst.components.combat.GetGiveUpString = GiveUpString
    inst.components.combat:SetShouldAggroFn(ShouldAggro)

    inst:AddComponent("named")
    inst.components.named.possiblenames = STRINGS.BUNNYMANNAMES
    inst.components.named:PickNewName()

    inst:AddComponent("follower")
    inst.components.follower.maxfollowtime = TUNING.PIG_LOYALTY_MAXTIME
    -- inst.components.follower.keepdeadleader = nil
    -- inst.components.follower.keepleaderonattacked = nil
    local old_Follower_OnSave = inst.components.follower.OnSave
    inst.components.follower.OnSave = function(self, ...)
        local data = old_Follower_OnSave(self, ...)

        if data ~= nil and (self.inst:HasTag("adorned") or inst.transmutated) then
            data.cached_player_leader_userid = nil
            data.cached_player_leader_timeleft = nil
        end

        return data
    end
    
    inst:AddComponent("health")
    inst.components.health:SetMaxHealth(TUNING.BUNNYMAN_LUNA_HEALTH)
    inst.components.health:StartRegen(TUNING.BUNNYMAN_LUNA_HEALTH_REGEN_AMOUNT, TUNING.BUNNYMAN_LUNA_HEALTH_REGEN_PERIOD)

    inst:AddComponent("inventory")

    inst:AddComponent("container")
    inst.components.container:WidgetSetup("bunnyman_luna_container")
    inst.components.container.restrictedtag = "witch"
    inst.components.container.skipclosesnd = true
    inst.components.container.skipopensnd = true

    inst:AddComponent("lootdropper")
    inst.components.lootdropper:SetLootSetupFn(LootSetupFunction)

    inst:AddComponent("knownlocations")

	inst:AddComponent("timer")

    inst:AddComponent("trader")
    inst.components.trader:SetAcceptTest(ShouldAcceptItem)
    inst.components.trader.onaccept = OnGetItemFromPlayer
    inst.components.trader.onrefuse = OnRefuseItem
    inst.components.trader.deleteitemonaccept = false

    inst:AddComponent("sanityaura")
    inst.components.sanityaura.aurafn = CalcSanityAura

    inst:AddComponent("sleeper")
    inst.components.sleeper.watchlight = true
    inst.components.sleeper:SetResistance(2)
    inst.components.sleeper.sleeptestfn = LunaBunnymanSleepTest
    inst.components.sleeper.waketestfn = NocturnalWakeTest

    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = GetStatus
    
    inst:AddComponent("acidinfusible")
    inst.components.acidinfusible:SetFXLevel(2)
    inst.components.acidinfusible:SetMultipliers(TUNING.ACID_INFUSION_MULT.WEAKER)

	inst:AddComponent("planardamage")
	inst.components.planardamage:SetBaseDamage(0)

    inst:AddComponent("hairgroomable")
    inst.components.hairgroomable:SetReward(TUNING.BUNNYMAN_LUNA_GROOM_REWARD)
    inst.components.hairgroomable:SetRewardCooldown(TUNING.BUNNYMAN_LUNA_GROOM_COOLDOWN)
    inst.components.hairgroomable:SetOnGroomFn(OnGroom)

    inst:AddComponent("lunartransmutable")

    MakeMediumFreezableCharacter(inst, "manrabbit_torso")
    MakeMediumBurnableCharacter(inst, "manrabbit_torso")
    MakeHauntablePanic(inst)

    inst.transmutated = false
    inst.hairstyle = 1

    inst.Adorn = Adorn
    inst.RemoveAdornment = RemoveAdornment
    inst.Clothe = Clothe
    inst.RemoveClothes = RemoveClothes

    inst.Transmute = Transmute
    inst.Detransmute = Detransmute
    inst.TransmutatedRevive = TransmutatedRevive
    inst.TransmutatedExplosion = TransmutatedExplosion

    inst.OnPlayerDespawn = function(_, data) OnPlayerDespawn(inst, data) end

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad

    inst:ListenForEvent("attacked", OnAttacked)
    inst:ListenForEvent("newcombattarget", OnNewTarget)
    inst:ListenForEvent("equip", UpdateHairstyle)
    inst:ListenForEvent("unequip", UpdateHairstyle)
	inst:ListenForEvent("itemget", OnItemGet)
	inst:ListenForEvent("itemlose", OnItemLose)

    inst:SetBrain(brain)
    inst:SetStateGraph("SGbunnyman_luna")

    return inst
end

local function lunar_fx()
	local inst = CreateEntity()

	inst.entity:AddTransform()
	inst.entity:AddAnimState()
	inst.entity:AddFollower()
    inst.entity:AddNetwork()

	inst.Transform:SetFourFaced()

	inst.AnimState:SetBank("wx78_lunar_affinity_fx")
    inst.AnimState:SetScale(0.6, 0.6)

	inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
	inst.AnimState:SetMultColour(1, 1, 1, 0.2)
	inst.AnimState:SetLightOverride(0.1)

	inst:AddTag("DECOR")
	inst:AddTag("NOCLICK")
	inst:AddTag("FX")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

	inst.persists = false

	return inst
end

return Prefab("bunnyman_luna", fn, assets, prefabs),
    Prefab("bunnyman_luna_lunar_fx", lunar_fx, lunar_assets)