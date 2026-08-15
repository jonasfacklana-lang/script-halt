-- PerformanceMonitor Module
local PerformanceMonitor = {initialized = false}
function PerformanceMonitor.init() PerformanceMonitor.initialized = true _G.CheatUtils.info("PerformanceMonitor initialized") return true end
_G.CheatSystem.registerModule("PerformanceMonitor", PerformanceMonitor)
return PerformanceMonitor
