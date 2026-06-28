local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Settings = { NoClip = false }
local noclipConn

-- NoClip через RenderStepped (быстрее чем Stepped, меньше шанс отката)
local function enableNoClip()
    if noclipConn then noclipConn:Disconnect() end
    noclipConn = RunService.RenderStepped:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        for _, v in ipairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end)
end

local function disableNoClip()
    if noclipConn then noclipConn:Disconnect() noclipConn = nil end
    local char = LocalPlayer.Character
    if not char then return end
    for _, v in ipairs(char:GetDescendants()) do
        if v:IsA("BasePart") then v.CanCollide = true end
    end
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrainrotMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer.PlayerGui

local ShowBtn = Instance.new("TextButton")
ShowBtn.Size = UDim2.new(0, 100, 0, 34)
ShowBtn.Position = UDim2.new(0, 8, 0, 8)
ShowBtn.BackgroundColor3 = Color3.fromRGB(100, 0, 180)
ShowBtn.BackgroundTransparency = 0.15
ShowBtn.Text = "☰ MENU"
ShowBtn.TextColor3 = Color3.new(1,1,1)
ShowBtn.TextScaled = true
ShowBtn.Font = Enum.Font.GothamBold
ShowBtn.ZIndex = 99
ShowBtn.Parent = ScreenGui
Instance.new("UICorner", ShowBtn).CornerRadius = UDim.new(0, 8)

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0.30, 0, 0.55, 0)
Main.Position = UDim2.new(0.01, 0, 0.09, 0)
Main.BackgroundColor3 = Color3.fromRGB(12, 4, 28)
Main.BackgroundTransparency = 0.22
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ZIndex = 10
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 0, 140)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(15, 5, 45)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 15, 70)),
})
grad.Rotation = 135
grad.Parent = Main

Instance.new("UIStroke", Main).Color = Color3.fromRGB(170, 0, 255)
Main:FindFirstChildOfClass("UIStroke").Thickness = 2

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0.14, 0)
Header.BackgroundColor3 = Color3.fromRGB(90, 0, 170)
Header.BackgroundTransparency = 0.25
Header.BorderSizePixel = 0
Header.ZIndex = 11
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(1, 0, 1, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "🧠 BRAINROT STEAL"
TitleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLbl.TextScaled = true
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.ZIndex = 12
TitleLbl.Parent = Header

local Content = Instance.new("Frame")
Content.Size = UDim2.new(0.9, 0, 0.75, 0)
Content.Position = UDim2.new(0.05, 0, 0.17, 0)
Content.BackgroundTransparency = 1
Content.ZIndex = 11
Content.Parent = Main

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 10)
List.Parent = Content

local StatusLbl

local function MakeToggle(icon, label, key, onToggle)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 52)
    btn.BackgroundColor3 = Color3.fromRGB(38, 8, 75)
    btn.BackgroundTransparency = 0.30
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.ZIndex = 12
    btn.Parent = Content
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    local bs = Instance.new("UIStroke")
    bs.Color = Color3.fromRGB(110, 0, 210)
    bs.Thickness = 1.5
    bs.Parent = btn

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 13, 0, 13)
    dot.Position = UDim2.new(0.87, 0, 0.5, -6)
    dot.BackgroundColor3 = Color3.fromRGB(255, 55, 55)
    dot.BorderSizePixel = 0
    dot.ZIndex = 13
    dot.Parent = btn
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local on = Settings[key]
        btn.Text = icon .. "  " .. label .. (on and "  ✓" or "")
        btn.TextColor3 = on and Color3.fromRGB(170, 255, 170) or Color3.fromRGB(210, 185, 255)
        btn.BackgroundColor3 = on and Color3.fromRGB(18, 55, 18) or Color3.fromRGB(38, 8, 75)
        dot.BackgroundColor3 = on and Color3.fromRGB(70, 255, 70) or Color3.fromRGB(255, 55, 55)
        bs.Color = on and Color3.fromRGB(70, 255, 70) or Color3.fromRGB(110, 0, 210)
    end

    refresh()
    btn.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        refresh()
        if onToggle then onToggle(Settings[key]) end
    end)
end

MakeToggle("👻", "NoClip", "NoClip", function(on)
    if on then enableNoClip() else disableNoClip() end
    if StatusLbl then
        StatusLbl.Text = on and "⬤ NoClip ВКЛЮЧЁН" or "⬤ Готов к работе"
        StatusLbl.TextColor3 = on and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(200, 200, 255)
    end
end)

local StatusFrame = Instance.new("Frame")
StatusFrame.Size = UDim2.new(0.9, 0, 0.09, 0)
StatusFrame.Position = UDim2.new(0.05, 0, 0.89, 0)
StatusFrame.BackgroundColor3 = Color3.fromRGB(18, 4, 38)
StatusFrame.BackgroundTransparency = 0.35
StatusFrame.BorderSizePixel = 0
StatusFrame.ZIndex = 11
StatusFrame.Parent = Main
Instance.new("UICorner", StatusFrame).CornerRadius = UDim.new(0, 8)

StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, 0, 1, 0)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "⬤ Готов к работе"
StatusLbl.TextColor3 = Color3.fromRGB(200, 200, 255)
StatusLbl.TextScaled = true
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.ZIndex = 12
StatusLbl.Parent = StatusFrame

local menuVisible = true
ShowBtn.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    Main.Visible = menuVisible
    ShowBtn.Text = menuVisible and "✖ HIDE" or "☰ MENU"
    ShowBtn.BackgroundColor3 = menuVisible
        and Color3.fromRGB(100, 0, 180)
        or Color3.fromRGB(180, 0, 100)
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if Settings.NoClip then enableNoClip() end
end)
