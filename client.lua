ESX = nil
QBCore = nil
local isESX = false
local activeMission = nil
local deliveryBlip = nil
local hasVehicle = false
local currentJob = nil
local carryingProp = nil
local isCarrying = false

-- Framework detection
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

-- Spawn job vehicle
function SpawnJobVehicle(model)
    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)
    local vehicleHash = GetHashKey(model)

    RequestModel(vehicleHash)
    while not HasModelLoaded(vehicleHash) do Wait(100) end

    local vehicle = CreateVehicle(vehicleHash, coords.x+2, coords.y+2, coords.z, GetEntityHeading(playerPed), true, false)
    SetPedIntoVehicle(playerPed, vehicle, -1)
    hasVehicle = true
end

-- Start delivery mission
function StartDeliveryMission(job)
    currentJob = job
    local mission = job.locations[math.random(1,#job.locations)]
    activeMission = mission

    -- Create blip
    deliveryBlip = AddBlipForCoord(mission.dropoff)
    SetBlipSprite(deliveryBlip, 1)
    SetBlipColour(deliveryBlip, 5)
    BeginTextCommandSetBlipName("STRING")
    AddTextComponentString(job.label.." Dropoff")
    EndTextCommandSetBlipName(deliveryBlip)

    if isESX then
        ESX.ShowNotification("Delivery mission started! Go to the pickup location.")
    else
        QBCore.Functions.Notify("Delivery mission started! Go to the pickup location.", "success")
    end

    SetupOxTargets() -- initialize ox_target points
end

-- Package carry animations
function StartCarryingPackage()
    if isCarrying then return end
    local playerPed = PlayerPedId()
    local x, y, z = table.unpack(GetEntityCoords(playerPed))

    -- Load prop
    local prop = "prop_box_02b"
    RequestModel(GetHashKey(prop))
    while not HasModelLoaded(GetHashKey(prop)) do Wait(100) end

    carryingProp = CreateObject(GetHashKey(prop), x, y, z+0.2, true, true, true)
    AttachEntityToEntity(carryingProp, playerPed, GetPedBoneIndex(playerPed, 57005), 0.15, 0.0, 0.1, 0.0, 270.0, 0.0, true, true, false, true, 1, true)

    -- Play carry animation
    RequestAnimDict("anim@heists@box_carry@")
    while not HasAnimDictLoaded("anim@heists@box_carry@") do Wait(100) end
    TaskPlayAnim(playerPed, "anim@heists@box_carry@", "idle", 8.0, -8.0, -1, 50, 0, false, false, false)

    isCarrying = true
end

function StopCarryingPackage()
    local playerPed = PlayerPedId()
    ClearPedTasks(playerPed)
    if carryingProp then
        DeleteObject(carryingProp)
        carryingProp = nil
    end
    isCarrying = false
end

-- Mini-game for scanning/unloading
function ScanPackageMiniGame(callback)
    if isESX then
        ESX.ShowNotification("Scanning package...")
    else
        QBCore.Functions.Notify("Scanning package...", "primary")
    end
    local success = math.random(1, 100) > 20 -- 80% chance success
    Wait(2000) -- simulate scan time
    callback(success)
end

-- Complete delivery with scan mini-game
function CompleteDelivery()
    if activeMission and currentJob then
        ScanPackageMiniGame(function(success)
            if success then
                local reward = math.random(currentJob.reward.min, currentJob.reward.max)
                if isESX then
                    TriggerServerEvent('caleb-jobs:pay', reward)
                    ESX.ShowNotification("Delivery complete! You earned $"..reward)
                else
                    TriggerServerEvent('caleb-jobs:pay', reward)
                    QBCore.Functions.Notify("Delivery complete! You earned $"..reward, "success")
                end
                RemoveBlip(deliveryBlip)
                StopCarryingPackage()
                activeMission = nil
                currentJob = nil
            else
                if isESX then
                    ESX.ShowNotification("Scan failed! Try again.")
                else
                    QBCore.Functions.Notify("Scan failed! Try again.", "error")
                end
            end
        end)
    end
end

-- ox_target integration
function SetupOxTargets()
    if not exports.ox_target then return end
    Citizen.CreateThread(function()
        -- Pickup target
        exports.ox_target:addBoxZone({
            coords = activeMission.pickup,
            size = vec3(1.5, 1.5, 1.5),
            rotation = 0,
            debug = false,
            options = {
                {
                    name = 'pickup_package',
                    label = 'Pick up Package',
                    icon = 'fas fa-box',
                    onSelect = function()
                        if not isCarrying then
                            StartCarryingPackage()
                            if isESX then
                                ESX.ShowNotification("You picked up the package! Deliver it to the drop-off point.")
                            else
                                QBCore.Functions.Notify("You picked up the package! Deliver it to the drop-off point.", "success")
                            end
                        end
                    end
                }
            }
        })

        -- Drop-off target
        exports.ox_target:addBoxZone({
            coords = activeMission.dropoff,
            size = vec3(1.5, 1.5, 1.5),
            rotation = 0,
            debug = false,
            options = {
                {
                    name = 'dropoff_package',
                    label = 'Deliver Package',
                    icon = 'fas fa-check',
                    onSelect = function()
                        if isCarrying then
                            CompleteDelivery()
                        end
                    end
                }
            }
        })
    end)
end