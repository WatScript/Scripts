local Players = game:GetService("\080\108\097\121\101\114\115")
local StarterGui = game:GetService("\083\116\097\114\116\101\114\071\117\105")
local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101")
local RunService = game:GetService("\082\117\110\083\101\114\118\105\099\101")
local MarketplaceService = game:GetService("\077\097\114\107\101\116\112\108\097\099\101\083\101\114\118\105\099\101")

local HUB_NAME = "\087\097\116\072\085\066"
local VERSION = "\118\049\046\048"

local SCRIPTS_BY_PLACE_ID = {
	[84882418635353] = {
		Name = "\077\097\108\097\109\032\083\097\109\097\032\065\121\097\109",
		Url = "\104\116\116\112\115\058\047\047\114\097\119\046\103\105\116\104\117\098\117\115\101\114\099\111\110\116\101\110\116\046\099\111\109\047\087\097\116\083\099\114\105\112\116\047\083\099\114\105\112\116\115\047\114\101\102\115\047\104\101\097\100\115\047\109\097\105\110\047\077\097\108\097\109\083\097\109\097\082\101\109\098\111\046\108\117\097",
	},
	[72594159905471] = {
		Name = "\077\097\108\097\109\032\083\097\109\097\032\065\121\097\109\032\045\032\067\104\097\112\116\101\114\032\050",
		Url = "\104\116\116\112\115\058\047\047\114\097\119\046\103\105\116\104\117\098\117\115\101\114\099\111\110\116\101\110\116\046\099\111\109\047\087\097\116\083\099\114\105\112\116\047\083\099\114\105\112\116\115\047\114\101\102\115\047\104\101\097\100\115\047\109\097\105\110\047\077\097\108\097\109\083\097\109\097\082\101\109\098\111\067\104\050\046\108\117\097",
	},
	[99066225512279] = {
		Name = "\078\097\109\101\032\084\104\101\109\032\065\108\108",
		Url = "\104\116\116\112\115\058\047\047\114\097\119\046\103\105\116\104\117\098\117\115\101\114\099\111\110\116\101\110\116\046\099\111\109\047\087\097\116\083\099\114\105\112\116\047\083\099\114\105\112\116\115\047\114\101\102\115\047\104\101\097\100\115\047\109\097\105\110\047\083\101\098\117\116\107\097\110\083\101\109\117\097\078\097\109\097\046\108\117\097",
	},
	[101051454784523] = {
		Name = "\077\097\108\097\109\032\083\097\109\097\032\078\101\110\101\107",
		Url = "\104\116\116\112\115\058\047\047\114\097\119\046\103\105\116\104\117\098\117\115\101\114\099\111\110\116\101\110\116\046\099\111\109\047\087\097\116\083\099\114\105\112\116\047\083\099\114\105\112\116\115\047\114\101\102\115\047\104\101\097\100\115\047\109\097\105\110\047\077\097\108\097\109\083\097\109\097\078\101\110\101\107\046\108\117\097",
	},
	[136323989029623] = {
		Name = "\077\097\108\097\109\032\083\097\109\097\032\075\101\109\098\097\114",
		Url = "\104\116\116\112\115\058\047\047\114\097\119\046\103\105\116\104\117\098\117\115\101\114\099\111\110\116\101\110\116\046\099\111\109\047\087\097\116\083\099\114\105\112\116\047\083\099\114\105\112\116\115\047\114\101\102\115\047\104\101\097\100\115\047\109\097\105\110\047\077\097\108\097\109\083\097\109\097\075\101\109\098\097\114\046\108\117\097",
	},
}

