Config = {}

Config.Debug = false
Config.Delay = 5 * 1000
Config.WeatherTypes = {
    [1] = {
        timeBeforeRestart = 30, -- 30 minutes
        time = {
            hours = 21,
            minutes = 0
        },

        type = "foggy",

        blackout = false

    },

    [2] = {
        timeBeforeRestart = 15, -- 15 minutes

        time = false,

        type = "rain",

        blackout = false
    }, -- Level 2: 2 minutes by default.

    [3] = {
        timeBeforeRestart = 10, -- 10 minutes

        time = false,

        type = "thunder",

        blackout = false

    } -- Level 3: 1 minutes by default.
}

Config.WeatherSystem = 'qb-weathersync' -- 'qb-weathersync'
Config.TimeSystem = 'qb-weathersync' -- 'qb-weathersync'

-- DOCS

-- Debug:
-- Enable (true) or disable (false) debug logs.

-- Delay:
-- Delay between server restart popup and weather change in miliseconds. 
-- Reccomended: 2 * 1000
-- To disable wait, set value to false

-- Time Change:
-- To disable time change, set time = false
-- To set a time, set time = { hours = 21, minutes = 00 }

-- Type:
-- The weather type you want the weather to change to, for example:
-- type = 'rain'
-- type = 'clear'

-- Blackout:
-- If supported by your weather script, a blackout can occur. 
-- Setting to false will not change the blackout state.

-- WeatherSystem:
-- Your weather resource

-- TimeSystem:
-- Your time resource
