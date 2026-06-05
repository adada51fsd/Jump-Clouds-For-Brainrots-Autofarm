-- ==========================================
-- CONFIGURATION
-- ==========================================
local SCRIPT_NAME = "Jump Clouds For Brainrots Script"
local LINK_TO_COPY = "https://work.ink/2Dfh/jump-coulds-for-brainrots-script-open-source"

-- ==========================================
-- UI INITIALIZATION & PROTECTION
-- ==========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "PremiumScriptHub_Loader"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Protect GUI from detection across different executors
if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end

-- ==========================================
-- MAIN INTERFACE FRAME
-- ==========================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 380, 0, 220)
MainFrame.Position = UDim2.new(0.5, -190, 0.4, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- Premium Stroke/Border
local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 1
MainStroke.Color = Color3.fromRGB(45, 45, 55)
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Parent = MainFrame

-- ==========================================
-- HEADER COMPONENT
-- ==========================================
local HeaderFrame = Instance.new("Frame")
HeaderFrame.Name = "HeaderFrame"
HeaderFrame.Size = UDim2.new(1, 0, 0, 45)
HeaderFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
HeaderFrame.BorderSizePixel = 0
HeaderFrame.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 10)
HeaderCorner.Parent = HeaderFrame

-- Extra frame to hide the bottom rounded corners of the header
local HeaderFix = Instance.new("Frame")
HeaderFix.Size = UDim2.new(1, 0, 0, 10)
HeaderFix.Position = UDim2.new(0, 0, 1, -10)
HeaderFix.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
HeaderFix.BorderSizePixel = 0
HeaderFix.Parent = HeaderFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, -50, 1, 0)
TitleLabel.Position = UDim2.new(0, 16, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = SCRIPT_NAME .. " // Hub"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.Parent = HeaderFrame

-- Close Window Button
local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -38, 0, 7)
CloseButton.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.fromRGB(200, 200, 200)
CloseButton.Font = Enum.Font.Gotham
CloseButton.TextSize = 20
CloseButton.Parent = HeaderFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- ==========================================
-- INFORMATION CONTENT
-- ==========================================
-- Badge: Status / Keyless
local KeylessBadge = Instance.new("TextLabel")
KeylessBadge.Name = "KeylessBadge"
KeylessBadge.Size = UDim2.new(0, 110, 0, 22)
KeylessBadge.Position = UDim2.new(0, 16, 0, 60)
KeylessBadge.BackgroundColor3 = Color3.fromRGB(34, 139, 34) -- Deep elegant green
KeylessBadge.Text = "✓ SYSTEM: KEYLESS"
KeylessBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
KeylessBadge.Font = Enum.Font.GothamBold
KeylessBadge.TextSize = 10
KeylessBadge.Parent = MainFrame

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(0, 4)
BadgeCorner.Parent = KeylessBadge

-- Body Description Text
local InfoLabel = Instance.new("TextLabel")
InfoLabel.Name = "InfoLabel"
InfoLabel.Size = UDim2.new(1, -32, 0, 55)
InfoLabel.Position = UDim2.new(0, 16, 0, 92)
InfoLabel.BackgroundTransparency = 1
InfoLabel.Text = "This open-source script does not require an execution key. Please copy the link below to safely retrieve the source code from the official hub repository."
InfoLabel.TextColor3 = Color3.fromRGB(160, 163, 175)
InfoLabel.TextWrapped = true
InfoLabel.Font = Enum.Font.Gotham
InfoLabel.TextSize = 13
InfoLabel.TextXAlignment = Enum.TextXAlignment.Left
InfoLabel.TextYAlignment = Enum.TextYAlignment.Top
InfoLabel.LineHeight = 1.3
InfoLabel.Parent = MainFrame

-- ==========================================
-- INTERACTION ACTION BUTTON
-- ==========================================
local CopyButton = Instance.new("TextButton")
CopyButton.Name = "CopyButton"
CopyButton.Size = UDim2.new(1, -32, 0, 42)
CopyButton.Position = UDim2.new(0, 16, 1, -58)
CopyButton.BackgroundColor3 = Color3.fromRGB(99, 102, 241) -- Royal Indigo Accent
CopyButton.BorderSizePixel = 0
CopyButton.Text = "Copy Script Source Link"
CopyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CopyButton.Font = Enum.Font.GothamBold
CopyButton.TextSize = 13
CopyButton.Parent = MainFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 6)
ButtonCorner.Parent = CopyButton

-- Clipboard Action Handler
CopyButton.MouseButton1Click:Connect(function()
    local setClipboard = setclipboard or toclipboard or (Clipboard and Clipboard.set)
    
    if setClipboard then
        setClipboard(LINK_TO_COPY)
        
        -- Success State Feedback
        CopyButton.Text = "Link Copied Successfully!"
        CopyButton.BackgroundColor3 = Color3.fromRGB(46, 125, 50) -- Success Green
        
        task.wait(2.5)
        CopyButton.Text = "Copy Script Source Link"
        CopyButton.BackgroundColor3 = Color3.fromRGB(99, 102, 241) -- Revert to Indigo
    else
        -- Error State Feedback
        CopyButton.Text = "Error: Clipboard API Missing"
        CopyButton.BackgroundColor3 = Color3.fromRGB(198, 40, 40) -- Alert Red
    end
end)
