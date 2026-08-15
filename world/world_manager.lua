-- WorldManager Module
local WorldManager = {initialized = false}
function WorldManager.init() WorldManager.initialized = true _G.CheatUtils.info("WorldManager initialized") return true end
_G.CheatSystem.registerModule("WorldManager", WorldManager)
return WorldManager
