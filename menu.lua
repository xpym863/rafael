-- БЛОК 1: ОСНОВА ИНТЕРФЕЙСА И РЕГИСТРАЦИЯ ВСЕХ ВКЛАДОК
if game:GetService("CoreGui"):FindFirstChild("CustomCheatMenu") then
    game:GetService("CoreGui").CustomCheatMenu:Destroy()
end

_G.MyMenuData = {
    ESP_Enabled = false,
    Tracers_Enabled = false,
    Noclip_Enabled = false,
    CurrentBrightness_Value = 2,
    Fly_Enabled = false,
    Fly_Speed = 50,
    FreeCam_Enabled = false,
    FreeCam_Speed = 5,
    MenuOpen = true,
    IsCompact = false,
    RGB_Enabled = true,
    InfiniteJump_Enabled = false
}

if not _G.MyMenuBinds then _G.MyMenuBinds = {} end
if _G.MenuToggleKey == nil then _G.MenuToggleKey = Enum.KeyCode.Insert end

local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local NormalSize = UDim2.new(0, IsMobile and 500 or 620, 0, IsMobile and 340 or 420)
local CompactSize = UDim2.new(0, 340, 0, 240)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CustomCheatMenu"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = NormalSize
MainFrame.Position = UDim2.new(0.5, -NormalSize.X.Offset/2, 0.5, -NormalSize.Y.Offset/2)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 4
MainFrame.BorderColor3 = Color3.fromRGB(0, 255, 0)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = _G.MyMenuData.MenuOpen
MainFrame.Parent = ScreenGui

local MouseUnlocker = Instance.new("TextButton")
MouseUnlocker.Name = "MouseUnlocker"
MouseUnlocker.Size = UDim2.new(0, 0, 0, 0)
MouseUnlocker.Modal = true
MouseUnlocker.Parent = MainFrame

local MobileButton = Instance.new("ImageButton")
MobileButton.Name = "MobileMenuToggle"
MobileButton.Size = UDim2.new(0, 65, 0, 65)
MobileButton.Position = UDim2.new(0, 15, 0.35, 0)
MobileButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MobileButton.Image = "rbxassetid://78185146018312"
MobileButton.Parent = ScreenGui
MobileButton.Active = true
MobileButton.Draggable = true

Instance.new("UICorner", MobileButton).CornerRadius = UDim.new(1, 0)
local UIStrokeBtn = Instance.new("UIStroke", MobileButton)
UIStrokeBtn.Thickness = 3
UIStrokeBtn.Color = Color3.fromRGB(0, 255, 0)

local SidePanel = Instance.new("Frame", MainFrame)
SidePanel.Name = "SidePanel"
SidePanel.Size = UDim2.new(0, 145, 1, -14)
SidePanel.Position = UDim2.new(0, 7, 0, 7)
SidePanel.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
SidePanel.BorderSizePixel = 0
Instance.new("UIListLayout", SidePanel).Padding = UDim.new(0, 6)

local ContentContainer = Instance.new("Frame", MainFrame)
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -170, 1, -14)
ContentContainer.Position = UDim2.new(0, 158, 0, 7)
ContentContainer.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
ContentContainer.BorderSizePixel = 0

local ContentPanel = Instance.new("ScrollingFrame", ContentContainer)
ContentPanel.Name = "ContentPanel"
ContentPanel.Size = UDim2.new(1, -10, 1, -10)
ContentPanel.Position = UDim2.new(0, 5, 0, 5)
ContentPanel.BackgroundTransparency = 1
ContentPanel.BorderSizePixel = 0
ContentPanel.ScrollBarThickness = 4
ContentPanel.CanvasSize = UDim2.new(0, 0, 0, 0)

local ContentLayout = Instance.new("UIListLayout", ContentPanel)
ContentLayout.Padding = UDim.new(0, 8)
ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ContentPanel.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 20)
end)

local ResizeToggleBtn = Instance.new("TextButton", MainFrame)
ResizeToggleBtn.Name = "ResizeToggleBtn"
ResizeToggleBtn.Size = UDim2.new(0, 110, 0, 24)
ResizeToggleBtn.Position = UDim2.new(1, -118, 0, -32)
ResizeToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ResizeToggleBtn.Text = "Размер: Обычный"
ResizeToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ResizeToggleBtn.Font = Enum.Font.SourceSansBold
ResizeToggleBtn.TextSize = 12
Instance.new("UICorner", ResizeToggleBtn).CornerRadius = UDim.new(0, 4)

