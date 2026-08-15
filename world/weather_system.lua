-- WeatherSystem Module
local WeatherSystem = {initialized = false}
function WeatherSystem.init() WeatherSystem.initialized = true _G.CheatUtils.info("WeatherSystem initialized") return true end
_G.CheatSystem.registerModule("WeatherSystem", WeatherSystem)
return WeatherSystem
