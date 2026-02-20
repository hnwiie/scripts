local TabManager = {}
local TweenService = game:GetService("TweenService")
local IconManager = require(script.Parent:WaitForChild("IconManager"))
local ThemeManager = require(script.Parent:WaitForChild("ThemeManager"))

function TabManager:Init(mainFrame)
	local self = setmetatable({}, {__index = TabManager})
	local theme = ThemeManager:GetTheme()

	self.MainFrame = mainFrame
	self.Tabs = {}
	self.Containers = {}
	self.CurrentTab = nil

	local Sidebar = Instance.new("Frame")
	Sidebar.Name = "Sidebar"
	Sidebar.Parent = self.MainFrame
	Sidebar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Sidebar.BackgroundTransparency = 1
	Sidebar.Position = UDim2.new(0, 15, 0, 45)
	Sidebar.Size = UDim2.new(0, 110, 1, -60)
	Sidebar.ZIndex = 2

	local Layout = Instance.new("UIListLayout")
	Layout.Parent = Sidebar
	Layout.Padding = UDim.new(0, 8)
	Layout.SortOrder = Enum.SortOrder.LayoutOrder

	local SelectionBar = Instance.new("Frame")
	SelectionBar.Name = "SelectionBar"
	SelectionBar.Parent = self.MainFrame
	SelectionBar.BackgroundColor3 = theme.SelectionColor
	SelectionBar.BorderSizePixel = 0
	SelectionBar.Size = UDim2.new(0, 2, 0, 15)
	SelectionBar.Position = UDim2.new(0, 8, 0, 45)
	SelectionBar.ZIndex = 10
	SelectionBar.Visible = true

	local BarCorner = Instance.new("UICorner")
	BarCorner.CornerRadius = UDim.new(1, 0)
	BarCorner.Parent = SelectionBar

	local BoundaryLine = Instance.new("Frame")
	BoundaryLine.Name = "BoundaryLine"
	BoundaryLine.Parent = self.MainFrame
	BoundaryLine.BackgroundColor3 = theme.BoundaryColor
	BoundaryLine.BackgroundTransparency = theme.BoundaryTransparency
	BoundaryLine.BorderSizePixel = 0
	BoundaryLine.Position = UDim2.new(0, 135, 0, 45)
	BoundaryLine.Size = UDim2.new(0, 1, 1, -60)
	BoundaryLine.ZIndex = 1

	local ContainerHolder = Instance.new("Frame")
	ContainerHolder.Name = "ContainerHolder"
	ContainerHolder.Parent = self.MainFrame
	ContainerHolder.BackgroundTransparency = 1
	ContainerHolder.Position = UDim2.new(0, 140, 0, 45)
	ContainerHolder.Size = UDim2.new(1, -155, 1, -60)
	ContainerHolder.ClipsDescendants = true

	self.Sidebar = Sidebar
	self.SelectionBar = SelectionBar
	self.BoundaryLine = BoundaryLine
	self.ContainerHolder = ContainerHolder
	return self
end

