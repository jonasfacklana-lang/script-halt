-- =====================================================
-- MAIN ENTRY POINT - System Orchestration
-- =====================================================

print("╔════════════════════════════════════════════════════╗")
print("║                                                    ║")
print("║  🚀 ULTIMATE CHEAT SYSTEM v3.0 - MAIN LOADER     ║")
print("║                                                    ║")
print("╚════════════════════════════════════════════════════╝")

-- All modules are loaded via fxmanifest.lua in the correct order
-- This file just coordinates the main game loop

CreateThread(function()
    -- Wait for all modules to be loaded
    Wait(2000)
    
    print("\n🎮 Starting main game loop...")
    
    while true do
        Wait(0)
        
        -- Core systems update happens in their own threads
        -- This thread handles input and coordination
        
        if _G.CheatSystem and _G.CheatSystem.initialized then
            -- Handle hotkeys
            local config = _G.CheatConfig
            local stateManager = _G.CheatSystem.getModule("StateManager")
            local themeManager = _G.CheatSystem.getModule("ThemeManager")
            local mouseSystem = _G.CheatSystem.getModule("MouseSystem")
            
            -- F2 - Toggle Menu
            if IsControlJustPressed(0, config.keys.menuToggle) then
                if stateManager then
                    local isOpen = stateManager.isMenuOpen()
                    stateManager.setMenuOpen(not isOpen)
                    
                    if mouseSystem then
                        if not isOpen then
                            mouseSystem.enable()
                        else
                            mouseSystem.disable()
                        end
                    end
                    
                    print("[MENU] " .. (not isOpen and "OPENED" or "CLOSED"))
                end
            end
            
            -- F3 - Cycle Theme
            if IsControlJustPressed(0, config.keys.themeToggle) then
                if themeManager then
                    local newTheme = themeManager.cycleTheme()
                    print("[THEME] Switched to: " .. newTheme)
                end
            end
            
            -- G - Quick God Mode Toggle
            if IsControlJustPressed(0, config.keys.quickGodMode) then
                local godMode = _G.CheatSystem.getModule("GodMode")
                if godMode then
                    godMode.toggle()
                end
            end
            
            -- ESC - Close Menu
            if stateManager and stateManager.isMenuOpen() then
                if IsControlJustPressed(0, config.keys.emergencyExit) then
                    stateManager.setMenuOpen(false)
                    if mouseSystem then
                        mouseSystem.disable()
                    end
                end
            end
        end
    end
end)

print("╔════════════════════════════════════════════════════╗")
print("║  ✓ Main loop started successfully                 ║")
print("╚════════════════════════════════════════════════════╝")
