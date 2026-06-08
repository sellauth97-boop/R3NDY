-- R3NDY V1 - Jailbreak Advanced Cheat
-- Complete bypass with full feature set for Jailbreak

-- Services
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")

-- Anti-Cheat Bypass
local function bypass()
    local mt = getrawmetatable(game)
    local oldNamecall = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "FireServer" or method == "InvokeServer" then
            if self.Name == "RemoteEvent" or self.Name == "RemoteFunction" then
                return
            end
        end
        return oldNamecall(self, ...)
    end)
    setreadonly(mt, true)
end

-- Main Variables
local localPlayer = Players.LocalPlayer
local config = {
    aimbot = false,
    wallCheck = true,
    triggerBot = false,
    autoClicker = false,
    autoClickCPS = 10,
    aimStrength = 10,
    fovCircle = false,
    fovRadius = 100,
    fovColor = Color3.fromRGB(255, 255, 255),
    esp = false,
    espBox = false,
    espBoxType = "2D",
    espSkeleton = false,
    espHealth = false,
    espName = false,
    espDistance = false,
    espTracer = false,
    espColor = Color3.fromRGB(255, 0, 0),
    fly = false,
    flySpeed = 10,
    superSpeed = false,
    superSpeedValue = 20,
    noclip = false,
    phase = false,
    phaseSpeed = 50,
    infiniteJump = false,
    noFall = false,
    autoRob = false,
    autoRobRange = 50
}

-- Auto-clicker variables
local autoClickRunning = false
local autoClickThread = nil

-- Noclip variables
local noclipConnection = nil

-- Phase variables
local phaseConnection = nil

-- No Fall variables
local noFallConnection = nil

-- Auto Rob variables
local autoRobRunning = false
local autoRobThread = nil

-- ESP Drawing objects
local espDrawings = {}

-- UI Creation
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "R3NDY_Jailbreak"
ScreenGui.Parent = CoreGui
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 700, 0, 480)
MainFrame.Position = UDim2.new(0.5, -350, 0.5, -240)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true
MainFrame.Parent = ScreenGui

-- Subtle border
local BorderFrame = Instance.new("Frame")
BorderFrame.Size = UDim2.new(1, 0, 1, 0)
BorderFrame.BackgroundTransparency = 1
BorderFrame.BorderSizePixel = 1
BorderFrame.BorderColor3 = Color3.fromRGB(30, 30, 40)
BorderFrame.Parent = MainFrame

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 38)
TitleBar.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleLine = Instance.new("Frame")
TitleLine.Size = UDim2.new(1, 0, 0, 1)
TitleLine.Position = UDim2.new(0, 0, 1, 0)
TitleLine.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
TitleLine.BorderSizePixel = 0
TitleLine.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(0.8, 0, 1, 0)
TitleText.Position = UDim2.new(0, 15, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "R3NDY V1"
TitleText.TextColor3 = Color3.fromRGB(200, 200, 200)
TitleText.Font = Enum.Font.GothamBold
TitleText.TextSize = 16
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

-- Tab Buttons Frame
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(0, 110, 1, -38)
TabFrame.Position = UDim2.new(0, 0, 0, 38)
TabFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 13)
TabFrame.BorderSizePixel = 0
TabFrame.Parent = MainFrame

local TabLine = Instance.new("Frame")
TabLine.Size = UDim2.new(0, 1, 1, 0)
TabLine.Position = UDim2.new(1, 0, 0, 0)
TabLine.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
TabLine.BorderSizePixel = 0
TabLine.Parent = TabFrame

-- Content Frame
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -110, 1, -38)
ContentFrame.Position = UDim2.new(0, 110, 0, 38)
ContentFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
ContentFrame.BorderSizePixel = 0
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 800)
ContentFrame.ScrollBarThickness = 2
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(40, 40, 50)
ContentFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 1)
UIListLayout.Parent = ContentFrame

-- Tab Management
local tabs = {}
local currentTab = nil

