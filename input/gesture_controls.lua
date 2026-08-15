-- GestureControls Module
local GestureControls = {initialized = false}
function GestureControls.init() GestureControls.initialized = true _G.CheatUtils.info("GestureControls initialized") return true end
_G.CheatSystem.registerModule("GestureControls", GestureControls)
return GestureControls
