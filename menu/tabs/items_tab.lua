-- ItemsTab Module
local ItemsTab = {initialized = false}
function ItemsTab.init() ItemsTab.initialized = true _G.CheatUtils.info("ItemsTab initialized") return true end
_G.CheatSystem.registerModule("ItemsTab", ItemsTab)
return ItemsTab
