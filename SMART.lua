
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SMART"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame",gui)
main.Size = UDim2.fromOffset(330,380)
main.Position = UDim2.new(.5,-165,.5,-190)
main.BackgroundColor3 = Color3.fromRGB(18,20,32)
main.Active = true
main.Draggable = true

Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel",main)
title.Size = UDim2.new(1,0,0,48)
title.BackgroundColor3 = Color3.fromRGB(35,45,75)
title.Text = "SMART V2"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 20

local content = Instance.new("Frame",main)
content.Position = UDim2.fromOffset(10,60)
content.Size = UDim2.new(1,-20,1,-70)
content.BackgroundTransparency = 1

local layout = Instance.new("UIListLayout",content)
layout.Padding = UDim.new(0,8)

local function addButton(name,callback)
    local b = Instance.new("TextButton",content)
    b.Size = UDim2.new(1,0,0,38)
    b.BackgroundColor3 = Color3.fromRGB(43,48,70)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 15
    b.Text = name
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)
    b.MouseButton1Click:Connect(callback)
end

addButton("Graphics: ON/OFF",function()
    Lighting.GlobalShadows = not Lighting.GlobalShadows
end)

addButton("Character Info",function()
    local c = player.Character
    if c and c:FindFirstChild("Humanoid") then
        print("Name:",player.Name)
        print("Health:",c.Humanoid.Health)
        print("Speed:",c.Humanoid.WalkSpeed)
    end
end)

addButton("Change Theme",function()
    main.BackgroundColor3 = Color3.fromRGB(
        math.random(20,70),
        math.random(20,70),
        math.random(80,150)
    )
end)

addButton("Character Loaded",function()
    print(player.Character and "Loaded" or "Not Loaded")
end)

addButton("Hide Menu",function()
    main.Visible = false
end)

local open = Instance.new("TextButton",gui)
open.Size = UDim2.fromOffset(100,38)
open.Position = UDim2.new(0,15,.5,0)
open.Text = "SMART OPEN"
open.BackgroundColor3 = Color3.fromRGB(40,60,100)
open.TextColor3 = Color3.new(1,1,1)

open.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

print("SMART V2 LOADED!")
