-- =====================================================
-- ULTIMATE CHEAT SYSTEM - UTILITY FUNCTIONS
-- =====================================================

_G.CheatUtils = {}

-- Math Utilities
function _G.CheatUtils.lerp(a, b, t)
    return a + (b - a) * t
end

function _G.CheatUtils.clamp(value, min, max)
    return math.max(min, math.min(max, value))
end

function _G.CheatUtils.distance(pos1, pos2)
    if type(pos1) == "table" and type(pos2) == "table" then
        local dx = pos1.x - pos2.x
        local dy = pos1.y - pos2.y
        local dz = pos1.z - pos2.z
        return math.sqrt(dx*dx + dy*dy + dz*dz)
    else
        return #(pos1 - pos2)
    end
end

function _G.CheatUtils.distance2D(pos1, pos2)
    local dx = pos1.x - pos2.x
    local dy = pos1.y - pos2.y
    return math.sqrt(dx*dx + dy*dy)
end

function _G.CheatUtils.normalize(vector)
    local length = math.sqrt(vector.x^2 + vector.y^2 + vector.z^2)
    if length > 0 then
        return vector3(vector.x/length, vector.y/length, vector.z/length)
    else
        return vector3(0, 0, 0)
    end
end

-- String Utilities
function _G.CheatUtils.formatNumber(num, decimals)
    local mult = 10^(decimals or 0)
    return math.floor(num * mult + 0.5) / mult
end

function _G.CheatUtils.formatTime(seconds)
    local hours = math.floor(seconds / 3600)
    local minutes = math.floor((seconds % 3600) / 60)
    local secs = seconds % 60
    
    if hours > 0 then
        return string.format("%02d:%02d:%02d", hours, minutes, secs)
    else
        return string.format("%02d:%02d", minutes, secs)
    end
end

function _G.CheatUtils.capitalize(str)
    return str:gsub("^%l", string.upper)
end

function _G.CheatUtils.split(str, delimiter)
    local result = {}
    local pattern = string.format("([^%s]+)", delimiter)
    for match in str:gmatch(pattern) do
        table.insert(result, match)
    end
    return result
end

-- Table Utilities
function _G.CheatUtils.deepCopy(original)
    local copy = {}
    for key, value in pairs(original) do
        if type(value) == "table" then
            copy[key] = _G.CheatUtils.deepCopy(value)
        else
            copy[key] = value
        end
    end
    return copy
end

function _G.CheatUtils.tableSize(t)
    local count = 0
    for _ in pairs(t) do count = count + 1 end
    return count
end

function _G.CheatUtils.tableMerge(t1, t2)
    local result = _G.CheatUtils.deepCopy(t1)
    for key, value in pairs(t2) do
        result[key] = value
    end
    return result
end

