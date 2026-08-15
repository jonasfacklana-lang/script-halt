-- UIFramework Module
local UIFramework = {initialized = false}
function UIFramework.init() UIFramework.initialized = true _G.CheatUtils.info("UIFramework initialized") return true end
_G.CheatSystem.registerModule("UIFramework", UIFramework)
return UIFramework
