local containers = require("containers")

containers.params.bunnyman_luna_toolshed = {
    widget = {
        slotpos = {
            _G.Vector3(0,   32 + 4,  0),
            _G.Vector3(0, -(32 + 4), 0),
        },
        slotbg = {
            { image = "inv_slot_twigs.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_carrot.tex", atlas = "images/inv_slot_carrot.xml" },
        },
        animbank = "ui_chest_1x2",
        animbuild = "ui_chest_1x2",
        pos = _G.Vector3(200, 0, 0),
        side_align_tip = 100,
        opensound = "meta4/mermery/open",
        closesound = "meta4/mermery/close"
    },
    usespecificslotsforitems = true,
    type = "cooker"
}

function containers.params.bunnyman_luna_toolshed.itemtestfn(container, item, slot)
    return not container.inst:HasTag("burnt") and (
        (slot == 1 and item.prefab == "twigs") or
        (slot == 2 and item.prefab == "carrot") or
        (slot == nil and (item.prefab == "twigs" or item.prefab == "carrot"))
    )
end

containers.params.bunnyman_luna_container = {
    widget = {
        slotpos = {
            _G.Vector3(0,   32 + 4,  0),
            _G.Vector3(0, -(32 + 4), 0),
        },
        slotbg = {
            { image = "inv_slot_twigs.tex", atlas = "images/hud2.xml" },
            { image = "inv_slot_carrot.tex", atlas = "images/inv_slot_carrot.xml" },
        },
        animbank = "ui_chest_1x2",
        animbuild = "ui_chest_1x2",
        pos = _G.Vector3(200, 0, 0),
        side_align_tip = 100
    },
    acceptsstacks = false,
    usespecificslotsforitems = true,
    type = "cooker"
}

function containers.params.bunnyman_luna_container.itemtestfn(container, item, slot)
    local isdead = _G.TheWorld.ismastersim and container.inst.components.health:IsDead() or container.inst.replica.health:IsDead()

    return not isdead and (
        (slot == 1 and item:HasTag("earadorner")) or
        (slot == 2 and item:HasTag("bunnyman_clothes")) or
        (slot == nil and (item:HasTag("earadorner") or item:HasTag("bunnyman_clothes")))
    )
end