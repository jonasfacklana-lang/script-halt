-- AITab Module
local AITab = {initialized = false}
function AITab.init() AITab.initialized = true _G.CheatUtils.info("AITab initialized") return true end
_G.CheatSystem.registerModule("AITab", AITab)
return AITab
