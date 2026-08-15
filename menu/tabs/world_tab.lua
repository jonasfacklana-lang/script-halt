-- WorldTab Module
local WorldTab = {initialized = false}
function WorldTab.init() WorldTab.initialized = true _G.CheatUtils.info("WorldTab initialized") return true end
_G.CheatSystem.registerModule("WorldTab", WorldTab)
return WorldTab
