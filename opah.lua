-- ==========================================
-- MALAM BERSAMA OPAH - CUSTOM UI V2 (by Jaccksallas)
-- ==========================================

local Player = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- 1. BIKIN UI SENDIRI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OpahCheatMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game.CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 320)
MainFrame.Position = UDim2.new(0, 20, 0, 100)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Garis Atas (Judul)
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
Title.Text = "OPAH CHEAT MENU"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18
Title.Parent = MainFrame

-- Tombol ESP
local ESPBtn = Instance.new("TextButton")
ESPBtn.Size = UDim2.new(0.9, 0, 0, 40)
ESPBtn.Position = UDim2.new(0.05, 0, 0, 60)
ESPBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ESPBtn.Text = "ESP OPAH & KUNCI: OFF"
ESPBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ESPBtn.Font = Enum.Font.SourceSans
ESPBtn.TextSize = 16
ESPBtn.Parent = MainFrame

-- Tombol Auto Hide
local HideBtn = Instance.new("TextButton")
HideBtn.Size = UDim2.new(0.9, 0, 0, 40)
HideBtn.Position = UDim2.new(0.05, 0, 0, 110)
HideBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HideBtn.Text = "AUTO HIDE: OFF"
HideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HideBtn.Font = Enum.Font.SourceSans
HideBtn.TextSize = 16
HideBtn.Parent = MainFrame

-- Tombol Teleport
local TPBtn = Instance.new("TextButton")
TPBtn.Size = UDim2.new(0.9, 0, 0, 40)
TPBtn.Position = UDim2.new(0.05, 0, 0, 160)
TPBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
TPBtn.Text = "TELEPORT KE KUNCI"
TPBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TPBtn.Font = Enum.Font.SourceSans
TPBtn.TextSize = 16
TPBtn.Parent = MainFrame

-- Tombol Speed
local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(0.9, 0, 0, 40)
SpeedBtn.Position = UDim2.new(0.05, 0, 0, 210)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SpeedBtn.Text = "SPEED: NORMAL"
SpeedBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedBtn.Font = Enum.Font.SourceSans
SpeedBtn.TextSize = 16
SpeedBtn.Parent = MainFrame

-- 2. LOGIC CHEAT
local ESP_Active = false
local AutoHide_Active = false
local SpeedFast = false

-- Logic ESP
ESPBtn.MouseButton1Click:Connect(function()
    ESP_Active = not ESP_Active
    ESPBtn.Text = "ESP OPAH & KUNCI: " .. (ESP_Active and "ON" or "OFF")
    ESPBtn.BackgroundColor3 = ESP_Active and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(50, 50, 50)
    
    if ESP_Active then
        task.spawn(function()
            while ESP_Active do
                task.wait(0.5)
                for _, v in pairs(Workspace:GetDescendants()) do
                    if v:IsA("BasePart") and (v.Name:lower():find("opah") or v.Name:lower():find("kunci") or v.Name:lower():find("key")) then
                        if not v:FindFirstChild("ESP_Highlight") then
                            local highlight = Instance.new("Highlight")
                            highlight.Name = "ESP_Highlight"
                            highlight.FillColor = Color3.fromRGB(255, 0, 0)
                            highlight.Parent = v
                        end
                    end
                end
            end
        end)
    else
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:FindFirstChild("ESP_Highlight") then v.ESP_Highlight:Destroy() end
        end
    end
end)

-- Logic Auto Hide
HideBtn.MouseButton1Click:Connect(function()
    AutoHide_Active = not AutoHide_Active
    HideBtn.Text = "AUTO HIDE: " .. (AutoHide_Active and "ON" or "OFF")
    HideBtn.BackgroundColor3 = AutoHide_Active and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(50, 50, 50)
    
    if AutoHide_Active then
        task.spawn(function()
            while AutoHide_Active do
                task.wait(0.5)
                local char = Player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    local opah = Workspace:FindFirstChild("Opah") or Workspace:FindFirstChild("Nenek")
                    if opah and opah:FindFirstChild("HumanoidRootPart") then
                        local dist = (opah.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude
                        if dist < 25 then
                            char.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0)
                        end
                    end
                end
            end
        end)
    end
end)

-- Logic Teleport Kunci
TPBtn.MouseButton1Click:Connect(function()
    local char = Player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local closest = nil
        local dist = math.huge
        for _, v in pairs(Workspace:GetDescendants()) do
            if v:IsA("BasePart") and (v.Name:lower():find("kunci") or v.Name:lower():find("key")) then
                local d = (v.Position - char.HumanoidRootPart.Position).Magnitude
                if d < dist then
                    dist = d
                    closest = v
                end
            end
        end
        if closest then
            char.HumanoidRootPart.CFrame = CFrame.new(closest.Position + Vector3.new(0, 3, 0))
        end
    end
end)

-- Logic Speed
SpeedBtn.MouseButton1Click:Connect(function()
    SpeedFast = not SpeedFast
    SpeedBtn.Text = "SPEED: " .. (SpeedFast and "FAST" or "NORMAL")
    SpeedBtn.BackgroundColor3 = SpeedFast and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(50, 50, 50)
    
    local char = Player.Character
    if char and char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = SpeedFast and 50 or 16
    end
end)

-- Update Speed saat respawn
Player.CharacterAdded:Connect(function(char)
    task.wait(1)
    if char:FindFirstChild("Humanoid") then
        char.Humanoid.WalkSpeed = SpeedFast and 50 or 16
    end
end)
