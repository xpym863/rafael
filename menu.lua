-- Очистка старого меню
if game:GetService("CoreGui"):FindFirstChild("CustomCheatMenu") then
    game:GetService("CoreGui").CustomCheatMenu:Destroy()
end

-- Инициализация глобальной базы данных для связи блоков
_G.MyMenuData = {
    ESP_Enabled = false,
    Tracers_Enabled = false,
    Arrows_Enabled = false,
    Noclip_Enabled = false,
    CurrentBrightness_Value = 2,
    Fly_Enabled = false,
    Fly_Speed = 50,
    FreeCam_Enabled = false,
    FreeCam_Speed = 2,
    MenuOpen = true,
    IsCompact = false,
    RGB_Enabled = true
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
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
MainFrame.Position = UDim2.new(0.5, -MainFrame.Size.X.Offset/2, 0.5, -MainFrame.Size.Y.Offset/2)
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

local UICornerBtn = Instance.new("UICorner")
UICornerBtn.CornerRadius = UDim.new(1, 0)
UICornerBtn.Parent = MobileButton

local UIStrokeBtn = Instance.new("UIStroke")
UIStrokeBtn.Thickness = 3
UIStrokeBtn.Color = Color3.fromRGB(0, 255, 0)
UIStrokeBtn.Parent = MobileButton

local ResizeToggleBtn = Instance.new("TextButton")
ResizeToggleBtn.Name = "ResizeToggleBtn"
ResizeToggleBtn.Size = UDim2.new(0, 90, 0, 24)
ResizeToggleBtn.Position = UDim2.new(1, -98, 0, -32)
ResizeToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
ResizeToggleBtn.Text = "Размер: Обычный"
ResizeToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ResizeToggleBtn.Font = Enum.Font.SourceSansBold
ResizeToggleBtn.TextSize = 12
ResizeToggleBtn.Parent = MainFrame

local ResizeToggleCorner = Instance.new("UICorner")
ResizeToggleCorner.CornerRadius = UDim.new(0, 4)
ResizeToggleCorner.Parent = ResizeToggleBtn

ResizeToggleBtn.MouseButton1Click:Connect(function()
    _G.MyMenuData.IsCompact = not _G.MyMenuData.IsCompact
    local targetSize = _G.MyMenuData.IsCompact and CompactSize or NormalSize
    local tween = TweenService:Create(MainFrame, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = targetSize})
    tween:Play()
    if _G.MyMenuData.IsCompact then
        ResizeToggleBtn.Text = "Размер: Малый"
        ResizeToggleBtn.TextColor3 = Color3.fromRGB(0, 255, 0)
    else
        ResizeToggleBtn.Text = "Размер: Обычный"
        ResizeToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end
end)
local ScreenGui = game:GetService("CoreGui"):FindFirstChild("CustomCheatMenu")
local MainFrame = ScreenGui and ScreenGui:FindFirstChild("MainFrame")
if not MainFrame then return print("Сначала запусти Блок 1!") end

local SidePanel = Instance.new("Frame")
SidePanel.Name = "SidePanel"
SidePanel.Size = UDim2.new(0, 145, 1, -14)
SidePanel.Position = UDim2.new(0, 7, 0, 7)
SidePanel.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
SidePanel.BorderSizePixel = 0
SidePanel.Parent = MainFrame

local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -170, 1, -14)
ContentContainer.Position = UDim2.new(0, 158, 0, 7)
ContentContainer.BackgroundColor3 = Color3.fromRGB(22, 22, 22)
ContentContainer.BorderSizePixel = 0
ContentContainer.Parent = MainFrame

local ContentPanel = Instance.new("ScrollingFrame")
ContentPanel.Name = "ContentPanel"
ContentPanel.Size = UDim2.new(1, -10, 1, -10)
ContentPanel.Position = UDim2.new(0, 5, 0, 5)
ContentPanel.BackgroundTransparency = 1
ContentPanel.BorderSizePixel = 0
ContentPanel.ScrollBarThickness = 4
ContentPanel.CanvasSize = UDim2.new(0, 0, 0, 0)
ContentPanel.Parent = ContentContainer

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 6)
SideLayout.Parent = SidePanel

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 8)
ContentLayout.Parent = ContentPanel

ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ContentPanel.CanvasSize = UDim2.new(0, 0, 0, ContentLayout.AbsoluteContentSize.Y + 20)
end)

