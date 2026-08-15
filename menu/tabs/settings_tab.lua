-- SettingsTab Module
local SettingsTab = {initialized = false}
function SettingsTab.init() SettingsTab.initialized = true _G.CheatUtils.info("SettingsTab initialized") return true end
_G.CheatSystem.registerModule("SettingsTab", SettingsTab)
return SettingsTab
