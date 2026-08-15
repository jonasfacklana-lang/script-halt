-- =====================================================
-- STATE MANAGER - Centralized State Management
-- =====================================================

local StateManager = {
    initialized = false,
    states = {},
    listeners = {},
    history = {},
    maxHistorySize = 100
}

-- =====================================================
-- STATE DEFINITIONS
-- =====================================================

StateManager.defaultStates = {
    -- Menu States
    menu = {
        isOpen = false,
        currentTab = "Player",
        position = {x = 0.5, y = 0.5},
        size = {width = 0.65, height = 0.7},
        animation = {
            scale = 0,
            alpha = 0,
            targetScale = 1.0,
            targetAlpha = 255
        },
        isDragging = false,
        lastInteraction = 0
    },
    
    -- UI States
    ui = {
        currentTheme = "dark",
        showNotifications = true,
        showFPS = true,
        showDebugInfo = false,
        cursorEnabled = false,
        mousePosition = {x = 0.5, y = 0.5},
        hoveredElement = nil,
        focusedElement = nil
    },
    
    -- Player States
    player = {
        cheats = {
            godMode = false,
            infiniteStamina = false,
            speedHack = false,
            speedMultiplier = 1.5,
            noClip = false,
            flyMode = false,
            superJump = false,
            invisibility = false,
            teleportGun = false,
            infiniteAmmo = false
        },
        status = {
            health = 100,
            stamina = 100,
            position = {x = 0, y = 0, z = 0},
            velocity = {x = 0, y = 0, z = 0},
            isAlive = true,
            isInVehicle = false,
            currentVehicle = nil
        }
    },
    
    -- ESP States
    esp = {
        enabled = false,
        settings = {
            showPlayers = true,
            showVehicles = true,
            showObjects = false,
            showBones = false,
            showGhosts = true,
            showItems = true,
            maxDistance = 500,
            showDistance = true,
            showNames = true,
            showHealth = true,
            boxESP = true,
            lineESP = false
        },
        entities = {}
    },
    
    -- Ghost States
    ghost = {
        settings = {
            autoIdentify = true,
            freezeGhost = false,
            preventHunt = false,
            forceHunt = false,
            ghostSpeed = 1.0,
            enableGhostESP = true
        },
        evidence = {
            found = {},
            possible = {},
            eliminated = {}
        },
        identification = {
            currentGhost = nil,
            possibleGhosts = {},
            confidence = 0
        },
        huntStatus = {
            isHunting = false,
            huntStartTime = 0,
            huntDuration = 0,
            lastHuntTime = 0
        }
    },
    
    -- World States
    world = {
        settings = {
            dayTime = false,
            noFog = false,
            fullBright = false,
            xrayVision = false,
            customWeather = false,
            freezeTime = false,
            customGravity = false
        },
        environment = {
            currentTime = 12,
            weatherType = "CLEAR",
            windSpeed = 0.0,
            gravity = 9.8
        }
    },
    
    -- Items States
    items = {
        settings = {
            unlimitedItems = false,
            autoPickup = false,
            spawnAllItems = false,
            infiniteMoney = false,
            freeShop = false
        },
        inventory = {},
        spawned = {},
        money = 0
    },
    
    -- AI States
    ai = {
        enabled = false,
        settings = {
            difficulty = "intermediate",
            learningRate = 0.01,
            predictionAccuracy = 0.8,
            autoActions = false
        },
        neuralNetwork = {
            layers = {input = 10, hidden1 = 20, hidden2 = 15, output = 5},
            weights = {},
            biases = {}
        },
        predictions = {
            ghostType = {type = nil, confidence = 0},
            huntTiming = {probability = 0, timeRemaining = 0},
            riskLevel = 0
        },
        stats = {
            gamesPlayed = 0,
            accuracy = 0,
            totalReward = 0,
            episodes = 0
        }
    },
    
    -- Input States
    input = {
        keys = {
            lastPressed = {},
            currentPressed = {},
            justPressed = {},
            justReleased = {}
        },
        mouse = {
            position = {x = 0, y = 0},
            clicking = false,
            scrolling = 0,
            dragging = false,
            dragStart = {x = 0, y = 0}
        }
    },
    
    -- System States
    system = {
        performance = {
            fps = 60,
            frameTime = 16.67,
            memoryUsage = 0,
            entityCount = 0,
            uptime = 0
        },
        debug = {
            logLevel = "INFO",
            showLogs = false,
            showMetrics = false,
            profileMode = false
        },
        protection = {
            antiCrash = true,
            antiAFK = true,
            antiDetection = false,
            safeMode = false
        }
    }
}

