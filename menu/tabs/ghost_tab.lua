-- GhostTab Module
local GhostTab = {initialized = false}
function GhostTab.init() GhostTab.initialized = true _G.CheatUtils.info("GhostTab initialized") return true end
_G.CheatSystem.registerModule("GhostTab", GhostTab)
return GhostTab
