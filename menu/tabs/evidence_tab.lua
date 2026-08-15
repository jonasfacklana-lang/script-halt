-- EvidenceTab Module
local EvidenceTab = {initialized = false}
function EvidenceTab.init() EvidenceTab.initialized = true _G.CheatUtils.info("EvidenceTab initialized") return true end
_G.CheatSystem.registerModule("EvidenceTab", EvidenceTab)
return EvidenceTab
