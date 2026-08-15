-- =====================================================
-- THEME MANAGER - Advanced Theme System
-- =====================================================

local ThemeManager = {
    initialized = false,
    themes = {},
    currentTheme = "dark",
    transitionSpeed = 0.3,
    customThemes = {}
}

-- =====================================================
-- BUILT-IN THEMES
-- =====================================================

ThemeManager.defaultThemes = {
    dark = {
        name = "Dark Professional",
        description = "Professional dark theme for extended use",
        colors = {
            background = {15, 15, 20, 245},
            backgroundSecondary = {10, 10, 15, 255},
            sidebar = {20, 20, 28, 255},
            accent = {88, 101, 242, 255},
            accentHover = {108, 121, 255, 255},
            accentActive = {68, 81, 222, 255},
            text = {255, 255, 255, 255},
            textSecondary = {200, 200, 210, 255},
            textDim = {150, 150, 160, 255},
            textMuted = {100, 100, 110, 255},
            border = {40, 40, 50, 255},
            borderHover = {60, 60, 70, 255},
            success = {67, 181, 129, 255},
            successHover = {87, 201, 149, 255},
            danger = {240, 71, 71, 255},
            dangerHover = {255, 91, 91, 255},
            warning = {250, 166, 26, 255},
            warningHover = {255, 186, 46, 255},
            info = {54, 162, 235, 255},
            infoHover = {74, 182, 255, 255}
        },
        shadows = {
            light = {0, 0, 0, 50},
            medium = {0, 0, 0, 120},
            heavy = {0, 0, 0, 200}
        },
        gradients = {
            primary = {{88, 101, 242, 255}, {68, 81, 222, 255}},
            secondary = {{20, 20, 28, 255}, {15, 15, 20, 255}},
            success = {{67, 181, 129, 255}, {47, 161, 109, 255}},
            danger = {{240, 71, 71, 255}, {220, 51, 51, 255}}
        }
    },
    
    cyberpunk = {
        name = "Cyberpunk Neon",
        description = "Futuristic cyberpunk aesthetic with neon highlights",
        colors = {
            background = {10, 0, 20, 245},
            backgroundSecondary = {15, 0, 25, 255},
            sidebar = {20, 0, 30, 255},
            accent = {255, 0, 150, 255},
            accentHover = {255, 50, 180, 255},
            accentActive = {235, 0, 130, 255},
            text = {0, 255, 255, 255},
            textSecondary = {50, 255, 255, 255},
            textDim = {100, 200, 200, 255},
            textMuted = {70, 170, 170, 255},
            border = {255, 0, 150, 100},
            borderHover = {255, 50, 180, 150},
            success = {0, 255, 100, 255},
            successHover = {50, 255, 150, 255},
            danger = {255, 0, 100, 255},
            dangerHover = {255, 50, 150, 255},
            warning = {255, 200, 0, 255},
            warningHover = {255, 220, 50, 255},
            info = {0, 150, 255, 255},
            infoHover = {50, 200, 255, 255}
        },
        shadows = {
            light = {255, 0, 150, 30},
            medium = {255, 0, 150, 80},
            heavy = {255, 0, 150, 120}
        },
        gradients = {
            primary = {{255, 0, 150, 255}, {200, 0, 120, 255}},
            secondary = {{20, 0, 30, 255}, {10, 0, 20, 255}},
            success = {{0, 255, 100, 255}, {0, 200, 80, 255}},
            danger = {{255, 0, 100, 255}, {200, 0, 80, 255}}
        }
    },
    
    matrix = {
        name = "Matrix Green",
        description = "Classic green matrix terminal aesthetic",
        colors = {
            background = {0, 0, 0, 245},
            backgroundSecondary = {0, 5, 0, 255},
            sidebar = {0, 10, 0, 255},
            accent = {0, 255, 0, 255},
            accentHover = {50, 255, 50, 255},
            accentActive = {0, 235, 0, 255},
            text = {0, 255, 0, 255},
            textSecondary = {50, 255, 50, 255},
            textDim = {0, 150, 0, 255},
            textMuted = {0, 100, 0, 255},
            border = {0, 100, 0, 255},
            borderHover = {0, 150, 0, 255},
            success = {0, 255, 100, 255},
            successHover = {50, 255, 150, 255},
            danger = {255, 0, 0, 255},
            dangerHover = {255, 50, 50, 255},
            warning = {255, 255, 0, 255},
            warningHover = {255, 255, 50, 255},
            info = {0, 200, 255, 255},
            infoHover = {50, 220, 255, 255}
        },
        shadows = {
            light = {0, 255, 0, 20},
            medium = {0, 255, 0, 60},
            heavy = {0, 255, 0, 100}
        },
        gradients = {
            primary = {{0, 255, 0, 255}, {0, 200, 0, 255}},
            secondary = {{0, 10, 0, 255}, {0, 5, 0, 255}},
            success = {{0, 255, 100, 255}, {0, 200, 80, 255}},
            danger = {{255, 0, 0, 255}, {200, 0, 0, 255}}
        }
    },
    
    light = {
        name = "Light Professional",
        description = "Clean light theme for daytime use",
        colors = {
            background = {250, 250, 255, 245},
            backgroundSecondary = {245, 245, 250, 255},
            sidebar = {240, 240, 248, 255},
            accent = {88, 101, 242, 255},
            accentHover = {108, 121, 255, 255},
            accentActive = {68, 81, 222, 255},
            text = {20, 20, 30, 255},
            textSecondary = {40, 40, 50, 255},
            textDim = {100, 100, 120, 255},
            textMuted = {150, 150, 160, 255},
            border = {200, 200, 220, 255},
            borderHover = {180, 180, 200, 255},
            success = {67, 181, 129, 255},
            successHover = {87, 201, 149, 255},
            danger = {240, 71, 71, 255},
            dangerHover = {255, 91, 91, 255},
            warning = {250, 166, 26, 255},
            warningHover = {255, 186, 46, 255},
            info = {54, 162, 235, 255},
            infoHover = {74, 182, 255, 255}
        },
        shadows = {
            light = {0, 0, 0, 30},
            medium = {0, 0, 0, 80},
            heavy = {0, 0, 0, 150}
        },
        gradients = {
            primary = {{88, 101, 242, 255}, {108, 121, 255, 255}},
            secondary = {{240, 240, 248, 255}, {245, 245, 250, 255}},
            success = {{67, 181, 129, 255}, {87, 201, 149, 255}},
            danger = {{240, 71, 71, 255}, {255, 91, 91, 255}}
        }
    },
    
    synthwave = {
        name = "Synthwave Retro",
        description = "80s synthwave retro aesthetic",
        colors = {
            background = {20, 0, 40, 245},
            backgroundSecondary = {25, 0, 45, 255},
            sidebar = {30, 0, 50, 255},
            accent = {255, 100, 200, 255},
            accentHover = {255, 150, 220, 255},
            accentActive = {235, 80, 180, 255},
            text = {255, 255, 255, 255},
            textSecondary = {255, 200, 255, 255},
            textDim = {200, 150, 200, 255},
            textMuted = {150, 100, 150, 255},
            border = {255, 100, 200, 150},
            borderHover = {255, 150, 220, 200},
            success = {100, 255, 100, 255},
            successHover = {150, 255, 150, 255},
            danger = {255, 100, 100, 255},
            dangerHover = {255, 150, 150, 255},
            warning = {255, 255, 100, 255},
            warningHover = {255, 255, 150, 255},
            info = {100, 200, 255, 255},
            infoHover = {150, 220, 255, 255}
        },
        shadows = {
            light = {255, 100, 200, 20},
            medium = {255, 100, 200, 60},
            heavy = {255, 100, 200, 100}
        },
        gradients = {
            primary = {{255, 100, 200, 255}, {255, 150, 220, 255}},
            secondary = {{30, 0, 50, 255}, {25, 0, 45, 255}},
            success = {{100, 255, 100, 255}, {150, 255, 150, 255}},
            danger = {{255, 100, 100, 255}, {255, 150, 150, 255}}
        }
    }
}