-- Letakkan PlaceId lobby di sini (pastikan PlaceId yang sama tidak berada di SCRIPTS_BY_PLACE_ID)
local LOBBY_MESSAGES_BY_PLACE_ID = {
	[120078531045807] = {
		Status = "\076\111\098\098\121",
		Color = "\035\070\070\068\052\051\066",
		Message = "\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\083\105\108\097\107\097\110\032\109\097\115\117\107\032\107\101\032\098\117\115\032\100\097\104\117\108\117\032\117\110\116\117\107\032\109\101\109\117\108\097\107\097\110\110\121\097\046\060\047\102\111\110\116\062",
	},
	[91246277860636] = {
		Status = "\076\111\098\098\121",
		Color = "\035\070\070\068\052\051\066",
		Message = "\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\083\105\108\097\107\097\110\032\109\097\115\117\107\032\107\101\032\098\117\115\032\100\097\104\117\108\117\032\117\110\116\117\107\032\109\101\109\117\108\097\107\097\110\110\121\097\046\060\047\102\111\110\116\062",
	},
	[95525762235977] = {
		Status = "\076\111\098\098\121",
		Color = "\035\070\070\068\052\051\066",
		Message = "\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\083\105\108\097\107\097\110\032\109\097\115\117\107\032\107\101\032\098\117\115\032\100\097\104\117\108\117\032\117\110\116\117\107\032\109\101\109\117\108\097\107\097\110\110\121\097\046\060\047\102\111\110\116\062",
	},
}

local function getCurrentGameName(placeId)
	local ok, info = pcall(function()
		return MarketplaceService:GetProductInfoAsync(placeId, Enum.InfoType.Asset)
	end)

	if ok and info and type(info.Name) == "\115\116\114\105\110\103" and info.Name ~= "" then
		return info.Name
	end

	if game.Name and game.Name ~= "" and game.Name ~= "\082\111\098\108\111\120" then
		return game.Name
	end

	return "\080\108\097\099\101\032" .. tostring(placeId)
end

local function getParentGui()
	local localPlayer = Players.LocalPlayer
	if localPlayer then
		local playerGui = localPlayer:FindFirstChildOfClass("\080\108\097\121\101\114\071\117\105")
		if playerGui then
			return playerGui
		end
	end

	local coreOk, coreGui = pcall(function()
		return game:GetService("\067\111\114\101\071\117\105")
	end)
	if coreOk and coreGui then
		return coreGui
	end

	return nil
end

