-- PlayerTab Module
local PlayerTab = {initialized = false}
function PlayerTab.init() PlayerTab.initialized = true _G.CheatUtils.info("PlayerTab initialized") return true end
_G.CheatSystem.registerModule("PlayerTab", PlayerTab)
return PlayerTab
