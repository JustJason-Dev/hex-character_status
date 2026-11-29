local statuses = {}

local function trim(value)
    return (value:gsub('^%s*(.-)%s*$', '%1'))
end

RegisterNetEvent('character_status:set', function(rawStatus)
    local src = source
    if type(rawStatus) ~= 'string' then return end

    local status = trim(rawStatus)
    if #status > Config.MaxStatusLength then
        status = status:sub(1, Config.MaxStatusLength)
    end

    if status == '' then
        statuses[src] = nil
        TriggerClientEvent('character_status:notify', src, 'Your character status has been cleared.')
        return
    end

    statuses[src] = status
    TriggerClientEvent('character_status:notify', src, 'Your character status has been updated.')
end)

RegisterNetEvent('character_status:clear', function()
    local src = source
    statuses[src] = nil
    TriggerClientEvent('character_status:notify', src, 'Your character status has been cleared.')
end)

RegisterNetEvent('character_status:request', function(targetId)
    local src = source
    targetId = tonumber(targetId)

    if not targetId or targetId == src or not GetPlayerName(targetId) then
        return
    end

    local requesterPed = GetPlayerPed(src)
    local targetPed = GetPlayerPed(targetId)
    if requesterPed == 0 or targetPed == 0 then return end

    local requesterCoords = GetEntityCoords(requesterPed)
    local targetCoords = GetEntityCoords(targetPed)
    if #(requesterCoords - targetCoords) > (Config.InteractionDistance + 0.75) then
        TriggerClientEvent('character_status:notify', src, 'You are too far away to read that status.')
        return
    end

    local characterName = GetPlayerName(targetId) or ('Player ' .. targetId)
    local status = statuses[targetId]

    if status and status ~= '' then
        TriggerClientEvent('character_status:show', src, characterName, status)
    else
        TriggerClientEvent('character_status:empty', src, characterName)
    end
end)

AddEventHandler('playerDropped', function()
    statuses[source] = nil
end)
