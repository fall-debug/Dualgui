--// DAREDEVIL & DAREANGEL DUAL-MODE HUB (FALL-DEBUG EDITION)
--// Safe, Open-Source, Mobile Friendly
--// GitHub: fall-debug

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("DareDualHub") then
    PlayerGui.DareDualHub:Destroy()
end

local State = {
    Mode = "Dareangel",
    AntiFling = false,
    AntiVoid = false,
    AntiAFK = false,
    Noclip = false,
    SpeedBoost = false,
    Fullbright = false
}

local Themes = {
    Dareangel = {
        MainBg = Color3.fromRGB(16, 22, 34),
        HeaderBg = Color3.fromRGB(22, 32, 50),
        Accent = Color3.fromRGB(56, 189, 248),
        ButtonBg = Color3.fromRGB(28, 40, 62),
        Text = Color3.fromRGB(240, 249, 255),
        Title = "DAREANGEL // PROTECT"
    },
    Daredevil = {
        MainBg = Color3.fromRGB(22, 12, 14),
        HeaderBg = Color3.fromRGB(36, 16, 20),
        Accent = Color3.fromRGB(239, 68, 68),
        ButtonBg = Color3.fromRGB(45, 20, 24),
        Text = Color3.fromRGB(254, 242, 242),
        Title = "DAREDEVIL // TACTICAL"
    }
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DareDualHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = PlayerGui

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleHub"
ToggleBtn.Size = UDim2.new(0, 46, 0, 46)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.25, 0)
ToggleBtn.BackgroundColor3 = Themes.Dareangel.HeaderBg
ToggleBtn.Text = "D&D"
ToggleBtn.TextColor3 = Themes.Dareangel.Accent
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 14
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

local ToggleStroke = Instance.new("UIStroke")
ToggleStroke.Color = Themes.Dareangel.Accent
ToggleStroke.Thickness = 2
ToggleStroke.Parent = ToggleBtn

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 270, 0, 310)
MainFrame.Position = UDim2.new(0.5, -135, 0.5, -155)
MainFrame.BackgroundColor3 = Themes.Dareangel.MainBg
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Themes.Dareangel.Accent
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 38)
Header.BackgroundColor3 = Themes.Dareangel.HeaderBg
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = Themes.Dareangel.Title
TitleLabel.TextColor3 = Themes.Dareangel.Accent
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 13
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -33, 0, 5)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = Header

local SwitchBtn = Instance.new("TextButton")
SwitchBtn.Size = UDim2.new(1, -20, 0, 32)
SwitchBtn.Position = UDim2.new(0, 10, 0, 46)
SwitchBtn.BackgroundColor3 = Themes.Dareangel.ButtonBg
SwitchBtn.Text = "SWITCH TO DAREDEVIL MODE"
SwitchBtn.TextColor3 = Themes.Dareangel.Text
SwitchBtn.Font = Enum.Font.GothamBold
SwitchBtn.TextSize = 12
SwitchBtn.Parent = MainFrame

local SwitchCorner = Instance.new("UICorner")
SwitchCorner.CornerRadius = UDim.new(0, 6)
SwitchCorner.Parent = SwitchBtn

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Size = UDim2.new(1, -20, 1, -110)
ContentFrame.Position = UDim2.new(0, 10, 0, 86)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 3
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 210)
ContentFrame.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 8)
UIList.Parent = ContentFrame

local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, 0, 0, 18)
Footer.Position = UDim2.new(0, 0, 1, -20)
Footer.BackgroundTransparency = 1
Footer.Text = "fall-debug | Free & Open Source"
Footer.TextColor3 = Color3.fromRGB(140, 140, 150)
Footer.Font = Enum.Font.Gotham
Footer.TextSize = 10
Footer.Parent = MainFrame

local function CreateActionButton(text, isToggle, stateKey, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -4, 0, 34)
    btn.BackgroundColor3 = Themes[State.Mode].ButtonBg
    btn.TextColor3 = Themes[State.Mode].Text
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 12
    btn.Parent = ContentFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 6)
    corner.Parent = btn

    local function UpdateText()
        if isToggle then
            local status = State[stateKey] and "[ON]" or "[OFF]"
            btn.Text = text .. " " .. status
            btn.TextColor3 = State[stateKey] and Themes[State.Mode].Accent or Themes[State.Mode].Text
        else
            btn.Text = text
        end
    end

    UpdateText()

    btn.MouseButton1Click:Connect(function()
        if isToggle then
            State[stateKey] = not State[stateKey]
            UpdateText()
        end
        if callback then callback(State[stateKey]) end
    end)
end

local function RefreshUI()
    local theme = Themes[State.Mode]
    MainFrame.BackgroundColor3 = theme.MainBg
    MainStroke.Color = theme.Accent
    Header.BackgroundColor3 = theme.HeaderBg
    TitleLabel.Text = theme.Title
    TitleLabel.TextColor3 = theme.Accent
    ToggleBtn.BackgroundColor3 = theme.HeaderBg
    ToggleBtn.TextColor3 = theme.Accent
    ToggleStroke.Color = theme.Accent
    SwitchBtn.BackgroundColor3 = theme.ButtonBg
    SwitchBtn.TextColor3 = theme.Text

    for _, child in ipairs(ContentFrame:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    if State.Mode == "Dareangel" then
        SwitchBtn.Text = "SWITCH TO DAREDEVIL MODE"
        
        CreateActionButton("Anti-Fling Protection", true, "AntiFling")
        CreateActionButton("Anti-Void Safety Net", true, "AntiVoid")
        CreateActionButton("Anti-AFK Kick", true, "AntiAFK")
        CreateActionButton("FPS Booster (Potato Mode)", false, nil, function()
            for _, v in ipairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.Material = Enum.Material.SmoothPlastic
                    v.Reflectance = 0
                elseif v:IsA("Decal") or v:IsA("Texture") then
                    v:Destroy()
                end
            end
        end)
    else
        SwitchBtn.Text = "SWITCH TO DAREANGEL MODE"
        
        CreateActionButton("Noclip (Tembus Dinding)", true, "Noclip")
        CreateActionButton("Speed Boost (WalkSpeed 36)", true, "SpeedBoost", function(on)
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = on and 36 or 16 end
        end)
        CreateActionButton("Radar Vision (Fullbright)", true, "Fullbright", function(on)
            Lighting.Brightness = on and 2 or 1
            Lighting.GlobalShadows = not on
        end)
        CreateActionButton("Quick Rejoin Server", false, nil, function()
            TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
        end)
    end
end

SwitchBtn.MouseButton1Click:Connect(function()
    State.Mode = (State.Mode == "Dareangel") and "Daredevil" or "Dareangel"
    RefreshUI()
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")

    if State.Noclip then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end

    if State.AntiVoid and hrp and hrp.Position.Y < -150 then
        hrp.Velocity = Vector3.new(0, 0, 0)
        hrp.CFrame = CFrame.new(0, 50, 0)
    end

    if State.AntiFling then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                for _, part in ipairs(plr.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end
    end
end)

LocalPlayer.Idled:Connect(function()
    if State.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new())
    end
end)

RefreshUI()