-- =====================================================
-- STATE MANAGEMENT FUNCTIONS
-- =====================================================

function StateManager.init()
    if StateManager.initialized then
        return true
    end
    
    -- Initialize all states with defaults
    StateManager.states = _G.CheatUtils.deepCopy(StateManager.defaultStates)
    StateManager.initialized = true
    
    _G.CheatUtils.info("StateManager initialized with %d state categories", _G.CheatUtils.tableSize(StateManager.states))
    return true
end

function StateManager.get(path)
    if not StateManager.initialized then
        StateManager.init()
    end
    
    local keys = _G.CheatUtils.split(path, ".")
    local current = StateManager.states
    
    for _, key in ipairs(keys) do
        if current[key] ~= nil then
            current = current[key]
        else
            return nil
        end
    end
    
    return current
end

function StateManager.set(path, value)
    if not StateManager.initialized then
        StateManager.init()
    end
    
    local keys = _G.CheatUtils.split(path, ".")
    local current = StateManager.states
    
    -- Navigate to parent
    for i = 1, #keys - 1 do
        local key = keys[i]
        if current[key] == nil then
            current[key] = {}
        end
        current = current[key]
    end
    
    -- Set value
    local lastKey = keys[#keys]
    local oldValue = current[lastKey]
    current[lastKey] = value
    
    -- Add to history
    StateManager.addToHistory(path, oldValue, value)
    
    -- Notify listeners
    StateManager.notifyListeners(path, value, oldValue)
    
    return true
end

function StateManager.toggle(path)
    local currentValue = StateManager.get(path)
    if type(currentValue) == "boolean" then
        StateManager.set(path, not currentValue)
        return not currentValue
    end
    return currentValue
end

function StateManager.increment(path, amount)
    amount = amount or 1
    local currentValue = StateManager.get(path)
    if type(currentValue) == "number" then
        local newValue = currentValue + amount
        StateManager.set(path, newValue)
        return newValue
    end
    return currentValue
end

function StateManager.clamp(path, min, max)
    local currentValue = StateManager.get(path)
    if type(currentValue) == "number" then
        local newValue = _G.CheatUtils.clamp(currentValue, min, max)
        StateManager.set(path, newValue)
        return newValue
    end
    return currentValue
end

-- =====================================================
-- LISTENER SYSTEM
-- =====================================================

function StateManager.addListener(path, callback, callbackId)
    if not StateManager.listeners[path] then
        StateManager.listeners[path] = {}
    end
    
    local id = callbackId or (#StateManager.listeners[path] + 1)
    StateManager.listeners[path][id] = callback
    
    return id
end

function StateManager.removeListener(path, callbackId)
    if StateManager.listeners[path] and StateManager.listeners[path][callbackId] then
        StateManager.listeners[path][callbackId] = nil
        return true
    end
    return false
end

function StateManager.notifyListeners(path, newValue, oldValue)
    if StateManager.listeners[path] then
        for id, callback in pairs(StateManager.listeners[path]) do
            local success, error = pcall(callback, path, newValue, oldValue)
            if not success then
                _G.CheatUtils.error("Error in state listener for %s: %s", path, error)
            end
        end
    end
    
    -- Also notify wildcard listeners
    if StateManager.listeners["*"] then
        for id, callback in pairs(StateManager.listeners["*"]) do
            local success, error = pcall(callback, path, newValue, oldValue)
            if not success then
                _G.CheatUtils.error("Error in wildcard state listener: %s", error)
            end
        end
    end
end

-- =====================================================
-- HISTORY SYSTEM
-- =====================================================

function StateManager.addToHistory(path, oldValue, newValue)
    local entry = {
        path = path,
        oldValue = oldValue,
        newValue = newValue,
        timestamp = GetGameTimer()
    }
    
    table.insert(StateManager.history, entry)
    
    -- Keep history size in check
    while #StateManager.history > StateManager.maxHistorySize do
        table.remove(StateManager.history, 1)
    end
end

function StateManager.getHistory(count)
    count = count or 10
    local result = {}
    local start = math.max(1, #StateManager.history - count + 1)
    
    for i = start, #StateManager.history do
        table.insert(result, StateManager.history[i])
    end
    
    return result
end

function StateManager.undo(steps)
    steps = steps or 1
    local changes = 0
    
    for i = 1, steps do
        if #StateManager.history > 0 then
            local entry = table.remove(StateManager.history)
            StateManager.set(entry.path, entry.oldValue)
            changes = changes + 1
        end
    end
    
    return changes
end

-- =====================================================
-- VALIDATION SYSTEM
-- =====================================================

StateManager.validators = {
    ["player.cheats.speedMultiplier"] = function(value)
        return type(value) == "number" and value >= 0.1 and value <= 10.0
    end,
    
    ["esp.settings.maxDistance"] = function(value)
        return type(value) == "number" and value >= 50 and value <= 2000
    end,
    
    ["ui.currentTheme"] = function(value)
        local validThemes = {"dark", "cyberpunk", "matrix", "light", "synthwave"}
        for _, theme in ipairs(validThemes) do
            if value == theme then return true end
        end
        return false
    end
}

function StateManager.validate(path, value)
    local validator = StateManager.validators[path]
    if validator then
        return validator(value)
    end
    return true -- No validator means valid
end

-- =====================================================
-- PERSISTENCE SYSTEM
-- =====================================================

function StateManager.save()
    -- In a real implementation, this would save to a file
    local data = json.encode(StateManager.states)
    _G.CheatUtils.info("State saved (%d characters)", #data)
    return data
end

function StateManager.load(data)
    if type(data) == "string" then
        local success, decoded = pcall(json.decode, data)
        if success and type(decoded) == "table" then
            StateManager.states = decoded
            _G.CheatUtils.info("State loaded successfully")
            return true
        end
    end
    
    _G.CheatUtils.error("Failed to load state data")
    return false
end

function StateManager.reset()
    StateManager.states = _G.CheatUtils.deepCopy(StateManager.defaultStates)
    StateManager.history = {}
    _G.CheatUtils.info("State reset to defaults")
end

-- =====================================================
-- CONVENIENCE FUNCTIONS
-- =====================================================

function StateManager.getPlayerCheat(cheatName)
    return StateManager.get("player.cheats." .. cheatName)
end

function StateManager.setPlayerCheat(cheatName, value)
    return StateManager.set("player.cheats." .. cheatName, value)
end

function StateManager.togglePlayerCheat(cheatName)
    return StateManager.toggle("player.cheats." .. cheatName)
end

function StateManager.getESPSetting(settingName)
    return StateManager.get("esp.settings." .. settingName)
end

function StateManager.setESPSetting(settingName, value)
    return StateManager.set("esp.settings." .. settingName, value)
end

function StateManager.getMenuState()
    return StateManager.get("menu")
end

function StateManager.isMenuOpen()
    return StateManager.get("menu.isOpen") or false
end

function StateManager.setMenuOpen(isOpen)
    return StateManager.set("menu.isOpen", isOpen)
end

-- =====================================================
-- MODULE REGISTRATION
-- =====================================================

StateManager.update = function()
    -- Update system performance stats
    local fps = _G.CheatSystem.stats.fps
    local memory = _G.CheatSystem.stats.memoryUsage
    local uptime = _G.CheatSystem.stats.uptime
    
    StateManager.set("system.performance.fps", fps)
    StateManager.set("system.performance.memoryUsage", memory)
    StateManager.set("system.performance.uptime", uptime)
end

_G.CheatSystem.registerModule("StateManager", StateManager)

return StateManager