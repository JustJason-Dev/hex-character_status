local uiOpen = false

local function notify(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end

local function setUiFocus(state)
    uiOpen = state
    SetNuiFocus(state, state)
    SendNUIMessage({ action = state and 'openEditor' or 'closeEditor' })
end

local function setViewerFocus(state)
    uiOpen = state
    SetNuiFocus(state, state)
end

RegisterCommand('setstatus', function()
    setUiFocus(true)
end, false)

RegisterCommand('clearstatus', function()
    TriggerServerEvent('character_status:clear')
end, false)

RegisterNUICallback('saveStatus', function(data, cb)
    local status = tostring(data.status or '')
    TriggerServerEvent('character_status:set', status)
    setUiFocus(false)
    cb({ ok = true })
end)

RegisterNUICallback('close', function(_, cb)
    setUiFocus(false)
    cb({ ok = true })
end)

RegisterNetEvent('character_status:notify', function(message)
    notify(message)
end)

RegisterNUICallback('dismissStatus', function(_, cb)
    setViewerFocus(false)
    cb({ ok = true })
end)

RegisterNetEvent('character_status:show', function(name, status)
    setViewerFocus(true)
    SendNUIMessage({
        action = 'showStatus',
        name = name or 'Unknown',
        status = status or ''
    })
end)

RegisterNetEvent('character_status:empty', function(name)
    setViewerFocus(true)
    SendNUIMessage({
        action = 'showStatus',
        name = name or 'Unknown',
        status = 'This character has not set a status.'
    })
end)

-- ox_target interaction: no E-key prompt or camera raycast is used.
CreateThread(function()
    exports.ox_target:addGlobalPlayer({
        {
            name = 'character_status_read',
            icon = 'fa-solid fa-address-card',
            label = 'Read Character Status',
            distance = Config.InteractionDistance,
            canInteract = function(entity, distance)
                return not uiOpen
                    and entity ~= PlayerPedId()
                    and DoesEntityExist(entity)
                    and IsPedAPlayer(entity)
                    and distance <= Config.InteractionDistance
            end,
            onSelect = function(data)
                local playerIndex = NetworkGetPlayerIndexFromPed(data.entity)
                if playerIndex == -1 then return end

                local targetServerId = GetPlayerServerId(playerIndex)
                if targetServerId and targetServerId > 0 then
                    TriggerServerEvent('character_status:request', targetServerId)
                end
            end
        }
    })
end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        SetNuiFocus(false, false)
        exports.ox_target:removeGlobalPlayer('character_status_read')
    end
end)
