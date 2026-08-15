-- ItemManager Module
local ItemManager = {initialized = false}
function ItemManager.init() ItemManager.initialized = true _G.CheatUtils.info("ItemManager initialized") return true end
_G.CheatSystem.registerModule("ItemManager", ItemManager)
return ItemManager
