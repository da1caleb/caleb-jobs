Config = {}
Config.Framework = 'esx' -- change to 'qbcore' if using QBCore

-- Delivery Jobs
Config.Jobs = {
    ['parcel'] = {
        label = "Parcel Delivery",
        vehicle = 'sultan',
        reward = {min = 100, max = 200},
        locations = {
            {pickup = vector3(-46.5, -1750.3, 29.4), dropoff = vector3(113.2, -1083.6, 29.2)},
            {pickup = vector3(25.1, -1347.2, 29.5), dropoff = vector3(-303.2, -829.8, 32.4)},
            {pickup = vector3(-701.4, -914.5, 19.2), dropoff = vector3(-157.2, -306.5, 38.7)},
        }
    },
    ['grocery'] = {
        label = "Grocery Delivery",
        vehicle = 'baller',
        reward = {min = 200, max = 350},
        locations = {
            {pickup = vector3(201.2, -1641.5, 29.6), dropoff = vector3(620.3, -733.2, 24.9)},
            {pickup = vector3(-452.6, -1735.5, 18.3), dropoff = vector3(-620.2, -237.8, 37.1)},
        }
    },
    ['restaurant'] = {
        label = "Restaurant Delivery",
        vehicle = 'faggio2',
        reward = {min = 150, max = 300},
        locations = {
            {pickup = vector3(82.7, -1562.3, 29.5), dropoff = vector3(215.2, -810.1, 30.7)},
            {pickup = vector3(-112.5, -1242.7, 28.3), dropoff = vector3(-849.2, -235.1, 39.4)},
        }
    },
    ['express'] = {
        label = "Express Parcel Delivery",
        vehicle = 'sultanrs',
        reward = {min = 250, max = 400},
        locations = {
            {pickup = vector3(452.6, -600.7, 28.5), dropoff = vector3(139.2, -309.5, 43.0)},
        }
    },
    ['construction'] = {
        label = "Construction Site Delivery",
        vehicle = 'boxville',
        reward = {min = 300, max = 500},
        locations = {
            {pickup = vector3(-324.5, -1542.6, 30.0), dropoff = vector3(-503.0, -206.0, 35.0)},
            {pickup = vector3(381.4, -228.5, 58.0), dropoff = vector3(-503.0, -206.0, 35.0)},
        }
    }
}

-- Uniform (GTA default)
Config.Uniform = {
    male = {shirt_1 = 15, torso_1 = 5},
    female = {shirt_1 = 15, torso_1 = 5}
}