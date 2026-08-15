-- =====================================================
-- ULTIMATE CHEAT SYSTEM - INITIALIZATION
-- =====================================================

print("╔════════════════════════════════════════════════════╗")
print("║                                                    ║")
print("║     🚀 ULTIMATE CHEAT SYSTEM v3.0                ║") 
print("║           Modular Architecture Edition            ║")
print("║                                                    ║")
print("╚════════════════════════════════════════════════════╝")

-- =====================================================
-- GLOBAL STATE INITIALIZATION
-- =====================================================

_G.CheatSystem = {
    initialized = false,
    startTime = GetGameTimer(),
    version = "3.0.0",
    modules = {},
    
    -- Core Systems
    config = nil,
    utils = nil,
    constants = nil,
    stateManager = nil,
    eventSystem = nil,
    
    -- Runtime Stats
    stats = {
        frameCount = 0,
        lastFrameTime = 0,
        avgFrameTime = 0,
        fps = 60,
        memoryUsage = 0,
        uptime = 0
    }
}

-- =====================================================
-- MODULE REGISTRATION SYSTEM
-- =====================================================

function _G.CheatSystem.registerModule(name, moduleTable)
    if _G.CheatSystem.modules[name] then
        _G.CheatUtils.warn("Module %s already registered, overwriting", name)
    end
    
    _G.CheatSystem.modules[name] = moduleTable
    _G.CheatUtils.info("Registered module: %s", name)
    
    -- Call module initialization if available
    if moduleTable and moduleTable.init then
        local success, error = pcall(moduleTable.init)
        if success then
            _G.CheatUtils.info("Initialized module: %s", name)
        else
            _G.CheatUtils.error("Failed to initialize module %s: %s", name, error)
        end
    end
    
    return moduleTable
end

function _G.CheatSystem.getModule(name)
    return _G.CheatSystem.modules[name]
end

function _G.CheatSystem.isModuleLoaded(name)
    return _G.CheatSystem.modules[name] ~= nil
end

-- =====================================================
-- PERFORMANCE MONITORING
-- =====================================================

function _G.CheatSystem.updatePerformanceStats()
    local currentTime = GetGameTimer()
    local deltaTime = currentTime - (_G.CheatSystem.stats.lastFrameTime or currentTime)
    
    _G.CheatSystem.stats.frameCount = _G.CheatSystem.stats.frameCount + 1
    _G.CheatSystem.stats.lastFrameTime = currentTime
    _G.CheatSystem.stats.uptime = currentTime - _G.CheatSystem.startTime
    
    -- Calculate FPS (update every second)
    if _G.CheatSystem.stats.frameCount % 60 == 0 then
        _G.CheatSystem.stats.fps = math.floor(60000 / (deltaTime * 60))
        _G.CheatSystem.stats.avgFrameTime = deltaTime
        _G.CheatSystem.stats.memoryUsage = collectgarbage("count") / 1024
    end
end

-- =====================================================
-- ERROR HANDLING & CRASH PROTECTION
-- =====================================================

function _G.CheatSystem.safeCall(func, moduleName, ...)
    local success, result = pcall(func, ...)
    if not success then
        _G.CheatUtils.error("Error in module %s: %s", moduleName or "unknown", result)
        return nil
    end
    return result
end

function _G.CheatSystem.wrapModuleFunction(func, moduleName)
    return function(...)
        return _G.CheatSystem.safeCall(func, moduleName, ...)
    end
end

-- =====================================================
-- SYSTEM HEALTH CHECK
-- =====================================================

function _G.CheatSystem.healthCheck()
    local health = {
        fps = _G.CheatSystem.stats.fps,
        memory = _G.CheatSystem.stats.memoryUsage,
        uptime = _G.CheatSystem.stats.uptime,
        modules = _G.CheatUtils.tableSize(_G.CheatSystem.modules),
        issues = {}
    }
    
    -- Check FPS
    if health.fps < 30 then
        table.insert(health.issues, "Low FPS detected: " .. health.fps)
    end
    
    -- Check memory usage
    if health.memory > 500 then -- 500MB
        table.insert(health.issues, "High memory usage: " .. health.memory .. "MB")
    end
    
    -- Check critical modules
    local criticalModules = {"StateManager", "UIFramework", "InputManager", "PlayerManager"}
    for _, moduleName in ipairs(criticalModules) do
        if not _G.CheatSystem.isModuleLoaded(moduleName) then
            table.insert(health.issues, "Critical module not loaded: " .. moduleName)
        end
    end
    
    return health
