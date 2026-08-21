--[[
    Violence District - Ultimate Script
    Функции:
    - Aimbot (прицеливание)
    - ESP (визуальные эффекты)
    - Silent Aim (тихий аим)
    - Trigger Bot
    - Wall Hack (стрельба сквозь стены)
    - Anti-Recoil
    - No Spread
    - Speed Hack
    - Fly Hack
    - God Mode
    - Teleport
    - Визуальные настройки
]]

-- Загрузка библиотеки
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Создание окна
local Window = Rayfield:CreateWindow({
    Name = "Violence District | Ultimate",
    LoadingTitle = "Loading Ultimate Script...",
    LoadingSubtitle = "by ScriptMaster",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "ViolenceDistrict",
        FileName = "UltimateConfig"
    }
})

-- Переменные
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = game:GetService("Workspace").CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- Настройки
local Settings = {
    Aimbot = {
        Enabled = false,
        TeamCheck = true,
        VisibleCheck = true,
        FOV = 100,
        Smoothness = 5,
        Part = "Head"
    },
    ESP = {
        Enabled = false,
        Boxes = true,
        Names = true,
        Distance = true,
        Health = true,
        Tracers = false
    },
    Combat = {
        SilentAim = false,
        TriggerBot = false,
        WallHack = false,
        NoRecoil = false,
        NoSpread = false,
        RapidFire = false
    },
    Movement = {
        SpeedHack = false,
        SpeedValue = 50,
        FlyHack = false,
        FlySpeed = 30,
        NoClip = false
    },
    Player = {
        GodMode = false,
        Invisible = false,
        NoFallDamage = false
    }
}

-- Создание вкладок
local CombatTab = Window:CreateTab("⚔️ Combat", 4483362458)
local VisualTab = Window:CreateTab("👁️ Visual", 4483362458)
local MovementTab = Window:CreateTab("🏃 Movement", 4483362458)
local PlayerTab = Window:CreateTab("👤 Player", 4483362458)
local TeleportTab = Window:CreateTab("📍 Teleport", 4483362458)
local SettingsTab = Window:CreateTab("⚙️ Settings", 4483362458)

-- Combat Tab
local AimbotSection = CombatTab:CreateSection("Aimbot")
local ToggleAimbot = CombatTab:CreateToggle({
    Name = "Enable Aimbot",
    CurrentValue = false,
    Flag = "AimbotEnabled",
    Callback = function(Value)
        Settings.Aimbot.Enabled = Value
    end
})

local AimbotFOV = CombatTab:CreateSlider({
    Name = "Aimbot FOV",
    Range = {10, 500},
    Increment = 10,
    CurrentValue = 100,
    Flag = "AimbotFOV",
    Callback = function(Value)
        Settings.Aimbot.FOV = Value
    end
})

local AimbotSmoothness = CombatTab:CreateSlider({
    Name = "Aimbot Smoothness",
    Range = {1, 20},
    Increment = 1,
    CurrentValue = 5,
    Flag = "AimbotSmoothness",
    Callback = function(Value)
        Settings.Aimbot.Smoothness = Value
    end
})

local ToggleTeamCheck = CombatTab:CreateToggle({
    Name = "Team Check",
    CurrentValue = true,
    Flag = "TeamCheck",
    Callback = function(Value)
        Settings.Aimbot.TeamCheck = Value
    end
})

local ToggleVisibleCheck = CombatTab:CreateToggle({
    Name = "Visible Check",
    CurrentValue = true,
    Flag = "VisibleCheck",
    Callback = function(Value)
        Settings.Aimbot.VisibleCheck = Value
    end
})

local TargetPart = CombatTab:CreateDropdown({
    Name = "Target Part",
    Options = {"Head", "HumanoidRootPart", "Torso"},
    CurrentOption = "Head",
    Flag = "TargetPart",
    Callback = function(Value)
        Settings.Aimbot.Part = Value
    end
})

local CombatSection = CombatTab:CreateSection("Combat Features")
local ToggleSilentAim = CombatTab:CreateToggle({
    Name = "Silent Aim",
    CurrentValue = false,
    Flag = "SilentAim",
    Callback = function(Value)
        Settings.Combat.SilentAim = Value
    end
})

