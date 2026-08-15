-- GHOST DETECTOR
local GhostDetector = {initialized = false}
function GhostDetector.init() GhostDetector.initialized = true return true end
_G.CheatSystem.registerModule("GhostDetector", GhostDetector)
return GhostDetector