local function ApplyHandDrawnStyle(targetFrame)
    local stroke1 = Instance.new("UIStroke")
    stroke1.Thickness = 2
    stroke1.Color = Color3.fromRGB(55, 55, 55)
    stroke1.LineJoinMode = Enum.LineJoinMode.Round
    stroke1.Parent = targetFrame
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = targetFrame
end
ApplyHandDrawnStyle(SidePanel)
ApplyHandDrawnStyle(ContentContainer)

task.spawn(function()
    local hue = 0
    while true do
        if not ScreenGui or not ScreenGui.Parent then break end
        if _G.MyMenuData.RGB_Enabled then
            hue = (hue + 1) % 360
            local color = Color3.fromHSV(hue/360, 1, 1)
            MainFrame.BorderColor3 = color
            local mobileToggle = ScreenGui:FindFirstChild("MobileMenuToggle")
            if mobileToggle and mobileToggle:FindFirstChildOfClass("UIStroke") then
                mobileToggle:FindFirstChildOfClass("UIStroke").Color = color
            end
        end
        task.wait(0.02)
    end
end)

function _G.MyMenuData.CreateTabButton(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 36)
    btn.Position = UDim2.new(0, 5, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = name
    btn.Font = Enum.Font.SourceSansBold
    btn.TextSize = 14
    btn.BorderSizePixel = 0
    btn.Parent = SidePanel
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 4)
    c.Parent = btn
    return btn
end

function _G.MyMenuData.ClearContent()
    for _, child in pairs(ContentPanel:GetChildren()) do
        if not child:IsA("UIListLayout") then child:Destroy() end
    end
end

function _G.MyMenuData.AddToggle(text, state, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 35)
    frame.BackgroundTransparency = 1
    frame.Parent = ContentPanel
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Text = "  " .. text
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 16
    label.BackgroundTransparency = 1
    label.TextStrokeTransparency = 0.4
    label.TextStrokeColor3 = Color3.fromRGB(0, 255, 0)
    label.Parent = frame
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.3, 0, 0.8, 0)
    btn.Position = UDim2.new(0.7, 0, 0.1, 0)
    btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(55, 55, 55)
    btn.Text = state and "ВКЛ" or "ВЫКЛ"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSansBold
    btn.Parent = frame
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 4)
    c.Parent = btn
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(55, 55, 55)
        btn.Text = state and "ВКЛ" or "ВЫКЛ"
        callback(state)
    end)
end

function _G.MyMenuData.AddSlider(text, min, max, current, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, -10, 0, 45)
    frame.BackgroundTransparency = 1
    frame.Parent = ContentPanel
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 20)
    label.Text = "  " .. text .. ": " .. tostring(current)
    label.TextColor3 = Color3.fromRGB(240, 240, 240)
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Font = Enum.Font.SourceSansBold
    label.TextSize = 14
    label.BackgroundTransparency = 1
    label.TextStrokeTransparency = 0.5
    label.TextStrokeColor3 = Color3.fromRGB(0, 255, 0)
    label.Parent = frame
    local sliderBg = Instance.new("Frame")
    sliderBg.Size = UDim2.new(1, -20, 0, 8)
    sliderBg.Position = UDim2.new(0, 10, 0, 23)
    sliderBg.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    sliderBg.Parent = frame
    local sliderFill = Instance.new("Frame")
    sliderFill.Size = UDim2.new((current - min) / (max - min), 0, 1, 0)
    sliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    sliderFill.BorderSizePixel = 0
    sliderFill.Parent = sliderBg
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = sliderBg
    btn.MouseButton1Click:Connect(function()
        local mousePos = game:GetService("UserInputService"):GetMouseLocation().X
        local sliderX = sliderBg.AbsolutePosition.X
        local sliderWidth = sliderBg.AbsoluteSize.X
        local percentage = math.clamp((mousePos - sliderX) / sliderWidth, 0, 1)
        local newValue = math.floor(min + (max - min) * percentage)
        sliderFill.Size = UDim2.new(percentage, 0, 1, 0)
        label.Text = "  " .. text .. ": " .. tostring(newValue)
        callback(newValue)
    end)
end
if not _G.MyMenuData or not _G.MyMenuData.CreateTabButton then return print("Запусти сначала Блок 1 и Блок 2!") end
local Lighting = game:GetService("Lighting")