function TabManager:CreateTab(name, iconName, layoutOrder)
	local TabButton = Instance.new("TextButton")
	local theme = ThemeManager:GetTheme()

	TabButton.Name = name .. "Tab"
	TabButton.Parent = self.Sidebar
	TabButton.BackgroundTransparency = 1
	TabButton.BorderSizePixel = 0
	TabButton.Size = UDim2.new(1, 0, 0, 25)
	TabButton.Font = Enum.Font.Gotham
	TabButton.Text = name
	TabButton.TextColor3 = theme.TextColor or Color3.fromRGB(255, 255, 255)
	TabButton.TextSize = 13
	TabButton.LayoutOrder = layoutOrder
	TabButton.TextXAlignment = Enum.TextXAlignment.Left
	TabButton.ZIndex = 5

	local Padding = Instance.new("UIPadding")
	Padding.PaddingLeft = UDim.new(0, 35)
	Padding.Parent = TabButton

	local IconImg = Instance.new("ImageLabel")
	IconImg.Name = "Icon"
	IconImg.Parent = TabButton
	IconImg.AnchorPoint = Vector2.new(0.5, 0.5)
	IconImg.BackgroundTransparency = 1
	IconImg.Position = UDim2.new(0, -23, 0.5, 0)
	IconImg.Size = UDim2.new(0, 18, 0, 18)
	IconImg.Image = IconManager:GetIcon(iconName)
	IconImg.ImageColor3 = IconManager.DefaultIconColor
	IconImg.ZIndex = 6

	local GlowFrame = Instance.new("Frame")
	GlowFrame.Name = "Glow"
	GlowFrame.Parent = TabButton
	GlowFrame.BackgroundColor3 = theme.GlowColor
	GlowFrame.BackgroundTransparency = 1
	GlowFrame.BorderSizePixel = 0
	GlowFrame.Size = UDim2.new(1, 40, 1, 0)
	GlowFrame.Position = UDim2.new(0, -35, 0, 0)
	GlowFrame.ZIndex = 4

	local GlowCorner = Instance.new("UICorner")
	GlowCorner.CornerRadius = UDim.new(0, 4)
	GlowCorner.Parent = GlowFrame

	local Container = Instance.new("ScrollingFrame")
	Container.Name = name .. "Container"
	Container.Parent = self.ContainerHolder
	Container.BackgroundTransparency = 1
	Container.BorderSizePixel = 0
	Container.Size = UDim2.new(1, 0, 1, 0)
	Container.Visible = false
	Container.ScrollBarThickness = 4
	Container.ScrollBarImageColor3 = self.SelectionBar.BackgroundColor3
	Container.CanvasSize = UDim2.new(0, 0, 0, 0)
	Container.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Container.ScrollingDirection = Enum.ScrollingDirection.Y

	self.SelectionBar:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
		Container.ScrollBarImageColor3 = self.SelectionBar.BackgroundColor3
	end)

	local ContainerLayout = Instance.new("UIListLayout")
	ContainerLayout.Parent = Container
	ContainerLayout.Padding = UDim.new(0, 6)
	ContainerLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local ContainerPadding = Instance.new("UIPadding")
	ContainerPadding.PaddingLeft = UDim.new(0, 2)
	ContainerPadding.PaddingRight = UDim.new(0, 8)
	ContainerPadding.PaddingTop = UDim.new(0, 4)
	ContainerPadding.PaddingBottom = UDim.new(0, 5)
	ContainerPadding.Parent = Container

	self.Containers[TabButton] = Container

	table.insert(self.Tabs, TabButton)
	ThemeManager:RegisterTab(TabButton)

	local function tweenGlow(transparency)
		TweenService:Create(GlowFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {BackgroundTransparency = transparency}):Play()
	end

	local function selectThisTab()
		if self.CurrentTab and self.CurrentTab ~= TabButton then
			local oldGlow = self.CurrentTab:FindFirstChild("Glow")
			if oldGlow then
				TweenService:Create(oldGlow, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {BackgroundTransparency = 1}):Play()
			end
			self.Containers[self.CurrentTab].Visible = false
		end

		self.CurrentTab = TabButton
		self.Containers[TabButton].Visible = true
		tweenGlow(0.85)

		local targetY = (TabButton.AbsolutePosition.Y - self.MainFrame.AbsolutePosition.Y) + (TabButton.AbsoluteSize.Y / 2) - (self.SelectionBar.Size.Y.Offset / 2)

		TweenService:Create(self.SelectionBar, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Position = UDim2.new(0, 8, 0, targetY)
		}):Play()
	end

	TabButton.MouseEnter:Connect(function()
		if self.CurrentTab ~= TabButton then
			tweenGlow(0.9)
		end
	end)

	TabButton.MouseLeave:Connect(function()
		if self.CurrentTab ~= TabButton then
			tweenGlow(1)
		end
	end)

	TabButton.MouseButton1Click:Connect(selectThisTab)

	if layoutOrder == 1 then
		task.spawn(function()
			repeat task.wait() until TabButton.AbsolutePosition.Y > 0
			selectThisTab()
		end)
	end

	return TabButton, Container
end

return TabManager