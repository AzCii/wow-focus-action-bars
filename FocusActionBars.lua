local addonName = ...

-- Standard Blizzard action bars (Action Bar 2 through 8)
local BARS = {
    { key = "MultiBarBottomLeft",  label = "Action Bar 2 (Bottom Left)" },
    { key = "MultiBarBottomRight", label = "Action Bar 3 (Bottom Right)" },
    { key = "MultiBarRight",       label = "Action Bar 4 (Right 1)" },
    { key = "MultiBarLeft",        label = "Action Bar 5 (Right 2)" },
    { key = "MultiBar5",           label = "Action Bar 6" },
    { key = "MultiBar6",           label = "Action Bar 7" },
    { key = "MultiBar7",           label = "Action Bar 8" },
}

local pendingAttributeUpdate = false

local function UpdateButtonAttributes()
    if InCombatLockdown() then
        pendingAttributeUpdate = true
        return
    end

    pendingAttributeUpdate = false
    if not FocusActionBarsDB then return end

    for _, bar in ipairs(BARS) do
        local isEnabled = FocusActionBarsDB[bar.key] and true or false
        local targetUnit = isEnabled and "focus" or nil

        for i = 1, 12 do
            local button = _G[bar.key .. "Button" .. i]
            if button then
                button:SetAttribute("unit", targetUnit)
            end
        end
    end
end

local function UpdateBars()
    if not FocusActionBarsDB then return end
    local hasFocus = UnitExists("focus")

    for _, bar in ipairs(BARS) do
        local frame = _G[bar.key]
        if frame then
            if FocusActionBarsDB[bar.key] then
                frame:SetAlpha(hasFocus and 1 or 0)
            else
                -- Restore visibility if the bar is unchecked in settings
                frame:SetAlpha(1)
            end
        end
    end

    UpdateButtonAttributes()
end

local function CreateSettingsPanel()
    -- Modern Retail Settings API
    if Settings and Settings.RegisterVerticalLayoutCategory then
        local category = Settings.RegisterVerticalLayoutCategory("FocusActionBars")

        for _, bar in ipairs(BARS) do
            if _G[bar.key] then
                local setting = Settings.RegisterAddOnSetting(
                    category,
                    addonName .. "_" .. bar.key,
                    bar.key,
                    FocusActionBarsDB,
                    Settings.VarType.Boolean,
                    bar.label,
                    false
                )
                Settings.SetOnValueChangedCallback(addonName .. "_" .. bar.key, UpdateBars)
                Settings.CreateCheckbox(category, setting, "Hide this bar unless you have a focus target, and cast its spells on focus.")
            end
        end

        Settings.RegisterAddOnCategory(category)
    else
        -- Fallback for older clients
        local panel = CreateFrame("Frame")
        panel.name = "FocusActionBars"

        local title = panel:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
        title:SetPoint("TOPLEFT", 16, -16)
        title:SetText("FocusActionBars")

        local yOffset = -50
        for _, bar in ipairs(BARS) do
            if _G[bar.key] then
                local cb = CreateFrame("CheckButton", nil, panel, "InterfaceOptionsCheckButtonTemplate")
                cb:SetPoint("TOPLEFT", 16, yOffset)
                cb.Text:SetText(bar.label)
                cb:SetChecked(FocusActionBarsDB[bar.key])
                cb:SetScript("OnClick", function(self)
                    FocusActionBarsDB[bar.key] = self:GetChecked() and true or false
                    UpdateBars()
                end)
                yOffset = yOffset - 30
            end
        end

        if InterfaceOptions_AddCategory then
            InterfaceOptions_AddCategory(panel)
        end
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
eventFrame:RegisterEvent("PLAYER_FOCUS_CHANGED")
eventFrame:RegisterEvent("PLAYER_REGEN_ENABLED")

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == addonName then
        FocusActionBarsDB = FocusActionBarsDB or {}
        CreateSettingsPanel()
    elseif event == "PLAYER_ENTERING_WORLD" or event == "PLAYER_FOCUS_CHANGED" then
        UpdateBars()
    elseif event == "PLAYER_REGEN_ENABLED" and pendingAttributeUpdate then
        UpdateButtonAttributes()
    end
end)