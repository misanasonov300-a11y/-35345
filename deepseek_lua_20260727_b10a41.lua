-- =============================================
-- ARMY RP — FAST START (Чат-команды)
-- =============================================
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local runService = game:GetService("RunService")
local userInput = game:GetService("UserInputService")
local camera = workspace.CurrentCamera

-- ========== ПЕРЕМЕННЫЕ ==========
local flyEnabled = false
local invisibleEnabled = false
local godModeEnabled = false
local aimbotEnabled = false
local espEnabled = false
local speedEnabled = false
local flySpeed = 50

-- ========== FLY ==========
function toggleFly()
    flyEnabled = not flyEnabled
    if flyEnabled then
        local bv = Instance.new("BodyVelocity")
        bv.Velocity = Vector3.new(0, 0, 0)
        bv.MaxForce = Vector3.new(4000, 4000, 4000)
        bv.Parent = character:FindFirstChild("HumanoidRootPart")
        humanoid.PlatformStand = true
        
        runService.RenderStepped:Connect(function()
            if flyEnabled then
                local root = character:FindFirstChild("HumanoidRootPart")
                if root then
                    local move = Vector3.new(0, 0, 0)
                    if userInput:IsKeyDown(Enum.KeyCode.W) then move = move + root.CFrame.LookVector end
                    if userInput:IsKeyDown(Enum.KeyCode.S) then move = move - root.CFrame.LookVector end
                    if userInput:IsKeyDown(Enum.KeyCode.A) then move = move - root.CFrame.RightVector end
                    if userInput:IsKeyDown(Enum.KeyCode.D) then move = move + root.CFrame.RightVector end
                    if userInput:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
                    if userInput:IsKeyDown(Enum.KeyCode.LeftShift) then move = move - Vector3.new(0, 1, 0) end
                    
                    if move.Magnitude > 0 then
                        move = move.Unit * flySpeed
                    end
                    bv.Velocity = move
                end
            end
        end)
    else
        humanoid.PlatformStand = false
        if character:FindFirstChild("HumanoidRootPart") then
            local bv = character.HumanoidRootPart:FindFirstChild("BodyVelocity")
            if bv then bv:Destroy() end
        end
    end
    print("✈️ FLY: " .. (flyEnabled and "ON" or "OFF"))
end

-- ========== INVISIBLE ==========
function toggleInvisible()
    invisibleEnabled = not invisibleEnabled
    local t = invisibleEnabled and 1 or 0
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.Transparency = t
        end
    end
    print("👻 INVISIBLE: " .. (invisibleEnabled and "ON" or "OFF"))
end

-- ========== GOD MODE ==========
function toggleGod()
    godModeEnabled = not godModeEnabled
    if godModeEnabled then
        humanoid.MaxHealth = 99999
        humanoid.Health = 99999
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
    else
        humanoid.MaxHealth = 100
        humanoid.Health = 100
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
    end
    print("🛡️ GOD MODE: " .. (godModeEnabled and "ON" or "OFF"))
end

-- ========== AIMBOT ==========
function toggleAimbot()
    aimbotEnabled = not aimbotEnabled
    print("🎯 AIMBOT: " .. (aimbotEnabled and "ON" or "OFF"))
    if aimbotEnabled then
        runService.RenderStepped:Connect(function()
            if aimbotEnabled then
                local closest = nil
                local shortest = math.huge
                for _, p in ipairs(game.Players:GetPlayers()) do
                    if p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        local root = p.Character.HumanoidRootPart
                        local dist = (root.Position - character.HumanoidRootPart.Position).Magnitude
                        if dist < shortest then
                            shortest = dist
                            closest = root
                        end
                    end
                end
                if closest then
                    camera.CFrame = CFrame.new(camera.CFrame.Position, closest.Position)
                end
            end
        end)
    end
end

-- ========== КОМАНДЫ В ЧАТЕ ==========
player.Chatted:Connect(function(msg)
    if msg == "!fly" then toggleFly() end
    if msg == "!invis" then toggleInvisible() end
    if msg == "!god" then toggleGod() end
    if msg == "!aim" then toggleAimbot() end
    if msg == "!help" then
        print("📌 КОМАНДЫ:")
        print("  !fly   - полёт")
        print("  !invis - невидимость")
        print("  !god   - бессмертие")
        print("  !aim   - аимбот")
        print("  !reset - сброс всего")
    end
    if msg == "!reset" then
        if flyEnabled then toggleFly() end
        if invisibleEnabled then toggleInvisible() end
        if godModeEnabled then toggleGod() end
        if aimbotEnabled then toggleAimbot() end
        print("🔁 ВСЁ СБРОШЕНО")
    end
end)

print("✅ ARMY RP FAST START LOADED")
print("📌 Напиши !help в чат для списка команд")