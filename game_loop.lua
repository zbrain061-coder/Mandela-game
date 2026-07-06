-- ==========================================
-- MASTER GAME ARCHITECTURE: 333 MADISON STREET
-- COMPLETE MOBILE PIPELINE ENGINE
-- ==========================================

local Players = game:Service("Players")
local TweenService = game:Service("TweenService")
local Lighting = game:Service("Lighting")
local RunService = game:Service("RunService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local hrp = character:WaitForChild("HumanoidRootPart")
local camera = workspace.CurrentCamera

-- Global Game State Metrics
local dynamicSanity = 100
local hasEaten, hasDrunk, hasCheckedCameras = false, false, false

-- Master Single-File Audio Sprite Player
local masterAudio = Instance.new("Sound", workspace)
masterAudio.Name = "MasterGameAudio"
masterAudio.SoundId = "rbxassetid://ID" -- Replace with your uploaded single ID
masterAudio.Volume = 0.6

local function playScareSection(startSecond, endSecond)
    masterAudio:Stop()
    masterAudio.TimePosition = startSecond
    masterAudio:Play()
    task.delay(endSecond - startSecond, function() masterAudio:Stop() end)
end

-- ==========================================
-- 👁️ SYSTEM 1: IMMERSIVE HUD & M.A.D. GRAPHICS
-- ==========================================
local madGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
madGui.Name = "MAD_System"
madGui.ResetOnSpawn = false

local blackScreen = Instance.new("Frame", madGui)
blackScreen.Name = "BlackScreen"
blackScreen.Size = UDim2.new(1, 0, 1, 0)
blackScreen.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
blackScreen.Visible = false

local thoughtLabel = Instance.new("TextLabel", madGui)
thoughtLabel.Size = UDim2.new(1, 0, 0.1, 0)
thoughtLabel.Position = UDim2.new(0, 0, 0.8, 0)
thoughtLabel.BackgroundTransparency = 1
thoughtLabel.Font = Enum.Font.Courier
thoughtLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
thoughtLabel.TextSize = 16
thoughtLabel.TextTransparency = 1

local function showInnerThought(textString, duration)
    thoughtLabel.Text = textString
    TweenService:Create(thoughtLabel, TweenInfo.new(1), {TextTransparency = 0}):Play()
    task.delay(duration, function()
        TweenService:Create(thoughtLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
    end)
end

local holderFrame = Instance.new("Frame", madGui)
holderFrame.Size = UDim2.new(0.2, 0, 0.08, 0)
holderFrame.Position = UDim2.new(0.78, 0, 0.02, 0)
holderFrame.BackgroundTransparency = 1

local textLabel = Instance.new("TextLabel", holderFrame)
textLabel.Size = UDim2.new(1, 0, 0.4, 0)
textLabel.BackgroundTransparency = 1
textLabel.Text = "METAPHYSICAL AWARENESS"
textLabel.Font = Enum.Font.Courier
textLabel.TextXAlignment = Enum.TextXAlignment.Right
textLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
textLabel.TextSize = 14
textLabel.TextTransparency = 1

local barBackground = Instance.new("Frame", holderFrame)
barBackground.Size = UDim2.new(1, 0, 0.3, 0)
barBackground.Position = UDim2.new(0, 0, 0.5, 0)
barBackground.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
barBackground.BackgroundTransparency = 1

local barFill = Instance.new("Frame", barBackground)
barFill.Size = UDim2.new(1, 0, 1, 0)
barFill.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
barFill.BackgroundTransparency = 1

-- ==========================================
-- 🧠 SYSTEM 2: M.A.D. DECAY & PARANOIA LOGIC
-- ==========================================
local function triggerDelusionText()
    local delusions = {
        "it's fine. everything is fine.",
        "the police are on their way. they have to be.",
        "i can survive this. i just need to wait."
    }
    showInnerThought(delusions[math.random(1, #delusions)], 3)
end

local function drainSanity(amount)
    dynamicSanity = math.max(0, dynamicSanity - amount)
    TweenService:Create(barFill, TweenInfo.new(0.5), {Size = UDim2.new(dynamicSanity / 100, 0, 1, 0)}):Play()
    
    if dynamicSanity < 30 then
        barFill.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    end
    
    if dynamicSanity < 50 and math.random(1, 100) <= 5 then
        -- Play auditory flashback slice of phone call
        playScareSection(5, 9)
    end
    if dynamicSanity < 30 and math.random(1, 100) <= 8 then
        triggerDelusionText()
    end
end

-- Force Natural First Person camera sways
player.CameraMode = Enum.CameraMode.LockFirstPerson
local tickCounter = 0
RunService.RenderStepped:Connect(function(deltaTime)
    if not character or not humanoid then return end
    for _, part in ipairs(character:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then part.LocalTransparencyModifier = 1 end
    end
    if humanoid.Health > 0 then
        tickCounter = tickCounter + deltaTime
        local speedMultiplier = (humanoid.WalkSpeed > 12) and 6 or 1.5
        local intensity = (humanoid.WalkSpeed > 12) and 0.04 or 0.01
        humanoid.CameraOffset = Vector3.new(math.sin(tickCounter * speedMultiplier) * intensity, math.cos(tickCounter * (speedMultiplier*2)) * (intensity*1.5), 0)
    end
end)

-- ==========================================
-- 📼 SYSTEM 3: 20-MINUTE TIMELINE SEQUENCE INTERNALS
-- ==========================================

-- 1. DRIVEWAY CAR ARRIVAL
local function runDrivewayPhase()
    Lighting.ClockTime = 0
    Lighting.Ambient = Color3.fromRGB(10, 10, 15)
    Lighting.OutdoorAmbient = Color3.fromRGB(5, 5, 10)
    Lighting.ExposureCompensation = -1.2
    
    hrp.CFrame = workspace.DrivewaySpawn.CFrame
    humanoid.WalkSpeed = 10
    
    task.wait(4)
    -- Side-of-eye Peripheral Flash
    workspace.YardAlternate.Transparency = 0
    
    local monitoring = true
    task.spawn(function()
        while monitoring and workspace:FindFirstChild("YardAlternate") do
            task.wait(0.05)
            local toAlt = (workspace.YardAlternate.Position - camera.CFrame.Position).Unit
            if camera.CFrame.LookVector:Dot(toAlt) > 0.82 then
                monitoring = false
                playScareSection(410, 411) -- tape glitch audio pop
                workspace.YardAlternate:Destroy()
                showInnerThought("...must have been seeing things.", 3)
            end
        end
    end)
    
    workspace.HouseFrontDoor.ProximityPrompt.Triggered:Connect(function()
        workspace.HouseFrontDoor.ProximityPrompt.Enabled = false
        humanoid.WalkSpeed = 0
        blackScreen.Visible = true
        TweenService:Create(blackScreen, TweenInfo.new(1.5), {BackgroundTransparency = 0}):Play()
        
        task.wait(3)
        hrp.CFrame = workspace.InsideHallwaySpawn.CFrame
        TweenService:Create(blackScreen, TweenInfo.new(1.5), {BackgroundTransparency = 1}):Play()
        task.wait(1.5)
        blackScreen.Visible = false
        
        -- Start Routine
        humanoid.WalkSpeed = 12
        Lighting.Ambient = Color3.fromRGB(180, 175, 160)
        Lighting.ExposureCompensation = 0
        Lighting.Brightness = 2.5
    end)
end

-- 2. THE KITCHEN & CAMERA ROUTINE
workspace.KitchenFridge.ProximityPrompt.Triggered:Connect(function()
    workspace.KitchenFridge.ProximityPrompt.Enabled = false
    hasEaten = true
    showInnerThought("ate food.", 2)
end)

workspace.KitchenSink.ProximityPrompt.Triggered:Connect(function()
    workspace.KitchenSink.ProximityPrompt.Enabled = false
    hasDrunk = true
    showInnerThought("drank water.", 2)
end)

workspace.CameraMonitor.ProximityPrompt.Triggered:Connect(function()
    if not (hasEaten and hasDrunk) then return end
    workspace.CameraMonitor.ProximityPrompt.Enabled = false
    humanoid.WalkSpeed = 0
    
    camera.CameraType = Enum.CameraType.Scriptable
    local camTween = TweenService:Create(camera, TweenInfo.new(1), {CFrame = workspace.CameraMonitor.CFrame * CFrame.new(0,0,-3) * CFrame.Angles(0,math.rad(180),0)})
    camTween:Play()
    
    camTween.Completed:Connect(function()
        workspace.CameraMonitor.SurfaceGui.StaticFrame.Visible = false
        workspace.CameraMonitor.SurfaceGui.PorchFeedFrame.Visible = true
        workspace.PorchAlternate.Transparency = 0
        
        task.wait(4.5)
        workspace.CameraMonitor.SurfaceGui.PorchFeedFrame.Visible = false
        workspace.CameraMonitor.SurfaceGui.FeedLostText.Visible = true
        
        task.wait(2)
        camera.CameraType = Enum.CameraType.Custom
        player.CameraMode = Enum.CameraMode.LockFirstPerson
        
        humanoid.WalkSpeed = 16 -- Panic sprint activated
        showInnerThought("i need to hide in bed. right now.", 4)
        workspace.MarkBed.ProximityPrompt.Enabled = true
    end)
end)

-- 3. THE BED HIDING & CANON PHASE 2 CALL
workspace.MarkBed.ProximityPrompt.Triggered:Connect(function()
    workspace.MarkBed.ProximityPrompt.Enabled = false
    humanoid.WalkSpeed = 0
    showInnerThought("i think i should go to bed... it's fine...", 4)
    
    task.wait(4)
    blackScreen.Visible = true
    TweenService:Create(blackScreen, TweenInfo.new(2), {BackgroundTransparency = 0}):Play()
    
    task.wait(3)
    hrp.CFrame = workspace.BedWakeUpPosition.CFrame
    TweenService:Create(blackScreen, TweenInfo.new(2), {BackgroundTransparency = 1}):Play()
    task.wait(2)
    blackScreen.Visible = false
    
    -- Minute 02:00 -> 06:00 Phone Call Phase
    Lighting.Ambient = Color3.fromRGB(8, 8, 12)
    Lighting.Brightness = 0.2
    Lighting.ExposureCompensation = -1.5
    
    task.wait(5) -- 5 seconds inside dark bedroom before phone rings
    workspace.BedroomPhone.ProximityPrompt.Enabled = true
end)

workspace.BedroomPhone.ProximityPrompt.Triggered:Connect(function()
    workspace.BedroomPhone.ProximityPrompt.Enabled = false
    
    -- Play full Cesar dialogue slice from master file (0s to 45s)
    playScareSection(0, 45) 
    
    task.wait(45) -- Wait until dialogue ends (Approaching Minute 06:00)
    
    -- M.A.D. OVERDRIVE TIMELINE ACTIVATION