-- =====================================================
-- THEME MANAGEMENT
-- =====================================================

function ThemeManager.init()
    if ThemeManager.initialized then
        return true
    end
    
    -- Load default themes
    ThemeManager.themes = _G.CheatUtils.deepCopy(ThemeManager.defaultThemes)
    
    -- Load custom themes from config or saved data
    ThemeManager.loadCustomThemes()
    
    ThemeManager.initialized = true
    _G.CheatUtils.info("ThemeManager initialized with %d themes", _G.CheatUtils.tableSize(ThemeManager.themes))
    
    return true
end

function ThemeManager.getCurrentTheme()
    if not ThemeManager.initialized then
        ThemeManager.init()
    end
    
    return ThemeManager.themes[ThemeManager.currentTheme] or ThemeManager.themes.dark
end

function ThemeManager.setTheme(themeName)
    if not ThemeManager.themes[themeName] then
        _G.CheatUtils.warn("Theme '%s' not found, using default", themeName)
        themeName = "dark"
    end
    
    ThemeManager.currentTheme = themeName
    
    -- Update state manager
    if _G.CheatSystem.getModule("StateManager") then
        _G.CheatSystem.getModule("StateManager").set("ui.currentTheme", themeName)
    end
    
    -- Play sound
    if _G.CheatSystem.getModule("SoundManager") then
        _G.CheatSystem.getModule("SoundManager").playSound("THEME_CHANGE")
    end
    
    _G.CheatUtils.info("Theme changed to: %s", themeName)
    return true
end

function ThemeManager.getThemeNames()
    local names = {}
    for name, _ in pairs(ThemeManager.themes) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