ResizeToggleBtn.MouseButton1Click:Connect(function()
    _G.MyMenuData.IsCompact = not _G.MyMenuData.IsCompact
    local targetSize = _G.MyMenuData.IsCompact and CompactSize or NormalSize
    TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = targetSize}):Play()
    ResizeToggleBtn.Text = _G.MyMenuData.IsCompact and "Размер: Малый" or "Размер: Обычный"
    ResizeToggleBtn.TextColor3 = _G.MyMenuData.IsCompact and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Создание кнопок-вкладок строго на первом этапе
function _G.MyMenuData.CreateTabButton(name)
    local btn = Instance.new("TextButton", SidePanel)
    btn.Name = name
    btn.Size = UDim2.new(1, -10, 0, 36)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = name
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    return btn
end

_G.MyMenuData.CreateTabButton("ESP")
_G.MyMenuData.CreateTabButton("Шейдеры")
_G.MyMenuData.CreateTabButton("Чит")
_G.MyMenuData.CreateTabButton("Настройки")

print("Блок 1 успешно запущен! Все 4 раздела созданы.")
-- БЛОК 2: КОНСТРУКТОРЫ СИСТЕМЫ И БИНДЫ (ПКМ)
local ScreenGui = game:GetService("CoreGui"):FindFirstChild("CustomCheatMenu")
local MainFrame = ScreenGui and ScreenGui:FindFirstChild("MainFrame")
local SidePanel = MainFrame and MainFrame:FindFirstChild("SidePanel")
local ContentPanel = MainFrame and MainFrame.ContentContainer.ContentPanel
local UserInputService = game:GetService("UserInputService")
local MobileButton = ScreenGui and ScreenGui:FindFirstChild("MobileMenuToggle")
if not MainFrame then return print("Сначала запусти Блок 1!") end

local function ApplyHandDrawnStyle(targetFrame)
    local stroke = Instance.new("UIStroke", targetFrame)
    stroke.Thickness = 2
    stroke.Color = Color3.fromRGB(55, 55, 55)
    stroke.LineJoinMode = Enum.LineJoinMode.Round
    Instance.new("UICorner", targetFrame).CornerRadius = UDim.new(0, 8)
end
ApplyHandDrawnStyle(SidePanel)
ApplyHandDrawnStyle(MainFrame.ContentContainer)

task.spawn(function()
    local hue = 0
    while true do
        if not ScreenGui or not ScreenGui.Parent then break end
        if _G.MyMenuData.RGB_Enabled then
            hue = (hue + 1) % 360
            local color = Color3.fromHSV(hue/360, 1, 1)
            MainFrame.BorderColor3 = color
            if MobileButton and MobileButton:FindFirstChildOfClass("UIStroke") then
                MobileButton:FindFirstChildOfClass("UIStroke").Color = color
            end
        end
        task.wait(0.04)
    end
end)

