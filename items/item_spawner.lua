-- ItemSpawner Module
local ItemSpawner = {initialized = false}
function ItemSpawner.init() ItemSpawner.initialized = true _G.CheatUtils.info("ItemSpawner initialized") return true end
_G.CheatSystem.registerModule("ItemSpawner", ItemSpawner)
return ItemSpawner
