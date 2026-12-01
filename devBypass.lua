local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local CoreGui = game:GetService("CoreGui")

-- ==========================================
-- 1. PEMBUATAN PANEL DEV BYPASS (GLASS LIQUID)
-- ==========================================

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "devBypass_Glass"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 999
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 550, 0, 420)
mainFrame.Position = UDim2.new(0.5, -275, 0.5, -210)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
mainFrame.BackgroundTransparency = 0.3
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 15)
mainCorner.Parent = mainFrame

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(0, 200, 255)
mainStroke.Thickness = 1.5
mainStroke.Transparency = 0.2
mainStroke.Parent = mainFrame

local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 100, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 200, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 100, 255))
}
mainGradient.Rotation = 45
mainGradient.Transparency = NumberSequence.new{
    NumberSequenceKeypoint.new(0, 0.8),
    NumberSequenceKeypoint.new(1, 0.9)
}
mainGradient.Parent = mainFrame

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
header.BackgroundTransparency = 0.9
header.BorderSizePixel = 0
header.Parent = mainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 15)
headerCorner.Parent = header

local headerCover = Instance.new("Frame")
headerCover.Size = UDim2.new(1, 0, 0, 15)
headerCover.Position = UDim2.new(0, 0, 1, -15)
headerCover.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
headerCover.BackgroundTransparency = 0.9
headerCover.BorderSizePixel = 0
headerCover.Parent = header

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "devBypass | Liquid Glass"
title.TextColor3 = Color3.fromRGB(0, 200, 255)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = header

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 25, 0, 25)
minBtn.Position = UDim2.new(1, -65, 0, 7)
minBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
minBtn.BackgroundTransparency = 0.8
minBtn.Text = "-"
minBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 18
minBtn.Parent = header

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(1, 0)
minCorner.Parent = minBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -35, 0, 7)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BackgroundTransparency = 0.8
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.Parent = header

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(1, 0)
closeCorner.Parent = closeBtn

local circleBtn = Instance.new("TextButton")
circleBtn.Size = UDim2.new(0, 60, 0, 60)
circleBtn.Position = UDim2.new(1, -70, 0, 10)
circleBtn.BackgroundColor3 = Color3.fromRGB(20, 25, 35)
circleBtn.BackgroundTransparency = 0.2
circleBtn.Text = "dev"
circleBtn.TextColor3 = Color3.fromRGB(0, 200, 255)
circleBtn.Font = Enum.Font.GothamBold
circleBtn.TextSize = 16
circleBtn.Visible = false
circleBtn.Active = true
circleBtn.Draggable = true
circleBtn.Parent = screenGui

local circleCorner = Instance.new("UICorner")
circleCorner.CornerRadius = UDim.new(1, 0)
circleCorner.Parent = circleBtn

local circleStroke = Instance.new("UIStroke")
circleStroke.Color = Color3.fromRGB(0, 200, 255)
circleStroke.Thickness = 2
circleStroke.Parent = circleBtn

local circleGradient = Instance.new("UIGradient")
circleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 100, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 200, 255))
}
circleGradient.Parent = circleBtn

local tabContainer = Instance.new("Frame")
tabContainer.Size = UDim2.new(0, 110, 1, -40)
tabContainer.Position = UDim2.new(0, 0, 0, 40)
tabContainer.BackgroundTransparency = 1
tabContainer.Parent = mainFrame

local tabLayout = Instance.new("UIListLayout")
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Padding = UDim.new(0, 8)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.Parent = tabContainer

local contentContainer = Instance.new("Frame")
contentContainer.Size = UDim2.new(1, -110, 1, -40)
contentContainer.Position = UDim2.new(0, 110, 0, 40)
contentContainer.BackgroundTransparency = 1
contentContainer.Parent = mainFrame

-- ==========================================
-- 2. TATA LETAK & FUNGSI UI (GLASS STYLE)
-- ==========================================

local function createTab(name, order)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 90, 0, 35)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.9
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(0, 200, 255)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.LayoutOrder = order
    btn.Parent = tabContainer

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(0, 200, 255)
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.5
    btnStroke.Parent = btn

    return btn
end

local function createToggleButton(text, parent, yOffset)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 35)
    btn.Position = UDim2.new(0, 10, 0, yOffset)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.9
    btn.Text = ""
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(0, 200, 255)
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.4
    btnStroke.Parent = btn

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -60, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.Gotham
    label.TextSize = 13
    label.Parent = btn

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(0, 40, 1, 0)
    statusLabel.Position = UDim2.new(1, -45, 0, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = "OFF"
    statusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
    statusLabel.Font = Enum.Font.GothamBold
    statusLabel.TextSize = 13
    statusLabel.Parent = btn

    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        statusLabel.Text = state and "ON" or "OFF"
        statusLabel.TextColor3 = state and Color3.fromRGB(0, 255, 150) or Color3.fromRGB(255, 50, 50)
    end)
    return btn, function() return state end
end

local function createActionButton(text, parent, yOffset)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 35)
    btn.Position = UDim2.new(0, 10, 0, yOffset)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundTransparency = 0.9
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
    btn.Parent = parent

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(0, 200, 255)
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.4
    btnStroke.Parent = btn

    return btn
