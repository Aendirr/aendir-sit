Seat = { active = false }

local text = Config.Text

local function playLie(pos, heading)
    local lie = Config.Lie
    lib.requestAnimDict(lie.dict)
    TaskPlayAnimAdvanced(cache.ped, lie.dict, lie.clip, pos.x, pos.y, pos.z, 0.0, 0.0, heading, 8.0, 8.0, -1, 1, 1.0, false, false)
end

local function stillSeated(mode)
    if mode == 'lie' then return IsEntityPlayingAnim(cache.ped, Config.Lie.dict, Config.Lie.clip, 3) end
    return IsPedUsingAnyScenario(cache.ped)
end

function Seat.Stand()
    Seat.active = false
    lib.hideTextUI()
    ClearPedTasks(cache.ped)
    TriggerServerEvent('aendir-sit:server:release')
end

local function watch(mode)
    lib.showTextUI(text.standHint)
    local started = GetGameTimer()
    while Seat.active do
        Wait(0)
        if IsControlJustPressed(0, Config.StandKey) then return Seat.Stand() end
        if GetGameTimer() - started > 2000 and not stillSeated(mode) then return Seat.Stand() end
    end
end

function Seat.Take(places, mode, aim)
    if Seat.active or cache.vehicle then return end
    local origin = aim or GetEntityCoords(cache.ped)
    table.sort(places, function(a, b) return #(a.pos - origin) < #(b.pos - origin) end)
    local keys = {}
    for i, place in ipairs(places) do keys[i] = place.key end
    local picked = lib.callback.await('aendir-sit:claim', false, keys)
    if not picked then return lib.notify({ type = 'error', description = text.occupied }) end
    local place = places[picked]
    Seat.active = true
    if mode == 'lie' then
        playLie(place.pos, place.heading)
    else
        TaskStartScenarioAtPosition(cache.ped, Config.Scenario, place.pos.x, place.pos.y, place.pos.z, place.heading, 0, true, true)
    end
    CreateThread(function() watch(mode) end)
end

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() or not Seat.active then return end
    lib.hideTextUI()
    ClearPedTasks(cache.ped)
end)
