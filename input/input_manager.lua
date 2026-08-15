-- InputManager Module
local InputManager = {initialized = false}
function InputManager.init() InputManager.initialized = true _G.CheatUtils.info("InputManager initialized") return true end
_G.CheatSystem.registerModule("InputManager", InputManager)
return InputManager
