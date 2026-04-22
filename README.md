# 6sins UI Library

A modern, minimalist, and smooth glassmorphism UI library for Roblox.

## Features
- **Glassmorphism**: Beautiful semi-transparent UI with blur effects.
- **7 Themes**: Lust, Gluttony, Greed, Sloth, Wrath, Envy, Pride.
- **Smooth Animations**: Powered by TweenService.
- **Non-OOP**: Easy to use functional approach.
- **Minimize**: Collapse the window to save screen space.

## Usage
```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USERNAME/6sins/main/init.lua"))()

local Window = Library.CreateWindow({
    Title = "6sins UI",
    Theme = "Lust" -- Lust, Gluttony, Greed, Sloth, Wrath, Envy, Pride
})

local Tab = Window:CreateTab("Main")

Tab:AddButton("Click Me", function()
    print("Button Clicked!")
end)

Tab:AddToggle("Toggle Me", true, function(state)
    print("Toggle State:", state)
end)

Tab:AddSlider("Slider Me", 0, 100, 50, function(val)
    print("Slider Value:", val)
end)
```

## Hierarchy
- `init.lua`: Entry point.
- `src/Core.lua`: Main window logic.
- `src/Themes.lua`: Theme definitions.
- `src/Components.lua`: UI elements.
- `src/Utils.lua`: Utility functions.
