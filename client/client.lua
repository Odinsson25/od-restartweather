AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        if not Config.WeatherSystem then
            print("No weather system set in config.lua!")
            StopResource(GetCurrentResourceName())
        end
    end
end)