local function showCustomNotify(statusLabel, statusColorHex, bodyRichText, duration)
	local parentGui = getParentGui()
	if not parentGui then
		pcall(function()
			StarterGui:SetCore("\083\101\110\100\078\111\116\105\102\105\099\097\116\105\111\110", {
				Title = HUB_NAME .. "\032\124\032" .. statusLabel,
				Text = bodyRichText:gsub("\060\091\094\062\093\043\062", ""),
				Duration = duration or 3,
			})
		end)
		return
	end

	local oldGui = parentGui:FindFirstChild("\087\097\116\072\085\066\095\067\117\115\116\111\109\078\111\116\105\102\121")
	if oldGui then
		oldGui:Destroy()
	end

	local cardWidth = 310
	local cardHeight = 64
	local topMargin = 14
	local rightMargin = 14

	local screenGui = Instance.new("\083\099\114\101\101\110\071\117\105")
	screenGui.Name = "\087\097\116\072\085\066\095\067\117\115\116\111\109\078\111\116\105\102\121"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.DisplayOrder = 999999
	screenGui.Parent = parentGui

	local card = Instance.new("\070\114\097\109\101")
	card.Name = "\067\097\114\100"
	card.AnchorPoint = Vector2.new(1, 0)
	card.Position = UDim2.new(1, cardWidth + 30, 0, topMargin)
	card.Size = UDim2.new(0, cardWidth, 0, cardHeight)
	card.BackgroundColor3 = Color3.fromRGB(16, 18, 24)
	card.BackgroundTransparency = 0.14
	card.BorderSizePixel = 0
	card.Parent = screenGui

	local corner = Instance.new("\085\073\067\111\114\110\101\114")
	corner.CornerRadius = UDim.new(0, 9)
	corner.Parent = card

	local stroke = Instance.new("\085\073\083\116\114\111\107\101")
	stroke.Thickness = 1.8
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.Parent = card

	local rainbowGrad = Instance.new("\085\073\071\114\097\100\105\101\110\116")
	rainbowGrad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 65, 65)),
		ColorSequenceKeypoint.new(0.20, Color3.fromRGB(255, 190, 40)),
		ColorSequenceKeypoint.new(0.40, Color3.fromRGB(70, 235, 110)),
		ColorSequenceKeypoint.new(0.60, Color3.fromRGB(55, 185, 255)),
		ColorSequenceKeypoint.new(0.80, Color3.fromRGB(175, 85, 255)),
		ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 65, 65)),
	})
	rainbowGrad.Parent = stroke

	local titleLabel = Instance.new("\084\101\120\116\076\097\098\101\108")
	titleLabel.BackgroundTransparency = 1
	titleLabel.Position = UDim2.new(0, 10, 0, 6)
	titleLabel.Size = UDim2.new(1, -20, 0, 18)
	titleLabel.Font = Enum.Font.GothamBold
	titleLabel.TextSize = 13
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.RichText = true
	titleLabel.Text = string.format(
		"\060\102\111\110\116\032\099\111\108\111\114\061\034\035\050\069\067\067\055\049\034\062\087\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\097\116\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\056\067\049\065\034\062\072\085\066\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\032\124\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\037\115\034\062\037\115\060\047\102\111\110\116\062",
		statusColorHex,
		statusLabel
	)
	titleLabel.Parent = card

	local descLabel = Instance.new("\084\101\120\116\076\097\098\101\108")
	descLabel.BackgroundTransparency = 1
	descLabel.Position = UDim2.new(0, 10, 0, 25)
	descLabel.Size = UDim2.new(1, -20, 1, -30)
	descLabel.Font = Enum.Font.Gotham
	descLabel.TextSize = 12
	descLabel.TextWrapped = true
	descLabel.TextXAlignment = Enum.TextXAlignment.Left
	descLabel.TextYAlignment = Enum.TextYAlignment.Top
	descLabel.RichText = true
	descLabel.Text = bodyRichText
	descLabel.Parent = card

	local rotConn
	rotConn = RunService.RenderStepped:Connect(function(dt)
		if not screenGui.Parent then
			if rotConn then
				rotConn:Disconnect()
			end
			return
		end
		rainbowGrad.Rotation = (rainbowGrad.Rotation + dt * 120) % 360
	end)

	local slideIn = TweenService:Create(
		card,
		TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.new(1, -rightMargin, 0, topMargin) }
	)
	slideIn:Play()

	task.delay(duration or 3, function()
		if rotConn then
			rotConn:Disconnect()
		end
		if not card or not card.Parent then
			return
		end
		local slideOut = TweenService:Create(
			card,
			TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
			{ Position = UDim2.new(1, cardWidth + 30, 0, topMargin) }
		)
		slideOut:Play()
		slideOut.Completed:Connect(function()
			if screenGui and screenGui.Parent then
				screenGui:Destroy()
			end
		end)
	end)
end

local placeId = game.PlaceId
local entry = SCRIPTS_BY_PLACE_ID[placeId]
local lobbyInfo = LOBBY_MESSAGES_BY_PLACE_ID[placeId]
local playerName = Players.LocalPlayer and Players.LocalPlayer.Name or "\080\108\097\121\101\114"

print(string.format("\091\037\115\032\037\115\093\032\077\101\109\101\114\105\107\115\097\032\080\108\097\099\101\073\100\058\032\037\115\032\124\032\080\101\110\103\103\117\110\097\058\032\037\115", HUB_NAME, VERSION, tostring(placeId), playerName))