function _G.MyMenuData.ClearContent()
    for _, child in pairs(ContentPanel:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
end

function _G.MyMenuData.AddToggle(text, state, callback, bindKeyName)
    local frame = Instance.new("Frame", ContentPanel)
    frame.Size = UDim2.new(1, -10, 0, 35)
    frame.BackgroundTransparency = 1
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Text = "  " .. text
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 16
    label.BackgroundTransparency = 1
    label.TextStrokeTransparency = 0.4
    label.TextStrokeColor3 = Color3.fromRGB(0, 150, 0)
    
    local btn = Instance.new("TextButton", frame)
    btn.Size = UDim2.new(0.3, 0, 0.8, 0)
    btn.Position = UDim2.new(0.7, 0, 0.1, 0)
    btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(55, 55, 55)
    btn.Text = state and "ВКЛ" or "ВЫКЛ"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    
    local toggled = state
    local isBinding = false
    local currentBind = _G.MyMenuBinds[text] or (bindKeyName and Enum.KeyCode[bindKeyName])

    if currentBind then
        _G.MyMenuBinds[text] = currentBind
        label.Text = "  " .. text .. " [" .. currentBind.Name .. "]"
    end

    local function triggerToggle(forcedState)
        if forcedState ~= nil then toggled = forcedState else toggled = not toggled end
        btn.BackgroundColor3 = toggled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(55, 55, 55)
        btn.Text = toggled and "ВКЛ" or "ВЫКЛ"
        callback(toggled)
    end

    btn.MouseButton1Click:Connect(function()
        if not isBinding then triggerToggle() end
    end)

    btn.MouseButton2Click:Connect(function()
        if isBinding then return end
        isBinding = true
        btn.Text = "..."
        btn.BackgroundColor3 = Color3.fromRGB(150, 100, 0)
        
        local listenConnection
        listenConnection = UserInputService.InputBegan:Connect(function(input, gpe)
            if gpe then return end
            if input.UserInputType == Enum.UserInputType.Keyboard then
                listenConnection:Disconnect()
                _G.MyMenuBinds[text] = input.KeyCode
                label.Text = "  " .. text .. " [" .. input.KeyCode.Name .. "]"
                btn.Text = toggled and "ВКЛ" or "ВЫКЛ"
                btn.BackgroundColor3 = toggled and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(55, 55, 55)
                task.wait(0.1)
                isBinding = false
            end
        end)
    end)

    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe or isBinding then return end
        if _G.MyMenuBinds[text] and input.KeyCode == _G.MyMenuBinds[text] then
            triggerToggle()
        end
    end)
end

function _G.MyMenuData.AddSlider(text, min, max, current, callback)
    local frame = Instance.new("Frame", ContentPanel)
    frame.Size = UDim2.new(1, -10, 0, 45)
    frame.BackgroundTransparency = 1
    
    local label = Instance.new("TextLabel", frame)
    label.Size = UDim2.new(1, 0, 0, 20)
    label.Text = "  " .. text .. ": " .. tostring(current)
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 14
    label.BackgroundTransparency = 1
    label.TextStrokeTransparency = 0.5
    label.TextStrokeColor3 = Color3.fromRGB(0, 150, 0)
    
    local sliderBg = Instance.new("Frame", frame)
    sliderBg.Size = UDim2.new(1, -20, 0, 8)
    sliderBg.Position = UDim2.new(0, 10, 0, 23)
    sliderBg.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(0, 4)
    
    local sliderFill = Instance.new("Frame", sliderBg)
    sliderFill.Size = UDim2.new(math.clamp((current - min) / (max - min), 0, 1), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    Instance.new("UICorner", sliderFill).CornerRadius = UDim.new(0, 4)
    
    local btn = Instance.new("TextButton", sliderBg)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    
    local function updateSlider()
        local mousePos = UserInputService:GetMouseLocation().X
        local sliderX = sliderBg.AbsolutePosition.X
        local sliderWidth = sliderBg.AbsoluteSize.X
        local percentage = math.clamp((mousePos - sliderX) / sliderWidth, 0, 1)
        local newValue = math.floor(min + (max - min) * percentage)
        sliderFill.Size = UDim2.new(percentage, 0, 1, 0)
        label.Text = "  " .. text .. ": " .. tostring(newValue)
        callback(newValue)
    end
    
    local dragging = false
    btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true updateSlider()
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider()
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

print("Блок 2 успешно запущен!")
-- БЛОК 3: ЛОГИКА ФУНКЦИОНАЛА ХАКОВ (ESP, TRACERS, FREECAM, FLY)
if not _G.MyMenuData then return print("Сначала запусти Блок 2!") end
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Логика Силуэтов (Chams)
RunService.RenderStepped:Connect(function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local highlight = p.Character:FindFirstChild("ESPHighlight")
            if _G.MyMenuData.ESP_Enabled then
                if not highlight then
                    highlight = Instance.new("Highlight", p.Character)
                    highlight.Name = "ESPHighlight"
                    highlight.FillColor = Color3.fromRGB(255, 0, 0)
                    highlight.FillTransparency = 0.5
                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                end
            else
                if highlight then highlight:Destroy() end
            end
        end
    end
end)

-- Логика Линий до игроков (Tracers)
local TracerLinesContainer = {}
local function CleanTracers()
    for player, line in pairs(TracerLinesContainer) do pcall(function() line:Remove() end) end
    table.clear(TracerLinesContainer)
end

RunService.RenderStepped:Connect(function()
    if not _G.MyMenuData.Tracers_Enabled then CleanTracers() return end
    local cam = workspace.CurrentCamera
    local screenCenterBottom = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y)
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = p.Character.HumanoidRootPart
            local vector, onScreen = cam:WorldToViewportPoint(hrp.Position)
            if onScreen then
                local line = TracerLinesContainer[p] or Drawing.new("Line")
                line.Thickness = 1.5
                line.Color = Color3.fromRGB(0, 255, 0)
                line.Transparency = 1
                line.From = screenCenterBottom
                line.To = Vector2.new(vector.X, vector.Y)
                line.Visible = true
                TracerLinesContainer[p] = line
            else
                if TracerLinesContainer[p] then TracerLinesContainer[p].Visible = false end
            end
        else
            if TracerLinesContainer[p] then pcall(function() TracerLinesContainer[p]:Remove() end) TracerLinesContainer[p] = nil end
        end
    end
end)
Players.PlayerRemoving:Connect(function(p) if TracerLinesContainer[p] then pcall(function() TracerLinesContainer[p]:Remove() end) TracerLinesContainer[p] = nil end end)

