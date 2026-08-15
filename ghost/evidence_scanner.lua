-- EVIDENCE SCANNER
local EvidenceScanner = {initialized = false, foundEvidence = {}}
function EvidenceScanner.init() EvidenceScanner.initialized = true return true end
_G.CheatSystem.registerModule("EvidenceScanner", EvidenceScanner)
return EvidenceScanner
