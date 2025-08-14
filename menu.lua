RegisterNetEvent('caleb-jobs:openMenu')
AddEventHandler('caleb-jobs:openMenu', function()
    local elements = {}
    for k,v in pairs(Config.Jobs) do
        table.insert(elements, {label = v.label, value = k})
    end

    if Config.Framework == 'esx' then
        ESX.UI.Menu.CloseAll()
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'delivery_menu', {
            title = 'Select Delivery Job',
            align = 'top-left',
            elements = elements
        }, function(data, menu)
            local job = Config.Jobs[data.current.value]
            SpawnJobVehicle(job.vehicle)
            StartDeliveryMission(job)
            menu.close()
        end, function(data, menu)
            menu.close()
        end)
    else
        QBCore.UI.Menu.CloseAll()
        QBCore.UI.Menu.Open('default', GetCurrentResourceName(), 'delivery_menu', {
            title = 'Select Delivery Job',
            align = 'top-left',
            elements = elements
        }, function(data, menu)
            local job = Config.Jobs[data.current.value]
            SpawnJobVehicle(job.vehicle)
            StartDeliveryMission(job)
            menu.close()
        end, function(data, menu)
            menu.close()
        end)
    end
end)