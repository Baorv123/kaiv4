-- Behaviour trace of a Unknown obfuscator script
-- NOTE: reconstructed from observed behaviour; branches that were not taken
--       during the trace are missing and conditions are only noted in comments.
-- run status: stopped in an endless loop (truncated)
-- 1077 statements recorded in 0.06s
-- URLs requested:
--   https://raw.githubusercontent.com/noguchihyuga/bin/refs/heads/main/fruitdatas.json
-- remotes fired/invoked:
--   ReplicatedStorage.Remotes.CommF_
-- non-standard globals touched: setfpscap, firesignal

-- [deobf] folded 0 repeated calls into 0 helper functions and 5 unrolled runs into loops
getgenv().Kurinian = {}
-- isfile("meyyhub/kaiv4_settings.json") -> false
getgenv().Kaiv4AutoHopFullMoon = false
getgenv().Kaiv4AutoExecute = false
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local KaitunV4SplashBlur = Instance.new("BlurEffect")
KaitunV4SplashBlur.Name = "KaitunV4SplashBlur"
KaitunV4SplashBlur.Size = 0
KaitunV4SplashBlur.Parent = Lighting
local hui = gethui()
local KaitunV4Splash = Instance.new("ScreenGui")
KaitunV4Splash.ResetOnSpawn = false
KaitunV4Splash.IgnoreGuiInset = true
KaitunV4Splash.Name = "KaitunV4Splash"
KaitunV4Splash.DisplayOrder = 10070
KaitunV4Splash.Parent = hui
local Frame = Instance.new("Frame")
Frame.BackgroundTransparency = 1
Frame.BackgroundColor3 = Color3.fromRGB(246, 247, 250)
Frame.ZIndex = 1
Frame.BorderSizePixel = 0
Frame.Size = UDim2.fromScale(1, 1)
Frame.Parent = KaitunV4Splash
local Frame2 = Instance.new("Frame")
Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
Frame2.BackgroundTransparency = 1
Frame2.Position = UDim2.fromScale(0.5, 0.5)
Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Frame2.ZIndex = 2
Frame2.BorderSizePixel = 0
Frame2.Size = UDim2.fromOffset(280, 120)
Frame2.Parent = KaitunV4Splash
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 16)
UICorner.Parent = Frame2
local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(224, 226, 233)
UIStroke.Transparency = 1
UIStroke.Thickness = 1
UIStroke.Parent = Frame2
local TextLabel = Instance.new("TextLabel")
TextLabel.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel.Text = "Kaitun V4"
TextLabel.TextStrokeTransparency = 1
TextLabel.Font = Enum.Font.GothamBold
TextLabel.BackgroundTransparency = 1
TextLabel.TextXAlignment = Enum.TextXAlignment.Left
TextLabel.TextYAlignment = Enum.TextYAlignment.Center
TextLabel.TextSize = 18
TextLabel.ZIndex = 5
TextLabel.Parent = Frame2
TextLabel.Position = UDim2.fromOffset(0, 22)
TextLabel.Size = UDim2.new(1, 0, 0, 26)
TextLabel.TextXAlignment = Enum.TextXAlignment.Center
TextLabel.TextTransparency = 1
local TextLabel2 = Instance.new("TextLabel")
TextLabel2.TextColor3 = Color3.fromRGB(96, 100, 112)
TextLabel2.Text = "Starting up..."
TextLabel2.TextStrokeTransparency = 1
TextLabel2.Font = Enum.Font.Gotham
TextLabel2.BackgroundTransparency = 1
TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
TextLabel2.TextYAlignment = Enum.TextYAlignment.Center
TextLabel2.TextSize = 12
TextLabel2.ZIndex = 5
TextLabel2.Parent = Frame2
TextLabel2.Position = UDim2.fromOffset(0, 50)
TextLabel2.Size = UDim2.new(1, 0, 0, 18)
TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
TextLabel2.TextTransparency = 1
local Frame3 = Instance.new("Frame")
Frame3.AnchorPoint = Vector2.new(0.5, 0)
Frame3.BackgroundColor3 = Color3.fromRGB(224, 226, 233)
Frame3.BackgroundTransparency = 1
Frame3.Position = UDim2.new(0.5, 0, 0, 82)
Frame3.ClipsDescendants = true
Frame3.ZIndex = 2
Frame3.BorderSizePixel = 0
Frame3.Size = UDim2.fromOffset(200, 4)
Frame3.Parent = Frame2
local UICorner2 = Instance.new("UICorner")
UICorner2.CornerRadius = UDim.new(1, 0)
UICorner2.Parent = Frame3
local Frame4 = Instance.new("Frame")
Frame4.BackgroundTransparency = 1
Frame4.BackgroundColor3 = Color3.fromRGB(88, 86, 214)
Frame4.ZIndex = 3
Frame4.BorderSizePixel = 0
Frame4.Size = UDim2.new(0.35, 0, 1, 0)
Frame4.Parent = Frame3
local UICorner3 = Instance.new("UICorner")
UICorner3.CornerRadius = UDim.new(1, 0)
UICorner3.Parent = Frame4
local tween = TweenService:Create(KaitunV4SplashBlur, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = 18 })
tween:Play()
local tween2 = TweenService:Create(Frame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0.15 })
tween2:Play()
local tween3 = TweenService:Create(Frame2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
tween3:Play()
local tween4 = TweenService:Create(UIStroke, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 0.4 })
tween4:Play()
local tween5 = TweenService:Create(TextLabel, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 })
tween5:Play()
local tween6 = TweenService:Create(TextLabel2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { TextTransparency = 0 })
tween6:Play()
local tween7 = TweenService:Create(Frame3, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
tween7:Play()
local tween8 = TweenService:Create(Frame4, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { BackgroundTransparency = 0 })
tween8:Play()

task.spawn(function()
	Frame4.Position = UDim2.new(-0.35, 0, 0, 0)
	local tween9 = TweenService:Create(Frame4, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1, 0, 0, 0) })
	tween9:Play()
	tween9.Completed:Wait()
	Frame4.Position = UDim2.new(-0.35, 0, 0, 0)
	local tween10 = TweenService:Create(Frame4, TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Position = UDim2.new(1, 0, 0, 0) })
	tween10:Play()
	tween10.Completed:Wait()
	-- [envlog] the statements above repeat forever (loop)
end)

task.wait(0.9)
local hui2 = gethui()
local children = hui2:GetChildren()

for i, v in ipairs(children) do
end