function _G.ClearShaders()
    for _, obj in pairs(Lighting:GetChildren()) do if obj.Name == "PremiumShader" then obj:Destroy() end end
end

-- Логика FreeCam
local FreeCamConnection, FreeCamPart
function _G.ToggleFreeCam(state)
    _G.MyMenuData.FreeCam_Enabled = state
    local cam = workspace.CurrentCamera
    local char = LocalPlayer.Character
    local hrf = char and char:FindFirstChild("HumanoidRootPart")
    if _G.MyMenuData.FreeCam_Enabled then
        if not hrf then return end
        hrf.Anchored = true
        FreeCamPart = Instance.new("Part", workspace)
        FreeCamPart.Size, FreeCamPart.Anchored, FreeCamPart.CanCollide, FreeCamPart.Transparency = Vector3.new(1,1,1), true, false, 1
        FreeCamPart.CFrame = cam.CFrame
        cam.CameraSubject = FreeCamPart
        FreeCamConnection = RunService.RenderStepped:Connect(function()
            if not FreeCamPart then return end
            local moveVector = Vector3.new(0, 0, 0)
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector - cam.CFrame.LookVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector - cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + cam.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.E) and not UserInputService:GetFocusedTextBox() then moveVector = moveVector + Vector3.new(0, 1, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.Q) and not UserInputService:GetFocusedTextBox() then moveVector = moveVector - Vector3.new(0, 1, 0) end
            if moveVector.Magnitude > 0 then FreeCamPart.CFrame = FreeCamPart.CFrame + (moveVector.Unit * (_G.MyMenuData.FreeCam_Speed / 10)) end
        end)
    else
        if FreeCamConnection then FreeCamConnection:Disconnect() FreeCamConnection = nil end
        if FreeCamPart then FreeCamPart:Destroy() FreeCamPart = nil end
        if hrf then hrf.Anchored = false end
        if char and char:FindFirstChildOfClass("Humanoid") then cam.CameraSubject = char:FindFirstChildOfClass("Humanoid") end
    end
end

-- Бесконечный прыжок
local CanJumpAgain = true
UserInputService.InputBegan:Connect(function(i, g)
    if g then return end
    if i.KeyCode == Enum.KeyCode.Space and _G.MyMenuData.InfiniteJump_Enabled then
        if CanJumpAgain then CanJumpAgain = false; local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end end
    end
end)
UserInputService.InputEnded:Connect(function(i) if i.KeyCode == Enum.KeyCode.Space then CanJumpAgain = true end end)

