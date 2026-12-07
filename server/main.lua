local seats = {}
local owners = {}

local function release(src)
    local key = owners[src]
    if key and seats[key] == src then seats[key] = nil end
    owners[src] = nil
end

lib.callback.register('aendir-sit:claim', function(src, keys)
    if type(keys) ~= 'table' then return false end
    release(src)
    for index, key in ipairs(keys) do
        if type(key) == 'string' and not seats[key] then
            seats[key] = src
            owners[src] = key
            return index
        end
    end
    return false
end)

RegisterNetEvent('aendir-sit:server:release', function()
    release(source)
end)

AddEventHandler('playerDropped', function()
    release(source)
end)