local KaitunV4_OneClickUI = Instance.new("ScreenGui")
KaitunV4_OneClickUI.Name = "KaitunV4_OneClickUI"
KaitunV4_OneClickUI.DisplayOrder = 10060
KaitunV4_OneClickUI.ResetOnSpawn = false
KaitunV4_OneClickUI.IgnoreGuiInset = true
KaitunV4_OneClickUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KaitunV4_OneClickUI.Parent = hui2
local Main = Instance.new("Frame")
Main.Draggable = true
Main.Active = true
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = Color3.fromRGB(246, 247, 250)
Main.Name = "Main"
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.ClipsDescendants = true
Main.ZIndex = 2
Main.BorderSizePixel = 0
Main.Size = UDim2.fromOffset(430, 300)
Main.Parent = KaitunV4_OneClickUI
local UICorner4 = Instance.new("UICorner")
UICorner4.CornerRadius = UDim.new(0, 18)
UICorner4.Parent = Main
local UIStroke2 = Instance.new("UIStroke")
UIStroke2.Color = Color3.fromRGB(222, 198, 160)
UIStroke2.Transparency = 0.12
UIStroke2.Thickness = 1.35
UIStroke2.Parent = Main
local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(222, 198, 160)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(88, 86, 214)), ColorSequenceKeypoint.new(1, Color3.fromRGB(222, 198, 160)) })
UIGradient.Parent = UIStroke2
local tween11 = TweenService:Create(UIGradient, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, 0), { Rotation = 360 })
tween11:Play()
local Root = Instance.new("Frame")
Root.Name = "Root"
Root.Position = UDim2.fromOffset(10, 10)
Root.BackgroundTransparency = 1
Root.ZIndex = 3
Root.BorderSizePixel = 0
Root.Size = UDim2.new(1, -20, 1, -20)
Root.Parent = Main
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.BackgroundTransparency = 0.35
Header.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Header.ZIndex = 4
Header.BorderSizePixel = 0
Header.Size = UDim2.new(1, 0, 0, 50)
Header.Parent = Root
local UICorner5 = Instance.new("UICorner")
UICorner5.CornerRadius = UDim.new(0, 14)
UICorner5.Parent = Header
local UIStroke3 = Instance.new("UIStroke")
UIStroke3.Color = Color3.fromRGB(222, 198, 160)
UIStroke3.Transparency = 0.54
UIStroke3.Thickness = 1
UIStroke3.Parent = Header

for _, item in ipairs({
	{ r = 28, g = 30, b = 36, text = "Kaitun V4", textSize = 16, x = 14, y = 7, y2 = 20 },
	{ r = 146, g = 150, b = 162, text = "Igbao", textSize = 10, x = 15, y = 28, y2 = 14 },
}) do
	local TextLabel3 = Instance.new("TextLabel")
	TextLabel3.TextColor3 = Color3.fromRGB(item.r, item.g, item.b)
	TextLabel3.Text = item.text
	TextLabel3.TextStrokeTransparency = 1
	TextLabel3.Font = Enum.Font.GothamBold
	TextLabel3.BackgroundTransparency = 1
	TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
	TextLabel3.TextYAlignment = Enum.TextYAlignment.Center
	TextLabel3.TextSize = item.textSize
	TextLabel3.ZIndex = 5
	TextLabel3.Parent = Header
	TextLabel3.Position = UDim2.fromOffset(item.x, item.y)
	TextLabel3.Size = UDim2.fromOffset(180, item.y2)
end

local LiveChip = Instance.new("Frame")
LiveChip.BackgroundTransparency = 0.28
LiveChip.Name = "LiveChip"
LiveChip.Position = UDim2.new(1, -100, 0, 15)
LiveChip.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
LiveChip.ZIndex = 5
LiveChip.BorderSizePixel = 0
LiveChip.Size = UDim2.fromOffset(52, 20)
LiveChip.Parent = Header
local UICorner6 = Instance.new("UICorner")
UICorner6.CornerRadius = UDim.new(0, 10)
UICorner6.Parent = LiveChip
local TextLabel5 = Instance.new("TextLabel")
TextLabel5.TextColor3 = Color3.fromRGB(46, 176, 110)
TextLabel5.Text = "● LIVE"
TextLabel5.TextStrokeTransparency = 1
TextLabel5.Font = Enum.Font.GothamBold
TextLabel5.BackgroundTransparency = 1
TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
TextLabel5.TextYAlignment = Enum.TextYAlignment.Center
TextLabel5.TextSize = 10
TextLabel5.ZIndex = 5
TextLabel5.Parent = LiveChip
TextLabel5.Size = UDim2.fromScale(1, 1)
TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
local Minimize = Instance.new("TextButton")
Minimize.TextColor3 = Color3.fromRGB(28, 30, 36)
Minimize.Text = "-"
Minimize.BackgroundTransparency = 0.42
Minimize.TextSize = 15
Minimize.Font = Enum.Font.GothamSemibold
Minimize.Name = "Minimize"
Minimize.Position = UDim2.new(1, -44, 0, 14)
Minimize.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
Minimize.ZIndex = 5
Minimize.BorderSizePixel = 0
Minimize.Size = UDim2.fromOffset(22, 22)
Minimize.Parent = Header
local UICorner7 = Instance.new("UICorner")
UICorner7.CornerRadius = UDim.new(0, 8)
UICorner7.Parent = Minimize
local Close = Instance.new("TextButton")
Close.TextColor3 = Color3.fromRGB(28, 30, 36)
Close.Text = "×"
Close.BackgroundTransparency = 0.42
Close.TextSize = 15
Close.Font = Enum.Font.GothamSemibold
Close.Name = "Close"
Close.Position = UDim2.new(1, -18, 0, 14)
Close.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
Close.ZIndex = 5
Close.BorderSizePixel = 0
Close.Size = UDim2.fromOffset(22, 22)
Close.Parent = Header
local UICorner8 = Instance.new("UICorner")
UICorner8.CornerRadius = UDim.new(0, 8)
UICorner8.Parent = Close
local Tabs = Instance.new("Frame")
Tabs.Name = "Tabs"
Tabs.Position = UDim2.fromOffset(0, 58)
Tabs.BackgroundTransparency = 1
Tabs.ZIndex = 8
Tabs.BorderSizePixel = 0
Tabs.Size = UDim2.new(1, 0, 0, 32)
Tabs.Parent = Root
local TabLine = Instance.new("Frame")
TabLine.BackgroundTransparency = 0.72
TabLine.Name = "TabLine"
TabLine.Position = UDim2.new(0, 12, 1, -1)
TabLine.BackgroundColor3 = Color3.fromRGB(222, 198, 160)
TabLine.ZIndex = 8
TabLine.BorderSizePixel = 0
TabLine.Size = UDim2.new(1, -24, 0, 1)
TabLine.Parent = Tabs
local NavHost = Instance.new("Frame")
NavHost.Name = "NavHost"
NavHost.Position = UDim2.fromOffset(4, 1)
NavHost.BackgroundTransparency = 1
NavHost.ZIndex = 9
NavHost.BorderSizePixel = 0
NavHost.Size = UDim2.new(1, -8, 1, -2)
NavHost.Parent = Tabs
local UIListLayout = Instance.new("UIListLayout")
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = NavHost
local Body = Instance.new("Frame")
Body.BackgroundTransparency = 0.4
Body.ClipsDescendants = true
Body.Name = "Body"
Body.Position = UDim2.fromOffset(0, 98)
Body.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Body.ZIndex = 4
Body.BorderSizePixel = 0
Body.Size = UDim2.new(1, 0, 1, -98)
Body.Parent = Root
local UICorner9 = Instance.new("UICorner")
UICorner9.CornerRadius = UDim.new(0, 14)
UICorner9.Parent = Body
local UIStroke4 = Instance.new("UIStroke")
UIStroke4.Color = Color3.fromRGB(222, 198, 160)
UIStroke4.Transparency = 0.42
UIStroke4.Thickness = 1
UIStroke4.Parent = Body
local Tab_Status = Instance.new("TextButton")
Tab_Status.LayoutOrder = 1
Tab_Status.Text = ""
Tab_Status.AutoButtonColor = false
Tab_Status.Name = "Tab_Status"
Tab_Status.BackgroundTransparency = 0.26
Tab_Status.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
Tab_Status.ZIndex = 10
Tab_Status.BorderSizePixel = 0
Tab_Status.Size = UDim2.fromOffset(122, 28)
Tab_Status.Parent = NavHost
local UICorner10 = Instance.new("UICorner")
UICorner10.CornerRadius = UDim.new(0, 10)
UICorner10.Parent = Tab_Status
local UIStroke5 = Instance.new("UIStroke")
UIStroke5.Color = Color3.fromRGB(222, 198, 160)
UIStroke5.Transparency = 0.7
UIStroke5.Thickness = 1
UIStroke5.Parent = Tab_Status
local Jewel = Instance.new("Frame")
Jewel.Rotation = 45
Jewel.BackgroundTransparency = 0.08
Jewel.Name = "Jewel"
Jewel.Position = UDim2.fromOffset(12, 8)
Jewel.BackgroundColor3 = Color3.fromRGB(88, 86, 214)
Jewel.ZIndex = 11
Jewel.BorderSizePixel = 0
Jewel.Size = UDim2.fromOffset(12, 12)
Jewel.Parent = Tab_Status
local UICorner11 = Instance.new("UICorner")
UICorner11.CornerRadius = UDim.new(0, 3)
UICorner11.Parent = Jewel
local TextLabel6 = Instance.new("TextLabel")
TextLabel6.TextColor3 = Color3.fromRGB(96, 100, 112)
TextLabel6.Text = "STATUS"
TextLabel6.TextStrokeTransparency = 1
TextLabel6.Font = Enum.Font.GothamBold
TextLabel6.BackgroundTransparency = 1
TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
TextLabel6.TextYAlignment = Enum.TextYAlignment.Center
TextLabel6.TextSize = 10
TextLabel6.ZIndex = 5
TextLabel6.Parent = Tab_Status
TextLabel6.Position = UDim2.fromOffset(32, 0)
TextLabel6.Size = UDim2.new(1, -38, 1, 0)
TextLabel6.ZIndex = 12

