local text = Config.Text
local kinds = {}
local groups = { Benches = 'bench', Chairs = 'chair', OfficeChairs = 'office', Beds = 'bed' }

local function modelHash(model)
    return type(model) == 'number' and model or joaat(model)
end

for list, kind in pairs(groups) do
    for _, model in ipairs(Config[list] or {}) do kinds[modelHash(model)] = kind end
end

local overrides = {}
for model, values in pairs(Config.Overrides) do overrides[modelHash(model)] = values end

local function settings(model)
    local kind = kinds[model] or 'chair'
    local merged = {}
    for key, value in pairs(Config.Defaults[kind]) do merged[key] = value end
    for key, value in pairs(overrides[model] or {}) do merged[key] = value end
    return merged, kind
end

local function seatCount(kind, cfg, length)
    if cfg.seats then return cfg.seats end
    if kind ~= 'bench' then return 1 end
    return math.max(1, math.min(Config.MaxSeats, math.floor(length / Config.SeatWidth + 0.25)))
end

local function places(entity)
    local model = GetEntityModel(entity)
    local cfg, kind = settings(model)
    local min, max = GetModelDimensions(model)
    local long = kind == 'bench' or kind == 'bed'
    local alongY = cfg.axis == 'y' or (cfg.axis == nil and long and (max.y - min.y) > (max.x - min.x) * 1.3)
    local length = alongY and (max.y - min.y) or (max.x - min.x)
    local count = seatCount(kind, cfg, length)
    local start = (alongY and min.y or min.x) + length / count / 2
    local turn = kind == 'bed' and (alongY and 0.0 or 90.0) or (alongY and -90.0 or 0.0)
    local heading = (GetEntityHeading(entity) + cfg.heading + turn) % 360
    local c = GetEntityCoords(entity)
    local list = {}
    for i = 1, count do
        local along = start + (i - 1) * length / count
        local offset = alongY and vec3(cfg.forward, along, min.z + cfg.height) or vec3(along, cfg.forward, min.z + cfg.height)
        local key = ('%d:%.1f:%.1f:%.1f:%d'):format(model, c.x, c.y, c.z, i)
        list[i] = { key = key, pos = GetOffsetFromEntityInWorldCoords(entity, offset.x, offset.y, offset.z), heading = heading }
    end
    return list, kind
end

local function use(entity)
    local list, kind = places(entity)
    Seat.Take(list, kind == 'bed' and 'lie' or 'sit')
end

local function addModels(list, label, icon)
    if not list or #list == 0 then return end
    exports.ox_target:addModel(list, {
        { name = 'aendir_sit_' .. label, icon = icon, label = text[label], distance = Config.Distance, onSelect = function(data) use(data.entity) end },
    })
end

addModels(Config.Benches, 'sit', 'fa-solid fa-chair')
addModels(Config.Chairs, 'sit', 'fa-solid fa-chair')
addModels(Config.OfficeChairs, 'sit', 'fa-solid fa-chair')
addModels(Config.Beds, 'lie', 'fa-solid fa-bed')
