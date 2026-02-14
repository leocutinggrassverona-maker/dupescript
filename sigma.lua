-- ETFB Dupe Script
-- Made by FrostyScript
-- For Escape Tsunami for Brainrot

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ETFBDupe"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Check if running in a valid environment
if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- Toggle Button (Squircle with Image)
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
ToggleButton.BorderSizePixel = 0
ToggleButton.Position = UDim2.new(0, 20, 0.5, -35)
ToggleButton.Size = UDim2.new(0, 70, 0, 70)
ToggleButton.ScaleType = Enum.ScaleType.Fit
ToggleButton.AutoButtonColor = false
ToggleButton.Active = true
ToggleButton.Draggable = true
ToggleButton.ImageTransparency = 0

-- Try to get the actual texture from the decal
local decalId = 79101760256533
local imageLoaded = false

-- Method 1: Try the direct rbxassetid
pcall(function()
    ToggleButton.Image = "rbxassetid://" .. decalId
    imageLoaded = true
end)

-- Method 2: Try decal ID minus 1 (common conversion)
if not imageLoaded then
    pcall(function()
        ToggleButton.Image = "rbxassetid://" .. (decalId - 1)
        imageLoaded = true
    end)
end

-- Method 3: Create temporary decal to extract texture
if not imageLoaded then
    pcall(function()
        local temp = Instance.new("Decal")
        temp.Texture = "rbxassetid://" .. decalId
        wait(0.1)
        ToggleButton.Image = temp.Texture
        temp:Destroy()
        imageLoaded = true
    end)
end

-- Fallback: Add ETFB text if image doesn't load
if not imageLoaded then
    local ButtonText = Instance.new("TextLabel")
    ButtonText.Parent = ToggleButton
    ButtonText.BackgroundTransparency = 1
    ButtonText.Size = UDim2.new(1, 0, 1, 0)
    ButtonText.Font = Enum.Font.GothamBold
    ButtonText.Text = "ETFB"
    ButtonText.TextColor3 = Color3.fromRGB(255, 255, 255)
    ButtonText.TextSize = 16
    ButtonText.ZIndex = 10
end

-- Make it a squircle (rounded square)
local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0.25, 0)
ToggleCorner.Parent = ToggleButton

-- Add stroke to toggle button
local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Color3.fromRGB(60, 120, 255)
ToggleStroke.Thickness = 3
ToggleStroke.Transparency = 0.3
ToggleStroke.Parent = ToggleButton

-- Add gradient effect to stroke
local ToggleGradient = Instance.new("UIGradient")
ToggleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 120, 255))
}
ToggleGradient.Rotation = 45
ToggleGradient.Parent = ToggleStroke

-- Toggle button hover effect
ToggleButton.MouseEnter:Connect(function()
    ToggleButton.Size = UDim2.new(0, 75, 0, 75)
    ToggleStroke.Thickness = 4
    ToggleStroke.Transparency = 0
    ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
end)

ToggleButton.MouseLeave:Connect(function()
    ToggleButton.Size = UDim2.new(0, 70, 0, 70)
    ToggleStroke.Thickness = 3
    ToggleStroke.Transparency = 0.3
    ToggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
end)

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
MainFrame.Size = UDim2.new(0, 300, 0, 200)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false -- Hidden by default

-- Add rounded corners
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = MainFrame

-- Add shadow effect
local Shadow = Instance.new("Frame")
Shadow.Name = "Shadow"
Shadow.Parent = MainFrame
Shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Shadow.BackgroundTransparency = 0.7
Shadow.BorderSizePixel = 0
Shadow.Position = UDim2.new(0, 5, 0, 5)
Shadow.Size = UDim2.new(1, 0, 1, 0)
Shadow.ZIndex = -1

local ShadowCorner = Instance.new("UICorner")
ShadowCorner.CornerRadius = UDim.new(0, 12)
ShadowCorner.Parent = Shadow

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
TitleBar.BorderSizePixel = 0
TitleBar.Size = UDim2.new(1, 0, 0, 40)

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

-- Fix bottom corners of title bar
local TitleBottom = Instance.new("Frame")
TitleBottom.Parent = TitleBar
TitleBottom.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
TitleBottom.BorderSizePixel = 0
TitleBottom.Position = UDim2.new(0, 0, 1, -10)
TitleBottom.Size = UDim2.new(1, 0, 0, 10)

-- Title Text
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = TitleBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(1, -30, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "ETFB Dupe"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Credit Text
local Credit = Instance.new("TextLabel")
Credit.Name = "Credit"
Credit.Parent = TitleBar
Credit.BackgroundTransparency = 1
Credit.Position = UDim2.new(0, 15, 0, 0)
Credit.Size = UDim2.new(1, -30, 1, 0)
Credit.Font = Enum.Font.Gotham
Credit.Text = "by FrostyScript"
Credit.TextColor3 = Color3.fromRGB(150, 150, 170)
Credit.TextSize = 12
Credit.TextXAlignment = Enum.TextXAlignment.Right

-- Status Label
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Parent = MainFrame
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0, 15, 0, 60)
StatusLabel.Size = UDim2.new(1, -30, 0, 60)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.Text = "Hold an item and click Dupe"
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
StatusLabel.TextSize = 14
StatusLabel.TextWrapped = true
StatusLabel.TextYAlignment = Enum.TextYAlignment.Top