Tab_Status.MouseButton1Click:Connect(function()
	StatusPage.Visible = true
	InfoPage.Visible = false
	SettingsPage.Visible = false

	for _, item in ipairs({
		{ textButton = Tab_Status, r = 88, g = 86, b = 214, backgroundTransparency = 0.64, uiStroke = UIStroke5, transparency = 0.1, thickness = 1.3, frame = Jewel, r2 = 28, g2 = 30, b2 = 36, textLabel = TextLabel6, r3 = 28, g3 = 30, b3 = 36 },
		{ textButton = Tab_Info, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke6, transparency = 0.7, thickness = 1, frame = Jewel2, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel7, r3 = 96, g3 = 100, b3 = 112 },
		{ textButton = Tab_Settings, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke7, transparency = 0.7, thickness = 1, frame = Jewel3, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel8, r3 = 96, g3 = 100, b3 = 112 },
	}) do
		item.textButton.BackgroundColor3 = Color3.fromRGB(item.r, item.g, item.b)
		item.textButton.BackgroundTransparency = item.backgroundTransparency
		item.uiStroke.Transparency = item.transparency
		item.uiStroke.Thickness = item.thickness
		item.frame.BackgroundColor3 = Color3.fromRGB(item.r2, item.g2, item.b2)
		item.textLabel.TextColor3 = Color3.fromRGB(item.r3, item.g3, item.b3)
	end
end)

local Tab_Info = Instance.new("TextButton")
Tab_Info.LayoutOrder = 2
Tab_Info.Text = ""
Tab_Info.AutoButtonColor = false
Tab_Info.Name = "Tab_Info"
Tab_Info.BackgroundTransparency = 0.26
Tab_Info.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
Tab_Info.ZIndex = 10
Tab_Info.BorderSizePixel = 0
Tab_Info.Size = UDim2.fromOffset(122, 28)
Tab_Info.Parent = NavHost
local UICorner12 = Instance.new("UICorner")
UICorner12.CornerRadius = UDim.new(0, 10)
UICorner12.Parent = Tab_Info
local UIStroke6 = Instance.new("UIStroke")
UIStroke6.Color = Color3.fromRGB(222, 198, 160)
UIStroke6.Transparency = 0.7
UIStroke6.Thickness = 1
UIStroke6.Parent = Tab_Info
local Jewel2 = Instance.new("Frame")
Jewel2.Rotation = 45
Jewel2.BackgroundTransparency = 0.08
Jewel2.Name = "Jewel"
Jewel2.Position = UDim2.fromOffset(12, 8)
Jewel2.BackgroundColor3 = Color3.fromRGB(88, 86, 214)
Jewel2.ZIndex = 11
Jewel2.BorderSizePixel = 0
Jewel2.Size = UDim2.fromOffset(12, 12)
Jewel2.Parent = Tab_Info
local UICorner13 = Instance.new("UICorner")
UICorner13.CornerRadius = UDim.new(0, 3)
UICorner13.Parent = Jewel2
local TextLabel7 = Instance.new("TextLabel")
TextLabel7.TextColor3 = Color3.fromRGB(96, 100, 112)
TextLabel7.Text = "INFO"
TextLabel7.TextStrokeTransparency = 1
TextLabel7.Font = Enum.Font.GothamBold
TextLabel7.BackgroundTransparency = 1
TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
TextLabel7.TextYAlignment = Enum.TextYAlignment.Center
TextLabel7.TextSize = 10
TextLabel7.ZIndex = 5
TextLabel7.Parent = Tab_Info
TextLabel7.Position = UDim2.fromOffset(32, 0)
TextLabel7.Size = UDim2.new(1, -38, 1, 0)
TextLabel7.ZIndex = 12

