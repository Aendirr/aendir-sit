local text = Config.Text
local zones = {}
local pending

local function places(index, row)
    local a, b = vec3(row.a.x, row.a.y, row.a.z), vec3(row.b.x, row.b.y, row.b.z)
    local list = {}
    for i = 1, row.count do
        local t = row.count == 1 and 0.5 or (i - 1) / (row.count - 1)
        list[i] = { key = ('row:%d:%d'):format(index, i), pos = a + (b - a) * t + vec3(0.0, 0.0, Config.RowHeight), heading = row.heading }
    end
    return list
end

local function addRow(index, row)
    local a, b = vec3(row.a.x, row.a.y, row.a.z), vec3(row.b.x, row.b.y, row.b.z)
    local d = b - a
    return exports.ox_target:addBoxZone({
        coords = (a + b) / 2, size = vec3(#d + Config.SeatWidth, 0.9, 1.0),
        rotation = math.deg(math.atan(d.y, d.x)),
        options = { {
            name = ('aendir_sit_row_%d'):format(index), icon = 'fa-solid fa-chair', label = text.sit, distance = Config.Distance + 0.5,
            onSelect = function(data) Seat.Take(places(index, row), 'sit', data.coords) end,
        } },
    })
end

local function build(rows)
    for _, zone in ipairs(zones) do exports.ox_target:removeZone(zone) end
    zones = {}
    for index, row in ipairs(rows or {}) do zones[#zones + 1] = addRow(index, row) end
end

AddStateBagChangeHandler('aendirSitRows', 'global', function(_, _, value) build(value) end)

CreateThread(function()
    Wait(1000)
    build(GlobalState.aendirSitRows)
end)

local function aim()
    local hit, _, coords = lib.raycast.cam(1 | 16, 4, 10.0)
    return hit and coords or nil
end

local function finish(count)
    local b = aim()
    if not b then return lib.notify({ type = 'error', description = text.rowAim }) end
    local d = b - pending
    local n = vec3(-d.y, d.x, 0.0)
    local rel = GetEntityCoords(cache.ped).xy - ((pending + b) / 2).xy
    if #(rel - n.xy) > #(rel + n.xy) then n = -n end
    local heading = (math.deg(math.atan(n.y, n.x)) - 90.0) % 360
    local ok = lib.callback.await('aendir-sit:rowAdd', false, { a = pending, b = b, count = count, heading = heading })
    pending = nil
    lib.notify({ type = ok and 'success' or 'error', description = ok and text.rowSaved or text.rowDenied })
end

RegisterCommand('sitrow', function(_, args)
    if args[1] == 'remove' then
        local ok = lib.callback.await('aendir-sit:rowRemove', false)
        return lib.notify({ type = ok and 'success' or 'error', description = ok and text.rowRemoved or text.rowDenied })
    end
    if not pending then
        pending = aim()
        return lib.notify({ type = pending and 'inform' or 'error', description = pending and text.rowFirst or text.rowAim })
    end
    finish(math.max(1, math.min(12, tonumber(args[1]) or 2)))
end, false)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, zone in ipairs(zones) do exports.ox_target:removeZone(zone) end
end)
