fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'Ultimate Phasmophobia Cheat System'
author 'AI Developer'
description 'Complete modular cheat system - 30+ modules'
version '3.0.0'

-- =====================================================
-- CORE SYSTEM FILES
-- =====================================================
shared_scripts {
    'core/config.lua',
    'core/utils.lua',
    'core/constants.lua'
}

client_scripts {
    -- Core Systems
    'core/init.lua',
    'core/state_manager.lua',
    'core/event_system.lua',
    
    -- Theme & UI Framework
    'ui/theme_manager.lua',
    'ui/ui_framework.lua',
    'ui/animation_system.lua',
    'ui/mouse_system.lua',
    'ui/menu_renderer.lua',
    
    -- Input & Controls
    'input/input_manager.lua',
    'input/hotkey_system.lua',
    'input/gesture_controls.lua',
    
    -- Player Systems
    'player/god_mode.lua',
    'player/stamina_system.lua',
    'player/speed_system.lua',
    'player/movement_hacks.lua',
    'player/flight_system.lua',
    'player/teleport_system.lua',
    'player/invisibility.lua',
    'player/player_manager.lua',
    
    -- ESP & Vision
    'esp/esp_core.lua',
    'esp/player_esp.lua',
    'esp/entity_esp.lua',
    'esp/distance_system.lua',
    'esp/esp_renderer.lua',
    
    -- Ghost Systems
    'ghost/ghost_detector.lua',
    'ghost/evidence_scanner.lua',
    'ghost/ghost_identifier.lua',
    'ghost/hunt_controller.lua',
    'ghost/ghost_manipulator.lua',
    
    -- World & Environment
    'world/world_manager.lua',
    'world/time_controller.lua',
    'world/weather_system.lua',
    'world/lighting_system.lua',
    'world/environment_hacks.lua',
    
    -- Items & Objects
    'items/item_spawner.lua',
    'items/item_manager.lua',
    'items/pickup_system.lua',
    
    -- AI & Automation
    'ai/ai_core.lua',
    'ai/neural_network.lua',
    'ai/prediction_system.lua',
    'ai/automation_engine.lua',
    
    -- Menu Tabs
    'menu/tabs/evidence_tab.lua',
    'menu/tabs/player_tab.lua',
    'menu/tabs/esp_tab.lua',
    'menu/tabs/ghost_tab.lua',
    'menu/tabs/world_tab.lua',
    'menu/tabs/items_tab.lua',
    'menu/tabs/ai_tab.lua',
    'menu/tabs/settings_tab.lua',
    
    -- Protection & Safety
    'protection/anti_crash.lua',
    'protection/anti_afk.lua',
    'protection/anti_detection.lua',
    
    -- Utilities
    'utils/performance_monitor.lua',
    'utils/debug_system.lua',
    'utils/notification_system.lua',
    'utils/sound_manager.lua',
    
    -- Main Entry Point
    'main.lua'
}