-- HUNT CONTROLLER
local HuntController = {initialized = false}
function HuntController.init() HuntController.initialized = true return true end
_G.CheatSystem.registerModule("HuntController", HuntController)
return HuntController
