local Core = require("./src/Core")
local Components = require("./src/Components")
local Themes = require("./src/Themes")

local Library = {}

function Library.CreateWindow(options)
    local Window = Core.CreateWindow(options)
    
    local TabMethods = {}
    
    function TabMethods:AddButton(text, callback)
        return Components.CreateButton(self, text, callback)
    end
    
    function TabMethods:AddToggle(text, default, callback)
        return Components.CreateToggle(self, text, default, callback)
    end
    
    function TabMethods:AddSlider(text, min, max, default, callback)
        return Components.CreateSlider(self, text, min, max, default, callback)
    end
    
    function TabMethods:AddDropdown(text, options, callback)
        return Components.CreateDropdown(self, text, options, callback)
    end
    
    function TabMethods:AddInput(text, placeholder, callback)
        return Components.CreateInput(self, text, placeholder, callback)
    end
    
    function TabMethods:AddLabel(text)
        return Components.CreateLabel(self, text)
    end
    
    function TabMethods:AddSection(text)
        return Components.CreateSection(self, text)
    end

    local OriginalCreateTab = Window.CreateTab
    function Window:CreateTab(name)
        local TabPage = OriginalCreateTab(self, name)
        setmetatable(TabPage, {__index = TabMethods})
        return TabPage
    end

    return Window
end

return Library