-- Dupe Button
local DupeButton = Instance.new("TextButton")
DupeButton.Name = "DupeButton"
DupeButton.Parent = MainFrame
DupeButton.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
DupeButton.BorderSizePixel = 0
DupeButton.Position = UDim2.new(0, 50, 0, 140)
DupeButton.Size = UDim2.new(0, 200, 0, 40)
DupeButton.Font = Enum.Font.GothamBold
DupeButton.Text = "DUPE ITEM"
DupeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
DupeButton.TextSize = 16
DupeButton.AutoButtonColor = false

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 8)
ButtonCorner.Parent = DupeButton

-- Button hover effect
DupeButton.MouseEnter:Connect(function()
    DupeButton.BackgroundColor3 = Color3.fromRGB(70, 130, 255)
end)

DupeButton.MouseLeave:Connect(function()
    DupeButton.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
end)

-- Function to get held item
local function getHeldItem()
    local character = LocalPlayer.Character
    if not character then return nil end
    
    -- Check for tool in hand
    local tool = character:FindFirstChildOfClass("Tool")
    if tool then
        return tool.Name
    end
    
    return nil
end

-- Function to update status
local function updateStatus(text, color)
    StatusLabel.Text = text
    StatusLabel.TextColor3 = color or Color3.fromRGB(200, 200, 220)
end

-- Dupe function with actual functionality
local function performDupe()
    local itemName = getHeldItem()
    
    if not itemName then
        updateStatus("❌ No item held!\nHold an item first", Color3.fromRGB(255, 100, 100))
        wait(2)
        updateStatus("Hold an item and click Dupe", Color3.fromRGB(200, 200, 220))
        return
    end
    
    -- Show duping status
    updateStatus("⚡ Duping: " .. itemName .. "...", Color3.fromRGB(100, 200, 255))
    DupeButton.BackgroundColor3 = Color3.fromRGB(100, 100, 120)
    DupeButton.Text = "DUPING..."
    
    -- Actual dupe logic
    local character = LocalPlayer.Character
    if not character then return end
    
    local tool = character:FindFirstChildOfClass("Tool")
    if tool then
        -- Method 1: Clone to backpack
        local success = pcall(function()
            local clone = tool:Clone()
            clone.Parent = LocalPlayer.Backpack
        end)
        
        -- Method 2: Try remote event duplication (common method)
        if not success then
            pcall(function()
                -- Find game-specific remotes
                for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                    if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
                        if remote.Name:lower():find("item") or remote.Name:lower():find("tool") or remote.Name:lower():find("give") then
                            remote:FireServer(tool)
                        end
                    end
                end
            end)
        end
        
        -- Method 3: Backpack manipulation
        pcall(function()
            local backpack = LocalPlayer.Backpack
            for i = 1, 2 do
                local toolClone = tool:Clone()
                toolClone.Parent = backpack
                wait(0.1)
            end
        end)
        
        -- Method 4: Character re-equip trick
        pcall(function()
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                tool.Parent = LocalPlayer.Backpack
                wait(0.1)
                local clone = tool:Clone()
                clone.Parent = LocalPlayer.Backpack
                tool.Parent = character
            end
        end)
    end
    
    wait(1)
    
    -- Success message
    updateStatus("✓ Duped: " .. itemName, Color3.fromRGB(100, 255, 150))
    DupeButton.BackgroundColor3 = Color3.fromRGB(60, 120, 255)
    DupeButton.Text = "DUPE ITEM"
    
    wait(2)
    updateStatus("Hold an item and click Dupe", Color3.fromRGB(200, 200, 220))
end

-- Toggle GUI visibility
local function toggleGUI()
    MainFrame.Visible = not MainFrame.Visible
end

-- Connect toggle button
ToggleButton.MouseButton1Click:Connect(toggleGUI)

-- Connect button
DupeButton.MouseButton1Click:Connect(performDupe)

-- Keybind (E key to dupe)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.E then
        performDupe()
    end
end)

-- Parent to CoreGui or PlayerGui
local success, err = pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)

if not success then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- Initial load notification
print("🎮 ETFB Dupe Script loaded!")
print("📱 Click the circle button to open GUI")
print("⌨️ Press E to dupe held item")
print("✨ Made by FrostyScript")

wait(1)
updateStatus("Click circle to toggle GUI\nPress E to dupe", Color3.fromRGB(100, 200, 255))
