-- ULTRA HUB | FLING + ESP | NO FLY
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "UltraHub"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- КНОПКА МЕНЮ
local menuBtn = Instance.new("TextButton")
menuBtn.Size = UDim2.new(0, 70, 0, 70)
menuBtn.Position = UDim2.new(0.5, -35, 0.92, -35)
menuBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
menuBtn.BorderSizePixel = 0
menuBtn.Text = "MENU"
menuBtn.TextColor3 = Color3.new(1, 1, 1)
menuBtn.TextSize = 16
menuBtn.Font = Enum.Font.SourceSansBold
menuBtn.ZIndex = 100
menuBtn.Parent = gui

-- ГЛАВНОЕ МЕНЮ
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 300)
main.Position = UDim2.new(0.5, -150, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
main.BorderSizePixel = 0
main.Visible = false
main.ZIndex = 50
main.Parent = gui

-- ЗАГОЛОВОК
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 40)
header.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
header.BorderSizePixel = 0
header.Text = "ULTRA HUB"
header.TextColor3 = Color3.new(1, 1, 1)
header.TextSize = 20
header.Font = Enum.Font.SourceSansBold
header.Parent = main

-- КНОПКА ЗАКРЫТИЯ
local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -40, 0, 2)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = main

-- ВКЛАДКИ (только FLING и ESP)
local tabBtns = {}
local tabFrames = {}
local tabNames = {"FLING", "ESP"}

for i, name in ipairs(tabNames) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.5, -2, 0, 32)
    btn.Position = UDim2.new(0.005 + (i-1)*0.5, 0, 0, 42)
    btn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    btn.BackgroundTransparency = 0.6
    btn.BorderSizePixel = 0
    btn.Text = name
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.TextSize = 14
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = main
    tabBtns[name] = btn
    
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 1, -78)
    frame.Position = UDim2.new(0, 0, 0, 78)
    frame.BackgroundTransparency = 1
    frame.BorderSizePixel = 0
    frame.Visible = (name == "FLING")
    frame.Parent = main
    tabFrames[name] = frame
end

tabBtns["FLING"].BackgroundTransparency = 0.2

for name, btn in pairs(tabBtns) do
    btn.MouseButton1Click:Connect(function()
        for _, f in pairs(tabFrames) do f.Visible = false end
        for _, b in pairs(tabBtns) do b.BackgroundTransparency = 0.6 end
        tabFrames[name].Visible = true
        btn.BackgroundTransparency = 0.2
    end)
end

-- ФУНКЦИЯ ТОГГЛА
local function makeToggle(parent, y, text, callback)
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, -16, 0, 44)
    bg.Position = UDim2.new(0, 8, 0, y)
    bg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    bg.BorderSizePixel = 0
    bg.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.55, 0, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextSize = 15
    lbl.Font = Enum.Font.SourceSansBold
    lbl.Parent = bg
    
    local tgl = Instance.new("TextButton")
    tgl.Size = UDim2.new(0, 70, 0, 32)
    tgl.Position = UDim2.new(1, -78, 0, 6)
    tgl.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    tgl.BorderSizePixel = 0
    tgl.Text = "OFF"
    tgl.TextColor3 = Color3.new(1, 1, 1)
    tgl.TextSize = 14
    tgl.Font = Enum.Font.SourceSansBold
    tgl.Parent = bg
    
    local state = false
    tgl.MouseButton1Click:Connect(function()
        state = not state
        if state then
            tgl.Text = "ON"
            tgl.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        else
            tgl.Text = "OFF"
            tgl.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        end
        callback(state)
    end)
    
    return bg
end

-- ФУНКЦИЯ СЛАЙДЕРА
local function makeSlider(parent, y, text, min, max, def, callback)
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, -16, 0, 60)
    bg.Position = UDim2.new(0, 8, 0, y)
    bg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    bg.BorderSizePixel = 0
    bg.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -16, 0, 22)
    lbl.Position = UDim2.new(0, 8, 0, 3)
    lbl.BackgroundTransparency = 1
    lbl.Text = text .. ": " .. def
    lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextSize = 14
    lbl.Font = Enum.Font.SourceSansBold
    lbl.Parent = bg
    
    local track = Instance.new("TextButton")
    track.Size = UDim2.new(1, -16, 0, 18)
    track.Position = UDim2.new(0, 8, 0, 32)
    track.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    track.BorderSizePixel = 0
    track.Text = ""
    track.Parent = bg
    
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((def-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    fill.BorderSizePixel = 0
    fill.Parent = track
    
    local val = def
    local function set(input)
        local pct = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        val = math.floor(min + (max - min) * pct)
        fill.Size = UDim2.new(pct, 0, 1, 0)
        lbl.Text = text .. ": " .. val
        callback(val)
    end
    
    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            set(i)
        end
    end)
    
    track.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement then
            set(i)
        end
    end)
