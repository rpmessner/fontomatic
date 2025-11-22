-- Font-o-matic Font Management
-- Applies custom fonts to various game elements

local FM = Fontomatic

-- Helper function to set a font object
local function SetFont(fontObject, path, size, outline)
    if fontObject and fontObject.SetFont then
        local flags = outline
        if outline == "NONE" then
            flags = ""
        end
        fontObject:SetFont(path, size, flags)
    end
end

-- Apply chat fonts
function FM:ApplyChatFonts()
    local settings = self.db.fonts.chat

    -- Main chat frames (1-10)
    for i = 1, NUM_CHAT_WINDOWS do
        local chatFrame = _G["ChatFrame"..i]
        if chatFrame then
            local font, _, flags = chatFrame:GetFont()
            SetFont(chatFrame, settings.path, settings.size, settings.outline)

            -- Also set the tab font
            local tab = _G["ChatFrame"..i.."Tab"]
            if tab and tab.Text then
                SetFont(tab.Text, settings.path, settings.size - 1, settings.outline)
            end
        end
    end

    -- Combat log
    if COMBATLOG then
        SetFont(COMBATLOG, settings.path, settings.size, settings.outline)
    end
end

-- Apply system fonts
function FM:ApplySystemFonts()
    local settings = self.db.fonts.system

    -- List of common system fonts to modify
    local systemFonts = {
        -- Game fonts
        GameFontNormal,
        GameFontNormalSmall,
        GameFontNormalLarge,
        GameFontHighlight,
        GameFontHighlightSmall,
        GameFontHighlightLarge,
        GameFontDisable,
        GameFontDisableSmall,
        GameFontDisableLarge,

        -- Tooltip fonts
        GameTooltipText,
        GameTooltipTextSmall,
        GameTooltipHeaderText,

        -- Number fonts
        NumberFontNormal,
        NumberFontNormalSmall,
        NumberFontNormalLarge,

        -- System font
        SystemFont,
        SystemFont_Outline_Small,
        SystemFont_Small,
        SystemFont_Tiny,
        SystemFont_Large,
        SystemFont_Med1,
        SystemFont_Med2,
        SystemFont_Med3,

        -- Quest fonts
        QuestFont,
        QuestFontNormalSmall,

        -- Mail fonts
        MailFont_Large,

        -- Invoice fonts
        InvoiceFont_Med,
        InvoiceFont_Small,

        -- Tooltip fonts
        Tooltip_Med,
        Tooltip_Small,

        -- Game font normal
        GameFont_Gigantic,
    }

    for _, fontObject in pairs(systemFonts) do
        if fontObject then
            local _, currentSize, currentFlags = fontObject:GetFont()
            -- Keep relative sizing by using the current size as a reference
            SetFont(fontObject, settings.path, currentSize or settings.size, settings.outline)
        end
    end
end

-- Apply nameplate fonts (floating names above characters)
function FM:ApplyNameplateFonts()
    local settings = self.db.fonts.nameplate

    -- SystemFont_NamePlate is used for names above characters when nameplates aren't showing
    if SystemFont_NamePlate then
        SetFont(SystemFont_NamePlate, settings.path, settings.size, settings.outline)
    end

    if SystemFont_LargeNamePlate then
        SetFont(SystemFont_LargeNamePlate, settings.path, settings.size + 2, settings.outline)
    end

    if SystemFont_NamePlateFixed then
        SetFont(SystemFont_NamePlateFixed, settings.path, settings.size, settings.outline)
    end

    if SystemFont_LargeNamePlateFixed then
        SetFont(SystemFont_LargeNamePlateFixed, settings.path, settings.size + 2, settings.outline)
    end
end

-- Apply combat text fonts (scrolling combat text)
function FM:ApplyCombatFonts()
    local settings = self.db.fonts.combat

    -- Combat text fonts
    if CombatTextFont then
        SetFont(CombatTextFont, settings.path, settings.size, settings.outline)
    end

    -- Damage fonts
    if NumberFont_OutlineThick_Mono_Small then
        SetFont(NumberFont_OutlineThick_Mono_Small, settings.path, settings.size - 4, settings.outline)
    end

    if NumberFont_Outline_Huge then
        SetFont(NumberFont_Outline_Huge, settings.path, settings.size + 10, settings.outline)
    end

    if NumberFont_Outline_Large then
        SetFont(NumberFont_Outline_Large, settings.path, settings.size + 4, settings.outline)
    end

    if NumberFont_Outline_Med then
        SetFont(NumberFont_Outline_Med, settings.path, settings.size, settings.outline)
    end

    if NumberFont_Shadow_Small then
        SetFont(NumberFont_Shadow_Small, settings.path, settings.size - 4, settings.outline)
    end

    if NumberFont_Shadow_Med then
        SetFont(NumberFont_Shadow_Med, settings.path, settings.size, settings.outline)
    end
end