local ToggleTriggerBot = CombatTab:CreateToggle({
    Name = "Trigger Bot",
    CurrentValue = false,
    Flag = "TriggerBot",
    Callback = function(Value)
        Settings.Combat.TriggerBot = Value
    end
})

local ToggleWallHack = CombatTab:CreateToggle({
    Name = "Wall Hack (Shoot Through Walls)",
    CurrentValue = false,
    Flag = "WallHack",
    Callback = function(Value)
        Settings.Combat.WallHack = Value
    end
})

local ToggleNoRecoil = CombatTab:CreateToggle({
    Name = "No Recoil",
    CurrentValue = false,
    Flag = "NoRecoil",
    Callback = function(Value)
        Settings.Combat.NoRecoil = Value
    end
})

local ToggleNoSpread = CombatTab:CreateToggle({
    Name = "No Spread",
    CurrentValue = false,
    Flag = "NoSpread",
    Callback = function(Value)
        Settings.Combat.NoSpread = Value
    end
})

local ToggleRapidFire = CombatTab:CreateToggle({
    Name = "Rapid Fire",
    CurrentValue = false,
    Flag = "RapidFire",
    Callback = function(Value)
        Settings.Combat.RapidFire = Value
    end
})

-- Visual Tab
local ESPSection = VisualTab:CreateSection("ESP Settings")
local ToggleESP = VisualTab:CreateToggle({
    Name = "Enable ESP",
    CurrentValue = false,
    Flag = "ESPEnabled",
    Callback = function(Value)
        Settings.ESP.Enabled = Value
    end
})

local ToggleBoxes = VisualTab:CreateToggle({
    Name = "ESP Boxes",
    CurrentValue = true,
    Flag = "ESPBoxes",
    Callback = function(Value)
        Settings.ESP.Boxes = Value
    end
})

local ToggleNames = VisualTab:CreateToggle({
    Name = "ESP Names",
    CurrentValue = true,
    Flag = "ESPNames",
    Callback = function(Value)
        Settings.ESP.Names = Value
    end
})

local ToggleDistance = VisualTab:CreateToggle({
    Name = "ESP Distance",
    CurrentValue = true,
    Flag = "ESPDistance",
    Callback = function(Value)
        Settings.ESP.Distance = Value
    end
})

local ToggleHealth = VisualTab:CreateToggle({
    Name = "ESP Health",
    CurrentValue = true,
    Flag = "ESPHealth",
    Callback = function(Value)
        Settings.ESP.Health = Value
    end
})

local ToggleTracers = VisualTab:CreateToggle({
    Name = "ESP Tracers",
    CurrentValue = false,
    Flag = "ESPTracers",
    Callback = function(Value)
        Settings.ESP.Tracers = Value
    end
})

-- Movement Tab
local MovementSection = MovementTab:CreateSection("Movement Features")
local ToggleSpeed = MovementTab:CreateToggle({
    Name = "Speed Hack",
    CurrentValue = false,
    Flag = "SpeedHack",
    Callback = function(Value)
        Settings.Movement.SpeedHack = Value
        if Value then
            LocalPlayer.Character.Humanoid.WalkSpeed = Settings.Movement.SpeedValue
        else
            LocalPlayer.Character.Humanoid.WalkSpeed = 16
        end
    end
})

local SpeedSlider = MovementTab:CreateSlider({
    Name = "Speed Value",
    Range = {16, 200},
    Increment = 1,
    CurrentValue = 50,
    Flag = "SpeedValue",
    Callback = function(Value)
        Settings.Movement.SpeedValue = Value
        if Settings.Movement.SpeedHack then
            LocalPlayer.Character.Humanoid.WalkSpeed = Value
        end
    end
})

local ToggleFly = MovementTab:CreateToggle({
    Name = "Fly Hack",
    CurrentValue = false,
    Flag = "FlyHack",
    Callback = function(Value)
        Settings.Movement.FlyHack = Value
        if Value then
            Fly()
        else
            Unfly()
        end
    end
})

local FlySpeedSlider = MovementTab:CreateSlider({
    Name = "Fly Speed",
    Range = {10, 100},
    Increment = 5,
    CurrentValue = 30,
    Flag = "FlySpeed",
    Callback = function(Value)
        Settings.Movement.FlySpeed = Value
    end
})