end

-- =====================================================
-- INITIALIZATION SEQUENCE
-- =====================================================

function _G.CheatSystem.initialize()
    if _G.CheatSystem.initialized then
        _G.CheatUtils.warn("System already initialized")
        return true
    end
    
    _G.CheatUtils.info("Starting system initialization...")
    
    -- Phase 1: Core Systems
    _G.CheatUtils.info("Phase 1: Initializing core systems...")
    
    -- Phase 2: UI Systems  
    _G.CheatUtils.info("Phase 2: Initializing UI systems...")
    
    -- Phase 3: Game Systems
    _G.CheatUtils.info("Phase 3: Initializing game systems...")
    
    -- Phase 4: Feature Systems
    _G.CheatUtils.info("Phase 4: Initializing feature systems...")
    
    -- Phase 5: Finalization
    _G.CheatUtils.info("Phase 5: Finalizing initialization...")
    
    _G.CheatSystem.initialized = true
    
    -- Success message
    print("\n╔════════════════════════════════════════════════════╗")
    print("║                                                    ║")
    print("║     ✅ SYSTEM INITIALIZATION COMPLETE!            ║")
    print("║                                                    ║")
    print("╠════════════════════════════════════════════════════╣")
    print("║  📊 System Information:                            ║")
    print(string.format("║     Version: %-36s ║", _G.CheatSystem.version))
    print(string.format("║     Modules: %-36d ║", _G.CheatUtils.tableSize(_G.CheatSystem.modules)))
    print(string.format("║     Init Time: %-34s ║", _G.CheatUtils.formatTime((_G.CheatSystem.stats.uptime or 0) / 1000)))
    print("╠════════════════════════════════════════════════════╣")
    print("║  🎮 Controls:                                      ║")
    print("║     F2  = Toggle Menu                              ║")
    print("║     F3  = Cycle Themes                             ║")
    print("║     F1  = Toggle AI                                ║")
    print("║     F4  = Toggle Automation                        ║")
    print("║     G   = Quick God Mode                           ║")
    print("║     ESC = Emergency Exit                           ║")
    print("╚════════════════════════════════════════════════════╝")
    print("")
    print("🚀 Press F2 to open the menu!")
    print("")
    
    return true
end

-- =====================================================
-- SHUTDOWN SEQUENCE
-- =====================================================

function _G.CheatSystem.shutdown()
    _G.CheatUtils.info("Shutting down system...")
    
    -- Notify all modules
    for name, module in pairs(_G.CheatSystem.modules) do
        if module.shutdown then
            _G.CheatSystem.safeCall(module.shutdown, name)
        end
    end
    
    -- Clear global state
    _G.CheatSystem.initialized = false
    _G.CheatSystem.modules = {}
    
    _G.CheatUtils.info("System shutdown complete")
end

-- =====================================================
-- EVENT HANDLERS
-- =====================================================

-- Resource start
AddEventHandler('onResourceStart', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        CreateThread(function()
            Wait(1000) -- Allow other resources to load
            _G.CheatSystem.initialize()
        end)
    end
end)

-- Resource stop
AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() == resourceName then
        _G.CheatSystem.shutdown()
    end
end)

-- Player spawned
AddEventHandler('playerSpawned', function()
    _G.CheatUtils.info("Player spawned - system ready")
end)

-- =====================================================
-- MAIN UPDATE LOOP
-- =====================================================

CreateThread(function()
    while true do
        if _G.CheatSystem.initialized then
            _G.CheatSystem.updatePerformanceStats()
            
            -- Update all modules that have update functions
            for name, module in pairs(_G.CheatSystem.modules) do
                if module.update then
                    _G.CheatSystem.safeCall(module.update, name)
                end
            end
        end
        
        Wait(0) -- Every frame
    end
end)

-- Performance monitoring thread
CreateThread(function()
    while true do
        if _G.CheatSystem.initialized and _G.CheatConfig.debug.enabled then
            local health = _G.CheatSystem.healthCheck()
            if #health.issues > 0 then
                for _, issue in ipairs(health.issues) do
                    _G.CheatUtils.warn("Health Check: %s", issue)
                end
            end
        end
        
        Wait(10000) -- Every 10 seconds
    end
end)

print("╔════════════════════════════════════════════════════╗")
print("║  ✓ Core initialization system loaded               ║")
print("╚════════════════════════════════════════════════════╝")

return _G.CheatSystem