if entry then
	local supportMsg = string.format(
		"\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\077\097\112\032\100\105\115\111\107\111\110\103\033\032\083\099\114\105\112\116\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\068\052\051\066\034\062\037\115\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\032\115\101\100\097\110\103\032\100\105\109\117\097\116\107\097\110\046\046\046\060\047\102\111\110\116\062",
		entry.Name
	)
	showCustomNotify("\083\117\112\112\111\114\116", "\035\050\069\067\067\055\049", supportMsg, 2.8)

	local fetchOk, sourceCode = pcall(function()
		return game:HttpGet(entry.Url)
	end)

	if not fetchOk or type(sourceCode) ~= "\115\116\114\105\110\103" or sourceCode == "" then
		warn(string.format("\091\037\115\093\032\071\097\103\097\108\032\109\101\109\117\097\116\107\097\110\032\115\107\114\105\112\032\037\115\058\032\037\115", HUB_NAME, entry.Name, tostring(sourceCode)))
		local errMsg = string.format(
			"\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\071\097\103\097\108\032\109\101\109\117\097\116\107\097\110\032\115\099\114\105\112\116\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\068\052\051\066\034\062\037\115\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\046\060\047\102\111\110\116\062",
			entry.Name
		)
		showCustomNotify("\069\114\114\111\114", "\035\070\070\051\066\051\048", errMsg, 3.5)
		return
	end

	local fn, compileErr = loadstring(sourceCode)
	if not fn then
		warn(string.format("\091\037\115\093\032\082\097\108\097\116\032\115\105\110\116\097\107\115\032\112\097\100\097\032\037\115\058\032\037\115", HUB_NAME, entry.Name, tostring(compileErr)))
		local synMsg = string.format(
			"\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\082\097\108\097\116\032\115\105\110\116\097\107\115\032\112\097\100\097\032\115\099\114\105\112\116\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\068\052\051\066\034\062\037\115\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\046\060\047\102\111\110\116\062",
			entry.Name
		)
		showCustomNotify("\083\121\110\116\097\120\032\069\114\114\111\114", "\035\070\070\051\066\051\048", synMsg, 3.5)
		return
	end

	local runOk, runErr = pcall(fn)
	if not runOk then
		warn(string.format("\091\037\115\093\032\082\097\108\097\116\032\115\101\109\097\115\097\032\109\101\110\106\097\108\097\110\107\097\110\032\037\115\058\032\037\115", HUB_NAME, entry.Name, tostring(runErr)))
		local runMsg = string.format(
			"\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\082\097\108\097\116\032\115\101\109\097\115\097\032\109\101\110\106\097\108\097\110\107\097\110\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\068\052\051\066\034\062\037\115\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\046\060\047\102\111\110\116\062",
			entry.Name
		)
		showCustomNotify("\082\117\110\116\105\109\101\032\069\114\114\111\114", "\035\070\070\051\066\051\048", runMsg, 3.5)
	end
elseif lobbyInfo then
	showCustomNotify(lobbyInfo.Status, lobbyInfo.Color, lobbyInfo.Message, 4)
	return
else
	local currentGameName = getCurrentGameName(placeId)
	warn(string.format("\091\037\115\093\032\077\097\112\032\116\105\100\097\107\032\100\105\115\111\107\111\110\103\058\032\037\115\032\040\080\108\097\099\101\073\100\058\032\037\115\041", HUB_NAME, currentGameName, tostring(placeId)))

	local msg = string.format(
		"\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\077\097\097\102\044\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\050\069\067\067\055\049\034\062\087\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\097\116\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\056\067\049\065\034\062\072\085\066\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\032\098\101\108\117\109\032\098\117\097\116\032\115\099\114\105\112\116\032\117\110\116\117\107\032\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\068\052\051\066\034\062\037\115\060\047\102\111\110\116\062\060\102\111\110\116\032\099\111\108\111\114\061\034\035\070\070\070\070\070\070\034\062\046\060\047\102\111\110\116\062",
		currentGameName
	)

	showCustomNotify("\085\110\115\117\112\112\111\114\116\101\100", "\035\070\070\051\066\051\048", msg, 3.5)
	return
end