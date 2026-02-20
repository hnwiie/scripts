local IconManager = {}

IconManager.Library = {
	["Target"] = "rbxassetid://84777077371260",
	["Settings"] = "rbxassetid://89020421332967",
	["Search"] = "rbxassetid://135563726375633",
	["Movement"] = "rbxassetid://86414985319167",
	["Humans"] = "rbxassetid://85662340822148",
	["Human"] = "rbxassetid://78358487489031",
	["Home"] = "rbxassetid://128011969544869",
	["Eyes"] = "rbxassetid://88863838832470",
	["Combat"] = "rbxassetid://89142852512934"
}

IconManager.CustomIcons = {}
IconManager.DefaultIconColor = Color3.fromRGB(255, 255, 255)

function IconManager:AddCustomIcon(name, assetId)
	IconManager.CustomIcons[name] = assetId
end

function IconManager:GetIcon(name)
	return IconManager.CustomIcons[name] or IconManager.Library[name] or ""
end

function IconManager:SetIconColor(color, iconObjects)
	self.DefaultIconColor = color
	for _, icon in ipairs(iconObjects) do
		if icon:IsA("ImageLabel") or icon:IsA("ImageButton") then
			icon.ImageColor3 = color
		end
	end
end

return IconManager