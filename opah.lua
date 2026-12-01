-- ==========================================
-- MALAM BERSAMA OPAH - CUSTOM UI (by Jaccksallas)
-- ==========================================

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Opah Menu",
   LoadingTitle = "Memuat Script...",
   LoadingSubtitle = "by satztiktok",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "OpahScript",
      FileName = "Config"
   },
   KeySystem = false
})

local MainTab = Window:CreateTab("Main Menu", 4483362458)
local Player = game:GetService("Players").LocalPlayer
local RunService = game:GetService("RunService")

-- FITUR 1: ESP OPAH & KUNCI
local ESP_Active = false
local function EnableESP()
    task.spawn(function()
        while ESP_Active do
            task.wait(0.5)
            for _, v in pairs(game.Workspace:GetDescendants()) do
                if v:IsA("BasePart") and (v.Name:lower():find("opah") or v.Name:lower():find("kunci") or v.Name:lower():find("key")) then
                    if not v:FindFirstChild("ESP_Highlight") then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "ESP_Highlight"
                        highlight.FillColor = Color3.fromRGB(255, 0, 0)
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.Parent = v
                    end
                end
            end
        end
    end)
end

MainTab:CreateToggle({
   Name = "ESP Opah & Kunci",
   CurrentValue = false,
   Flag = "ESP_Toggle",
   Callback = function(Value)
       ESP_Active = Value
       if ESP_Active then
           EnableESP()
       else
           for _, v in pairs(game.Workspace:GetDescendants()) do
               if v:FindFirstChild("ESP_Highlight") then
                   v.ESP_Highlight:Destroy()
               end
           end
       end
   end,
})

-- FITUR 2: TELEPORT KE KUNCI
MainTab:CreateButton({
   Name = "Teleport ke Kunci Terdekat",
   Callback = function()
       local char = Player.Character
       if char and char:FindFirstChild("HumanoidRootPart") then
           local closest = nil
           local dist = math.huge
           for _, v in pairs(game.Workspace:GetDescendants()) do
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
   end,
})

-- FITUR 3: AUTO HIDE (Teleport Safe jika Opah Dekat)
local AutoHide_Active = false
local function AutoHideLogic()
    task.spawn(function()
        while AutoHide_Active do
            task.wait(1)
            local char = Player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                -- Mencari objek bernama 'Opah' atau 'Nenek'
                local opah = game.Workspace:FindFirstChild("Opah") or game.Workspace:FindFirstChild("Nenek")
                if opah and opah:FindFirstChild("HumanoidRootPart") then
                    local dist = (opah.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude
                    if dist < 25 then -- Jika jarak kurang dari 25 stud
                        -- Teleport ke tempat aman (koordinat di atas map)
                        char.HumanoidRootPart.CFrame = CFrame.new(0, 100, 0)
                    end
                end
            end
        end
    end)
end

MainTab:CreateToggle({
   Name = "Auto Hide (Safe Mode)",
   CurrentValue = false,
   Flag = "AutoHide_Toggle",
   Callback = function(Value)
       AutoHide_Active = Value
       if AutoHide_Active then AutoHideLogic() end
   end,
})

-- FITUR 4: WALKSPEED (Slider)
MainTab:CreateSlider({
   Name = "Kecepatan Jalan (WalkSpeed)",
   Range = {16, 100},
   Increment = 1,
   Suffix = " Speed",
   CurrentValue = 16,
   Flag = "Speed_Slider",
   Callback = function(Value)
       local char = Player.Character
       if char and char:FindFirstChild("Humanoid") then
           char.Humanoid.WalkSpeed = Value
       end
   end,
})

-- NOTIFIKASI
Rayfield:Notify({
   Title = "Opah Script",
   Content = "Menu berhasil dimuat!",
   Duration = 5,
   Image = 4483362458,
})
