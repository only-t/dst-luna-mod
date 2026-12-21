local TEXTURE = "fx/animsmoke.tex"
local SHADER = "shaders/vfx_particle.ksh"

local COLOUR_ENVELOPE_NAME = "rabbithouse_smoke_colour_envelope"
local SCALE_ENVELOPE_NAME = "rabbithouse_smoke_scale_envelope"

local assets = {
    Asset("IMAGE", TEXTURE),
    Asset("SHADER", SHADER)
}

local function IntColour(r, g, b, a)
    return { r / 255, g / 255, b / 255, a / 255 }
end

local function InitEnvelope()
    EnvelopeManager:AddColourEnvelope(
        COLOUR_ENVELOPE_NAME,
        {
            { 0,   IntColour(36, 38, 38, 10) },
            { 0.2, IntColour(57, 60, 61, 170) },
            { 0.4, IntColour(67, 70, 71, 230) },
            { 1,   IntColour(53, 53, 53, 10) }
        }
    )

    local smoke_max_scale = 0.25
    EnvelopeManager:AddVector2Envelope(
        SCALE_ENVELOPE_NAME,
        {
            { 0,    { smoke_max_scale * 0.4,  smoke_max_scale * 0.4 } },
            { 0.33, { smoke_max_scale * 0.5,  smoke_max_scale * 0.5 } },
            { 0.66, { smoke_max_scale * 0.6,  smoke_max_scale * 0.6 } },
            { 1,    { smoke_max_scale * 0.85, smoke_max_scale * 0.85 } }
        }
    )

    InitEnvelope = nil
    IntColour = nil
end

local SMOKE_MAX_LIFETIME = 2.2

local function emit_smoke_fn(effect, sphere_emitter)
    local vx, vy, vz = 0.008 * UnitRand(), 0.045, 0.008 * UnitRand()
    local lifetime = SMOKE_MAX_LIFETIME * (0.9 + UnitRand() * 0.1)
    local px, py, pz = sphere_emitter()
    local ang_vel = UnitRand() * 4
    effect:AddRotatingParticleUV(
        0,
        lifetime,   -- lifetime
        px, py, pz, -- position
        vx, vy, vz, -- velocity
        0, ang_vel, -- angle, angular_velocity
        0, 0        -- uv offset
    )
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddNetwork()
    
    inst:AddTag("FX")

    inst.entity:SetPristine()
    
    inst.persists = false

    if TheNet:IsDedicated() then
        return inst
    end
    
    if InitEnvelope then
        InitEnvelope()
    end

    local effect = inst.entity:AddVFXEffect()
    effect:InitEmitters(1)

    effect:SetRenderResources(0, resolvefilepath(TEXTURE), resolvefilepath(SHADER))
    effect:SetUVFrameSize(0, 1, 1)
    effect:SetMaxNumParticles(0, 64)
    effect:SetRotationStatus(0, true)
    effect:SetMaxLifetime(0, SMOKE_MAX_LIFETIME)
    effect:SetColourEnvelope(0, COLOUR_ENVELOPE_NAME)
    effect:SetScaleEnvelope(0, SCALE_ENVELOPE_NAME)
    effect:SetBlendMode(0, BLENDMODE.Premultiplied)
    effect:SetSortOrder(0, 0)
    effect:SetSortOffset(0, 1)
    effect:SetRadius(0, 2)
    effect:EnableBloomPass(0, true)

    local smoke_desired_pps = 20
    local smoke_particles_per_tick = smoke_desired_pps * TheSim:GetTickTime()

    inst.smoke_num_particles_to_emit = 0

    local sphere_emitter = CreateSphereEmitter(0.1)

    EmitterManager:AddEmitter(inst, nil, function()
        while inst.smoke_num_particles_to_emit > 1 do
            if TUNING.ENABLE_LUNA_RABBITHOUSE_SMOKE then
                emit_smoke_fn(effect, sphere_emitter)
            end
            
            inst.smoke_num_particles_to_emit = inst.smoke_num_particles_to_emit - 1
        end
        inst.smoke_num_particles_to_emit = inst.smoke_num_particles_to_emit + smoke_particles_per_tick
    end)

    return inst
end

return Prefab("rabbithouse_luna_smoke", fn, assets)