end

-- ПЕРЕМЕННЫЕ
local flinging = false
local espOn = false
local flingPower = 200
local flingRadius = 35

local flingLoop, espLoop = nil, nil
local espBoxes = {}

local function getChar()
    local c = player.Character
    if not c or not c.Parent then return nil end
    local h = c:FindFirstChild("Humanoid")
    local r = c:FindFirstChild("HumanoidRootPart")
    if not h or not r or h.Health <= 0 then return nil end
    return c, h, r
end

-- ФЛИНГ
local function startFling()
    if flingLoop then flingLoop:Disconnect() end
    flingLoop = game:GetService("RunService").Heartbeat:Connect(function()
        if not flinging then return end
        local _, _, myRp = getChar()
        if not myRp then return end
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player then
                local c = p.Character
                if c and c.Parent then
                    local rp = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")
                    if rp and (rp.Position - myRp.Position).Magnitude <= flingRadius then
                        pcall(function()
                            local bv = Instance.new("BodyVelocity")
                            bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                            bv.Velocity = (rp.Position - myRp.Position).Unit * flingPower + Vector3.new(0, flingPower*0.35, 0)
                            bv.Parent = rp
                            task.delay(0.3, function() if bv and bv.Parent then bv:Destroy() end end)
                        end)
                    end
                end
            end
        end
    end)
end

local function stopFling()
    if flingLoop then flingLoop:Disconnect(); flingLoop = nil end
end

-- ESP
local function startEsp()
    if espLoop then espLoop:Disconnect() end
    espLoop = game:GetService("RunService").RenderStepped:Connect(function()
        if not espOn then return end
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= player then
                local c = p.Character
                if c and c.Parent then
                    local rp = c:FindFirstChild("HumanoidRootPart") or c:FindFirstChild("UpperTorso")
                    if rp and not espBoxes[p] then
                        local box = Instance.new("BoxHandleAdornment")
                        box.Size = Vector3.new(3, 4.5, 2)
                        box.Color3 = Color3.fromRGB(255, 0, 0)
                        box.Transparency = 0.35
                        box.AlwaysOnTop = true
                        box.Adornee = rp
                        box.Parent = gui
                        espBoxes[p] = box
                    end
                end
            end
        end
    end)
end

local function stopEsp()
    if espLoop then espLoop:Disconnect(); espLoop = nil end
    for _, box in pairs(espBoxes) do pcall(function() box:Destroy() end) end
    espBoxes = {}
end

-- ЗАПОЛНЯЕМ ВКЛАДКИ
makeToggle(tabFrames["FLING"], 5, "FLING", function(s)
    flinging = s
    if s then startFling() else flinging = false; stopFling() end
end)

makeSlider(tabFrames["FLING"], 55, "POWER", 80, 400, 200, function(v) flingPower = v end)
makeSlider(tabFrames["FLING"], 125, "RADIUS", 15, 70, 35, function(v) flingRadius = v end)

makeToggle(tabFrames["ESP"], 5, "ESP BOXES", function(s)
    espOn = s
    if s then startEsp() else espOn = false; stopEsp() end
end)

-- ОТКРЫТИЕ/ЗАКРЫТИЕ МЕНЮ
menuBtn.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
end)

closeBtn.MouseButton1Click:Connect(function()
    main.Visible = false
end)

-- ПЕРЕТАСКИВАНИЕ КНОПКИ
local dragOn, dragStart, startPos = false, nil, nil
menuBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch then
        dragOn = true
        dragStart = i.Position
        startPos = menuBtn.Position
    end
end)

game:GetService("UserInputService").InputChanged:Connect(function(i)
    if dragOn and i.UserInputType == Enum.UserInputType.Touch then
        local d = i.Position - dragStart
        local nx = math.clamp(startPos.X.Offset + d.X, 10, gui.AbsoluteSize.X - 80)
        local ny = math.clamp(startPos.Y.Offset + d.Y, 60, gui.AbsoluteSize.Y - 80)
        menuBtn.Position = UDim2.new(0, nx, 0, ny)
    end
end)

game:GetService("UserInputService").InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.Touch then dragOn = false end
end)

-- РЕСПАВН
player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if espOn then
        stopEsp()
        startEsp()
    end
end)

print("ULTRA HUB LOADED")
