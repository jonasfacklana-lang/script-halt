-- =====================================================
-- ANTI-CRASH SYSTEM - Crash Protection
-- =====================================================

local AntiCrash = {
    initialized = false,
    enabled = true,
    stats = {
        crashesPrevented = 0,
        memoryCleanups = 0,
        entityCleanups = 0
    }
}

function AntiCrash.init()
    if AntiCrash.initialized then return true end
    AntiCrash.initialized = true
    _G.CheatUtils.info("AntiCrash initialized")
    return true
end

function AntiCrash.update()
    if not AntiCrash.enabled then return end
    
    -- Memory management
    local memoryUsage = collectgarbage("count") / 1024
    
    if memoryUsage > 1024 then -- Over 1GB
        collectgarbage("collect")
        AntiCrash.stats.memoryCleanups = AntiCrash.stats.memoryCleanups + 1
        _G.CheatUtils.debug("Memory cleanup performed: %.2f MB", memoryUsage)
    end
end

_G.CheatSystem.registerModule("AntiCrash", AntiCrash)
return AntiCrash