function ThemeManager.cycleTheme()
    local themeNames = ThemeManager.getThemeNames()
    local currentIndex = 1
    
    for i, name in ipairs(themeNames) do
        if name == ThemeManager.currentTheme then
            currentIndex = i
            break
        end
    end
    
    local nextIndex = (currentIndex % #themeNames) + 1
    local nextTheme = themeNames[nextIndex]
    
    ThemeManager.setTheme(nextTheme)
    return nextTheme
end

-- =====================================================
-- COLOR UTILITIES
-- =====================================================

function ThemeManager.getColor(colorName)
    local theme = ThemeManager.getCurrentTheme()
    return theme.colors[colorName] or {255, 255, 255, 255}
end

function ThemeManager.getShadow(shadowType)
    local theme = ThemeManager.getCurrentTheme()
    shadowType = shadowType or "medium"
    return theme.shadows[shadowType] or {0, 0, 0, 120}
end

function ThemeManager.getGradient(gradientName)
    local theme = ThemeManager.getCurrentTheme()
    gradientName = gradientName or "primary"
    return theme.gradients[gradientName] or theme.gradients.primary
end

function ThemeManager.blendColors(color1Name, color2Name, factor)
    local color1 = ThemeManager.getColor(color1Name)
    local color2 = ThemeManager.getColor(color2Name)
    return _G.CheatUtils.blendColors(color1, color2, factor)
end

function ThemeManager.adjustAlpha(colorName, alpha)
    local color = ThemeManager.getColor(colorName)
    return {color[1], color[2], color[3], alpha}
end

function ThemeManager.adjustBrightness(colorName, factor)
    local color = ThemeManager.getColor(colorName)
    return {
        _G.CheatUtils.clamp(color[1] * factor, 0, 255),
        _G.CheatUtils.clamp(color[2] * factor, 0, 255),
        _G.CheatUtils.clamp(color[3] * factor, 0, 255),
        color[4]
    }
end

-- =====================================================
-- CUSTOM THEME CREATION
-- =====================================================

function ThemeManager.createCustomTheme(name, baseTheme, modifications)
    if not ThemeManager.themes[baseTheme] then
        _G.CheatUtils.error("Base theme '%s' not found", baseTheme)
        return false
    end
    
    local customTheme = _G.CheatUtils.deepCopy(ThemeManager.themes[baseTheme])
    customTheme.name = name
    customTheme.description = "Custom theme based on " .. baseTheme
    customTheme.isCustom = true
    
    -- Apply modifications
    if modifications.colors then
        for colorName, colorValue in pairs(modifications.colors) do
            customTheme.colors[colorName] = colorValue
        end
    end
    
    if modifications.shadows then
        for shadowName, shadowValue in pairs(modifications.shadows) do
            customTheme.shadows[shadowName] = shadowValue
        end
    end
    
    if modifications.gradients then
        for gradientName, gradientValue in pairs(modifications.gradients) do
            customTheme.gradients[gradientName] = gradientValue
        end
    end
    
    ThemeManager.themes[name] = customTheme
    ThemeManager.customThemes[name] = customTheme
    
    _G.CheatUtils.info("Created custom theme: %s", name)
    return true
end

function ThemeManager.deleteCustomTheme(name)
    if not ThemeManager.customThemes[name] then
        _G.CheatUtils.warn("Custom theme '%s' not found", name)
        return false
    end
    
    ThemeManager.themes[name] = nil
    ThemeManager.customThemes[name] = nil
    
    -- Switch to default if current theme was deleted
    if ThemeManager.currentTheme == name then
        ThemeManager.setTheme("dark")
    end
    
    _G.CheatUtils.info("Deleted custom theme: %s", name)
    return true
end

function ThemeManager.exportTheme(name)
    if not ThemeManager.themes[name] then
        return nil
    end
    
    return json.encode(ThemeManager.themes[name])
end

function ThemeManager.importTheme(name, themeData)
    local success, theme = pcall(json.decode, themeData)
    if not success or type(theme) ~= "table" then
        _G.CheatUtils.error("Invalid theme data")
        return false
    end
    
    theme.isCustom = true
    ThemeManager.themes[name] = theme
    ThemeManager.customThemes[name] = theme
    
    _G.CheatUtils.info("Imported theme: %s", name)
    return true
end

-- =====================================================
-- PERSISTENCE
-- =====================================================

function ThemeManager.saveCustomThemes()
    -- This would save custom themes to a file in a real implementation
    local data = json.encode(ThemeManager.customThemes)
    _G.CheatUtils.info("Custom themes saved")
    return data
end

function ThemeManager.loadCustomThemes()
    -- This would load custom themes from a file in a real implementation
    -- For now, just initialize empty
    ThemeManager.customThemes = {}
end

-- =====================================================
-- MODULE REGISTRATION
-- =====================================================

ThemeManager.update = function()
    -- Update theme-related state if needed
    local stateManager = _G.CheatSystem.getModule("StateManager")
    if stateManager then
        local currentFromState = stateManager.get("ui.currentTheme")
        if currentFromState and currentFromState ~= ThemeManager.currentTheme then
            ThemeManager.setTheme(currentFromState)
        end
    end
end

_G.CheatSystem.registerModule("ThemeManager", ThemeManager)

return ThemeManager