-- Логика Fly
function _G.ToggleFly(state)
    _G.MyMenuData.Fly_Enabled = state
    local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if _G.MyMenuData.Fly_Enabled then
        local bv = Instance.new("BodyVelocity", hrp) bv.Name = "FlyBV" bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
        local bg = Instance.new("BodyGyro", hrp) bg.Name = "FlyBG" bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
        task.spawn(function()
            while _G.MyMenuData.Fly_Enabled do
                RunService.RenderStepped:Wait()
                local cam = workspace.CurrentCamera
                local moveVector = Vector3.new(0,0,0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.E) and not UserInputService:GetFocusedTextBox() then moveVector = moveVector + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.Q) and not UserInputService:GetFocusedTextBox() then moveVector = moveVector - Vector3.new(0, 1, 0) end
                bv.Velocity = moveVector.Unit * _G.MyMenuData.Fly_Speed
                bg.CFrame = cam.CFrame
                if moveVector == Vector3.new(0,0,0) then bv.Velocity = Vector3.new(0, 0.1, 0) end
            end
        end)
    else
        if hrp:FindFirstChild("FlyBV") then hrp.FlyBV:Destroy() end
        if hrp:FindFirstChild("FlyBG") then hrp.FlyBG:Destroy() end
    end
end

RunService.Stepped:Connect(function()
    if _G.MyMenuData.Noclip_Enabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetChildren()) do if part:IsA("BasePart") then part.CanCollide = false end end
    end
end)

print("Блок 3 успешно запущен!")
-- БЛОК 4: ЗАПОЛНЕНИЕ ВКЛАДОК (ESP, ЧИТЫ, НАСТРОЙКИ) И КЛИКИ НАВИГАЦИИ
if not _G.MyMenuData or not _G.MyMenuData.ClearContent then 
    return print("Сначала запусти Блок 3!") 
end

local UserInputService = game:GetService("UserInputService")
local ContentPanel = game:GetService("CoreGui").CustomCheatMenu.MainFrame.ContentContainer.ContentPanel

-- Находим ВСЕ кнопки вкладок на боковой панели
local SidePanel = game:GetService("CoreGui").CustomCheatMenu.MainFrame.SidePanel
local TabESP = SidePanel:FindFirstChild("ESP")
local TabShaders = SidePanel:FindFirstChild("Шейдеры")
local TabCheat = SidePanel:FindFirstChild("Чит")
local TabSettings = SidePanel:FindFirstChild("Настройки")

-- 1. НАПОЛНЕНИЕ ВКЛАДКИ: ESP
if TabESP then
    TabESP.MouseButton1Click:Connect(function()
        _G.MyMenuData.ClearContent()
        _G.MyMenuData.AddToggle("Включить ESP (Силуэты)", _G.MyMenuData.ESP_Enabled, function(v) 
            _G.MyMenuData.ESP_Enabled = v 
        end)
        _G.MyMenuData.AddToggle("Линии до игроков (Tracers)", _G.MyMenuData.Tracers_Enabled, function(v) 
            _G.MyMenuData.Tracers_Enabled = v 
        end)
    end)
end

-- 2. НАПОЛНЕНИЕ ВКЛАДКИ: ШЕЙДЕРЫ
if TabShaders then
    TabShaders.MouseButton1Click:Connect(function()
        _G.MyMenuData.ClearContent()
        
        local function CreateShaderBtn(name, setupFunc)
            local b = Instance.new("TextButton", ContentPanel)
            b.Size = UDim2.new(1, -10, 0, 35)
            b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            b.TextColor3 = Color3.fromRGB(255, 255, 255)
            b.Text = name
            b.Font = Enum.Font.SourceSansBold
            b.TextSize = 14
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 4)
            b.MouseButton1Click:Connect(function() 
                _G.ClearShaders() 
                setupFunc() 
            end)
        end
        
        CreateShaderBtn("Графика Roblox на Максимум", function() 
            pcall(function() sethiddenproperty(game:GetService("Lighting"), "Technology", Enum.Technology.Future) end) 
            game:GetService("Lighting").GlobalShadows = true
            local cc = Instance.new("ColorCorrectionEffect", game:GetService("Lighting")) 
            cc.Name = "PremiumShader" cc.Contrast = 0.2 cc.Saturation = 0.15 
        end)
        
        CreateShaderBtn("Хоррор", function() 
            local cc = Instance.new("ColorCorrectionEffect", game:GetService("Lighting")) 
            cc.Name = "PremiumShader" cc.Contrast = 0.38 cc.Saturation = -0.1 
        end)
        
        CreateShaderBtn("Сочный Симулятор", function() 
            local cc = Instance.new("ColorCorrectionEffect", game:GetService("Lighting")) 
            cc.Name = "PremiumShader" cc.Contrast = 0.1 cc.Saturation = 0.55 
        end)
        
        _G.MyMenuData.AddSlider("Настройка Яркости карты", 0, 10, _G.MyMenuData.CurrentBrightness_Value, function(v) 
            _G.MyMenuData.CurrentBrightness_Value = v 
            game:GetService("Lighting").Brightness = v 
        end)
        
        CreateShaderBtn("Отключить все эффекты", function() 
            _G.ClearShaders() 
            game:GetService("Lighting").Brightness = 2 
        end)
    end)
