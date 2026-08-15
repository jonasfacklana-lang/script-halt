-- GHOST IDENTIFIER
local GhostIdentifier = {initialized = false}
function GhostIdentifier.init() GhostIdentifier.initialized = true return true end
_G.CheatSystem.registerModule("GhostIdentifier", GhostIdentifier)
return GhostIdentifier
