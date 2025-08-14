ESX = nil
QBCore = nil
local isESX = false

Citizen.CreateThread(function()
    if Config.Framework == 'esx' then
        isESX = true
        while ESX == nil do
            TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
            Citizen.Wait(100)
        end
    else
        QBCore = exports['qb-core']:GetCoreObject()
    end
end)

-- Pay the player after successful delivery
RegisterNetEvent('caleb-jobs:pay')
AddEventHandler('caleb-jobs:pay', function(amount)
    local src = source
    if isESX then
        local xPlayer = ESX.GetPlayerFromId(src)
        xPlayer.addMoney(amount)
    else
        local Player = QBCore.Functions.GetPlayer(src)
        Player.Functions.AddMoney('cash', amount)
    end
end)