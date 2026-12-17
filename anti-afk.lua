--[[
    anti-afk latigo v3
    Compatible con: Delta, Fluxus, Solara, Codex, Krnl, Wave, Arceus X
    - Anti-AFK: toggle ON/OFF
    - No-Server-Change: ALWAYS ACTIVE
    - Kick block: ALWAYS ACTIVE
]]

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players          = game:GetService("Players")
local VirtualUser      = game:GetService("VirtualUser")
local TeleportService  = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    repeat task.wait(0.1) until Players.LocalPlayer
    LocalPlayer = Players.LocalPlayer
end

local antiAfkEnabled = true
local guiName        = "AntiAfkLatigo"

-- GUI parent (Delta-safe)
local function getGuiParent()
    if gethui then
        local ok, hui = pcall(gethui)
        if ok and hui then return hui end
    end
    local ok, cg = pcall(function()
        local c = game:GetService("CoreGui")
        local test = Instance.new("Folder")
        test.Parent = c
        test:Destroy()
        return c
    end)
    if ok and cg then return cg end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local guiParent = getGuiParent()

pcall(function()
    local old = guiParent:FindFirstChild(guiName)
    if old then old:Destroy() end
end)

-- Teleport + Kick block (always active)
local blocked = {
    Teleport = true,
    TeleportAsync = true,
    TeleportToPlaceInstance = true,
    TeleportToPrivateServer = true,
    TeleportToServerInstance = true,
    TeleportPartyAsync = true,
}

if hookmetamethod and getnamecallmethod then
    pcall(function()
        local oldNamecall
        oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
            local method = getnamecallmethod()
            if self == TeleportService and blocked[method] then
                warn("[anti-afk latigo] Teleport blocked: " .. method)
                return
            end
            if method == "Kick" and self == LocalPlayer then
                warn("[anti-afk latigo] Kick blocked")
                return
            end
            return oldNamecall(self, ...)
        end)
    end)
end

-- GUI (black theme)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = guiName
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = guiParent

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 240, 0, 130)
MainFrame.Position = UDim2.new(0.5, -120, 0.5, -65)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(50, 50, 50)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 32)
TitleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 8)
TitleCorner.Parent = TitleBar

local TitleBarFix = Instance.new("Frame")
TitleBarFix.Size = UDim2.new(1, 0, 0, 8)
TitleBarFix.Position = UDim2.new(0, 0, 1, -8)
TitleBarFix.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TitleBarFix.BorderSizePixel = 0
TitleBarFix.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -40, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "anti-afk latigo"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 14
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 22, 0, 22)
MinimizeBtn.Position = UDim2.new(1, -28, 0, 5)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.Text = "−"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 18
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 4)
MinCorner.Parent = MinimizeBtn

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -24, 0, 20)
StatusLabel.Position = UDim2.new(0, 12, 0, 38)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Status: PROTECTED"
StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = MainFrame

local NoTpLabel = Instance.new("TextLabel")
NoTpLabel.Size = UDim2.new(1, -24, 0, 20)
NoTpLabel.Position = UDim2.new(0, 12, 0, 62)
NoTpLabel.BackgroundTransparency = 1
NoTpLabel.Text = "No-Server-Change: ACTIVE ✓"
NoTpLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
NoTpLabel.TextSize = 12
NoTpLabel.Font = Enum.Font.GothamBold
NoTpLabel.TextXAlignment = Enum.TextXAlignment.Left
NoTpLabel.Parent = MainFrame

local AntiAfkBtn = Instance.new("TextButton")
AntiAfkBtn.Size = UDim2.new(1, -24, 0, 28)
AntiAfkBtn.Position = UDim2.new(0, 12, 0, 88)
AntiAfkBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
AntiAfkBtn.BorderSizePixel = 0
AntiAfkBtn.Text = "Anti-AFK: ON"
AntiAfkBtn.TextColor3 = Color3.fromRGB(0, 255, 100)
AntiAfkBtn.TextSize = 13
AntiAfkBtn.Font = Enum.Font.GothamBold
AntiAfkBtn.Parent = MainFrame

local AaCorner = Instance.new("UICorner")
AaCorner.CornerRadius = UDim.new(0, 6)
AaCorner.Parent = AntiAfkBtn

local AaStroke = Instance.new("UIStroke")
AaStroke.Color = Color3.fromRGB(0, 200, 80)
AaStroke.Thickness = 1
AaStroke.Parent = AntiAfkBtn

-- Anti-AFK
LocalPlayer.Idled:Connect(function()
    if not antiAfkEnabled then return end
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0, 0))
    end)
end)

-- UI logic
local minimized = false

MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        MainFrame.Size = UDim2.new(0, 240, 0, 32)
        MinimizeBtn.Text = "+"
        StatusLabel.Visible = false
        NoTpLabel.Visible = false
        AntiAfkBtn.Visible = false
    else
        MainFrame.Size = UDim2.new(0, 240, 0, 130)
        MinimizeBtn.Text = "−"
        StatusLabel.Visible = true
        NoTpLabel.Visible = true
        AntiAfkBtn.Visible = true
    end
end)

local function updateStatus()
    if antiAfkEnabled then
        StatusLabel.Text = "Status: PROTECTED"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
    else
        StatusLabel.Text = "Status: PARTIAL"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
    end
end

AntiAfkBtn.MouseButton1Click:Connect(function()
    antiAfkEnabled = not antiAfkEnabled
    if antiAfkEnabled then
        AntiAfkBtn.Text = "Anti-AFK: ON"
        AntiAfkBtn.TextColor3 = Color3.fromRGB(0, 255, 100)
        AaStroke.Color = Color3.fromRGB(0, 200, 80)
    else
        AntiAfkBtn.Text = "Anti-AFK: OFF"
        AntiAfkBtn.TextColor3 = Color3.fromRGB(255, 80, 80)
        AaStroke.Color = Color3.fromRGB(200, 40, 40)
    end
    updateStatus()
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        ScreenGui.Enabled = not ScreenGui.Enabled
    end
end)

updateStatus()
print("[anti-afk latigo] Loaded ✓")
