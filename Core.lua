-- Font-o-matic Core
-- Font customization for chat, system, nameplates, and combat text

local ADDON_NAME, private = ...

-- Create main addon object
Fontomatic = {}
local FM = Fontomatic

-- Default font paths (you can change these to any font file in the WoW folders)
-- Common WoW fonts:
-- "Fonts\\FRIZQT__.TTF" (default UI font)
-- "Fonts\\ARIALN.TTF" (Arial Narrow)
-- "Fonts\\skurri.ttf" (Skurri)
-- "Fonts\\MORPHEUS.TTF" (Morpheus)

-- Default settings
local defaults = {
    fonts = {
        chat = {
            path = "Fonts\\FRIZQT__.TTF",
            size = 12,
            outline = "NONE", -- NONE, OUTLINE, THICKOUTLINE, MONOCHROME
        },
        system = {
            path = "Fonts\\FRIZQT__.TTF",
            size = 12,
            outline = "NONE",
        },
        nameplate = {
            path = "Fonts\\FRIZQT__.TTF",
            size = 10,
            outline = "OUTLINE",
        },
        combat = {
            path = "Fonts\\FRIZQT__.TTF",
            size = 18,
            outline = "OUTLINE",
        },
    }
}

-- Initialize addon
function FM:Initialize()
    -- Setup saved variables
    if not FontomaticDB then
        FontomaticDB = CopyTable(defaults)
    end

    -- Merge any new defaults with saved settings
    for category, settings in pairs(defaults.fonts) do
        if not FontomaticDB.fonts[category] then
            FontomaticDB.fonts[category] = CopyTable(settings)
        end
    end

    self.db = FontomaticDB

    -- Apply fonts
    self:ApplyAllFonts()

    print("|cffff9900Font-o-matic|r loaded! Use /fontomatic for options.")
end

-- Apply all font changes
function FM:ApplyAllFonts()
    self:ApplyChatFonts()
    self:ApplySystemFonts()
    self:ApplyNameplateFonts()
    self:ApplyCombatFonts()
end

-- Event frame
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", function(self, event, addon)
    if addon == ADDON_NAME then
        FM:Initialize()
        eventFrame:UnregisterEvent("ADDON_LOADED")
    end
end)

-- Slash command
SLASH_FONTOMATIC1 = "/fontomatic"
SLASH_FONTOMATIC2 = "/font"
SlashCmdList["FONTOMATIC"] = function(msg)
    local args = {strsplit(" ", msg)}
    local cmd = args[1] and args[1]:lower() or ""

    if cmd == "reset" then
        FontomaticDB = CopyTable(defaults)
        FM.db = FontomaticDB
        FM:ApplyAllFonts()
        print("|cffff9900Font-o-matic:|r Fonts reset to defaults")
    elseif cmd == "reload" then
        FM:ApplyAllFonts()
        print("|cffff9900Font-o-matic:|r Fonts reloaded")
    else
        print("|cffff9900Font-o-matic|r")
        print("Commands:")
        print("  /fontomatic reset - Reset all fonts to defaults")
        print("  /fontomatic reload - Reload font settings")
        print("")
        print("To customize fonts, edit FontomaticDB in your saved variables")
        print("Current settings:")
        for category, settings in pairs(FM.db.fonts) do
            print(string.format("  %s: %s (%d)", category, settings.path, settings.size))
        end
    end
end
