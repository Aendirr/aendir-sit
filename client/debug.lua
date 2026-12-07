local function describe(entity)
    local model = GetEntityModel(entity)
    local min, max = GetModelDimensions(model)
    local size = max - min
    return ('model = %d, size = %.2f x %.2f x %.2f, heading = %.1f'):format(model, size.x, size.y, size.z, GetEntityHeading(entity))
end

RegisterCommand('sitdebug', function()
    local hit, entity, coords = lib.raycast.cam(1 | 16, 4, 10.0)
    if not hit then return lib.notify({ type = 'error', description = 'Nothing in front of you.' }) end
    local line
    if entity and entity ~= 0 and GetEntityType(entity) == 3 then
        line = describe(entity)
    else
        line = ('map geometry: coords = vec4(%.2f, %.2f, %.2f, %.1f)'):format(coords.x, coords.y, coords.z, GetEntityHeading(cache.ped))
    end
    print(('[aendir-sit] %s'):format(line))
    lib.notify({ type = 'inform', description = line, duration = 10000 })
end, false)