Tab_Info.MouseButton1Click:Connect(function()
	StatusPage.Visible = false
	InfoPage.Visible = true
	SettingsPage.Visible = false

	for _, item in ipairs({
		{ textButton = Tab_Status, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke5, transparency = 0.7, thickness = 1, frame = Jewel, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel6, r3 = 96, g3 = 100, b3 = 112 },
		{ textButton = Tab_Info, r = 88, g = 86, b = 214, backgroundTransparency = 0.64, uiStroke = UIStroke6, transparency = 0.1, thickness = 1.3, frame = Jewel2, r2 = 28, g2 = 30, b2 = 36, textLabel = TextLabel7, r3 = 28, g3 = 30, b3 = 36 },
		{ textButton = Tab_Settings, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke7, transparency = 0.7, thickness = 1, frame = Jewel3, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel8, r3 = 96, g3 = 100, b3 = 112 },
	}) do
		item.textButton.BackgroundColor3 = Color3.fromRGB(item.r, item.g, item.b)
		item.textButton.BackgroundTransparency = item.backgroundTransparency
		item.uiStroke.Transparency = item.transparency
		item.uiStroke.Thickness = item.thickness
		item.frame.BackgroundColor3 = Color3.fromRGB(item.r2, item.g2, item.b2)
		item.textLabel.TextColor3 = Color3.fromRGB(item.r3, item.g3, item.b3)
	end
end)

local Tab_Settings = Instance.new("TextButton")
Tab_Settings.LayoutOrder = 3
Tab_Settings.Text = ""
Tab_Settings.AutoButtonColor = false
Tab_Settings.Name = "Tab_Settings"
Tab_Settings.BackgroundTransparency = 0.26
Tab_Settings.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
Tab_Settings.ZIndex = 10
Tab_Settings.BorderSizePixel = 0
Tab_Settings.Size = UDim2.fromOffset(122, 28)
Tab_Settings.Parent = NavHost
local UICorner14 = Instance.new("UICorner")
UICorner14.CornerRadius = UDim.new(0, 10)
UICorner14.Parent = Tab_Settings
local UIStroke7 = Instance.new("UIStroke")
UIStroke7.Color = Color3.fromRGB(222, 198, 160)
UIStroke7.Transparency = 0.7
UIStroke7.Thickness = 1
UIStroke7.Parent = Tab_Settings
local Jewel3 = Instance.new("Frame")
Jewel3.Rotation = 45
Jewel3.BackgroundTransparency = 0.08
Jewel3.Name = "Jewel"
Jewel3.Position = UDim2.fromOffset(12, 8)
Jewel3.BackgroundColor3 = Color3.fromRGB(88, 86, 214)
Jewel3.ZIndex = 11
Jewel3.BorderSizePixel = 0
Jewel3.Size = UDim2.fromOffset(12, 12)
Jewel3.Parent = Tab_Settings
local UICorner15 = Instance.new("UICorner")
UICorner15.CornerRadius = UDim.new(0, 3)
UICorner15.Parent = Jewel3
local TextLabel8 = Instance.new("TextLabel")
TextLabel8.TextColor3 = Color3.fromRGB(96, 100, 112)
TextLabel8.Text = "SETTINGS"
TextLabel8.TextStrokeTransparency = 1
TextLabel8.Font = Enum.Font.GothamBold
TextLabel8.BackgroundTransparency = 1
TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
TextLabel8.TextYAlignment = Enum.TextYAlignment.Center
TextLabel8.TextSize = 10
TextLabel8.ZIndex = 5
TextLabel8.Parent = Tab_Settings
TextLabel8.Position = UDim2.fromOffset(32, 0)
TextLabel8.Size = UDim2.new(1, -38, 1, 0)
TextLabel8.ZIndex = 12

Tab_Settings.MouseButton1Click:Connect(function()
	StatusPage.Visible = false
	InfoPage.Visible = false
	SettingsPage.Visible = true

	for _, item in ipairs({
		{ textButton = Tab_Status, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke5, transparency = 0.7, thickness = 1, frame = Jewel, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel6, r3 = 96, g3 = 100, b3 = 112 },
		{ textButton = Tab_Info, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke6, transparency = 0.7, thickness = 1, frame = Jewel2, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel7, r3 = 96, g3 = 100, b3 = 112 },
		{ textButton = Tab_Settings, r = 88, g = 86, b = 214, backgroundTransparency = 0.64, uiStroke = UIStroke7, transparency = 0.1, thickness = 1.3, frame = Jewel3, r2 = 28, g2 = 30, b2 = 36, textLabel = TextLabel8, r3 = 28, g3 = 30, b3 = 36 },
	}) do
		item.textButton.BackgroundColor3 = Color3.fromRGB(item.r, item.g, item.b)
		item.textButton.BackgroundTransparency = item.backgroundTransparency
		item.uiStroke.Transparency = item.transparency
		item.uiStroke.Thickness = item.thickness
		item.frame.BackgroundColor3 = Color3.fromRGB(item.r2, item.g2, item.b2)
		item.textLabel.TextColor3 = Color3.fromRGB(item.r3, item.g3, item.b3)
	end
end)