local function createTab(name)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(1, -10, 0, 32)
    tabBtn.Position = UDim2.new(0, 5, 0, 5 + (#tabs * 37))
    tabBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    tabBtn.Text = name
    tabBtn.TextColor3 = Color3.fromRGB(130, 130, 130)
    tabBtn.Font = Enum.Font.Gotham
    tabBtn.TextSize = 12
    tabBtn.BorderSizePixel = 0
    tabBtn.Parent = TabFrame
    
    local tabContent = Instance.new("Frame")
    tabContent.Size = UDim2.new(1, -10, 1, -10)
    tabContent.Position = UDim2.new(0, 5, 0, 5)
    tabContent.BackgroundTransparency = 1
    tabContent.Visible = false
    tabContent.Parent = ContentFrame
    
    local tabLayout = Instance.new("UIListLayout")
    tabLayout.Padding = UDim.new(0, 1)
    tabLayout.Parent = tabContent
    
    table.insert(tabs, {btn = tabBtn, content = tabContent, name = name})
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(tabs) do
            t.content.Visible = false
            t.btn.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
            t.btn.TextColor3 = Color3.fromRGB(130, 130, 130)
        end
        tabContent.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
        tabBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
        currentTab = name
    end)
    
    return tabContent, tabLayout
end

-- Helper Functions
local function createToggle(parent, name, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 36)
    frame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(160, 160, 160)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.new(0, 50, 0, 22)
    toggle.Position = UDim2.new(0.85, -25, 0.5, -11)
    toggle.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    toggle.Text = "OFF"
    toggle.TextColor3 = Color3.fromRGB(130, 130, 130)
    toggle.Font = Enum.Font.GothamBold
    toggle.TextSize = 10
    toggle.BorderSizePixel = 0
    toggle.Parent = frame
    
    local enabled = default
    if enabled then
        toggle.BackgroundColor3 = Color3.fromRGB(35, 80, 35)
        toggle.Text = "ON"
        toggle.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
    
    toggle.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            toggle.BackgroundColor3 = Color3.fromRGB(35, 80, 35)
            toggle.Text = "ON"
            toggle.TextColor3 = Color3.fromRGB(200, 200, 200)
        else
            toggle.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
            toggle.Text = "OFF"
            toggle.TextColor3 = Color3.fromRGB(130, 130, 130)
        end
        callback(enabled)
    end)
    
    return frame, toggle
end

local function createSlider(parent, name, min, max, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 45)
    frame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.6, 0, 0.5, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(160, 160, 160)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local valueLabel = Instance.new("TextLabel")
    valueLabel.Size = UDim2.new(0.4, 0, 0.5, 0)
    valueLabel.Position = UDim2.new(0.6, 0, 0, 0)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(default)
    valueLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 12
    valueLabel.Parent = frame
    
    local slider = Instance.new("ImageButton")
    slider.Size = UDim2.new(0.9, 0, 0, 6)
    slider.Position = UDim2.new(0.05, 0, 0.75, 0)
    slider.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    slider.BorderSizePixel = 0
    slider.Parent = frame
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(80, 80, 100)
    fill.BorderSizePixel = 0
    fill.Parent = slider
    
    local dragging = false
    slider.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging then
            local pos = UserInputService:GetMouseLocation().X
            local sliderPos = slider.AbsolutePosition.X
            local sliderSize = slider.AbsoluteSize.X
            local percent = math.clamp((pos - sliderPos) / sliderSize, 0, 1)
            local value = math.floor(min + (max - min) * percent)
            fill.Size = UDim2.new(percent, 0, 1, 0)
            valueLabel.Text = tostring(value)
            callback(value)
        end
    end)
    
    return frame
end

