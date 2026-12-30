-- src/loadstring.lua
-- Dieses Skript definiert eine Funktion, die einen UI-Code‑String lädt und in Roblox erstellt.
-- Es kann aus anderen Lua‑Skripten aufgerufen werden, um die UI zu initialisieren.

local uiCode = [[
    -- Neues Frame erstellen
    local frame = Instance.new("Frame")
    frame.Name = "MyUIPanel"
    frame.Size = UDim2.new(0, 300, 0, 200)
    frame.Position = UDim2.new(0, 50, 0, 50)
    frame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    frame.BackgroundTransparency = 0.5

    -- Label hinzufügen
    local label = Instance.new("TextLabel")
    label.Name = "Header"
    label.Text = "ESP & Aimbot UI"
    label.Size = UDim2.new(1, 0, 0.1, 0)
    label.Position = UDim2.new(0, 0, 0, 0)
    label.BackgroundTransparency = 0.8
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Parent = frame

    -- Button hinzufügen
    local button = Instance.new("TextButton")
    button.Name = "RunButton"
    button.Text = "Run"
    button.Size = UDim2.new(1, 0, 0.1, 0)
    button.Position = UDim2.new(0, 0, 0.9, 0)
    button.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Parent = frame

    -- Frame an StarterGui anhängen
    frame.Parent = game.StarterGui
]]

-- Funktion zum Laden des UI-Strings
local function loadUI()
    local func = loadstring(uiCode)
    func()
end

return loadUI