local StatusPage = Instance.new("ScrollingFrame")
StatusPage.ScrollBarImageColor3 = Color3.fromRGB(88, 86, 214)
StatusPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
StatusPage.ScrollBarThickness = 3
StatusPage.BackgroundTransparency = 1
StatusPage.Name = "StatusPage"
StatusPage.Visible = false
StatusPage.CanvasSize = UDim2.new(0, 0, 0, 0)
StatusPage.ZIndex = 4
StatusPage.BorderSizePixel = 0
StatusPage.Size = UDim2.fromScale(1, 1)
StatusPage.Parent = Body
local UIPadding = Instance.new("UIPadding")
UIPadding.PaddingBottom = UDim.new(0, 8)
UIPadding.PaddingTop = UDim.new(0, 8)
UIPadding.PaddingLeft = UDim.new(0, 8)
UIPadding.PaddingRight = UDim.new(0, 8)
UIPadding.Parent = StatusPage
local UIListLayout2 = Instance.new("UIListLayout")
UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout2.Padding = UDim.new(0, 7)
UIListLayout2.Parent = StatusPage
local StatusCard = Instance.new("Frame")
StatusCard.LayoutOrder = 1
StatusCard.BackgroundTransparency = 0.35
StatusCard.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
StatusCard.ZIndex = 4
StatusCard.BorderSizePixel = 0
StatusCard.Size = UDim2.new(1, 0, 0, 74)
StatusCard.Parent = StatusPage
local UICorner16 = Instance.new("UICorner")
UICorner16.CornerRadius = UDim.new(0, 9)
UICorner16.Parent = StatusCard
local UIStroke8 = Instance.new("UIStroke")
UIStroke8.Color = Color3.fromRGB(224, 226, 233)
UIStroke8.Transparency = 0.55
UIStroke8.Thickness = 1
UIStroke8.Parent = StatusCard
StatusCard.Name = "StatusCard"
local TextLabel9 = Instance.new("TextLabel")
TextLabel9.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel9.Text = "STATUS"
TextLabel9.TextStrokeTransparency = 1
TextLabel9.Font = Enum.Font.GothamBold
TextLabel9.BackgroundTransparency = 1
TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
TextLabel9.TextYAlignment = Enum.TextYAlignment.Center
TextLabel9.TextSize = 9
TextLabel9.ZIndex = 5
TextLabel9.Parent = StatusCard
TextLabel9.Position = UDim2.fromOffset(9, 6)
TextLabel9.Size = UDim2.new(1, -18, 0, 12)
local TextLabel10 = Instance.new("TextLabel")
TextLabel10.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel10.Text = "Loading..."
TextLabel10.TextStrokeTransparency = 1
TextLabel10.Font = Enum.Font.GothamBold
TextLabel10.BackgroundTransparency = 1
TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
TextLabel10.TextYAlignment = Enum.TextYAlignment.Center
TextLabel10.TextSize = 12
TextLabel10.ZIndex = 5
TextLabel10.Parent = StatusCard
TextLabel10.Position = UDim2.fromOffset(9, 20)
TextLabel10.Size = UDim2.new(1, -18, 0, 48)
TextLabel10.TextWrapped = true
TextLabel10.TextYAlignment = Enum.TextYAlignment.Top
local account = Instance.new("Frame")
account.LayoutOrder = 2
account.BackgroundTransparency = 0.35
account.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
account.ZIndex = 4
account.BorderSizePixel = 0
account.Size = UDim2.new(1, 0, 0, 32)
account.Parent = StatusPage
local UICorner17 = Instance.new("UICorner")
UICorner17.CornerRadius = UDim.new(0, 9)
UICorner17.Parent = account
local UIStroke9 = Instance.new("UIStroke")
UIStroke9.Color = Color3.fromRGB(224, 226, 233)
UIStroke9.Transparency = 0.55
UIStroke9.Thickness = 1
UIStroke9.Parent = account
account.Name = "account"
local TextLabel11 = Instance.new("TextLabel")
TextLabel11.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel11.Text = "Account"
TextLabel11.TextStrokeTransparency = 1
TextLabel11.Font = Enum.Font.GothamBold
TextLabel11.BackgroundTransparency = 1
TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
TextLabel11.TextYAlignment = Enum.TextYAlignment.Center
TextLabel11.TextSize = 11
TextLabel11.ZIndex = 5
TextLabel11.Parent = account
TextLabel11.Size = UDim2.new(0.42, -10, 1, 0)
TextLabel11.Position = UDim2.fromOffset(9, 0)
local TextLabel12 = Instance.new("TextLabel")
TextLabel12.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel12.Text = "..."
TextLabel12.TextStrokeTransparency = 1
TextLabel12.Font = Enum.Font.GothamBold
TextLabel12.BackgroundTransparency = 1
TextLabel12.TextXAlignment = Enum.TextXAlignment.Left
TextLabel12.TextYAlignment = Enum.TextYAlignment.Center
TextLabel12.TextSize = 11
TextLabel12.ZIndex = 5
TextLabel12.Parent = account
TextLabel12.Size = UDim2.new(0.58, -18, 1, 0)
TextLabel12.Position = UDim2.new(0.42, 0, 0, 0)
TextLabel12.TextXAlignment = Enum.TextXAlignment.Right
TextLabel12.TextTruncate = Enum.TextTruncate.AtEnd
local runtime = Instance.new("Frame")
runtime.LayoutOrder = 3
runtime.BackgroundTransparency = 0.35
runtime.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
runtime.ZIndex = 4
runtime.BorderSizePixel = 0
runtime.Size = UDim2.new(1, 0, 0, 32)
runtime.Parent = StatusPage
local UICorner18 = Instance.new("UICorner")
UICorner18.CornerRadius = UDim.new(0, 9)
UICorner18.Parent = runtime
local UIStroke10 = Instance.new("UIStroke")
UIStroke10.Color = Color3.fromRGB(224, 226, 233)
UIStroke10.Transparency = 0.55
UIStroke10.Thickness = 1
UIStroke10.Parent = runtime
runtime.Name = "runtime"
local TextLabel13 = Instance.new("TextLabel")
TextLabel13.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel13.Text = "Runtime"
TextLabel13.TextStrokeTransparency = 1
TextLabel13.Font = Enum.Font.GothamBold
TextLabel13.BackgroundTransparency = 1
TextLabel13.TextXAlignment = Enum.TextXAlignment.Left
TextLabel13.TextYAlignment = Enum.TextYAlignment.Center
TextLabel13.TextSize = 11
TextLabel13.ZIndex = 5
TextLabel13.Parent = runtime
TextLabel13.Size = UDim2.new(0.42, -10, 1, 0)
TextLabel13.Position = UDim2.fromOffset(9, 0)
local TextLabel14 = Instance.new("TextLabel")
TextLabel14.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel14.Text = "..."
TextLabel14.TextStrokeTransparency = 1
TextLabel14.Font = Enum.Font.GothamBold
TextLabel14.BackgroundTransparency = 1
TextLabel14.TextXAlignment = Enum.TextXAlignment.Left
TextLabel14.TextYAlignment = Enum.TextYAlignment.Center
TextLabel14.TextSize = 11
TextLabel14.ZIndex = 5
TextLabel14.Parent = runtime
TextLabel14.Size = UDim2.new(0.58, -18, 1, 0)
TextLabel14.Position = UDim2.new(0.42, 0, 0, 0)
TextLabel14.TextXAlignment = Enum.TextXAlignment.Right
TextLabel14.TextTruncate = Enum.TextTruncate.AtEnd
local InfoPage = Instance.new("ScrollingFrame")
InfoPage.ScrollBarImageColor3 = Color3.fromRGB(88, 86, 214)
InfoPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
InfoPage.ScrollBarThickness = 3
InfoPage.BackgroundTransparency = 1
InfoPage.Name = "InfoPage"
InfoPage.Visible = false
InfoPage.CanvasSize = UDim2.new(0, 0, 0, 0)
InfoPage.ZIndex = 4
InfoPage.BorderSizePixel = 0
InfoPage.Size = UDim2.fromScale(1, 1)
InfoPage.Parent = Body
local UIPadding2 = Instance.new("UIPadding")
UIPadding2.PaddingBottom = UDim.new(0, 8)
UIPadding2.PaddingTop = UDim.new(0, 8)
UIPadding2.PaddingLeft = UDim.new(0, 8)
UIPadding2.PaddingRight = UDim.new(0, 8)
UIPadding2.Parent = InfoPage
local UIListLayout3 = Instance.new("UIListLayout")
UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout3.Padding = UDim.new(0, 7)
UIListLayout3.Parent = InfoPage
local player = Instance.new("Frame")
player.LayoutOrder = 1
player.BackgroundTransparency = 0.35
player.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
player.ZIndex = 4
player.BorderSizePixel = 0
player.Size = UDim2.new(1, 0, 0, 32)
player.Parent = InfoPage
local UICorner19 = Instance.new("UICorner")
UICorner19.CornerRadius = UDim.new(0, 9)
UICorner19.Parent = player
local UIStroke11 = Instance.new("UIStroke")
UIStroke11.Color = Color3.fromRGB(224, 226, 233)
UIStroke11.Transparency = 0.55
UIStroke11.Thickness = 1
UIStroke11.Parent = player
player.Name = "player"
local TextLabel15 = Instance.new("TextLabel")
TextLabel15.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel15.Text = "Player Name"
TextLabel15.TextStrokeTransparency = 1
TextLabel15.Font = Enum.Font.GothamBold
TextLabel15.BackgroundTransparency = 1
TextLabel15.TextXAlignment = Enum.TextXAlignment.Left
TextLabel15.TextYAlignment = Enum.TextYAlignment.Center
TextLabel15.TextSize = 11
TextLabel15.ZIndex = 5
TextLabel15.Parent = player
TextLabel15.Size = UDim2.new(0.42, -10, 1, 0)
TextLabel15.Position = UDim2.fromOffset(9, 0)
local TextLabel16 = Instance.new("TextLabel")
TextLabel16.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel16.Text = "..."
TextLabel16.TextStrokeTransparency = 1
TextLabel16.Font = Enum.Font.GothamBold
TextLabel16.BackgroundTransparency = 1
TextLabel16.TextXAlignment = Enum.TextXAlignment.Left
TextLabel16.TextYAlignment = Enum.TextYAlignment.Center
TextLabel16.TextSize = 11
TextLabel16.ZIndex = 5
TextLabel16.Parent = player
TextLabel16.Size = UDim2.new(0.58, -18, 1, 0)
TextLabel16.Position = UDim2.new(0.42, 0, 0, 0)
TextLabel16.TextXAlignment = Enum.TextXAlignment.Right
TextLabel16.TextTruncate = Enum.TextTruncate.AtEnd
local race = Instance.new("Frame")
race.LayoutOrder = 2
race.BackgroundTransparency = 0.35
race.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
race.ZIndex = 4
race.BorderSizePixel = 0
race.Size = UDim2.new(1, 0, 0, 32)
race.Parent = InfoPage
local UICorner20 = Instance.new("UICorner")
UICorner20.CornerRadius = UDim.new(0, 9)
UICorner20.Parent = race
local UIStroke12 = Instance.new("UIStroke")
UIStroke12.Color = Color3.fromRGB(224, 226, 233)
UIStroke12.Transparency = 0.55
UIStroke12.Thickness = 1
UIStroke12.Parent = race
race.Name = "race"
local TextLabel17 = Instance.new("TextLabel")
TextLabel17.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel17.Text = "Race Name"
TextLabel17.TextStrokeTransparency = 1
TextLabel17.Font = Enum.Font.GothamBold
TextLabel17.BackgroundTransparency = 1
TextLabel17.TextXAlignment = Enum.TextXAlignment.Left
TextLabel17.TextYAlignment = Enum.TextYAlignment.Center
TextLabel17.TextSize = 11
TextLabel17.ZIndex = 5
TextLabel17.Parent = race
TextLabel17.Size = UDim2.new(0.42, -10, 1, 0)
TextLabel17.Position = UDim2.fromOffset(9, 0)
local TextLabel18 = Instance.new("TextLabel")
TextLabel18.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel18.Text = "..."
TextLabel18.TextStrokeTransparency = 1
TextLabel18.Font = Enum.Font.GothamBold
TextLabel18.BackgroundTransparency = 1
TextLabel18.TextXAlignment = Enum.TextXAlignment.Left
TextLabel18.TextYAlignment = Enum.TextYAlignment.Center
TextLabel18.TextSize = 11
TextLabel18.ZIndex = 5
TextLabel18.Parent = race
TextLabel18.Size = UDim2.new(0.58, -18, 1, 0)
TextLabel18.Position = UDim2.new(0.42, 0, 0, 0)
TextLabel18.TextXAlignment = Enum.TextXAlignment.Right
TextLabel18.TextTruncate = Enum.TextTruncate.AtEnd
local tier = Instance.new("Frame")
tier.LayoutOrder = 3
tier.BackgroundTransparency = 0.35
tier.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
tier.ZIndex = 4
tier.BorderSizePixel = 0
tier.Size = UDim2.new(1, 0, 0, 32)
tier.Parent = InfoPage
local UICorner21 = Instance.new("UICorner")
UICorner21.CornerRadius = UDim.new(0, 9)
UICorner21.Parent = tier
local UIStroke13 = Instance.new("UIStroke")
UIStroke13.Color = Color3.fromRGB(224, 226, 233)
UIStroke13.Transparency = 0.55
UIStroke13.Thickness = 1
UIStroke13.Parent = tier
tier.Name = "tier"
local TextLabel19 = Instance.new("TextLabel")
TextLabel19.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel19.Text = "Tier V4"
TextLabel19.TextStrokeTransparency = 1
TextLabel19.Font = Enum.Font.GothamBold
TextLabel19.BackgroundTransparency = 1
TextLabel19.TextXAlignment = Enum.TextXAlignment.Left
TextLabel19.TextYAlignment = Enum.TextYAlignment.Center
TextLabel19.TextSize = 11
TextLabel19.ZIndex = 5
TextLabel19.Parent = tier
TextLabel19.Size = UDim2.new(0.42, -10, 1, 0)
TextLabel19.Position = UDim2.fromOffset(9, 0)
local TextLabel20 = Instance.new("TextLabel")
TextLabel20.TextColor3 = Color3.fromRGB(28, 30, 36)
TextLabel20.Text = "..."
TextLabel20.TextStrokeTransparency = 1
TextLabel20.Font = Enum.Font.GothamBold
TextLabel20.BackgroundTransparency = 1
TextLabel20.TextXAlignment = Enum.TextXAlignment.Left
TextLabel20.TextYAlignment = Enum.TextYAlignment.Center
TextLabel20.TextSize = 11
TextLabel20.ZIndex = 5
TextLabel20.Parent = tier
TextLabel20.Size = UDim2.new(0.58, -18, 1, 0)
TextLabel20.Position = UDim2.new(0.42, 0, 0, 0)
TextLabel20.TextXAlignment = Enum.TextXAlignment.Right
TextLabel20.TextTruncate = Enum.TextTruncate.AtEnd
local SettingsPage = Instance.new("ScrollingFrame")
SettingsPage.ScrollBarImageColor3 = Color3.fromRGB(88, 86, 214)
SettingsPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
SettingsPage.ScrollBarThickness = 3
SettingsPage.BackgroundTransparency = 1
SettingsPage.Name = "SettingsPage"
SettingsPage.Visible = false
SettingsPage.CanvasSize = UDim2.new(0, 0, 0, 0)
SettingsPage.ZIndex = 4
SettingsPage.BorderSizePixel = 0
SettingsPage.Size = UDim2.fromScale(1, 1)
SettingsPage.Parent = Body
local UIPadding3 = Instance.new("UIPadding")
UIPadding3.PaddingBottom = UDim.new(0, 8)
UIPadding3.PaddingTop = UDim.new(0, 8)
UIPadding3.PaddingLeft = UDim.new(0, 8)
UIPadding3.PaddingRight = UDim.new(0, 8)
UIPadding3.Parent = SettingsPage
local UIListLayout4 = Instance.new("UIListLayout")
UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout4.Padding = UDim.new(0, 7)
UIListLayout4.Parent = SettingsPage
local auto_hop_fullmoon = Instance.new("Frame")
auto_hop_fullmoon.LayoutOrder = 1
auto_hop_fullmoon.BackgroundTransparency = 0.35
auto_hop_fullmoon.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
auto_hop_fullmoon.ZIndex = 4
auto_hop_fullmoon.BorderSizePixel = 0
auto_hop_fullmoon.Size = UDim2.new(1, 0, 0, 32)
auto_hop_fullmoon.Parent = SettingsPage
local UICorner22 = Instance.new("UICorner")
UICorner22.CornerRadius = UDim.new(0, 9)
UICorner22.Parent = auto_hop_fullmoon
local UIStroke14 = Instance.new("UIStroke")
UIStroke14.Color = Color3.fromRGB(224, 226, 233)
UIStroke14.Transparency = 0.55
UIStroke14.Thickness = 1
UIStroke14.Parent = auto_hop_fullmoon
auto_hop_fullmoon.Name = "auto_hop_fullmoon"
local TextLabel21 = Instance.new("TextLabel")
TextLabel21.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel21.Text = "Auto Hop Full Moon"
TextLabel21.TextStrokeTransparency = 1
TextLabel21.Font = Enum.Font.GothamBold
TextLabel21.BackgroundTransparency = 1
TextLabel21.TextXAlignment = Enum.TextXAlignment.Left
TextLabel21.TextYAlignment = Enum.TextYAlignment.Center
TextLabel21.TextSize = 11
TextLabel21.ZIndex = 5
TextLabel21.Parent = auto_hop_fullmoon
TextLabel21.Size = UDim2.new(0.64, -10, 1, 0)
TextLabel21.Position = UDim2.fromOffset(9, 0)
local auto_hop_fullmoon_Toggle = Instance.new("TextButton")
auto_hop_fullmoon_Toggle.TextColor3 = Color3.fromRGB(96, 100, 112)
auto_hop_fullmoon_Toggle.Text = "OFF"
auto_hop_fullmoon_Toggle.AutoButtonColor = false
auto_hop_fullmoon_Toggle.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
auto_hop_fullmoon_Toggle.Font = Enum.Font.GothamBold
auto_hop_fullmoon_Toggle.Name = "auto_hop_fullmoon_Toggle"
auto_hop_fullmoon_Toggle.Position = UDim2.new(1, -67, 0.5, -10)
auto_hop_fullmoon_Toggle.TextSize = 10
auto_hop_fullmoon_Toggle.ZIndex = 6
auto_hop_fullmoon_Toggle.BorderSizePixel = 0
auto_hop_fullmoon_Toggle.Size = UDim2.fromOffset(58, 20)
auto_hop_fullmoon_Toggle.Parent = auto_hop_fullmoon
local UICorner23 = Instance.new("UICorner")
UICorner23.CornerRadius = UDim.new(0, 6)
UICorner23.Parent = auto_hop_fullmoon_Toggle
local UIStroke15 = Instance.new("UIStroke")
UIStroke15.Color = Color3.fromRGB(224, 226, 233)
UIStroke15.Transparency = 0.45
UIStroke15.Thickness = 1
UIStroke15.Parent = auto_hop_fullmoon_Toggle
auto_hop_fullmoon_Toggle.Text = "OFF"
auto_hop_fullmoon_Toggle.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
auto_hop_fullmoon_Toggle.TextColor3 = Color3.fromRGB(96, 100, 112)
UIStroke15.Color = Color3.fromRGB(224, 226, 233)

