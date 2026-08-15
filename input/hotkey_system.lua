-- HotkeySystem Module
local HotkeySystem = {initialized = false}
function HotkeySystem.init() HotkeySystem.initialized = true _G.CheatUtils.info("HotkeySystem initialized") return true end
_G.CheatSystem.registerModule("HotkeySystem", HotkeySystem)
return HotkeySystem
