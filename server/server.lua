local currentWeather = 0

-- Level 1
AddEventHandler('txAdmin:events:scheduledRestart', function(eventData)
    if Config.Delay then
        Wait(Config.Delay)
    end

    if eventData.secondsRemaining == Config.WeatherTypes[1].timeBeforeRestart * 60 then
        currentWeather = 1

        if Config.WeatherSystem == 'qb-weathersync' then
            if currentWeather == 0 then
                exports["qb-weathersync"]:setWeather('clear')
                return
            end

            local wsu = exports["qb-weathersync"]:setWeather(Config.WeatherTypes[currentWeather].type)
            if wsu then
                if Config.Debug then
                    print("Weather level " .. currentWeather .. " has been loaded, " ..
                              Config.WeatherTypes[currentWeather].type)
                end
            end

            if Config.WeatherTypes[currentWeather].blackout then
                exports["qb-weathersync"]:setBlackout(true);
            end
        end
        if Config.TimeSystem == 'qb-weathersync' then
            if Config.WeatherTypes[currentWeather].time then
                exports["qb-weathersync"]:setTime(Config.WeatherTypes[currentWeather].time.hours,
                    Config.WeatherTypes[currentWeather].time.minutes)
            end
        end
        return
    end
end)

-- Level 2
AddEventHandler('txAdmin:events:scheduledRestart', function(eventData)
    if Config.Delay then
        Wait(Config.Delay)
    end
    if eventData.secondsRemaining == Config.WeatherTypes[2].timeBeforeRestart * 60 then
        currentWeather = 2

        if Config.WeatherSystem == 'qb-weathersync' then
            if currentWeather == 0 then
                exports["qb-weathersync"]:setWeather('clear')
                return
            end

            local wsu = exports["qb-weathersync"]:setWeather(Config.WeatherTypes[currentWeather].type)
            if wsu then
                if Config.Debug then
                    print("Weather level " .. currentWeather .. " has been loaded, " ..
                              Config.WeatherTypes[currentWeather].type)
                end
            end

            if Config.WeatherTypes[currentWeather].blackout then
                exports["qb-weathersync"]:setBlackout(true);
            end
        end
        if Config.TimeSystem == 'qb-weathersync' then
            if Config.WeatherTypes[currentWeather].time then
                exports["qb-weathersync"]:setTime(Config.WeatherTypes[currentWeather].time.hours,
                    Config.WeatherTypes[currentWeather].time.minutes)
            end
        end
        return

    end
end)

-- Level 3
AddEventHandler('txAdmin:events:scheduledRestart', function(eventData)
    if Config.Delay then
        Wait(Config.Delay)
    end
    if eventData.secondsRemaining == Config.WeatherTypes[3].timeBeforeRestart * 60 then
        currentWeather = 3

        if Config.WeatherSystem == 'qb-weathersync' then
            if currentWeather == 0 then
                exports["qb-weathersync"]:setWeather('clear')
                return
            end

            local wsu = exports["qb-weathersync"]:setWeather(Config.WeatherTypes[currentWeather].type)
            if wsu then
                if Config.Debug then
                    print("Weather level " .. currentWeather .. " has been loaded, " ..
                              Config.WeatherTypes[currentWeather].type)
                end
            end

            if Config.WeatherTypes[currentWeather].blackout then
                exports["qb-weathersync"]:setBlackout(true);
            end
        end
        if Config.TimeSystem == 'qb-weathersync' then
            if Config.WeatherTypes[currentWeather].time then
                exports["qb-weathersync"]:setTime(Config.WeatherTypes[currentWeather].time.hours,
                    Config.WeatherTypes[currentWeather].time.minutes)
            end
        end
        return

    end
end)

AddEventHandler('txAdmin:events:skippedNextScheduledRestart', function(eventData)
    if Config.Delay then
        Wait(Config.Delay)
    end

    currentWeather = 0
    local wsu = exports["qb-weathersync"]:setWeather('clear')
    if wsu then
        if Config.Debug then
            print("Clear weather has been loaded since server restart was cancelled.")
        end
    end

end)

-- Frameworks initializer
local function hasResource(name)
    return GetResourceState(name):find('start') ~= nil
end

local core = (hasResource('es_extended') and 'esx') or (hasResource('qb-core') and 'qb') or ''
if core ~= 'esx' and core ~= 'qb' then
    print(
        "[^OD] ^0Framework like qb-core / es_extended not found, syncing with newly joined players will not be available.")
    return
end

-- if core == "esx" then
--     AddEventHandler('esx:playerLoaded', function(playerId)
--         SyncWeather(false, playerId)
--     end)
-- elseif core == "qb" then
--     AddEventHandler('QBCore:Server:PlayerLoaded', function(Player)
--         SyncWeather(false, Player.PlayerData.source)
--     end)
-- end

