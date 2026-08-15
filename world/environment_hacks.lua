-- EnvironmentHacks Module
local EnvironmentHacks = {initialized = false}
function EnvironmentHacks.init() EnvironmentHacks.initialized = true _G.CheatUtils.info("EnvironmentHacks initialized") return true end
_G.CheatSystem.registerModule("EnvironmentHacks", EnvironmentHacks)
return EnvironmentHacks