end

-- ==========================================
-- 3. PEMBUATAN TAB & HALAMAN
-- ==========================================

local tabMain = createTab("Main", 1)
local tabHack = createTab("Hacks", 2)
local tabServer = createTab("Server", 3)

local mainPage = Instance.new("Frame")
mainPage.Size = UDim2.new(1, 0, 1, 0)
mainPage.BackgroundTransparency = 1
mainPage.Visible = true
mainPage.Parent = contentContainer

local hackPage = Instance.new("Frame")
hackPage.Size = UDim2.new(1, 0, 1, 0)
hackPage.BackgroundTransparency = 1
hackPage.Visible = false
hackPage.Parent = contentContainer

local serverPage = Instance.new("Frame")
serverPage.Size = UDim2.new(1, 0, 1, 0)
serverPage.BackgroundTransparency = 1
serverPage.Visible = false
serverPage.Parent = contentContainer

tabMain.MouseButton1Click:Connect(function() mainPage.Visible = true; hackPage.Visible = false; serverPage.Visible = false end)
tabHack.MouseButton1Click:Connect(function() mainPage.Visible = false; hackPage.Visible = true; serverPage.Visible = false end)
tabServer.MouseButton1Click:Connect(function() mainPage.Visible = false; hackPage.Visible = false; serverPage.Visible = true end)

minBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    circleBtn.Visible = true
end)

circleBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = true
    circleBtn.Visible = false
end)

closeBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)

-- ==========================================
-- 4. LOGIKA FITUR MAIN
-- ==========================================

local flySpeed = 50
local bodyVelocity, bodyGyro
local btnFly, isFlyOn = createToggleButton("Fly", mainPage, 10)

btnFly.MouseButton1Click:Connect(function()
    local character = player.Character
    if not character then return end
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if isFlyOn() then
        bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        bodyVelocity.Parent = hrp
        bodyGyro = Instance.new("BodyGyro")
        bodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
        bodyGyro.P = 1000
        bodyGyro.Parent = hrp
    else
        if bodyVelocity then bodyVelocity:Destroy() end
        if bodyGyro then bodyGyro:Destroy() end
    end
end)

RunService.RenderStepped:Connect(function()
    if isFlyOn() and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = player.Character.HumanoidRootPart
        local camera = workspace.CurrentCamera
        local moveDir = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + camera.CFrame.RightVector end
        if bodyVelocity then bodyVelocity.Velocity = moveDir * flySpeed end
        if bodyGyro then bodyGyro.CFrame = camera.CFrame end
    end
end)