local TabESP = _G.MyMenuData.CreateTabButton("ESP")
local TabShaders = _G.MyMenuData.CreateTabButton("Шейдеры")

TabESP.MouseButton1Click:Connect(function()
    _G.MyMenuData.ClearContent()
    _G.MyMenuData.AddToggle("Включить ESP (Боксы)", _G.MyMenuData.ESP_Enabled, function(v) _G.MyMenuData.ESP_Enabled = v end)
    _G.MyMenuData.AddToggle("Трейсеры (Линии)", _G.MyMenuData.Tracers_Enabled, function(v) _G.MyMenuData.Tracers_Enabled = v end)
    _G.MyMenuData.AddToggle("Стрелочки на игроков", _G.MyMenuData.Arrows_Enabled, function(v) _G.MyMenuData.Arrows_Enabled = v end)
end)

local function ClearShaders()
    for _, obj in pairs(Lighting:GetChildren()) do
        if obj.Name == "PremiumShader" then obj:Destroy() end
    end
end

TabShaders.MouseButton1Click:Connect(function()
    _G.MyMenuData.ClearContent()
    local currentShader = "Выключены"
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, -10, 0, 25)
    statusLabel.Text = "  Текущий режим: " .. currentShader
    statusLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left
    statusLabel.Font = Enum.Font.SourceSansBold
    statusLabel.BackgroundTransparency = 1
    statusLabel.Parent = game:GetService("CoreGui").CustomCheatMenu.MainFrame.ContentContainer.ContentPanel

    local function CreateShaderBtn(name, setupFunc)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, -10, 0, 35)
        b.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Text = name
        b.Font = Enum.Font.SourceSansBold
        b.TextSize = 14
        b.Parent = game:GetService("CoreGui").CustomCheatMenu.MainFrame.ContentContainer.ContentPanel
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 4)
        btnCorner.Parent = b
        b.MouseButton1Click:Connect(function()
            ClearShaders()
            setupFunc()
            statusLabel.Text = "  Текущий режим: " .. name
        end)
    end

    CreateShaderBtn("Графика Roblox на Максимум (Рендер)", function()
        pcall(function() sethiddenproperty(Lighting, "Technology", Enum.Technology.Future) end)
        Lighting.GlobalShadows = true
        local cc = Instance.new("ColorCorrectionEffect", Lighting)
        cc.Name = "PremiumShader" cc.Contrast = 0.2 cc.Saturation = 0.15 cc.Brightness = 0.05
        local bloom = Instance.new("BloomEffect", Lighting)
        bloom.Name = "PremiumShader" bloom.Intensity = 1.0 bloom.Size = 20 bloom.Threshold = 0.9
    end)

    CreateShaderBtn("Хоррор (Максимальная Четкость и Детализация)", function()
        local cc = Instance.new("ColorCorrectionEffect", Lighting)
        cc.Name = "PremiumShader" cc.Contrast = 0.38 cc.Saturation = -0.1 cc.Brightness = 0.01
        local dof = Instance.new("DepthOfFieldEffect", Lighting)
        dof.Name = "PremiumShader" dof.FarIntensity = 0.8 dof.FocusDistance = 12 dof.InFocusRadius = 20
    end)

    CreateShaderBtn("Сочный Симулятор (Яркие цвета)", function()
        local cc = Instance.new("ColorCorrectionEffect", Lighting)
        cc.Name = "PremiumShader" cc.Contrast = 0.1 cc.Saturation = 0.55 cc.Brightness = 0.03
    end)

    _G.MyMenuData.AddSlider("Настройка Яркости (Освещение карты)", 0, 10, _G.MyMenuData.CurrentBrightness_Value, function(v)
        _G.MyMenuData.CurrentBrightness_Value = v
        Lighting.Brightness = v
        if v >= 7 then
            Lighting.Ambient = Color3.fromRGB(v * 25, v * 25, v * 25)
            Lighting.OutdoorAmbient = Color3.fromRGB(v * 25, v * 25, v * 25)
        else
            Lighting.Ambient = Color3.fromRGB(128, 128, 128)
            Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        end
    end)

    CreateShaderBtn("Отключить все эффекты", function() ClearShaders() Lighting.Brightness = 2 end)
end)
if not _G.MyMenuData or not _G.MyMenuData.CreateTabButton then return print("Запусти сначала прошлые блоки!") end
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = game:GetService("Players").LocalPlayer

