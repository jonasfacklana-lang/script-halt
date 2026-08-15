-- PickupSystem Module
local PickupSystem = {initialized = false}
function PickupSystem.init() PickupSystem.initialized = true _G.CheatUtils.info("PickupSystem initialized") return true end
_G.CheatSystem.registerModule("PickupSystem", PickupSystem)
return PickupSystem
