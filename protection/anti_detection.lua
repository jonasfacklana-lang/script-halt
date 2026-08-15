-- AntiDetection Module
local AntiDetection = {initialized = false}
function AntiDetection.init() AntiDetection.initialized = true _G.CheatUtils.info("AntiDetection initialized") return true end
_G.CheatSystem.registerModule("AntiDetection", AntiDetection)
return AntiDetection
