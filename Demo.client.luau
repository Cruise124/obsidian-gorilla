-- LocalScript: StarterPlayer > StarterPlayerScripts.
-- ModuleScript: ReplicatedStorage > ObsidianCustom > Library.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Library = require(ReplicatedStorage:WaitForChild("ObsidianCustom"):WaitForChild("Library"))

local Window = Library:CreateWindow({
    Title = "GORILLA",
    Footer = "CUSTOM UI / 01",
    ToggleKeybind = Enum.KeyCode.RightShift,
})

local Preview = Window:AddTab("Preview")
local Appearance = Window:AddTab("Appearance")
local Controls = Preview:AddLeftGroupbox("Controls")
local Status = Preview:AddRightGroupbox("Preview state")
local StateLabel = Status:AddLabel("Enabled: false")

Controls:AddToggle("DemoEnabled", { Text = "Enable preview", Default = false })
Library.Toggles.DemoEnabled:OnChanged(function(Value)
    StateLabel:SetText("Enabled: " .. tostring(Value))
end)
Controls:AddSlider("DemoIntensity", {
    Text = "Intensity", Default = 50, Min = 0, Max = 100, Rounding = 0,
})
Controls:AddDropdown("DemoMode", {
    Text = "Mode", Values = { "Default", "Quiet", "Detailed" }, Default = "Default",
})
Controls:AddInput("DemoName", { Text = "Profile name", Default = "gorilla ltn" })
Controls:AddButton("Test notification", function()
    Library:Notify("Custom Obsidian is ready", 3)
end)
Status:AddLabel("RightShift toggles the window.")
Status:AddLabel("These controls demonstrate UI only.")

local Colors = Appearance:AddLeftGroupbox("Palette")
local Defaults = {}
for _, Entry in ipairs({
    { "Accent", "AccentColor" },
    { "Background", "BackgroundColor" },
    { "Surface", "MainColor" },
    { "Outline", "OutlineColor" },
    { "Text", "FontColor" },
}) do
    local Key = Entry[2]
    Defaults[Key] = Library.Scheme[Key]
    Colors:AddLabel(Entry[1]):AddColorPicker("Custom_" .. Key, {
        Title = Entry[1], Default = Library.Scheme[Key],
        Callback = function(Value)
            Library.Scheme[Key] = Value
            Library:UpdateColorsUsingRegistry()
        end,
    })
end
Colors:AddButton("Reset palette", function()
    for Key, Value in pairs(Defaults) do
        Library.Options["Custom_" .. Key]:SetValueRGB(Value)
    end
end)

local Layout = Appearance:AddRightGroupbox("Typography & layout")
Layout:AddDropdown("CustomFont", {
    Text = "Font", Values = { "Gotham", "SourceSans", "Code" }, Default = "Gotham",
    Callback = function(Value)
        Library:SetFont(Enum.Font[Value])
    end,
})
Layout:AddDropdown("CustomScale", {
    Text = "Scale", Values = { "75%", "100%", "125%", "150%" }, Default = "100%",
    Callback = function(Value)
        Library:SetDPIScale(tonumber((Value:gsub("%%", ""))))
    end,
})
Layout:AddSlider("CustomCorners", {
    Text = "Corner radius", Default = 9, Min = 0, Max = 16, Rounding = 0,
    Callback = function(Value)
        Window:SetCornerRadius(Value)
    end,
})
Layout:AddButton("Unload UI", function()
    Library:Unload()
end)
