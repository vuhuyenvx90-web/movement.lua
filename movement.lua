
-- MOVEMENT HUB V1.0
-- Dành cho Roblox Studio - LocalScript

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local speedEnabled = false
local dashEnabled = false
local minimized = false

local NORMAL_SPEED = 16
local FAST_SPEED = 32

local gui = Instance.new("ScreenGui")
gui.Name = "MovementHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(240, 210)
frame.Position = UDim2.new(0.5, -120, 0.5, -105)
frame.BackgroundColor3 = Color3.fromRGB(24, 18, 35)
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 45)
title.BackgroundTransparency = 1
title.Text = "MOVEMENT HUB"
title.TextColor3 = Color3.fromRGB(200, 150, 255)
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.Parent = frame

local function makeButton(name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.85, 0, 0, 42)
    b.Position = UDim2.new(0.075, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(85, 45, 130)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 16
    b.Font = Enum.Font.GothamBold
    b.Text = name .. ": OFF"
    b.Parent = frame

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0, 8)

    return b
end

local speedButton = makeButton("SPEED", 65)
local dashButton = makeButton("DASH (Q)", 120)

-- SPEED
speedButton.MouseButton1Click:Connect(function()
    speedEnabled = not speedEnabled

    local character = player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed =
            speedEnabled and FAST_SPEED or NORMAL_SPEED
    end

    speedButton.Text =
        speedEnabled and "SPEED: ON" or "SPEED: OFF"
end)

-- DASH
dashButton.MouseButton1Click:Connect(function()
    dashEnabled = not dashEnabled

    dashButton.Text =
        dashEnabled and "DASH: ON" or "DASH: OFF"
end)

UIS.InputBegan:Connect(function(input, processed)
    if processed or not dashEnabled then return end

    if input.KeyCode == Enum.KeyCode.Q then
        local character = player.Character
        local root = character and
            character:FindFirstChild("HumanoidRootPart")

        if root then
            root.AssemblyLinearVelocity =
                root.CFrame.LookVector * 65 +
                Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
        end
    end
end)

-- RESPAWN
player.CharacterAdded:Connect(function(character)
    local humanoid = character:WaitForChild("Humanoid")

    if speedEnabled then
        humanoid.WalkSpeed = FAST_SPEED
    end
end)

-- MINIMIZE / EXPAND
local toggle = Instance.new("TextButton")
toggle.Size = UDim2.fromOffset(35, 30)
toggle.Position = UDim2.new(1, -40, 0, 7)
toggle.Text = "-"
toggle.TextSize = 22
toggle.Font = Enum.Font.GothamBold
toggle.TextColor3 = Color3.new(1, 1, 1)
toggle.BackgroundColor3 = Color3.fromRGB(120, 65, 170)
toggle.Parent = frame

toggle.MouseButton1Click:Connect(function()
    minimized = not minimized

    speedButton.Visible = not minimized
    dashButton.Visible = not minimized

    frame.Size = minimized
        and UDim2.fromOffset(240, 45)
        or UDim2.fromOffset(240, 210)

    toggle.Text = minimized and "+" or "-"
end)