local TabCheat = _G.MyMenuData.CreateTabButton("Чит")
local TabTools = _G.MyMenuData.CreateTabButton("Инструменты")
local TabSettings = _G.MyMenuData.CreateTabButton("Настройки")

local function ToggleFly(state)
    _G.MyMenuData.Fly_Enabled = state
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if _G.MyMenuData.Fly_Enabled then
        local bv = Instance.new("BodyVelocity") bv.Name = "FlyBV" bv.MaxForce = Vector3.new(1e9, 1e9, 1e9) bv.Parent = hrp
        local bg = Instance.new("BodyGyro") bg.Name = "FlyBG" bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9) bg.Parent = hrp
        task.spawn(function()
            while _G.MyMenuData.Fly_Enabled do
                RunService.RenderStepped:Wait()
                local cam = workspace.CurrentCamera
                local moveVector = Vector3.new(0,0,0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveVector = moveVector + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveVector = moveVector - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveVector = moveVector - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveVector = moveVector + cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then moveVector = moveVector + Vector3.new(0, 1, 0) end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveVector = moveVector - Vector3.new(0, 1, 0) end
                bv.Velocity = moveVector.Unit * _G.MyMenuData.Fly_Speed
                if moveVector == Vector3.new(0,0,0) then bv.Velocity = Vector3.new(0, 0.1, 0) end
                bg.CFrame = cam.CFrame
            end
        end)
    else
        if hrp:FindFirstChild("FlyBV") then hrp.FlyBV:Destroy() end
        if hrp:FindFirstChild("FlyBG") then hrp.FlyBG:Destroy() end
    end
end

local function ToggleFreeCam(state)
    _G.MyMenuData.FreeCam_Enabled = state
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    local cam = workspace.CurrentCamera
    if FreeCam_Enabled and hrp then
        hrp.Anchored = true cam.CameraType = Enum.CameraType.Scriptable
        task.spawn(function()
            while _G.MyMenuData.FreeCam_Enabled do
                RunService.RenderStepped:Wait()
                local moveDir = Vector3.new(0,0,0)
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
                _G.MyMenuData.freecam_pos = _G.MyMenuData.freecam_pos + (moveDir * _G.MyMenuData.FreeCam_Speed)
                local delta = UserInputService:GetMouseDelta()
                if UserInputService:IsMouseButtonPressed(Enum.MouseButton.Right) then
                    _G.MyMenuData.freecam_rot = _G.MyMenuData.freecam_rot - Vector2.new(delta.X, delta.Y) * 0.3
                end
                cam.CFrame = CFrame.new(_G.MyMenuData.freecam_pos) * CFrame.Angles(0, math.rad(_G.MyMenuData.freecam_rot.X), 0) * CFrame.Angles(math.rad(_G.MyMenuData.freecam_rot.Y), 0, 0)
            end
        end)
    else
        if hrp then hrp.Anchored = false end cam.CameraType = Enum.CameraType.Custom
    end
end

TabCheat.MouseButton1Click:Connect(function()
    _G.MyMenuData.ClearContent()
    _G.MyMenuData.AddToggle("Ноуклип (Сквозь стены)", _G.MyMenuData.Noclip_Enabled, function(v) _G.MyMenuData.Noclip_Enabled = v end)
    _G.MyMenuData.AddToggle("Полет (Fly как в IY)", _G.MyMenuData.Fly_Enabled, function(v) ToggleFly(v) end)
    _G.MyMenuData.AddSlider("Скорость полета", 20, 150, _G.MyMenuData.Fly_Speed, function(v) _G.MyMenuData.Fly_Speed = v end)
    _G.MyMenuData.AddToggle("Свободная Камера (FreeCam)", _G.MyMenuData.FreeCam_Enabled, function(v) ToggleFreeCam(v) end)
    _G.MyMenuData.AddSlider("Скорость FreeCam", 1, 10, _G.MyMenuData.FreeCam_Speed, function(v) _G.MyMenuData.FreeCam_Speed = v end)
end)

TabTools.MouseButton1Click:Connect(function()
    _G.MyMenuData.ClearContent()
    local title = Instance.new("TextLabel") title.Size = UDim2.new(1, -10, 0, 30) title.Text = "  Доступные предметы в игре:" title.TextColor3 = Color3.fromRGB(200, 200, 200) title.TextXAlignment = Enum.TextXAlignment.Left title.Font = Enum.Font.SourceSansBold title.TextSize = 18 title.BackgroundTransparency = 1 title.Parent = game:GetService("CoreGui").CustomCheatMenu.MainFrame.ContentContainer.ContentPanel
    local foundTools = {}
    local function ScanForTools(root)
        for _, obj in pairs(root:GetDescendants()) do
            if obj:IsA("Tool") and not foundTools[obj.Name] then
                foundTools[obj.Name] = true
                local tBtn = Instance.new("TextButton") tBtn.Size = UDim2.new(1, -10, 0, 45) tBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35) tBtn.TextColor3 = Color3.fromRGB(255, 255, 0) tBtn.Text = "Взять: " .. obj.Name tBtn.Font = Enum.Font.SourceSansBold tBtn.TextSize = 16 tBtn.Parent = game:GetService("CoreGui").CustomCheatMenu.MainFrame.ContentContainer.ContentPanel
                local btnC = Instance.new("UICorner") btnC.CornerRadius = UDim.new(0, 6) btnC.Parent = tBtn
                tBtn.MouseButton1Click:Connect(function() pcall(function() obj:Clone().Parent = LocalPlayer:FindFirstChild("Backpack") end) end)
            end
        end
    end
    ScanForTools(game:GetService("ReplicatedStorage")) ScanForTools(game:GetService("Lighting")) ScanForTools(workspace)
end)

