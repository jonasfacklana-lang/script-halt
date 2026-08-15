-- MenuRenderer Module
local MenuRenderer = {initialized = false}
function MenuRenderer.init() MenuRenderer.initialized = true _G.CheatUtils.info("MenuRenderer initialized") return true end
_G.CheatSystem.registerModule("MenuRenderer", MenuRenderer)
return MenuRenderer
