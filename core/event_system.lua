-- EventSystem Module
local EventSystem = {initialized = false}
function EventSystem.init() EventSystem.initialized = true _G.CheatUtils.info("EventSystem initialized") return true end
_G.CheatSystem.registerModule("EventSystem", EventSystem)
return EventSystem