local ToggleNoClip = MovementTab:CreateToggle({
    Name = "No Clip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(Value)
        Settings.Movement.NoClip = Value
        if LocalPlayer.Character then
            NoClip(Value)
        end
    end
})

-- Player Tab
local PlayerSection = PlayerTab:CreateSection("Player Features")
local ToggleGodMode = PlayerTab:CreateToggle({
    Name = "God Mode",
    CurrentValue = false,
    Flag = "GodMode",
    Callback = function(Value)
        Settings.Player.GodMode = Value
        if LocalPlayer.Character then
            if Value then
                GodMode()
            end
        end
    end
})

local ToggleInvisible = PlayerTab:CreateToggle({
    Name = "Invisible",
    CurrentValue = false,
    Flag = "Invisible",
    Callback = function(Value)
        Settings.Player.Invisible = Value
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetChildren()) do
                if part:IsA("BasePart") then
                    part.Transparency = Value and 1 or 0
                end
            end
        end
    end
})

local ToggleNoFall = PlayerTab:CreateToggle({
    Name = "No Fall Damage",
    CurrentValue = false,
    Flag = "NoFallDamage",
    Callback = function(Value)
        Settings.Player.NoFallDamage = Value
    end
})

-- Teleport Tab
local TeleportSection = TeleportTab:CreateSection("Teleport Locations")
local TeleportButton = TeleportTab:CreateButton({
    Name = "Teleport to Random Player",
    Callback = function()
        local randomPlayer = Players:GetPlayers()[math.random(1, #Players:GetPlayers())]
        if randomPlayer and randomPlayer ~= LocalPlayer then
            TeleportToPlayer(randomPlayer)
        else
            Rayfield:Notify({
                Title = "Teleport",
                Content = "No players available",
                Duration = 3,
                Image = 4483362458
            })
        end
    end
})

local TeleportToSpawn = TeleportTab:CreateButton({
    Name = "Teleport to Spawn",
    Callback = function()
        if LocalPlayer.Character then
            LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(0, 50, 0))
        end
    end
})

-- Settings Tab
local SettingsSection = SettingsTab:CreateSection("Script Settings")
local DestroyButton = SettingsTab:CreateButton({
    Name = "Destroy UI",
    Callback = function()
        Rayfield:Destroy()
    end
})

-- Функции
function GetClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = Settings.Aimbot.FOV
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            if Settings.Aimbot.TeamCheck and player.Team == LocalPlayer.Team then
                continue
            end
            
            local targetPart = player.Character:FindFirstChild(Settings.Aimbot.Part) or player.Character:FindFirstChild("HumanoidRootPart")
            if targetPart then
                local screenPos, onScreen = Camera:WorldToScreenPoint(targetPart.Position)
                if onScreen then
                    local mousePos = UserInputService:GetMouseLocation()
                    local distance = (Vector2.new(mousePos.X, mousePos.Y) - Vector2.new(screenPos.X, screenPos.Y)).Magnitude
                    
                    if distance < shortestDistance then
                        if Settings.Aimbot.VisibleCheck then
                            local ray = Ray.new(Camera.CFrame.Position, (targetPart.Position - Camera.CFrame.Position).Unit * 500)
                            local hit = game:GetService("Workspace"):FindPartOnRay(ray, LocalPlayer.Character, false, true)
                            if hit and hit:IsDescendantOf(player.Character) then
                                closestPlayer = player
                                shortestDistance = distance
                            end
                        else
                            closestPlayer = player
                            shortestDistance = distance
                        end
                    end
                end
            end
        end
    end
    
    return closestPlayer
end

function Aimbot()
    if not Settings.Aimbot.Enabled then return end
    
    local target = GetClosestPlayer()
    if target and target.Character then
        local targetPart = target.Character:FindFirstChild(Settings.Aimbot.Part) or target.Character:FindFirstChild("HumanoidRootPart")
        if targetPart then
            local targetPosition = targetPart.Position
            local aimPosition = CFrame.new(Camera.CFrame.Position, targetPosition)
            Camera.CFrame = Camera.CFrame:Lerp(aimPosition, Settings.Aimbot.Smoothness / 10)
        end
    end
end

function ESP()
    if not Settings.ESP.Enabled then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") then
            local head = player.Character:FindFirstChild("Head")
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            
            if head and root then
                local headPos, onScreen = Camera:WorldToScreenPoint(head.Position)
                
                if onScreen then
                    -- Box ESP
                    if Settings.ESP.Boxes then
                        local boxSize = Vector2.new(2000 / (Camera.CFrame.Position - root.Position).Magnitude, 4000 / (Camera.CFrame.Position - root.Position).Magnitude)
                        local boxPosition = Vector2.new(headPos.X - boxSize.X / 2, headPos.Y - boxSize.Y / 2)
                        
                        Drawing.new("Square"):SetProperties({
                            Thickness = 2,
                            Color = Color3.fromRGB(255, 0, 0),
                            Position = boxPosition,
                            Size = boxSize,
                            Transparency = 0.5
                        })
                    end
                    
                    -- Name ESP
                    if Settings.ESP.Names then
                        Drawing.new("Text"):SetProperties({
                            Text = player.Name,
                            Color = Color3.fromRGB(255, 255, 255),
                            Position = Vector2.new(headPos.X, headPos.Y - 20),
                            Size = 13,
                            Center = true
                        })
                    end
                    
                    -- Distance ESP
                    if Settings.ESP.Distance then
                        local distance = math.floor((LocalPlayer.Character.HumanoidRootPart.Position - root.Position).Magnitude)
                        Drawing.new("Text"):SetProperties({
                            Text = tostring(distance) .. "m",
                            Color = Color3.fromRGB(255, 255, 255),
                            Position = Vector2.new(headPos.X, headPos.Y + 20),
                            Size = 12,
                            Center = true
                        })
                    end
                    
                    -- Health ESP
                    if Settings.ESP.Health then
                        local health = player.Character.Humanoid.Health
                        local maxHealth = player.Character.Humanoid.MaxHealth
                        local healthBarWidth = 50
                        local healthBarHeight = 5
                        local healthPercent = health / maxHealth
                        
                        Drawing.new("Square"):SetProperties({
                            Thickness = 1,
                            Color = Color3.fromRGB(0, 0, 0),
                            Position = Vector2.new(headPos.X - healthBarWidth / 2, headPos.Y + 40),
                            Size = Vector2.new(healthBarWidth, healthBarHeight),
                            Transparency = 0.5
                        })
                        
                        Drawing.new("Square"):SetProperties({
                            Thickness = 1,
                            Color = Color3.fromRGB(0, 255, 0),
                            Position = Vector2.new(headPos.X - healthBarWidth / 2, headPos.Y + 40),
                            Size = Vector2.new(healthBarWidth * healthPercent, healthBarHeight),
                            Transparency = 0.5
                        })
                    end
                    
                    -- Tracers
                    if Settings.ESP.Tracers then
                        Drawing.new("Line"):SetProperties({
                            Thickness = 1,
                            Color = Color3.fromRGB(255, 0, 0),
                            From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y),
                            To = Vector2.new(headPos.X, headPos.Y)
                        })
                    end
                end
            end
        end
    end