auto_hop_fullmoon_Toggle.MouseButton1Click:Connect(function()
	getgenv().Kaiv4AutoHopFullMoon = true
	-- isfile("meyyhub/kaiv4_settings.json") -> false
	-- isfolder("meyyhub") -> false
	makefolder("meyyhub")
	local json2 = HttpService:JSONEncode({ AutoHopFullMoon = true })
	writefile("meyyhub/kaiv4_settings.json", json2)
	auto_hop_fullmoon_Toggle.Text = "ON"
	auto_hop_fullmoon_Toggle.BackgroundColor3 = Color3.fromRGB(46, 176, 110)
	auto_hop_fullmoon_Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
	UIStroke15.Color = Color3.fromRGB(46, 176, 110)
end)

local auto_execute = Instance.new("Frame")
auto_execute.LayoutOrder = 2
auto_execute.BackgroundTransparency = 0.35
auto_execute.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
auto_execute.ZIndex = 4
auto_execute.BorderSizePixel = 0
auto_execute.Size = UDim2.new(1, 0, 0, 32)
auto_execute.Parent = SettingsPage
local UICorner24 = Instance.new("UICorner")
UICorner24.CornerRadius = UDim.new(0, 9)
UICorner24.Parent = auto_execute
local UIStroke16 = Instance.new("UIStroke")
UIStroke16.Color = Color3.fromRGB(224, 226, 233)
UIStroke16.Transparency = 0.55
UIStroke16.Thickness = 1
UIStroke16.Parent = auto_execute
auto_execute.Name = "auto_execute"
local TextLabel22 = Instance.new("TextLabel")
TextLabel22.TextColor3 = Color3.fromRGB(146, 150, 162)
TextLabel22.Text = "Auto Execute"
TextLabel22.TextStrokeTransparency = 1
TextLabel22.Font = Enum.Font.GothamBold
TextLabel22.BackgroundTransparency = 1
TextLabel22.TextXAlignment = Enum.TextXAlignment.Left
TextLabel22.TextYAlignment = Enum.TextYAlignment.Center
TextLabel22.TextSize = 11
TextLabel22.ZIndex = 5
TextLabel22.Parent = auto_execute
TextLabel22.Size = UDim2.new(0.64, -10, 1, 0)
TextLabel22.Position = UDim2.fromOffset(9, 0)
local auto_execute_Toggle = Instance.new("TextButton")
auto_execute_Toggle.TextColor3 = Color3.fromRGB(96, 100, 112)
auto_execute_Toggle.Text = "OFF"
auto_execute_Toggle.AutoButtonColor = false
auto_execute_Toggle.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
auto_execute_Toggle.Font = Enum.Font.GothamBold
auto_execute_Toggle.Name = "auto_execute_Toggle"
auto_execute_Toggle.Position = UDim2.new(1, -67, 0.5, -10)
auto_execute_Toggle.TextSize = 10
auto_execute_Toggle.ZIndex = 6
auto_execute_Toggle.BorderSizePixel = 0
auto_execute_Toggle.Size = UDim2.fromOffset(58, 20)
auto_execute_Toggle.Parent = auto_execute
local UICorner25 = Instance.new("UICorner")
UICorner25.CornerRadius = UDim.new(0, 6)
UICorner25.Parent = auto_execute_Toggle
local UIStroke17 = Instance.new("UIStroke")
UIStroke17.Color = Color3.fromRGB(224, 226, 233)
UIStroke17.Transparency = 0.45
UIStroke17.Thickness = 1
UIStroke17.Parent = auto_execute_Toggle
auto_execute_Toggle.Text = "OFF"
auto_execute_Toggle.BackgroundColor3 = Color3.fromRGB(241, 242, 247)
auto_execute_Toggle.TextColor3 = Color3.fromRGB(96, 100, 112)
UIStroke17.Color = Color3.fromRGB(224, 226, 233)

