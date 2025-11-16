--// Orion Library Super Speed Script + Key System + Themes

-- Load Orion
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

local Window = OrionLib:MakeWindow({Name = "Zephyr's Speed Arsenal", HidePremium = false, SaveConfig = true, ConfigFolder = "ZephyrSpeed"})

-- CONFIG
local CORRECT_KEY = "ZephAccess999"
local KEY_REQUIRED = true
local SUPER_SPEED = 200
local SUPER_JUMP = 75
local DASH_POWER = 120
local Effects = {Trails=false, FOVWarp=false}

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local Camera = workspace.CurrentCamera

-- RESPWAN
Player.CharacterAdded:Connect(function(char)
    Character = char
    Humanoid = char:WaitForChild("Humanoid")
    if Effects.Trails then
        local tr = Instance.new("Trail", Character)
        tr.Lifetime = 0.25
        tr.Color = ColorSequence.new(Color3.fromRGB(0,255,255))
    end
end)

--// Key System Tab
local KeyTab = Window:MakeTab({Name = "🔐 Key System", Icon = "rbxassetid://4483345998", PremiumOnly = false})
KeyTab:AddTextbox({Name = "Enter Key", Default = "", TextDisappear = false, Callback = function(key)
    if key == CORRECT_KEY then
        KEY_REQUIRED = false
        OrionLib:MakeNotification({Name = "ACCESS GRANTED", Content = "Welcome, Zephyr.", Image = "rbxassetid://4483345998", Time = 5})
    else
        OrionLib:MakeNotification({Name = "INVALID KEY", Content = "Try again.", Image = "rbxassetid://4483345998", Time = 5})
    end
end})

--// Movement Tab
local MoveTab = Window:MakeTab({Name = "⚡ Movement", Icon = "rbxassetid://4483345998", PremiumOnly = false})
MoveTab:AddToggle({Name = "Super Speed", Default = false, Callback = function(state)
    if KEY_REQUIRED then return end
    Humanoid.WalkSpeed = state and SUPER_SPEED or 16
end})
MoveTab:AddSlider({Name = "Adjust Speed", Min = 16, Max = 500, Default = SUPER_SPEED, Increment = 1, Callback = function(val)
    if KEY_REQUIRED then return end
    SUPER_SPEED = val
    if MoveTab:GetObjects()[1].Value then
        Humanoid.WalkSpeed = val
    end
end})
MoveTab:AddSlider({Name = "Jump Power", Min = 50, Max = 200, Default = SUPER_JUMP, Increment = 1, Callback = function(val)
    if KEY_REQUIRED then return end
    SUPER_JUMP = val
    Humanoid.JumpPower = val
end})

--// Abilities Tab
local AbilitiesTab = Window:MakeTab({Name = "✨ Abilities", Icon = "rbxassetid://4483345998", PremiumOnly = false})
AbilitiesTab:AddToggle({Name = "Speed Trails", Default = false, Callback = function(state)
    if KEY_REQUIRED then return end
    Effects.Trails = state
    if state then
        local tr = Instance.new("Trail", Character)
        tr.Lifetime = 0.25
        tr.Color = ColorSequence.new(Color3.fromRGB(0,255,255))
    else
        for _,v in pairs(Character:GetChildren()) do if v:IsA("Trail") then v:Destroy() end end
    end
end})
AbilitiesTab:AddToggle({Name = "FOV Warp", Default = false, Callback = function(state)
    if KEY_REQUIRED then return end
    Effects.FOVWarp = state
    Camera.FieldOfView = state and 90 or 70
end})
AbilitiesTab:AddBind({Name = "Dash Key", Default = Enum.KeyCode.E, Hold = false, Callback = function()
    if KEY_REQUIRED then return end
    local root = Character:WaitForChild("HumanoidRootPart")
    local bv = Instance.new("BodyVelocity", root)
    bv.MaxForce = Vector3.new(1e5,1e5,1e5)
    bv.Velocity = root.CFrame.LookVector * DASH_POWER
    game:GetService("Debris"):AddItem(bv, 0.2)
end})
AbilitiesTab:AddButton({Name = "Flash Step (Teleport Forward)", Callback = function()
    if KEY_REQUIRED then return end
    local root = Character:WaitForChild("HumanoidRootPart")
    root.CFrame = root.CFrame * CFrame.new(0,0,-30)
end})
AbilitiesTab:AddButton({Name = "Play Sonic Speed Sound", Callback = function()
    if KEY_REQUIRED then return end
    local s = Instance.new("Sound", Character)
    s.SoundId = "rbxassetid://138248826"
    s.Volume = 2
    s:Play()
    game:GetService("Debris"):AddItem(s, 3)
end})