end

function Fly()
    local character = LocalPlayer.Character
    local humanoid = character.Humanoid
    local bodyGyro = Instance.new("BodyGyro")
    local bodyVelocity = Instance.new("BodyVelocity")
    
    bodyGyro.P = 9e4
    bodyGyro.maxTorque = Vector3.new(9e9, 9e9, 9e9)
    bodyGyro.CFrame = character.HumanoidRootPart.CFrame
    
    bodyVelocity.velocity = Vector3.new(0, 0, 0)
    bodyVelocity.maxForce = Vector3.new(9e9, 9e9, 9e9)
    
    bodyGyro.Parent = character.HumanoidRootPart
    bodyVelocity.Parent = character.HumanoidRootPart
    
    FlyConnection = RunService.RenderStepped:Connect(function()
        if Settings.Movement.FlyHack then
            local direction = Vector3.new()
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                direction = direction + Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                direction = direction - Camera.CFrame.LookVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                direction = direction - Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                direction = direction + Camera.CFrame.RightVector
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                direction = direction + Vector3.new(0, 1, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                direction = direction - Vector3.new(0, 1, 0)
            end
            
            bodyVelocity.velocity = direction * Settings.Movement.FlySpeed
            humanoid.PlatformStand = true
        end
    end)
end

function Unfly()
    if FlyConnection then
        FlyConnection:Disconnect()
        FlyConnection = nil
    end
    
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        character.HumanoidRootPart:FindFirstChild("BodyGyro"):Destroy()
        character.HumanoidRootPart:FindFirstChild("BodyVelocity"):Destroy()
        character.Humanoid.PlatformStand = false
    end
end

function NoClip(enabled)
    if enabled then
        NoClipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        if NoClipConnection then
            NoClipConnection:Disconnect()
            NoClipConnection = nil
        end
        if LocalPlayer.Character then
            for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

function GodMode()
    local character = LocalPlayer.Character
    local humanoid = character.Humanoid
    
    GodModeConnection = RunService.RenderStepped:Connect(function()
        if Settings.Player.GodMode then
            humanoid.Health = humanoid.MaxHealth
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        end
    end)
end

function TeleportToPlayer(targetPlayer)
    if targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local targetPosition = targetPlayer.Character.HumanoidRootPart.Position
        local tween = TweenService:Create(
            LocalPlayer.Character.HumanoidRootPart,
            TweenInfo.new(1, Enum.EasingStyle.Linear),
            {CFrame = CFrame.new(targetPosition + Vector3.new(0, 5, 0))}
        )
        tween:Play()
        
        Rayfield:Notify({
            Title = "Teleport",
            Content = "Teleported to " .. targetPlayer.Name,
            Duration = 3,
            Image = 4483362458
        })
    end
end

function TriggerBot()
    if not Settings.Combat.TriggerBot then return end
    
    local target = GetClosestPlayer()
    if target and target.Character then
        local mouse = LocalPlayer:GetMouse()
        mouse1click()
    end
end

-- Anti-Recoil
function AntiRecoil()
    if not Settings.Combat.NoRecoil then return end
    
    local character = LocalPlayer.Character
    if character and character:FindFirstChild("HumanoidRootPart") then
        local currentCFrame = character.HumanoidRootPart.CFrame
        character.HumanoidRootPart.CFrame = currentCFrame:Lerp(CFrame.new(currentCFrame.Position, currentCFrame.Position + Camera.CFrame.LookVector), 0.1)
    end
end

-- Main Loop
RunService.RenderStepped:Connect(function()
    if Settings.Aimbot.Enabled then
        Aimbot()
    end
    
    if Settings.ESP.Enabled then
        ESP()
    end
    
    if Settings.Combat.TriggerBot then
        TriggerBot()
    end
    
    if Settings.Combat.NoRecoil then
        AntiRecoil()
    end
    
    if Settings.Player.NoFallDamage then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
            LocalPlayer.Character.Humanoid.FallSpeed = 0
        end
    end
end)

-- Silent Aim
game:GetService("RunService").RenderStepped:Connect(function()
    if Settings.Combat.SilentAim then
        local target = GetClosestPlayer()
        if target and target.Character then
            local targetPart = target.Character:FindFirstChild(Settings.Aimbot.Part) or target.Character:FindFirstChild("HumanoidRootPart")
            if targetPart then
                local weapon = LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if weapon and weapon:FindFirstChild("Handle") then
                    weapon.Handle.CFrame = CFrame.new(weapon.Handle.Position, targetPart.Position)
                end
            end
        end
    end
end)

-- Rapid Fire
game:GetService("RunService").RenderStepped:Connect(function()
    if Settings.Combat.RapidFire then
        local mouse = LocalPlayer:GetMouse()
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            mouse1click()
        end
    end
end)

-- Wall Hack
game:GetService("RunService").RenderStepped:Connect(function()
    if Settings.Combat.WallHack then
        for _, part in pairs(game:GetService("Workspace"):GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide == true then
                part.CanCollide = false
                table.insert(WallHackParts, part)
            end
        end
    elseif #WallHackParts > 0 then
        for _, part in pairs(WallHackParts) do
            if part then
                part.CanCollide = true
            end
        end
        WallHackParts = {}
    end
end)

-- No Spread
game:GetService("RunService").RenderStepped:Connect(function()
    if Settings.Combat.NoSpread then
        local weapon = LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if weapon and weapon:FindFirstChild("Settings") then
            weapon.Settings.Spread = Vector3.new(0, 0, 0)
        end
    end
end)

Rayfield:Notify({
    Title = "Violence District Ultimate",
    Content = "Script loaded successfully!",
    Duration = 5,
    Image = 4483362458
})
