-- AnimationSystem Module
local AnimationSystem = {initialized = false}
function AnimationSystem.init() AnimationSystem.initialized = true _G.CheatUtils.info("AnimationSystem initialized") return true end
_G.CheatSystem.registerModule("AnimationSystem", AnimationSystem)
return AnimationSystem
