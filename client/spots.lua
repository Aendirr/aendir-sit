local text = Config.Text

local function spotPlaces(index, spot)
    local c = spot.coords
    local h = math.rad(c.w)
    local right = vec3(math.cos(h), math.sin(h), 0.0)
    local count = spot.kind == 'bed' and 1 or (spot.seats or 1)
    local length = spot.length or Config.SeatWidth * count
    local heading = spot.kind == 'bed' and (c.w + 90.0) % 360 or c.w
    local list = {}
    for i = 1, count do
        local along = -length / 2 + length / count * (i - 0.5)
        list[i] = { key = ('spot:%d:%d'):format(index, i), pos = c.xyz + right * along, heading = heading }
    end
    return list
end

local function addSpot(index, spot)
    local lie = spot.kind == 'bed'
    exports.ox_target:addBoxZone({
        coords = spot.coords.xyz,
        size = vec3(spot.length or 1.0, spot.depth or 0.8, 0.8),
        rotation = spot.coords.w,
        options = {
            {
                name = ('aendir_sit_spot_%d'):format(index),
                icon = lie and 'fa-solid fa-bed' or 'fa-solid fa-chair',
                label = lie and text.lie or text.sit,
                distance = Config.Distance + 0.5,
                onSelect = function() Seat.Take(spotPlaces(index, spot), lie and 'lie' or 'sit') end,
            },
        },
    })
end

for index, spot in ipairs(Config.Spots or {}) do addSpot(index, spot) end
