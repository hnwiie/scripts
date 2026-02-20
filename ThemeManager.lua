local ThemeManager = {}

ThemeManager.Decorations = {
	["LeftWing"] = {
		AssetId = "rbxassetid://128923622323769",
		Position = UDim2.new(0, -150, 0.5, -75),
		Size = UDim2.new(0, 150, 0, 150),
		Transparency = 0.4,
		Rotation = 0,
		ZIndex = -1
	},
	["RightWing"] = {
		AssetId = "rbxassetid://0",
		Position = UDim2.new(1, 0, 0.5, -75),
		Size = UDim2.new(0, 150, 0, 150),
		Transparency = 0.4,
		Rotation = 0,
		ZIndex = -1
	}
}

ThemeManager.Themes = {
	["Violet"] = {
		MainColor = Color3.fromRGB(70, 50, 120),
		SelectionColor = Color3.fromRGB(150, 100, 255),
		GlowColor = Color3.fromRGB(180, 100, 255),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(85, 60, 140),
		GradientEnd = Color3.fromRGB(50, 30, 90),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		CustomDecorations = ThemeManager.Decorations
	},
	["Smoke"] = {
		MainColor = Color3.fromRGB(45, 50, 55),
		SelectionColor = Color3.fromRGB(200, 200, 200),
		GlowColor = Color3.fromRGB(220, 220, 220),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(55, 60, 65),
		GradientEnd = Color3.fromRGB(30, 35, 40),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		CustomDecorations = {}
	},
	["Scarlet"] = {
		MainColor = Color3.fromRGB(120, 30, 40),
		SelectionColor = Color3.fromRGB(255, 80, 80),
		GlowColor = Color3.fromRGB(255, 60, 60),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(140, 40, 50),
		GradientEnd = Color3.fromRGB(90, 20, 30),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		CustomDecorations = {}
	},
	["Aqua"] = {
		MainColor = Color3.fromRGB(45, 85, 100),
		SelectionColor = Color3.fromRGB(100, 200, 255),
		GlowColor = Color3.fromRGB(80, 220, 255),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(55, 105, 120),
		GradientEnd = Color3.fromRGB(30, 65, 80),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		CustomDecorations = {}
	},
	["Lemon"] = {
		MainColor = Color3.fromRGB(130, 120, 40),
		SelectionColor = Color3.fromRGB(255, 235, 100),
		GlowColor = Color3.fromRGB(255, 245, 80),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(150, 140, 50),
		GradientEnd = Color3.fromRGB(100, 90, 30),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		CustomDecorations = {}
	},
	["Light"] = {
		MainColor = Color3.fromRGB(210, 210, 210),
		SelectionColor = Color3.fromRGB(100, 100, 100),
		GlowColor = Color3.fromRGB(80, 80, 80),
		BoundaryColor = Color3.fromRGB(0, 0, 0),
		BoundaryTransparency = 0.8,
		Transparency = 0.15,
		GradientStart = Color3.fromRGB(220, 225, 230),
		GradientEnd = Color3.fromRGB(180, 185, 190),
		TextColor = Color3.fromRGB(20, 20, 20),
		DescTextColor = Color3.fromRGB(40, 40, 40),
		ClipboardIcon = "rbxassetid://75034952969786",
		CustomDecorations = {}
	},
	["Rose"] = {
		MainColor = Color3.fromRGB(120, 50, 80),
		SelectionColor = Color3.fromRGB(255, 120, 180),
		GlowColor = Color3.fromRGB(255, 100, 160),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(140, 60, 95),
		GradientEnd = Color3.fromRGB(90, 35, 60),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		CustomDecorations = {}
	},
	["Custom"] = {
		MainColor = Color3.fromRGB(40, 45, 50),
		SelectionColor = Color3.fromRGB(200, 200, 200),
		GlowColor = Color3.fromRGB(255, 255, 255),
		BoundaryColor = Color3.fromRGB(255, 255, 255),
		BoundaryTransparency = 0.8,
		Transparency = 0.3,
		GradientStart = Color3.fromRGB(50, 55, 60),
		GradientEnd = Color3.fromRGB(25, 30, 35),
		TextColor = Color3.fromRGB(255, 255, 255),
		DescTextColor = Color3.fromRGB(230, 240, 245),
		ClipboardIcon = "rbxassetid://106330002535278",
		AssetId = "rbxassetid://86981028005920",
		CustomDecorations = {}
	}
}