-- Vector Utilities
function _G.CheatUtils.rotationToDirection(rotation)
    local adjustedRotation = vector3(
        (math.pi / 180) * rotation.x,
        (math.pi / 180) * rotation.y,
        (math.pi / 180) * rotation.z
    )
    local direction = vector3(
        -math.sin(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
        math.cos(adjustedRotation.z) * math.abs(math.cos(adjustedRotation.x)),
        math.sin(adjustedRotation.x)
    )
    return direction
end

function _G.CheatUtils.getForwardVector(entity)
    local rotation = GetEntityRotation(entity, 2)
    return _G.CheatUtils.rotationToDirection(rotation)
end

function _G.CheatUtils.getRightVector(entity)
    local heading = GetEntityHeading(entity) * math.pi / 180
    return vector3(math.cos(heading), math.sin(heading), 0)
end

-- Screen Utilities
function _G.CheatUtils.worldToScreen(worldPos)
    local success, screenX, screenY = GetScreenCoordFromWorldCoord(worldPos.x, worldPos.y, worldPos.z)
    return success, screenX, screenY
end

function _G.CheatUtils.getScreenResolution()
    return GetActiveScreenResolution()
end

function _G.CheatUtils.getCursorPosition()
    local success, x, y = GetNuiCursorPosition()
    if success then
        local resX, resY = _G.CheatUtils.getScreenResolution()
        return x / resX, y / resY
    else
        return 0.5, 0.5  -- Default center
    end
end

-- Entity Utilities
function _G.CheatUtils.isEntityValid(entity)
    return entity and entity ~= 0 and DoesEntityExist(entity)
end

function _G.CheatUtils.getPlayerPed()
    return PlayerPedId()
end

function _G.CheatUtils.getPlayerPosition()
    return GetEntityCoords(_G.CheatUtils.getPlayerPed())
end

function _G.CheatUtils.isPlayerInVehicle()
    return IsPedInAnyVehicle(_G.CheatUtils.getPlayerPed(), false)
end

-- Color Utilities
function _G.CheatUtils.rgbToHex(r, g, b)
    return string.format("#%02X%02X%02X", r, g, b)
end

function _G.CheatUtils.hexToRgb(hex)
    hex = hex:gsub("#", "")
    return tonumber("0x"..hex:sub(1,2)), tonumber("0x"..hex:sub(3,4)), tonumber("0x"..hex:sub(5,6))
end

function _G.CheatUtils.blendColors(color1, color2, factor)
    return {
        _G.CheatUtils.lerp(color1[1], color2[1], factor),
        _G.CheatUtils.lerp(color1[2], color2[2], factor),
        _G.CheatUtils.lerp(color1[3], color2[3], factor),
        _G.CheatUtils.lerp(color1[4] or 255, color2[4] or 255, factor)
    }
end

-- Performance Utilities
function _G.CheatUtils.benchmark(func, iterations)
    iterations = iterations or 1
    local startTime = GetGameTimer()
    
    for i = 1, iterations do
        func()
    end
    
    local endTime = GetGameTimer()
    return (endTime - startTime) / iterations
end

function _G.CheatUtils.throttle(func, delay)
    local lastCall = 0
    return function(...)
        local now = GetGameTimer()
        if now - lastCall >= delay then
            lastCall = now
            return func(...)
        end
    end
end

function _G.CheatUtils.debounce(func, delay)
    local timer = nil
    return function(...)
        if timer then
            ClearTimeout(timer)
        end
        local args = {...}
        timer = SetTimeout(delay, function()
            func(table.unpack(args))
            timer = nil
        end)
    end
end

-- Validation Utilities
function _G.CheatUtils.validateVector3(v)
    return type(v) == "table" and v.x and v.y and v.z
end

function _G.CheatUtils.validateColor(color)
    return type(color) == "table" and #color >= 3 and 
           color[1] >= 0 and color[1] <= 255 and
           color[2] >= 0 and color[2] <= 255 and
           color[3] >= 0 and color[3] <= 255
end

function _G.CheatUtils.validateRange(value, min, max)
    return type(value) == "number" and value >= min and value <= max
end

-- Logging Utilities
function _G.CheatUtils.log(level, message, ...)
    local timestamp = os.date("%H:%M:%S")
    local formatted = string.format(message, ...)
    print(string.format("[%s][%s] %s", timestamp, level, formatted))
end

function _G.CheatUtils.debug(message, ...)
    if _G.CheatConfig and _G.CheatConfig.debug.enabled then
        _G.CheatUtils.log("DEBUG", message, ...)
    end
end

function _G.CheatUtils.info(message, ...)
    _G.CheatUtils.log("INFO", message, ...)
end

function _G.CheatUtils.warn(message, ...)
    _G.CheatUtils.log("WARN", message, ...)
end

function _G.CheatUtils.error(message, ...)
    _G.CheatUtils.log("ERROR", message, ...)
end

-- File Utilities (for config saving)
function _G.CheatUtils.saveJSON(data, filename)
    -- This would save to a file if FiveM supports it
    -- For now, just return the JSON string
    return json.encode(data)
end

function _G.CheatUtils.loadJSON(jsonString)
    local success, data = pcall(json.decode, jsonString)
    if success then
        return data
    else
        _G.CheatUtils.error("Failed to parse JSON: %s", data)
        return nil
    end
end

return _G.CheatUtils