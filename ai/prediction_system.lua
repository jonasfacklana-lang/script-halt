-- PredictionSystem Module
local PredictionSystem = {initialized = false}
function PredictionSystem.init() PredictionSystem.initialized = true _G.CheatUtils.info("PredictionSystem initialized") return true end
_G.CheatSystem.registerModule("PredictionSystem", PredictionSystem)
return PredictionSystem