--// Themes Tab
local ThemeTab = Window:MakeTab({Name = "🎨 Themes", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local Themes = {
    ["Aqua"]={Primary=Color3.fromRGB(0,255,255),Secondary=Color3.fromRGB(0,170,255)},
    ["Blood Red"]={Primary=Color3.fromRGB(200,0,0),Secondary=Color3.fromRGB(120,0,0)},
    ["Shadow"]={Primary=Color3.fromRGB(30,30,30),Secondary=Color3.fromRGB(10,10,10)},
    ["Midnight"]={Primary=Color3.fromRGB(5,5,40),Secondary=Color3.fromRGB(20,20,60)},
    ["Sunset"]={Primary=Color3.fromRGB(255,130,60),Secondary=Color3.fromRGB(255,80,40)},
    ["Lime"]={Primary=Color3.fromRGB(0,255,0),Secondary=Color3.fromRGB(0,150,0)},
    ["Violet"]={Primary=Color3.fromRGB(120,60,255),Secondary=Color3.fromRGB(90,30,200)},
    ["Galaxy"]={Primary=Color3.fromRGB(100,0,180),Secondary=Color3.fromRGB(40,0,80)},
    ["Ocean"]={Primary=Color3.fromRGB(0,100,255),Secondary=Color3.fromRGB(0,50,150)},
    ["Cotton Candy"]={Primary=Color3.fromRGB(255,120,255),Secondary=Color3.fromRGB(255,90,200)},
    ["Gold"]={Primary=Color3.fromRGB(255,215,0),Secondary=Color3.fromRGB(180,150,0)},
    ["Silver"]={Primary=Color3.fromRGB(180,180,180),Secondary=Color3.fromRGB(120,120,120)},
    ["Mint"]={Primary=Color3.fromRGB(120,255,200),Secondary=Color3.fromRGB(80,200,150)},
    ["Cyber Blue"]={Primary=Color3.fromRGB(0,150,255),Secondary=Color3.fromRGB(0,80,150)},
    ["Magenta"]={Primary=Color3.fromRGB(255,0,255),Secondary=Color3.fromRGB(150,0,150)},
    ["Inferno"]={Primary=Color3.fromRGB(255,40,0),Secondary=Color3.fromRGB(150,20,0)},
    ["Toxic"]={Primary=Color3.fromRGB(140,255,0),Secondary=Color3.fromRGB(90,150,0)},
    ["Crystal"]={Primary=Color3.fromRGB(200,255,255),Secondary=Color3.fromRGB(150,220,255)},
    ["Steel"]={Primary=Color3.fromRGB(90,90,90),Secondary=Color3.fromRGB(50,50,50)},
    ["Ruby"]={Primary=Color3.fromRGB(255,30,80),Secondary=Color3.fromRGB(150,20,50)},
    ["Sapphire"]={Primary=Color3.fromRGB(30,80,255),Secondary=Color3.fromRGB(20,40,150)},
    ["Emerald"]={Primary=Color3.fromRGB(0,255,100),Secondary=Color3.fromRGB(0,150,60)},
    ["Cobalt"]={Primary=Color3.fromRGB(0,80,255),Secondary=Color3.fromRGB(0,40,140)},
    ["Nebula"]={Primary=Color3.fromRGB(150,0,200),Secondary=Color3.fromRGB(50,0,100)},
    ["Lavender"]={Primary=Color3.fromRGB(200,160,255),Secondary=Color3.fromRGB(150,100,200)},
    ["Rose"]={Primary=Color3.fromRGB(255,100,140),Secondary=Color3.fromRGB(200,70,110)},
    ["Blizzard"]={Primary=Color3.fromRGB(180,220,255),Secondary=Color3.fromRGB(120,160,255)},
    ["Sandstorm"]={Primary=Color3.fromRGB(255,220,140),Secondary=Color3.fromRGB(200,160,80)},
    ["Abyss"]={Primary=Color3.fromRGB(10,0,20),Secondary=Color3.fromRGB(5,0,10)},
    ["Pure White"]={Primary=Color3.fromRGB(255,255,255),Secondary=Color3.fromRGB(220,220,220)},
    ["Onyx"]={Primary=Color3.fromRGB(0,0,0),Secondary=Color3.fromRGB(40,40,40)},
    ["Frostbite"]={Primary=Color3.fromRGB(140,180,255),Secondary=Color3.fromRGB(80,120,200)},
    ["Blush"]={Primary=Color3.fromRGB(255,170,200),Secondary=Color3.fromRGB(230,120,160)},
}

local themeNames = {}
for name,_ in pairs(Themes) do table.insert(themeNames,name) end
table.sort(themeNames)

ThemeTab:AddDropdown({Name = "Choose Theme", Default = "Aqua", Options = themeNames, Callback = function(theme)
    local t = Themes[theme]
    if not t then return end
    OrionLib:MakeNotification({Name = "Theme Applied", Content = theme.." theme activated.", Image = "rbxassetid://4483345998", Time = 4})
    Window.MainFrame.BackgroundColor3 = t.Secondary
    for _,tab in pairs(Window.Tabs) do
        tab.TabButton.BackgroundColor3 = t.Primary
    end
end})

OrionLib:Init()
