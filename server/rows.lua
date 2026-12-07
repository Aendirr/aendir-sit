local rows = json.decode(GetResourceKvpString('aendir_sit_rows') or '[]') or {}

local function save()
    SetResourceKvp('aendir_sit_rows', json.encode(rows))
    GlobalState.aendirSitRows = rows
end

local function allowed(src)
    return IsPlayerAceAllowed(src, Config.RowAce)
end

local function point(v)
    return type(v) == 'table' and tonumber(v.x) and tonumber(v.y) and tonumber(v.z) and { x = v.x + 0.0, y = v.y + 0.0, z = v.z + 0.0 } or nil
end

lib.callback.register('aendir-sit:rowAdd', function(src, data)
    if not allowed(src) or type(data) ~= 'table' then return false end
    local a, b = point(data.a), point(data.b)
    if not a or not b then return false end
    rows[#rows + 1] = { a = a, b = b, count = math.max(1, math.min(12, math.floor(tonumber(data.count) or 2))), heading = (tonumber(data.heading) or 0.0) % 360 }
    save()
    return true
end)

lib.callback.register('aendir-sit:rowRemove', function(src)
    if not allowed(src) then return false end
    local origin = GetEntityCoords(GetPlayerPed(src))
    for i, row in ipairs(rows) do
        local mid = vec3((row.a.x + row.b.x) / 2, (row.a.y + row.b.y) / 2, (row.a.z + row.b.z) / 2)
        if #(origin - mid) < 4.0 then
            table.remove(rows, i)
            save()
            return true
        end
    end
    return false
end)

GlobalState.aendirSitRows = rows