ThemeManager.CurrentTheme = "Smoke"
ThemeManager.OverlayInstance = nil
ThemeManager.ImageInstance = nil
ThemeManager.RegisteredContainers = {}
ThemeManager.RegisteredTabs = {}

function ThemeManager:GetTheme(name)
	return self.Themes[name or self.CurrentTheme] or self.Themes["Smoke"]
end

function ThemeManager:GetContainerColor(theme)
	local r = math.clamp(theme.MainColor.R + 25/255, 0, 1)
	local g = math.clamp(theme.MainColor.G + 20/255, 0, 1)
	local b = math.clamp(theme.MainColor.B + 15/255, 0, 1)
	return Color3.new(r, g, b)
end

function ThemeManager:GetContainerStrokeColor(theme)
	local r = math.clamp(theme.SelectionColor.R * 0.6, 0, 1)
	local g = math.clamp(theme.SelectionColor.G * 0.78, 0, 1)
	local b = math.clamp(theme.SelectionColor.B * 0.86, 0, 1)
	return Color3.new(r, g, b)
end

function ThemeManager:RegisterContainer(itemFrame, stroke)
	table.insert(self.RegisteredContainers, {Frame = itemFrame, Stroke = stroke})
end

function ThemeManager:RegisterTab(tabButton)
	table.insert(self.RegisteredTabs, tabButton)
end

function ThemeManager:ApplyThemeImage(targetUI, assetId)
	if not self.ImageInstance then
		self.ImageInstance = Instance.new("ImageLabel")
		self.ImageInstance.Name = "ThemeImage"
		self.ImageInstance.Size = UDim2.new(1, 0, 1, 0)
		self.ImageInstance.BackgroundTransparency = 1
		self.ImageInstance.ScaleType = Enum.ScaleType.Tile
		self.ImageInstance.TileSize = UDim2.new(0, 450, 0, 300)
		self.ImageInstance.ZIndex = 0

		local Corner = Instance.new("UICorner")
		Corner.CornerRadius = UDim.new(0, 12)
		Corner.Parent = self.ImageInstance
	end

	self.ImageInstance.Image = assetId
	self.ImageInstance.Parent = targetUI
end

function ThemeManager:SetTheme(name, targetUI, customAssetId)
	local theme = self:GetTheme(name)
	self.CurrentTheme = name

	if targetUI and targetUI:IsA("Frame") then
		targetUI.BackgroundColor3 = theme.MainColor
		targetUI.BackgroundTransparency = theme.Transparency or 0.3

		local gradientBg = targetUI:FindFirstChild("GradientBackground")
		if gradientBg then
			local uiGradient = gradientBg:FindFirstChildOfClass("UIGradient")
			if uiGradient then
				uiGradient.Color = ColorSequence.new{
					ColorSequenceKeypoint.new(0, theme.GradientStart or theme.MainColor),
					ColorSequenceKeypoint.new(1, theme.GradientEnd or theme.MainColor)
				}
			end
		end

		local blurBg = targetUI:FindFirstChild("BlurBackground")
		if blurBg then
			blurBg.BackgroundColor3 = theme.MainColor
		end

		if name == "Custom" and customAssetId then
			theme.AssetId = customAssetId
			self:ApplyThemeImage(targetUI, customAssetId)
		elseif theme.AssetId and theme.AssetId ~= "" then
			self:ApplyThemeImage(targetUI, theme.AssetId)
		elseif self.ImageInstance then
			self.ImageInstance.Parent = nil
		end

		for _, child in ipairs(targetUI:GetDescendants()) do
			if child:IsA("ImageLabel") and ThemeManager.Decorations and ThemeManager.Decorations[child.Name] then
				local data = ThemeManager.Decorations[child.Name]
				child.ImageColor3 = data.Color or Color3.fromRGB(255, 255, 255)
				child.ImageTransparency = data.Transparency or 0.4
				child.Position = data.Position
				child.Size = data.Size
			end
		end

		-- Update control buttons (X, ▢, —)
		local controlButtons = targetUI:FindFirstChild("ControlButtons")
		if controlButtons then
			local closeBtn = controlButtons:FindFirstChild("CloseButton")
			local maxBtn = controlButtons:FindFirstChild("MaximizeButton")
			local minBtn = controlButtons:FindFirstChild("MinimizeButton")

			if closeBtn then closeBtn.TextColor3 = theme.TextColor end
			if maxBtn then maxBtn.TextColor3 = theme.TextColor end
			if minBtn then minBtn.TextColor3 = theme.TextColor end
		end
	end

	local containerColor = self:GetContainerColor(theme)
	local strokeColor = self:GetContainerStrokeColor(theme)
	local textColor = theme.TextColor or Color3.fromRGB(255, 255, 255)
	local descTextColor = theme.DescTextColor or Color3.fromRGB(230, 240, 245)

	for _, tabButton in ipairs(self.RegisteredTabs) do
		if tabButton and tabButton.Parent then
			tabButton.TextColor3 = textColor
		end
	end

	for _, entry in ipairs(self.RegisteredContainers) do
		if entry.Frame and entry.Frame.Parent then
			entry.Frame.BackgroundColor3 = containerColor
			entry.Stroke.Color = strokeColor

			for _, child in ipairs(entry.Frame:GetDescendants()) do
				if child:IsA("TextLabel") or child:IsA("TextButton") then
					if child.Name == "Title" then
						child.TextColor3 = textColor
					elseif child.Name == "Description" then
						child.TextColor3 = descTextColor
					elseif child.Name == "ValueLabel" then
						child.TextColor3 = textColor
					end
				elseif child:IsA("ImageLabel") and child.Name == "Arrow" then
					child.Image = theme.ClipboardIcon or "rbxassetid://106330002535278"
				end
			end
		end
	end
