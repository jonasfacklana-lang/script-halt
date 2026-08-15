-- AICore Module
local AICore = {initialized = false}
function AICore.init() AICore.initialized = true _G.CheatUtils.info("AICore initialized") return true end
_G.CheatSystem.registerModule("AICore", AICore)
return AICore
