-- =====================================================
-- ULTIMATE CHEAT SYSTEM - GLOBAL CONFIG
-- =====================================================

_G.CheatConfig = {
    -- Version Info
    version = "3.0.0",
    name = "Ultimate Phasmophobia Cheat System",
    author = "AI Developer",
    
    -- Input Settings
    keys = {
        menuToggle = 289,        -- F2
        themeToggle = 170,       -- F3
        aiToggle = 166,          -- F1
        autoToggle = 167,        -- F4
        quickGodMode = 47,       -- G
        emergencyExit = 322,     -- ESC
        
        -- Tab Navigation
        tab1 = 157,              -- 1
        tab2 = 158,              -- 2  
        tab3 = 159,              -- 3
        tab4 = 160,              -- 4
        tab5 = 161,              -- 5
        tab6 = 162,              -- 6
        tab7 = 163,              -- 7
        tab8 = 164,              -- 8
        
        -- Mouse
        mouseClick = 24,         -- Left Click
        mouseScroll = 241,       -- Mouse Wheel
        
        -- Movement (for fly mode)
        forward = 32,            -- W
        backward = 33,           -- S
        left = 34,               -- A
        right = 35,              -- D
        up = 22,                 -- SPACE
        down = 36                -- CTRL
    },
    
    -- Menu Settings
    menu = {
        defaultPosition = {x = 0.5, y = 0.5},
        defaultSize = {width = 0.65, height = 0.7},
        animationSpeed = 0.15,
        autoClose = false,
        dragEnabled = true,
        resizable = false
    },
    
    -- Performance Settings
    performance = {
        maxFPS = 144,
        renderDistance = 1000.0,
        updateInterval = 0,      -- Every frame
        optimizeRendering = true,
        enableVSync = true
    },
    
    -- Debug Settings
    debug = {
        enabled = false,
        logLevel = "INFO",       -- DEBUG, INFO, WARN, ERROR
        showFPS = true,
        showMemory = false,
        showPerformance = false
    },
    
    -- Audio Settings
    audio = {
        enabled = true,
        volume = 0.8,
        uiSounds = true,
        notificationSounds = true,
        feedbackSounds = true
    },
    
    -- Security Settings
    security = {
        antiDetection = true,
        hideFromRecording = false,
        encryptData = false,
        safeMode = false
    },
    
    -- Feature Flags
    features = {
        enableAllCheats = true,
        enableESP = true,
        enableAI = true,
        enableAutomation = true,
        enableTeleportation = true,
        enableWorldHacks = true,
        enableItemSpawning = true
    }
}

-- Export for other modules
return _G.CheatConfig