end

function ThemeManager:SetComponentColor(componentType, color, objects)
	local theme = self:GetTheme(self.CurrentTheme)

	if componentType == "Selection" then
		theme.SelectionColor = color
	elseif componentType == "Glow" then
		theme.GlowColor = color
	elseif componentType == "Boundary" then
		theme.BoundaryColor = color
	end

	for _, obj in ipairs(objects) do
		if obj:IsA("Frame") or obj:IsA("TextButton") then
			obj.BackgroundColor3 = color
		elseif obj:IsA("ImageLabel") and theme.CustomDecorations and theme.CustomDecorations[obj.Name] then
			obj.ImageColor3 = color
		end
	end
end

function ThemeManager:SetComponentTransparency(componentType, value, objects)
	local theme = self:GetTheme(self.CurrentTheme)

	if componentType == "Boundary" then
		theme.BoundaryTransparency = value
	end

	for _, obj in ipairs(objects) do
		if obj:IsA("Frame") then
			obj.BackgroundTransparency = value
		elseif obj:IsA("ImageLabel") and theme.CustomDecorations and theme.CustomDecorations[obj.Name] then
			obj.ImageTransparency = value
		end
	end
end

function ThemeManager:SetTransparency(value, targetUI)
	local theme = self:GetTheme(self.CurrentTheme)
	theme.Transparency = value
	if targetUI and targetUI:IsA("Frame") then
		targetUI.BackgroundTransparency = value

		local blurBg = targetUI:FindFirstChild("BlurBackground")
		if blurBg then
			blurBg.BackgroundTransparency = math.clamp(value - 0.05, 0, 1)
		end
	end
end

function ThemeManager:SetAcrylic(enabled, targetScreenGui)
	if enabled and targetScreenGui then
		if not self.OverlayInstance then
			self.OverlayInstance = Instance.new("Frame")
			self.OverlayInstance.Name = "AcrylicOverlay"
			self.OverlayInstance.Size = UDim2.new(1, 0, 1, 0)
			self.OverlayInstance.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
			self.OverlayInstance.BackgroundTransparency = 0.95
			self.OverlayInstance.ZIndex = -3
			self.OverlayInstance.Parent = targetScreenGui:FindFirstChild("MainFrame") or targetScreenGui

			local Corner = Instance.new("UICorner")
			Corner.CornerRadius = UDim.new(0, 12)
			Corner.Parent = self.OverlayInstance
		end
	else
		if self.OverlayInstance then
			self.OverlayInstance:Destroy()
			self.OverlayInstance = nil
		end
	end
end

return ThemeManager