auto_execute_Toggle.MouseButton1Click:Connect(function()
	getgenv().Kaiv4AutoExecute = true
	-- isfile("meyyhub/kaiv4_settings.json") -> false
	-- isfolder("meyyhub") -> false
	makefolder("meyyhub")
	local json3 = HttpService:JSONEncode({ AutoExecute = true })
	writefile("meyyhub/kaiv4_settings.json", json3)
	getgenv()._kaiv4TeleportHooked = true

	Players.LocalPlayer.OnTeleport:Connect(function()
		queue_on_teleport("getgenv().Kurinian = getgenv().Kurinian or {}; getgenv().Kurinian.ApiBaseUrl = \"https://kaiv4-auto.vercel.app/api\"; getgenv().Kurinian.Team = \"Marines\"; getgenv().Kurinian.AutoHopFullMoon = true; getgenv().Kurinian.AutoExecute = true; getgenv().Kurinian.Main = { Account = {}, Tier = 6, Gear = \"A-B-A\", Training = \"Bone\", Method = 1, TurnKey = \"default\" }; getgenv().Kurinian.Help = { Account = {}, Reset = true }; loadstring(game:HttpGet(\"https://raw.githubusercontent.com/Baorv123/kaiv4/refs/heads/main/kaiv4.lua\"))()")
	end)

	auto_execute_Toggle.Text = "ON"
	auto_execute_Toggle.BackgroundColor3 = Color3.fromRGB(46, 176, 110)
	auto_execute_Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
	UIStroke17.Color = Color3.fromRGB(46, 176, 110)
end)

