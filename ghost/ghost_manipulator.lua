-- GHOST MANIPULATOR
local GhostManipulator = {initialized = false}
function GhostManipulator.init() GhostManipulator.initialized = true return true end
_G.CheatSystem.registerModule("GhostManipulator", GhostManipulator)
return GhostManipulator
