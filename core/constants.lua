-- =====================================================
-- ULTIMATE CHEAT SYSTEM - CONSTANTS
-- =====================================================

_G.CheatConstants = {
    -- Entity Types
    ENTITY_TYPE = {
        PED = 1,
        VEHICLE = 2,
        OBJECT = 3
    },
    
    -- Player States
    PLAYER_STATE = {
        ALIVE = 0,
        DEAD = 1,
        ARRESTED = 2,
        FAILED_MISSION = 3,
        LEFT_GAME = 4,
        RESPAWN = 5,
        IN_VEHICLE = 6,
        ON_FOOT = 7
    },
    
    -- Evidence Types
    EVIDENCE_TYPE = {
        EMF_LEVEL_5 = "EMF",
        SPIRIT_BOX = "SPIRIT_BOX", 
        FINGERPRINTS = "FINGERPRINTS",
        FREEZING_TEMPS = "FREEZING",
        DOTS_PROJECTOR = "DOTS",
        GHOST_ORB = "GHOST_ORB",
        GHOST_WRITING = "GHOST_WRITING"
    },
    
    -- Ghost Types
    GHOST_TYPE = {
        SPIRIT = {name = "Spirit", evidence = {"EMF", "SPIRIT_BOX", "GHOST_WRITING"}},
        WRAITH = {name = "Wraith", evidence = {"EMF", "SPIRIT_BOX", "DOTS"}},
        PHANTOM = {name = "Phantom", evidence = {"SPIRIT_BOX", "FINGERPRINTS", "DOTS"}},
        POLTERGEIST = {name = "Poltergeist", evidence = {"SPIRIT_BOX", "FINGERPRINTS", "GHOST_WRITING"}},
        BANSHEE = {name = "Banshee", evidence = {"FINGERPRINTS", "GHOST_ORB", "DOTS"}},
        JINN = {name = "Jinn", evidence = {"EMF", "FINGERPRINTS", "FREEZING"}},
        MARE = {name = "Mare", evidence = {"SPIRIT_BOX", "GHOST_ORB", "GHOST_WRITING"}},
        REVENANT = {name = "Revenant", evidence = {"GHOST_ORB", "GHOST_WRITING", "FREEZING"}},
        SHADE = {name = "Shade", evidence = {"EMF", "GHOST_WRITING", "FREEZING"}},
        DEMON = {name = "Demon", evidence = {"FINGERPRINTS", "GHOST_WRITING", "FREEZING"}},
        YUREI = {name = "Yurei", evidence = {"GHOST_ORB", "FREEZING", "DOTS"}},
        ONI = {name = "Oni", evidence = {"EMF", "FREEZING", "DOTS"}},
        YOKAI = {name = "Yokai", evidence = {"SPIRIT_BOX", "GHOST_ORB", "DOTS"}},
        HANTU = {name = "Hantu", evidence = {"FINGERPRINTS", "GHOST_ORB", "FREEZING"}},
        GORYO = {name = "Goryo", evidence = {"EMF", "FINGERPRINTS", "DOTS"}},
        MYLING = {name = "Myling", evidence = {"EMF", "FINGERPRINTS", "GHOST_WRITING"}},
        ONRYO = {name = "Onryo", evidence = {"SPIRIT_BOX", "GHOST_ORB", "FREEZING"}},
        THE_TWINS = {name = "The Twins", evidence = {"EMF", "SPIRIT_BOX", "FREEZING"}},
        RAIJU = {name = "Raiju", evidence = {"EMF", "GHOST_ORB", "DOTS"}},
        OBAKE = {name = "Obake", evidence = {"EMF", "FINGERPRINTS", "GHOST_ORB"}},
        THE_MIMIC = {name = "The Mimic", evidence = {"SPIRIT_BOX", "FINGERPRINTS", "FREEZING", "GHOST_ORB"}},
        MOROI = {name = "Moroi", evidence = {"SPIRIT_BOX", "GHOST_WRITING", "FREEZING"}},
        DEOGEN = {name = "Deogen", evidence = {"SPIRIT_BOX", "GHOST_WRITING", "DOTS"}},
        THAYE = {name = "Thaye", evidence = {"GHOST_ORB", "GHOST_WRITING", "DOTS"}}
    },
    
    -- Difficulty Levels
    DIFFICULTY = {
        AMATEUR = {name = "Amateur", multiplier = 1.0, sanityBonus = true},
        INTERMEDIATE = {name = "Intermediate", multiplier = 1.5, sanityBonus = false}, 
        PROFESSIONAL = {name = "Professional", multiplier = 2.0, sanityBonus = false},
        NIGHTMARE = {name = "Nightmare", multiplier = 4.0, sanityBonus = false}
    },
    
    -- Equipment Types
    EQUIPMENT = {
        EMF_READER = {name = "EMF Reader", price = 45},
        FLASHLIGHT = {name = "Flashlight", price = 30},
        PHOTO_CAMERA = {name = "Photo Camera", price = 40},
        LIGHTER = {name = "Lighter", price = 10},
        CANDLE = {name = "Candle", price = 15},
        UV_LIGHT = {name = "UV Light", price = 35},
        CRUCIFIX = {name = "Crucifix", price = 30},
        DOTS_PROJECTOR = {name = "D.O.T.S Projector", price = 65},
        VIDEO_CAMERA = {name = "Video Camera", price = 50},
        SPIRIT_BOX = {name = "Spirit Box", price = 50},
        SALT = {name = "Salt", price = 15},
        SMUDGE_STICK = {name = "Smudge Sticks", price = 15},
        TRIPOD = {name = "Tripod", price = 20},
        STRONG_FLASHLIGHT = {name = "Strong Flashlight", price = 50},
        MOTION_SENSOR = {name = "Motion Sensor", price = 100},
        SOUND_SENSOR = {name = "Sound Sensor", price = 75},
        SANITY_PILLS = {name = "Sanity Pills", price = 20},
        THERMOMETER = {name = "Thermometer", price = 30},
        GHOST_WRITING_BOOK = {name = "Ghost Writing Book", price = 40},
        PARABOLIC_MICROPHONE = {name = "Parabolic Microphone", price = 50},
        HEAD_MOUNTED_CAMERA = {name = "Head Mounted Camera", price = 60},
        INCENSE = {name = "Incense", price = 15}
    },
    
    -- UI Constants
    UI = {
        DEFAULT_FONT = 4,
        HEADER_HEIGHT = 0.08,
        SIDEBAR_WIDTH = 0.14,
        TAB_HEIGHT = 0.06,
        BUTTON_HEIGHT = 0.045,
        CHECKBOX_SIZE = 0.024,
        SLIDER_HEIGHT = 0.015,
        TEXT_SCALE = 0.35,
        HEADER_TEXT_SCALE = 0.5,
        SMALL_TEXT_SCALE = 0.28
    },
    
    -- Animation Constants
    ANIMATION = {
        MENU_FADE_SPEED = 0.15,
        HOVER_FADE_SPEED = 0.25,
        NOTIFICATION_SPEED = 0.2,
        THEME_TRANSITION_SPEED = 0.3
    },
    
    -- Colors (RGB values)
    COLORS = {
        WHITE = {255, 255, 255, 255},
        BLACK = {0, 0, 0, 255},
        RED = {255, 0, 0, 255},
        GREEN = {0, 255, 0, 255},
        BLUE = {0, 0, 255, 255},
        YELLOW = {255, 255, 0, 255},
        CYAN = {0, 255, 255, 255},
        MAGENTA = {255, 0, 255, 255},
        ORANGE = {255, 165, 0, 255},
        PURPLE = {128, 0, 128, 255},
        TRANSPARENT = {0, 0, 0, 0}
    },
    
    -- Sound Effects
    SOUNDS = {
        MENU_OPEN = {name = "SELECT", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
        MENU_CLOSE = {name = "CANCEL", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
        NAVIGATION = {name = "NAV_UP_DOWN", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
        SUCCESS = {name = "CHECKPOINT_PERFECT", set = "HUD_MINI_GAME_SOUNDSET"},
        ERROR = {name = "ERROR", set = "HUD_FRONTEND_DEFAULT_SOUNDSET"},
        NOTIFICATION = {name = "HACKING_SUCCESS", set = "HUD_MINI_GAME_SOUNDSET"}
    },
    
    -- Performance Constants
    PERFORMANCE = {
        MAX_ESP_ENTITIES = 50,
        MAX_RENDER_DISTANCE = 1000.0,
        MIN_FRAME_RATE = 30,
        OPTIMAL_FRAME_RATE = 60,
        MAX_FRAME_RATE = 144,
        UPDATE_INTERVALS = {
            FAST = 0,        -- Every frame
            NORMAL = 16,     -- ~60fps
            SLOW = 33,       -- ~30fps
            VERY_SLOW = 100  -- ~10fps
        }
    },
    
    -- Map Information
    MAPS = {
        TANGLEWOOD_STREET = {name = "10 Ridgeview Court", size = "Small", difficulty = "Amateur"},
        EDGEFIELD_STREET = {name = "42 Edgefield Road", size = "Small", difficulty = "Amateur"},
        RIDGEVIEW_ROAD = {name = "621 Courtyard View", size = "Medium", difficulty = "Intermediate"},
        GRAFTON_FARMHOUSE = {name = "Grafton Farmhouse", size = "Medium", difficulty = "Intermediate"},
        BLEASDALE_FARMHOUSE = {name = "Bleasdale Farmhouse", size = "Medium", difficulty = "Intermediate"},
        BROWNSTONE_HIGH = {name = "Brownstone High School", size = "Large", difficulty = "Professional"},
        PRISON = {name = "Prison", size = "Large", difficulty = "Professional"},
        ASYLUM = {name = "Asylum", size = "Large", difficulty = "Nightmare"},
        MAPLE_LODGE = {name = "Maple Lodge Campsite", size = "Medium", difficulty = "Intermediate"},
        CAMP_WOODWIND = {name = "Camp Woodwind", size = "Medium", difficulty = "Intermediate"},
        SUNNY_MEADOWS = {name = "Sunny Meadows Mental Institution", size = "Large", difficulty = "Nightmare"}
    },
    
    -- Status Messages
    STATUS = {
        LOADING = "Loading system...",
        READY = "System ready",
        ERROR = "System error",
        CONNECTING = "Connecting...",
        CONNECTED = "Connected",
        DISCONNECTED = "Disconnected",
        ACTIVE = "Active",
        INACTIVE = "Inactive",
        ENABLED = "Enabled", 
        DISABLED = "Disabled"
    },
    
    -- File Paths
    PATHS = {
        CONFIG = "config/",
        THEMES = "themes/",
        SOUNDS = "sounds/",
        IMAGES = "images/",
        LOGS = "logs/",
        DATA = "data/"
    }
}

return _G.CheatConstants