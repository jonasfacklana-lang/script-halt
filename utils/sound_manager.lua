-- =====================================================
-- SOUND MANAGER - Audio Feedback System
-- =====================================================

local SoundManager = {
    initialized = false,
    enabled = true,
    volume = 0.8,
    sounds = {}
}

SoundManager.soundMap = {
    MENU_OPEN = {name = "SELECT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
    MENU_CLOSE = {name = "CANCEL", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
    NAVIGATION = {name = "NAV_UP_DOWN", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
    SELECT = {name = "SELECT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
    SUCCESS = {name = "CHECKPOINT_PERFECT", set = "HUD_MINI_GAME_SOUNDSET"},
    ERROR = {name = "ERROR", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
    NOTIFICATION = {name = "HACKING_SUCCESS", set = "HUD_MINI_GAME_SOUNDSET"},
    THEME_CHANGE = {name = "NAV_LEFT_RIGHT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"}
}

function SoundManager.init()
    if SoundManager.initialized then return true end
    SoundManager.initialized = true
    _G.CheatUtils.info("SoundManager initialized")
    return true
end

function SoundManager.playSound(soundName)
    if not SoundManager.enabled then return end
    
    local sound = SoundManager.soundMap[soundName]
    if sound then
        PlaySoundFrontend(-1, sound.name, sound.set, true)
    end
end

function SoundManager.setVolume(volume)
    SoundManager.volume = _G.CheatUtils.clamp(volume, 0, 1)
end

_G.CheatSystem.registerModule("SoundManager", SoundManager)
return SoundManager