TabSettings.MouseButton1Click:Connect(function()
    _G.MyMenuData.ClearContent()
    local linkBtn = Instance.new("TextButton") linkBtn.Size = UDim2.new(1, -10, 0, 35) linkBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35) linkBtn.TextColor3 = Color3.fromRGB(0, 200, 255) linkBtn.Text = "Создатель: by:safic_12340 (Нажми)" linkBtn.Font = Enum.Font.SourceSansItalic linkBtn.TextSize = 14 linkBtn.Parent = game:GetService("CoreGui").CustomCheatMenu.MainFrame.ContentContainer.ContentPanel
    local btnC = Instance.new("UICorner") btnC.CornerRadius = UDim.new(0, 4) btnC.Parent = linkBtn
    linkBtn.MouseButton1Click:Connect(function() if setclipboard then setclipboard("https://roblox.com") end end)
    _G.MyMenuData.AddToggle("Переливающаяся RGB Рамка", _G.MyMenuData.RGB_Enabled, function(v) _G.MyMenuData.RGB_Enabled = v end)
end)

local MainFrame = game:GetService("CoreGui").CustomCheatMenu.MainFrame
local MouseUnlocker = MainFrame.MouseUnlocker
local MobileButton = game:GetService("CoreGui").CustomCheatMenu.MobileMenuToggle

local function ToggleMenu()
    _G.MyMenuData.MenuOpen = not _G.MyMenuData.MenuOpen
    MainFrame.Visible = _G.MyMenuData.MenuOpen
    if _G.MyMenuData.MenuOpen then UserInputService.MouseBehavior = Enum.MouseBehavior.Default MouseUnlocker.Modal = true else MouseUnlocker.Modal = false end
end
MobileButton.MouseButton1Click:Connect(ToggleMenu)
UserInputService.InputBegan:Connect(function(input, gpe) if not gpe and input.KeyCode == Enum.KeyCode.RightShift then ToggleMenu() end end)

RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    if char and _G.MyMenuData.Noclip_Enabled then for _, part in pairs(char:GetDescendants()) do if part:IsA("BasePart") then part.CanCollide = false end end end
    if _G.MyMenuData.MenuOpen then UserInputService.MouseBehavior = Enum.MouseBehavior.Default end
end)

-- Симуляция открытия первой вкладки при инжекте
pcall(function()
    _G.MyMenuData.ClearContent()
    _G.MyMenuData.AddToggle("Включить ESP (Боксы)", _G.MyMenuData.ESP_Enabled, function(v) _G.MyMenuData.ESP_Enabled = v end)
    _G.MyMenuData.AddToggle("Трейсеры (Линии)", _G.MyMenuData.Tracers_Enabled, function(v) _G.MyMenuData.Tracers_Enabled = v end)
    _G.MyMenuData.AddToggle("Стрелочки на игроков", _G.MyMenuData.Arrows_Enabled, function(v) _G.MyMenuData.Arrows_Enabled = v end)
end)