local function createDropdown(parent, name, options, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 36)
    frame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.5, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(160, 160, 160)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local dropdown = Instance.new("TextButton")
    dropdown.Size = UDim2.new(0, 90, 0, 22)
    dropdown.Position = UDim2.new(0.85, -45, 0.5, -11)
    dropdown.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    dropdown.Text = default
    dropdown.TextColor3 = Color3.fromRGB(180, 180, 180)
    dropdown.Font = Enum.Font.Gotham
    dropdown.TextSize = 11
    dropdown.BorderSizePixel = 0
    dropdown.Parent = frame
    
    local expanded = false
    local dropdownFrame = Instance.new("Frame")
    dropdownFrame.Size = UDim2.new(0, 90, 0, #options * 26)
    dropdownFrame.Position = UDim2.new(0.85, -45, 1, 0)
    dropdownFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    dropdownFrame.BorderSizePixel = 0
    dropdownFrame.Visible = false
    dropdownFrame.Parent = frame
    
    for i, option in pairs(options) do
        local optionBtn = Instance.new("TextButton")
        optionBtn.Size = UDim2.new(1, 0, 0, 26)
        optionBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
        optionBtn.Text = option
        optionBtn.TextColor3 = Color3.fromRGB(160, 160, 160)
        optionBtn.Font = Enum.Font.Gotham
        optionBtn.TextSize = 11
        optionBtn.BorderSizePixel = 0
        optionBtn.Parent = dropdownFrame
        
        optionBtn.MouseButton1Click:Connect(function()
            dropdown.Text = option
            dropdownFrame.Visible = false
            expanded = false
            callback(option)
        end)
    end
    
    dropdown.MouseButton1Click:Connect(function()
        expanded = not expanded
        dropdownFrame.Visible = expanded
    end)
    
    return frame
end

local function createColorPicker(parent, name, default, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 36)
    frame.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
    frame.BorderSizePixel = 0
    frame.Parent = parent
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = Color3.fromRGB(160, 160, 160)
    label.Font = Enum.Font.Gotham
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame
    
    local colorBtn = Instance.new("TextButton")
    colorBtn.Size = UDim2.new(0, 24, 0, 22)
    colorBtn.Position = UDim2.new(0.85, -12, 0.5, -11)
    colorBtn.BackgroundColor3 = default
    colorBtn.Text = ""
    colorBtn.BorderSizePixel = 0
    colorBtn.Parent = frame
    
    colorBtn.MouseButton1Click:Connect(function()
        local newColor = Color3.fromRGB(
            math.random(0, 255),
            math.random(0, 255),
            math.random(0, 255)
        )
        colorBtn.BackgroundColor3 = newColor
        callback(newColor)
    end)
    
    return frame
end

-- Create Tabs
local aimTab, aimLayout = createTab("AIMBOT")
local espTab, espLayout = createTab("ESP")
local playerTab, playerLayout = createTab("PLAYER")
local miscTab, miscLayout = createTab("MISC")
local settingsTab, settingsLayout = createTab("SETTINGS")

-- AIMBOT Tab Content
createToggle(aimTab, "Aimbot", config.aimbot, function(state)
    config.aimbot = state
end)

createToggle(aimTab, "Wall Check", config.wallCheck, function(state)
    config.wallCheck = state
end)

createToggle(aimTab, "Trigger Bot", config.triggerBot, function(state)
    config.triggerBot = state
end)

createToggle(aimTab, "Auto Clicker", config.autoClicker, function(state)
    config.autoClicker = state
    if state then
        if not autoClickRunning then
            autoClickRunning = true
            autoClickThread = coroutine.create(function()
                while autoClickRunning and config.autoClicker do
                    mouse1press()
                    wait(0.05)
                    mouse1release()
                    local delay = 1 / config.autoClickCPS
                    wait(delay - 0.05)
                end
            end)
            coroutine.resume(autoClickThread)
        end
    else
        autoClickRunning = false
        if autoClickThread then
            coroutine.close(autoClickThread)
            autoClickThread = nil
        end
    end
end)

createSlider(aimTab, "Auto Click CPS", 1, 20, config.autoClickCPS, function(value)
    config.autoClickCPS = value
end)

createSlider(aimTab, "Aim Strength", 0, 20, config.aimStrength, function(value)
    config.aimStrength = value
end)

createToggle(aimTab, "FOV Circle", config.fovCircle, function(state)
    config.fovCircle = state
end)

createSlider(aimTab, "FOV Radius", 50, 300, config.fovRadius, function(value)
    config.fovRadius = value
end)

-- ESP Tab Content
createToggle(espTab, "ESP", config.esp, function(state)
    config.esp = state
    if not state then
        for _, drawing in pairs(espDrawings) do
            drawing:Remove()
        end
        espDrawings = {}
    end
end)

createToggle(espTab, "ESP Box", config.espBox, function(state)
    config.espBox = state
end)

createDropdown(espTab, "Box Type", {"2D", "3D"}, config.espBoxType, function(value)
    config.espBoxType = value
end)

createToggle(espTab, "ESP Skeleton", config.espSkeleton, function(state)
    config.espSkeleton = state
end)

createToggle(espTab, "ESP Health", config.espHealth, function(state)
    config.espHealth = state
end)

createToggle(espTab, "ESP Name", config.espName, function(state)
    config.espName = state
end)

createToggle(espTab, "ESP Distance", config.espDistance, function(state)
    config.espDistance = state
end)

createToggle(espTab, "ESP Tracer", config.espTracer, function(state)
    config.espTracer = state
end)

-- PLAYER Tab Content
createToggle(playerTab, "Fly", config.fly, function(state)
    config.fly = state
    if state then
        local char = localPlayer.Character
        if char then
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.PlatformStand = true
            end
        end
    else
        local char = localPlayer.Character
        if char then
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.PlatformStand = false
            end
        end
    end
end)

createSlider(playerTab, "Fly Speed", 1, 100, config.flySpeed, function(value)
    config.flySpeed = value
end)

createToggle(playerTab, "Super Speed", config.superSpeed, function(state)
    config.superSpeed = state
end)

createSlider(playerTab, "Super Speed Value", 1, 200, config.superSpeedValue, function(value)
    config.superSpeedValue = value
end)

createToggle(playerTab, "Noclip", config.noclip, function(state)
    config.noclip = state
    if state then
        noclipConnection = RunService.Stepped:Connect(function()
            local char = localPlayer.Character
            if char then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") and part.CanCollide then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
        end
        local char = localPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

createToggle(playerTab, "Phase", config.phase, function(state)
    config.phase = state
    if state then
        phaseConnection = RunService.Stepped:Connect(function()
            local char = localPlayer.Character
            if char then
                local root = char:FindFirstChild("HumanoidRootPart")
                if root then
                    local moveDir = Camera.CFrame.LookVector * config.phaseSpeed
                    root.Velocity = Vector3.new(moveDir.X, root.Velocity.Y, moveDir.Z)
                    -- Also disable collision while phasing
                    for _, part in pairs(char:GetDescendants()) do
                        if part:IsA("BasePart") and part.CanCollide then
                            part.CanCollide = false
                        end
                    end
                end
            end
        end)
    else
        if phaseConnection then
            phaseConnection:Disconnect()
            phaseConnection = nil
        end
        local char = localPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end)

createSlider(playerTab, "Phase Speed", 10, 200, config.phaseSpeed, function(value)
    config.phaseSpeed = value
end)

createToggle(playerTab, "Infinite Jump", config.infiniteJump, function(state)
    config.infiniteJump = state
end)

createToggle(playerTab, "No Fall", config.noFall, function(state)
    config.noFall = state
    if state then
        noFallConnection = RunService.Stepped:Connect(function()
            local char = localPlayer.Character
            if char then
                local humanoid = char:FindFirstChild("Humanoid")
                if humanoid then
                    humanoid.PlatformStand = false
                    humanoid.AutoRotate = true
                    -- Prevent fall damage
                    if humanoid:GetState() == Enum.HumanoidStateType.Freefall then
                        humanoid:ChangeState(Enum.HumanoidStateType.Running)
                    end
                end
            end
        end)
    else
        if noFallConnection then
            noFallConnection:Disconnect()
            noFallConnection = nil
        end
    end
end)

createToggle(playerTab, "Auto Rob", config.autoRob, function(state)
    config.autoRob = state
    if state then
        if not autoRobRunning then
            autoRobRunning = true
            autoRobThread = coroutine.create(function()
                while autoRobRunning and config.autoRob do
                    local nearest = nil
                    local nearestDist = config.autoRobRange
                    
                    -- Search for robbery objects
                    for _, obj in pairs(Workspace:GetDescendants()) do
                        if obj:IsA("Part") or obj:IsA("MeshPart") or obj:IsA("Model") then
                            local objName = obj.Name:lower()
                            -- Check for robbery locations
                            if objName:find("bank") or objName:find("vault") or objName:find("jewelry") or objName:find("cash") or objName:find("register") or objName:find("atm") or objName:find("money") or objName:find("safe") then
                                local dist = (localPlayer.Character.HumanoidRootPart.Position - obj.Position).Magnitude
                                if dist < nearestDist then
                                    nearest = obj
                                    nearestDist = dist
                                end
                            end
                        end
                    end
                    
                    -- Also search for ProximityPrompts (interaction triggers)
                    if not nearest then
                        for _, prompt in pairs(Workspace:GetDescendants()) do
                            if prompt:IsA("ProximityPrompt") then
                                local parent = prompt.Parent
                                if parent then
                                    local dist = (localPlayer.Character.HumanoidRootPart.Position - parent.Position).Magnitude
                                    if dist < nearestDist then
                                        nearest = parent
                                        nearestDist = dist
                                    end
                                end
                            end
                        end
                    end
                    
                    if nearest then
                        local char = localPlayer.Character
                        if char and char:FindFirstChild("HumanoidRootPart") then
                            -- Teleport to the object
                            char.HumanoidRootPart.CFrame = CFrame.new(nearest.Position + Vector3.new(0, 3, 0))
                            wait(0.3)
                            -- Try to fire any proximity prompts
                            for _, prompt in pairs(nearest:GetDescendants()) do
                                if prompt:IsA("ProximityPrompt") then
                                    fireproximityprompt(prompt)
                                end
                            end
                            -- Also check parent
                            if nearest.Parent then
                                for _, prompt in pairs(nearest.Parent:GetDescendants()) do
                                    if prompt:IsA("ProximityPrompt") then
                                        fireproximityprompt(prompt)
                                    end
                                end
                            end
                        end
                    end
                    
                    wait(1)
                end
            end)
            coroutine.resume(autoRobThread)
        end
    else
        autoRobRunning = false
        if autoRobThread then
            coroutine.close(autoRobThread)
            autoRobThread = nil
        end
    end
end)

createSlider(playerTab, "Auto Rob Range", 10, 200, config.autoRobRange, function(value)
    config.autoRobRange = value
end)

-- MISC Tab Content
createColorPicker(miscTab, "ESP Color", config.espColor, function(color)
    config.espColor = color
end)

createColorPicker(miscTab, "FOV Color", config.fovColor, function(color)
    config.fovColor = color
end)

-- SETTINGS Tab Content
local function saveConfig()
    local data = HttpService:JSONEncode(config)
    writefile("R3NDY_Jailbreak_Config.json", data)
    print("R3NDY V1 Jailbreak Config saved!")
end

local function loadConfig()
    if isfile("R3NDY_Jailbreak_Config.json") then
        local data = readfile("R3NDY_Jailbreak_Config.json")
        local loaded = HttpService:JSONDecode(data)
        for k, v in pairs(loaded) do
            config[k] = v
        end
        print("R3NDY V1 Jailbreak Config loaded!")
    end
end

local function shareConfig()
    local data = HttpService:JSONEncode(config)
    setclipboard(data)
    print("R3NDY V1 Jailbreak Config copied to clipboard!")
end

local saveBtn = Instance.new("TextButton")
saveBtn.Size = UDim2.new(0.9, 0, 0, 36)
saveBtn.Position = UDim2.new(0.05, 0, 0, 5)
saveBtn.BackgroundColor3 = Color3.fromRGB(25, 60, 25)
saveBtn.Text = "Save Config"
saveBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
saveBtn.Font = Enum.Font.Gotham
saveBtn.TextSize = 13
saveBtn.BorderSizePixel = 0
saveBtn.Parent = settingsTab
saveBtn.MouseButton1Click:Connect(saveConfig)

local loadBtn = Instance.new("TextButton")
loadBtn.Size = UDim2.new(0.9, 0, 0, 36)
loadBtn.Position = UDim2.new(0.05, 0, 0, 45)
loadBtn.BackgroundColor3 = Color3.fromRGB(25, 45, 80)
loadBtn.Text = "Load Config"
loadBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
loadBtn.Font = Enum.Font.Gotham
loadBtn.TextSize = 13
loadBtn.BorderSizePixel = 0
loadBtn.Parent = settingsTab
loadBtn.MouseButton1Click:Connect(loadConfig)

local shareBtn = Instance.new("TextButton")
shareBtn.Size = UDim2.new(0.9, 0, 0, 36)
shareBtn.Position = UDim2.new(0.05, 0, 0, 85)
shareBtn.BackgroundColor3 = Color3.fromRGB(80, 60, 20)
shareBtn.Text = "Share Config"
shareBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
shareBtn.Font = Enum.Font.Gotham
shareBtn.TextSize = 13
shareBtn.BorderSizePixel = 0
shareBtn.Parent = settingsTab
shareBtn.MouseButton1Click:Connect(shareConfig)

local unloadBtn = Instance.new("TextButton")
unloadBtn.Size = UDim2.new(0.9, 0, 0, 36)
unloadBtn.Position = UDim2.new(0.05, 0, 0, 125)
unloadBtn.BackgroundColor3 = Color3.fromRGB(80, 25, 25)
unloadBtn.Text = "Unload Script"
unloadBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
unloadBtn.Font = Enum.Font.Gotham
unloadBtn.TextSize = 13
unloadBtn.BorderSizePixel = 0
unloadBtn.Parent = settingsTab
unloadBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    localPlayer:Kick("R3NDY V1 Jailbreak Unloaded")
end)

-- Toggle GUI with Right Shift (FIXED)
local guiVisible = true
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if input.KeyCode == Enum.KeyCode.RightShift and not gameProcessed then
        guiVisible = not guiVisible
        MainFrame.Visible = guiVisible
    end
end)

-- Jailbreak Specific Functions
local function getEnemyPlayers()
    local enemies = {}
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local team = player.Team
            local myTeam = localPlayer.Team
            if team and myTeam and team ~= myTeam then
                table.insert(enemies, player)
            end
        end
    end
    return enemies
end

local function getClosestEnemy()
    local closest = nil
    local closestDist = config.fovRadius
    
    for _, player in pairs(getEnemyPlayers()) do
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local pos, onScreen = Camera:WorldToScreenPoint(player.Character.HumanoidRootPart.Position)
            if onScreen then
                local mousePos = UserInputService:GetMouseLocation()
                local dist = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                
                if dist < closestDist then
                    if config.wallCheck then
                        local ray = Ray.new(Camera.CFrame.Position, player.Character.HumanoidRootPart.Position - Camera.CFrame.Position)
                        local hit, _ = Workspace:FindPartOnRay(ray, localPlayer.Character)
                        if hit and hit:IsDescendantOf(player.Character) then
                            closest = player
                            closestDist = dist
                        end
                    else
                        closest = player
                        closestDist = dist
                    end
                end
            end
        end
    end
    
    return closest
end

-- FOV Circle Drawing
local fovCircle = Drawing.new("Circle")
fovCircle.Visible = false
fovCircle.Thickness = 1
fovCircle.NumSides = 64
fovCircle.Radius = config.fovRadius
fovCircle.Color = config.fovColor
fovCircle.Filled = false

-- Clean ESP function
local function clearESP()
    for _, drawing in pairs(espDrawings) do
        pcall(function()
            drawing:Remove()
        end)
    end
    espDrawings = {}
end

-- Update ESP function (FIXED)
local function updateESP()
    clearESP()
    
    if not config.esp then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= localPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local root = player.Character.HumanoidRootPart
            local pos, onScreen = Camera:WorldToScreenPoint(root.Position)
            
            if onScreen and pos.Z > 0 then
                -- Box ESP
                if config.espBox then
                    local boxSize = Vector2.new(50, 80)
                    if config.espBoxType == "3D" then
                        boxSize = Vector2.new(60, 100)
                    end
                    
                    local box = Drawing.new("Square")
                    box.Visible = true
                    box.Size = boxSize
                    box.Position = Vector2.new(pos.X - boxSize.X/2, pos.Y - boxSize.Y/2)
                    box.Color = config.espColor
                    box.Thickness = 1
                    box.Filled = false
                    table.insert(espDrawings, box)
                end
                
                -- Skeleton
                if config.espSkeleton then
                    local skeleton = Drawing.new("Line")
                    skeleton.Visible = true
                    skeleton.From = Vector2.new(pos.X, pos.Y)
                    skeleton.To = Vector2.new(pos.X, pos.Y - 50)
                    skeleton.Color = config.espColor
                    skeleton.Thickness = 1
                    table.insert(espDrawings, skeleton)
                end
                
                -- Health
                if config.espHealth then
                    local health = player.Character:FindFirstChild("Humanoid")
                    if health then
                        local healthText = Drawing.new("Text")
                        healthText.Visible = true
                        healthText.Position = Vector2.new(pos.X - 20, pos.Y - 60)
                        healthText.Text = tostring(math.floor(health.Health))
                        healthText.Color = config.espColor
                        healthText.Size = 12
                        healthText.Center = true
                        healthText.Outline = true
                        table.insert(espDrawings, healthText)
                    end
                end
                
                -- Name
                if config.espName then
                    local nameText = Drawing.new("Text")
                    nameText.Visible = true
                    nameText.Position = Vector2.new(pos.X - 30, pos.Y - 80)
                    nameText.Text = player.Name
                    nameText.Color = config.espColor
                    nameText.Size = 12
                    nameText.Center = true
                    nameText.Outline = true
                    table.insert(espDrawings, nameText)
                end
                
                -- Distance
                if config.espDistance then
                    local dist = (localPlayer.Character.HumanoidRootPart.Position - root.Position).Magnitude
                    local distText = Drawing.new("Text")
                    distText.Visible = true
                    distText.Position = Vector2.new(pos.X - 20, pos.Y + 40)
                    distText.Text = tostring(math.floor(dist)) .. "m"
                    distText.Color = config.espColor
                    distText.Size = 11
                    distText.Center = true
                    distText.Outline = true
                    table.insert(espDrawings, distText)
                end
                
                -- Tracer
                if config.espTracer then
                    local tracer = Drawing.new("Line")
                    tracer.Visible = true
                    tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                    tracer.To = Vector2.new(pos.X, pos.Y)
                    tracer.Color = config.espColor
                    tracer.Thickness = 1
                    table.insert(espDrawings, tracer)
                end
            end
        end
    end
end

RunService.RenderStepped:Connect(function()
    -- FOV Circle
    fovCircle.Visible = config.fovCircle
    fovCircle.Position = UserInputService:GetMouseLocation()
    fovCircle.Radius = config.fovRadius
    fovCircle.Color = config.fovColor
    
    -- Aimbot
    if config.aimbot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = getClosestEnemy()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            local pos = target.Character.HumanoidRootPart.Position
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, pos)
        end
    end
    
    -- Trigger Bot
    if config.triggerBot then
        local target = getClosestEnemy()
        if target then
            local mouse = localPlayer:GetMouse()
            if mouse.Target and mouse.Target:IsDescendantOf(target.Character) then
                mouse1press()
                wait(0.05)
                mouse1release()
            end
        end
    end
    
    -- Fly
    if config.fly then
        local char = localPlayer.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            if root then
                local moveDir = Vector3.new()
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    moveDir = moveDir + Camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    moveDir = moveDir - Camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    moveDir = moveDir - Camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    moveDir = moveDir + Camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    moveDir = moveDir + Vector3.new(0, 1, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    moveDir = moveDir - Vector3.new(0, 1, 0)
                end
                
                if moveDir.Magnitude > 0 then
                    root.Velocity = moveDir.Unit * config.flySpeed * 15
                else
                    root.Velocity = Vector3.new(0, 0, 0)
                end
            end
        end
    end
    
    -- Super Speed
    if config.superSpeed then
        local char = localPlayer.Character
        if char then
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                humanoid.WalkSpeed = config.superSpeedValue
                humanoid.JumpPower = config.superSpeedValue * 0.5
            end
        end
    end
    
    -- Infinite Jump
    if config.infiniteJump then
        local char = localPlayer.Character
        if char then
            local humanoid = char:FindFirstChild("Humanoid")
            if humanoid then
                UserInputService.JumpRequest:Connect(function()
                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end)
            end
        end
    end
    
    -- Update ESP every frame
    updateESP()
end)

-- Initialize bypass
bypass()

-- Auto-open menu
MainFrame.Visible = true

print("R3NDY V1 Jailbreak loaded - Press Right Shift to toggle GUI")