end

-- 3. НАПОЛНЕНИЕ ВКЛАДКИ: ЧИТ
if TabCheat then
    TabCheat.MouseButton1Click:Connect(function()
        _G.MyMenuData.ClearContent()
        _G.MyMenuData.AddToggle("Бесконечный Прыжок", _G.MyMenuData.InfiniteJump_Enabled, function(v) 
            _G.MyMenuData.InfiniteJump_Enabled = v 
        end)
        _G.MyMenuData.AddToggle("Свободная Камера (FreeCam)", _G.MyMenuData.FreeCam_Enabled, function(v) 
            _G.ToggleFreeCam(v) 
        end)
        _G.MyMenuData.AddSlider("Скорость камеры (FreeCam)", 1, 30, _G.MyMenuData.FreeCam_Speed, function(v) 
            _G.MyMenuData.FreeCam_Speed = v 
        end)
        _G.MyMenuData.AddToggle("Полет персонажа (Fly)", _G.MyMenuData.Fly_Enabled, function(v) 
            _G.ToggleFly(v) 
        end)
        _G.MyMenuData.AddSlider("Скорость полета (Fly)", 20, 150, _G.MyMenuData.Fly_Speed, function(v) 
            _G.MyMenuData.Fly_Speed = v 
        end)
        _G.MyMenuData.AddToggle("Ноуклип (Сквозь стены)", _G.MyMenuData.Noclip_Enabled, function(v) 
            _G.MyMenuData.Noclip_Enabled = v 
        end)
    end)
end

-- 4. НАПОЛНЕНИЕ ВКЛАДКИ: НАСТРОЙКИ
if TabSettings then
    TabSettings.MouseButton1Click:Connect(function()
        _G.MyMenuData.ClearContent()
        _G.MyMenuData.AddToggle("Переливающаяся RGB Рамка", _G.MyMenuData.RGB_Enabled, function(v) 
            _G.MyMenuData.RGB_Enabled = v 
        end)
        _G.MyMenuData.AddToggle("Клавиша открытия меню", false, function() end, _G.MenuToggleKey.Name)
    end)
end

-- --- ЛОГИКА ОТКРЫТИЯ И СКРЫТИЯ ОКНА МЕНЮ ---
local MainFrame = game:GetService("CoreGui").CustomCheatMenu.MainFrame
local MouseUnlocker = MainFrame.MouseUnlocker
local MobileButton = game:GetService("CoreGui").CustomCheatMenu.MobileMenuToggle

local function ToggleMenuVisibility()
    _G.MyMenuData.MenuOpen = not _G.MyMenuData.MenuOpen
    MainFrame.Visible = _G.MyMenuData.MenuOpen
    MouseUnlocker.Modal = _G.MyMenuData.MenuOpen
end

-- Переключение по кастомному бинду или кнопке Insert
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    local customMenuBind = _G.MyMenuBinds["Клавиша открытия меню"] or _G.MenuToggleKey
    if input.KeyCode == customMenuBind then 
        ToggleMenuVisibility() 
    end
end)

-- Переключение при клике по круглой кнопке
MobileButton.MouseButton1Click:Connect(function() 
    ToggleMenuVisibility() 
end)

-- Авто-фокус на вкладку Чит при самом первом запуске
if TabCheat then
    TabCheat:Fire()
end

print("Блок 4 успешно запущен! Все 4 раздела теперь активны и работают одновременно.")