local btnWallHack, isNoclipOn = createToggleButton("Wall Hack", mainPage, 55)
RunService.Stepped:Connect(function()
    if isNoclipOn() and player.Character then
        for _, v in pairs(player.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

-- ==========================================
-- 5. LOGIKA FITUR HACKS (JAIL & HEWAN)
-- ==========================================

local function createJailCell(targetPart, size, height, isPlayer)
    local jail = Instance.new("Model")
    jail.Name = "Jail_" .. (isPlayer and "Player" or "Animal")
    jail.Parent = workspace
    
    local floor = Instance.new("Part")
    floor.Size = Vector3.new(size, 1, size)
    floor.Position = targetPart.Position - Vector3.new(0, height/2, 0)
    floor.Anchored = true
    floor.Color = Color3.fromRGB(40, 40, 40)
    floor.Material = Enum.Material.DiamondPlate
    floor.Parent = jail
    
    local roof = Instance.new("Part")
    roof.Size = Vector3.new(size, 1, size)
    roof.Position = floor.Position + Vector3.new(0, height, 0)
    roof.Anchored = true
    roof.Color = Color3.fromRGB(40, 40, 40)
    roof.Material = Enum.Material.DiamondPlate
    roof.Parent = jail

    local barSpacing = 1.5
    local barThickness = 0.3
    
    for i = -size/2, size/2, barSpacing do
        for j = 1, 2 do
            local bar = Instance.new("Part")
            bar.Size = Vector3.new(barThickness, height, barThickness)
            bar.Anchored = true
            bar.Color = Color3.fromRGB(80, 80, 80)
            bar.Material = Enum.Material.Metal
            bar.Parent = jail
            local zPos = (j == 1) and (size/2) or (-size/2)
            bar.Position = floor.Position + Vector3.new(i, height/2, zPos)
        end
    end

    for i = -size/2, size/2, barSpacing do
        for j = 1, 2 do
            local bar = Instance.new("Part")
            bar.Size = Vector3.new(barThickness, height, barThickness)
            bar.Anchored = true
            bar.Color = Color3.fromRGB(80, 80, 80)
            bar.Material = Enum.Material.Metal
            bar.Parent = jail
            local xPos = (j == 1) and (size/2) or (-size/2)
            bar.Position = floor.Position + Vector3.new(xPos, height/2, i)
        end
    end

    targetPart.CFrame = CFrame.new(floor.Position + Vector3.new(0, height/2, 0))
end

local playerListFrame = Instance.new("ScrollingFrame")
playerListFrame.Size = UDim2.new(1, -20, 0, 250)
playerListFrame.Position = UDim2.new(0, 10, 0, 10)
playerListFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
playerListFrame.BackgroundTransparency = 0.95
playerListFrame.BorderSizePixel = 0
playerListFrame.ScrollBarThickness = 3
playerListFrame.Parent = hackPage

local listCorner = Instance.new("UICorner")
listCorner.CornerRadius = UDim.new(0, 8)
listCorner.Parent = playerListFrame

local listLayout = Instance.new("UIListLayout")
listLayout.Parent = playerListFrame
listLayout.SortOrder = Enum.SortOrder.Name
listLayout.Padding = UDim.new(0, 3)

local function updatePlayerList()
    for _, child in pairs(playerListFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, -6, 0, 30)
            btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            btn.BackgroundTransparency = 0.9
            btn.Text = "Jail: " .. p.Name
            btn.TextColor3 = Color3.fromRGB(0, 200, 255)
            btn.Font = Enum.Font.GothamSemibold
            btn.TextSize = 13
            btn.Parent = playerListFrame
            
            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 6)
            btnCorner.Parent = btn

            local btnStroke = Instance.new("UIStroke")
            btnStroke.Color = Color3.fromRGB(0, 200, 255)
            btnStroke.Thickness = 1
            btnStroke.Transparency = 0.5
            btnStroke.Parent = btn
            
            btn.MouseButton1Click:Connect(function()
                if p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    createJailCell(p.Character.HumanoidRootPart, 10, 12, true)
                end
            end)
        end
    end
end
updatePlayerList()
game.Players.PlayerAdded:Connect(updatePlayerList)
game.Players.PlayerRemoving:Connect(updatePlayerList)

local btnSpawnAnimal = createActionButton("Spawn Banyak Hewan (NPC)", hackPage, 270)
btnSpawnAnimal.MouseButton1Click:Connect(function()
    local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    for i = 1, 10 do
        local animal = Instance.new("Model")
        animal.Name = "NPC_Animal"
        local torso = Instance.new("Part")
        torso.Size = Vector3.new(2, 2, 4)
        torso.Position = hrp.Position + Vector3.new(math.random(-10, 10), 5, math.random(-10, 10))
        torso.Color = Color3.fromRGB(139, 69, 19)
        torso.Parent = animal
        local head = Instance.new("Part")
        head.Size = Vector3.new(1.5, 1.5, 1.5)
        head.Position = torso.Position + Vector3.new(0, 1.5, -2)
        head.Color = Color3.fromRGB(139, 69, 19)
        head.Parent = animal
        local humanoid = Instance.new("Humanoid")
        humanoid.Parent = animal
        animal.PrimaryPart = torso
        animal.Parent = workspace
        animal.Name = "Animal_" .. math.random(1000, 9999)
    end
end)

local btnJailAnimal = createActionButton("Jail Semua Hewan (NPC)", hackPage, 315)
btnJailAnimal.MouseButton1Click:Connect(function()
    local count = 0
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and not game.Players:GetPlayerFromCharacter(obj) then
            local targetPart = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") or obj.PrimaryPart
            if targetPart then
                createJailCell(targetPart, 8, 8, false)
                if obj:FindFirstChild("Humanoid") then
                    obj.Humanoid.WalkSpeed = 0
                    obj.Humanoid.JumpPower = 0
                end
                count = count + 1
            end
        end
    end
    print("Berhasil mengurung " .. count .. " hewan/NPC.")
end)

-- ==========================================
-- 6. LOGIKA FITUR SERVER
-- ==========================================

local btnServer = createActionButton("Pindah Server (Random)", serverPage, 10)
btnServer.MouseButton1Click:Connect(function()
    local servers = TeleportService:GetPublicServersAsync(game.PlaceId)
    if #servers > 0 then
        local randomServer = servers[math.random(1, #servers)]
        TeleportService:TeleportToPlaceInstance(game.PlaceId, randomServer.Id, player)
    else
        TeleportService:Teleport(game.PlaceId, player)
    end
end)

-- ==========================================
-- 7. KEAMANAN (STEALTH / ANTI-DETECT) - FIXED
-- ==========================================

-- Pastikan GUI sudah di-render terlebih dahulu
task.wait(0.1)

local success = pcall(function()
    if syn and syn.protect_gui then
        syn.protect_gui(screenGui)
        screenGui.Parent = CoreGui
    elseif getgenv and getgenv().is_sirius then
        screenGui.Parent = CoreGui
    else
        -- Fallback: Pastikan tetap di PlayerGui jika bukan executor
        local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        local newName = ""
        for i = 1, 15 do
            local rand = math.random(1, #chars)
            newName = newName .. chars:sub(rand, rand)
        end
        screenGui.Name = newName
        screenGui.Parent = playerGui -- Tetap di PlayerGui
    end
end)

-- Proteksi dari penghapusan paksa
screenGui.AncestryChanged:Connect(function()
    if not screenGui:IsDescendantOf(game) then
        task.wait(0.1)
        pcall(function()
