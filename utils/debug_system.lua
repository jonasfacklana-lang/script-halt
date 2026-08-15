-- DebugSystem Module
local DebugSystem = {initialized = false}
function DebugSystem.init() DebugSystem.initialized = true _G.CheatUtils.info("DebugSystem initialized") return true end
_G.CheatSystem.registerModule("DebugSystem", DebugSystem)
return DebugSystem