Minimize.MouseButton1Click:Connect(function()
	Body.Visible = false
	Tabs.Visible = false
	Main.Size = UDim2.fromOffset(430, 70)
	Minimize.Text = "+"
end)

Close.MouseButton1Click:Connect(function()
	KaitunV4_OneClickUI:Destroy()
end)

StatusPage.Visible = true
InfoPage.Visible = false
SettingsPage.Visible = false

for _, item in ipairs({
	{ textButton = Tab_Status, r = 88, g = 86, b = 214, backgroundTransparency = 0.64, uiStroke = UIStroke5, transparency = 0.1, thickness = 1.3, frame = Jewel, r2 = 28, g2 = 30, b2 = 36, textLabel = TextLabel6, r3 = 28, g3 = 30, b3 = 36 },
	{ textButton = Tab_Info, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke6, transparency = 0.7, thickness = 1, frame = Jewel2, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel7, r3 = 96, g3 = 100, b3 = 112 },
	{ textButton = Tab_Settings, r = 241, g = 242, b = 247, backgroundTransparency = 0.26, uiStroke = UIStroke7, transparency = 0.7, thickness = 1, frame = Jewel3, r2 = 88, g2 = 86, b2 = 214, textLabel = TextLabel8, r3 = 96, g3 = 100, b3 = 112 },
}) do
	item.textButton.BackgroundColor3 = Color3.fromRGB(item.r, item.g, item.b)
	item.textButton.BackgroundTransparency = item.backgroundTransparency
	item.uiStroke.Transparency = item.transparency
	item.uiStroke.Thickness = item.thickness
	item.frame.BackgroundColor3 = Color3.fromRGB(item.r2, item.g2, item.b2)
	item.textLabel.TextColor3 = Color3.fromRGB(item.r3, item.g3, item.b3)
end

TextLabel2.Text = "Loading Kaitun..."
local tween12 = TweenService:Create(KaitunV4SplashBlur, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Size = 0 })
tween12:Play()
local tween13 = TweenService:Create(Frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
tween13:Play()
local tween14 = TweenService:Create(Frame2, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
tween14:Play()
local tween15 = TweenService:Create(UIStroke, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Transparency = 1 })
tween15:Play()
local tween16 = TweenService:Create(TextLabel, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 })
tween16:Play()
local tween17 = TweenService:Create(TextLabel2, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { TextTransparency = 1 })
tween17:Play()
local tween18 = TweenService:Create(Frame3, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
tween18:Play()
local tween19 = TweenService:Create(Frame4, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { BackgroundTransparency = 1 })
tween19:Play()

task.delay(0.4, function()
	KaitunV4SplashBlur:Destroy()
	KaitunV4Splash:Destroy()
end)

spawn(function()
	setfpscap(60)
end)

workspace:GetAttribute("MAP")
workspace:GetAttribute("MAP")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")
-- isfile("cachejobid.json") -> false
writefile("cachejobid.json", "{}")
-- isfile("meyyhub_cache.json") -> false
writefile("meyyhub_cache.json", "{}")
local contents = readfile("meyyhub_cache.json")
game.HttpService:JSONDecode(contents)
TextLabel12.Text = tostring("Unknown - " .. game.Players.LocalPlayer.Name)
TextLabel16.Text = tostring(game.Players.LocalPlayer.Name)
local json = game.HttpService:JSONEncode({ [game.JobId] = 1702547256 })
writefile("meyyhub_cache.json", json)
local Players = game:GetService("Players")
ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", "Marines")
local PlayerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
PlayerGui:FindFirstChild("ChooseTeam", true)
local PlayerGui2 = Players.LocalPlayer:WaitForChild("PlayerGui")
PlayerGui2:FindFirstChild("UIController", true)
task.wait(1)
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
-- isfile("noguchi/fruitdatas.json") -> false
-- isfolder("noguchi") -> false
makefolder("noguchi")
local response = game:HttpGet("https://raw.githubusercontent.com/noguchihyuga/bin/refs/heads/main/fruitdatas.json")
writefile("noguchi/fruitdatas.json", response)
local children2 = Players.LocalPlayer.PlayerGui:GetChildren()

for k, v2 in pairs(children2) do
	v2:FindFirstChild("ChooseTeam")
end

wait()
Players.LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen")
wait()
-- [envlog] the statements above repeat forever (loop)
