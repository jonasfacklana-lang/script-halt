-- ESPTab Module
local ESPTab = {initialized = false}
function ESPTab.init() ESPTab.initialized = true _G.CheatUtils.info("ESPTab initialized") return true end
_G.CheatSystem.registerModule("ESPTab", ESPTab)
return ESPTab
