local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("CRMHub") then
	playerGui.CRMHub:Destroy()
end

local scriptRunning = true

-- PLAYER ESP
local espEnabled = false

-- SPEED
local speedEnabled = false
local currentSpeed = 50

-- SPIN
local spinEnabled = false
local SPIN_SPEED = 35
local guncelAci = 0

-- DEALER ESP
local dealerEspEnabled = false

-- ATM ESP
local atmEspEnabled = false

local greenColor = Color3.fromRGB(46, 204, 113)
local redColor = Color3.fromRGB(200, 50, 50)

-- ATM MAVİ RENGİ
local atmBlueColor = Color3.fromRGB(0, 170, 255)

--------------------------------------------------
-- CHARACTER
--------------------------------------------------

local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

player.CharacterAdded:Connect(function(newCharacter)

	character = newCharacter

	hrp = character:WaitForChild("HumanoidRootPart")
	humanoid = character:WaitForChild("Humanoid")

	guncelAci = 0

end)

--------------------------------------------------
-- GUI
--------------------------------------------------

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "CRMHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = playerGui

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"

-- ATM ESP eklendiği için aşağı doğru büyütüldü
MainFrame.Size = UDim2.new(0, 230, 0, 490)
MainFrame.Position = UDim2.new(0.5, -115, 0.5, -245)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

--------------------------------------------------
-- TITLE
--------------------------------------------------

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -45, 0, 35)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "CRM Hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

--------------------------------------------------
-- CLOSE BUTTON
--------------------------------------------------

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 28, 0, 28)
CloseButton.Position = UDim2.new(1, -33, 0, 4)
CloseButton.Text = "X"
CloseButton.BackgroundColor3 = redColor
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.SourceSansBold
CloseButton.TextSize = 16
CloseButton.BorderSizePixel = 0
CloseButton.Parent = MainFrame

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

--------------------------------------------------
-- BUTTON FUNCTION
--------------------------------------------------

local function createButton(text, position, size)

	local button = Instance.new("TextButton")

	button.Size = size
	button.Position = position
	button.Text = text
	button.BackgroundColor3 = redColor
	button.TextColor3 = Color3.fromRGB(255, 255, 255)
	button.Font = Enum.Font.SourceSansBold
	button.TextSize = 14
	button.BorderSizePixel = 0
	button.Parent = MainFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = button

	return button

end

--------------------------------------------------
-- PLAYER ESP
--------------------------------------------------

local ESPButton = createButton(
	"PLAYER ESP: OFF",
	UDim2.new(0, 15, 0, 45),
	UDim2.new(1, -30, 0, 40)
)

local function applyESP(char, pl)

	if not char or pl == player then
		return
	end

	local highlight = char:FindFirstChild("ESPHighlight")

	if not highlight then

		highlight = Instance.new("Highlight")
		highlight.Name = "ESPHighlight"
		highlight.Parent = char

		highlight.FillColor = Color3.fromRGB(255, 255, 255)
		highlight.FillTransparency = 0.5

		highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
		highlight.OutlineTransparency = 0

		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	end

	highlight.Enabled = espEnabled

	local head = char:FindFirstChild("Head")

	if not head then
		head = char:WaitForChild("Head", 5)
	end

	if head then

		local nameTag = head:FindFirstChild("ESPNameTag")

		if not nameTag then

			nameTag = Instance.new("BillboardGui")
			nameTag.Name = "ESPNameTag"
			nameTag.Size = UDim2.new(0, 200, 0, 50)
			nameTag.StudsOffset = Vector3.new(0, 2.5, 0)
			nameTag.AlwaysOnTop = true
			nameTag.Parent = head

			local textLabel = Instance.new("TextLabel")
			textLabel.Name = "NameLabel"
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.BackgroundTransparency = 1
			textLabel.Text = pl.Name
			textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
			textLabel.Font = Enum.Font.SourceSansBold
			textLabel.TextSize = 14
			textLabel.TextStrokeTransparency = 0.5
			textLabel.Parent = nameTag

		end

		nameTag.Enabled = espEnabled

	end

end

local function createESP(pl)

	if pl == player then
		return
	end

	if pl.Character then
		applyESP(pl.Character, pl)
	end

	pl.CharacterAdded:Connect(function(char)

		if not scriptRunning then
			return
		end

		task.wait(0.2)
		applyESP(char, pl)

	end)

end

for _, pl in ipairs(Players:GetPlayers()) do
	createESP(pl)
end

Players.PlayerAdded:Connect(createESP)

ESPButton.MouseButton1Click:Connect(function()

	espEnabled = not espEnabled

	if espEnabled then

		ESPButton.Text = "PLAYER ESP: ON"
		ESPButton.BackgroundColor3 = greenColor

	else

		ESPButton.Text = "PLAYER ESP: OFF"
		ESPButton.BackgroundColor3 = redColor

	end

	for _, pl in ipairs(Players:GetPlayers()) do

		if pl ~= player and pl.Character then

			local highlight =
				pl.Character:FindFirstChild("ESPHighlight")

			if highlight then
				highlight.Enabled = espEnabled
			end

			local head =
				pl.Character:FindFirstChild("Head")

			if head then

				local tag =
					head:FindFirstChild("ESPNameTag")

				if tag then
					tag.Enabled = espEnabled
				end

			end

		end

	end

end)

--------------------------------------------------
-- SPEED
--------------------------------------------------

local SpeedButton = createButton(
	"SPEED: OFF",
	UDim2.new(0, 15, 0, 95),
	UDim2.new(1, -30, 0, 40)
)

local SpeedInput = Instance.new("TextBox")
SpeedInput.Size = UDim2.new(1, -30, 0, 35)
SpeedInput.Position = UDim2.new(0, 15, 0, 145)
SpeedInput.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
SpeedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedInput.PlaceholderText = "Speed..."
SpeedInput.Text = tostring(currentSpeed)
SpeedInput.Font = Enum.Font.SourceSans
SpeedInput.TextSize = 14
SpeedInput.ClearTextOnFocus = false
SpeedInput.BorderSizePixel = 0
SpeedInput.Parent = MainFrame

local SpeedInputCorner = Instance.new("UICorner")
SpeedInputCorner.CornerRadius = UDim.new(0, 6)
SpeedInputCorner.Parent = SpeedInput

SpeedButton.MouseButton1Click:Connect(function()

	speedEnabled = not speedEnabled

	if speedEnabled then

		SpeedButton.Text = "SPEED: ON"
		SpeedButton.BackgroundColor3 = greenColor

	else

		SpeedButton.Text = "SPEED: OFF"
		SpeedButton.BackgroundColor3 = redColor

	end

end)

SpeedInput.FocusLost:Connect(function()

	local numericValue = tonumber(SpeedInput.Text)

	if numericValue then

		currentSpeed = numericValue

	else

		SpeedInput.Text = tostring(currentSpeed)

	end

end)

--------------------------------------------------
-- SPIN
--------------------------------------------------

local SpinButton = createButton(
	"SPIN: OFF",
	UDim2.new(0, 15, 0, 195),
	UDim2.new(1, -30, 0, 40)
)

local SpinSpeedFrame = Instance.new("Frame")
SpinSpeedFrame.Size = UDim2.new(1, -30, 0, 90)
SpinSpeedFrame.Position = UDim2.new(0, 15, 0, 245)
SpinSpeedFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SpinSpeedFrame.BorderSizePixel = 0
SpinSpeedFrame.Parent = MainFrame

local SpinSpeedCorner = Instance.new("UICorner")
SpinSpeedCorner.CornerRadius = UDim.new(0, 6)
SpinSpeedCorner.Parent = SpinSpeedFrame

local SpinSpeedTitle = Instance.new("TextLabel")
SpinSpeedTitle.Size = UDim2.new(1, 0, 0, 25)
SpinSpeedTitle.Position = UDim2.new(0, 0, 0, 3)
SpinSpeedTitle.BackgroundTransparency = 1
SpinSpeedTitle.Text = "SPIN SPEED"
SpinSpeedTitle.TextColor3 = Color3.fromRGB(200, 200, 200)
SpinSpeedTitle.Font = Enum.Font.SourceSansBold
SpinSpeedTitle.TextSize = 13
SpinSpeedTitle.Parent = SpinSpeedFrame

local SpinSpeedValue = Instance.new("TextLabel")
SpinSpeedValue.Size = UDim2.new(0, 70, 0, 30)
SpinSpeedValue.Position = UDim2.new(0.5, -35, 0, 27)
SpinSpeedValue.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
SpinSpeedValue.Text = tostring(SPIN_SPEED)
SpinSpeedValue.TextColor3 = Color3.fromRGB(255, 255, 255)
SpinSpeedValue.Font = Enum.Font.SourceSansBold
SpinSpeedValue.TextSize = 14
SpinSpeedValue.BorderSizePixel = 0
SpinSpeedValue.Parent = SpinSpeedFrame

local SpinValueCorner = Instance.new("UICorner")
SpinValueCorner.CornerRadius = UDim.new(0, 5)
SpinValueCorner.Parent = SpinSpeedValue

local SpinDownButton = Instance.new("TextButton")
SpinDownButton.Size = UDim2.new(0, 55, 0, 30)
SpinDownButton.Position = UDim2.new(0, 10, 0, 27)
SpinDownButton.Text = "-"
SpinDownButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
SpinDownButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpinDownButton.Font = Enum.Font.SourceSansBold
SpinDownButton.TextSize = 18
SpinDownButton.BorderSizePixel = 0
SpinDownButton.Parent = SpinSpeedFrame

local SpinDownCorner = Instance.new("UICorner")
SpinDownCorner.CornerRadius = UDim.new(0, 5)
SpinDownCorner.Parent = SpinDownButton

local SpinUpButton = Instance.new("TextButton")
SpinUpButton.Size = UDim2.new(0, 55, 0, 30)
SpinUpButton.Position = UDim2.new(1, -65, 0, 27)
SpinUpButton.Text = "+"
SpinUpButton.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
SpinUpButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpinUpButton.Font = Enum.Font.SourceSansBold
SpinUpButton.TextSize = 18
SpinUpButton.BorderSizePixel = 0
SpinUpButton.Parent = SpinSpeedFrame

local SpinUpCorner = Instance.new("UICorner")
SpinUpCorner.CornerRadius = UDim.new(0, 5)
SpinUpCorner.Parent = SpinUpButton

SpinButton.MouseButton1Click:Connect(function()

	spinEnabled = not spinEnabled

	local hum = character and character:FindFirstChildOfClass("Humanoid")

	if spinEnabled then

		SpinButton.Text = "SPIN: ON"
		SpinButton.BackgroundColor3 = greenColor

	else

		SpinButton.Text = "SPIN: OFF"
		SpinButton.BackgroundColor3 = redColor

		if hum then
			hum.AutoRotate = true
		end

	end

end)

SpinDownButton.MouseButton1Click:Connect(function()

	if SPIN_SPEED > 5 then

		SPIN_SPEED = SPIN_SPEED - 5
		SpinSpeedValue.Text = tostring(SPIN_SPEED)

	end

end)

SpinUpButton.MouseButton1Click:Connect(function()

	SPIN_SPEED = SPIN_SPEED + 5
	SpinSpeedValue.Text = tostring(SPIN_SPEED)

end)

--------------------------------------------------
-- DEALER ESP
--------------------------------------------------

local DealerESPButton = createButton(
	"DEALER ESP: OFF",
	UDim2.new(0, 15, 0, 350),
	UDim2.new(1, -30, 0, 40)
)

local dealerGreenColor = Color3.fromRGB(46, 204, 113)

local function applyDealerESP(npc)

	if not npc or not npc:IsA("Model") then
		return
	end

	if not (npc.Name:find("Dealer") or npc.Name:find("Seller")) then
		return
	end

	local highlight = npc:FindFirstChild("DealerHighlight")

	if not highlight then

		highlight = Instance.new("Highlight")
		highlight.Name = "DealerHighlight"
		highlight.Parent = npc

		highlight.FillColor = dealerGreenColor
		highlight.FillTransparency = 0.5

		highlight.OutlineColor = dealerGreenColor
		highlight.OutlineTransparency = 0

		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	end

	highlight.Enabled = dealerEspEnabled

end

local function getDealers()

	local dealers = {}

	for _, obj in ipairs(Workspace:GetDescendants()) do

		if obj:IsA("Model") and
			(obj.Name:find("Dealer") or obj.Name:find("Seller")) then

			table.insert(dealers, obj)

		end

	end

	return dealers

end

local function updateDealerESP()

	for _, npc in ipairs(getDealers()) do
		applyDealerESP(npc)
	end

end

Workspace.DescendantAdded:Connect(function(descendant)

	if not scriptRunning then
		return
	end

	if descendant:IsA("Model") and
		(descendant.Name:find("Dealer") or descendant.Name:find("Seller")) then

		task.wait(0.5)
		applyDealerESP(descendant)

	end

end)

DealerESPButton.MouseButton1Click:Connect(function()

	dealerEspEnabled = not dealerEspEnabled

	if dealerEspEnabled then

		DealerESPButton.Text = "DEALER ESP: ON"
		DealerESPButton.BackgroundColor3 = dealerGreenColor

	else

		DealerESPButton.Text = "DEALER ESP: OFF"
		DealerESPButton.BackgroundColor3 = redColor

	end

	updateDealerESP()

end)

--------------------------------------------------
-- ATM ESP - MAVİ
--------------------------------------------------

local ATMESPButton = createButton(
	"ATM ESP: OFF",
	UDim2.new(0, 15, 0, 400),
	UDim2.new(1, -30, 0, 40)
)

local function applyATMESP(atm)

	if not atm or not atm:IsA("Model") then
		return
	end

	if atm.Name ~= "ATM" then
		return
	end

	local highlight = atm:FindFirstChild("AtmHighlight")

	if not highlight then

		highlight = Instance.new("Highlight")
		highlight.Name = "AtmHighlight"
		highlight.Parent = atm

		-- MAVİ ESP
		highlight.FillColor = atmBlueColor
		highlight.FillTransparency = 0.5

		highlight.OutlineColor = atmBlueColor
		highlight.OutlineTransparency = 0

		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	end

	highlight.Enabled = atmEspEnabled

end

local function getATMs()

	local atms = {}

	for _, obj in ipairs(Workspace:GetDescendants()) do

		if obj:IsA("Model") and obj.Name == "ATM" then
			table.insert(atms, obj)
		end

	end

	return atms

end

local function updateATMESP()

	for _, atm in ipairs(getATMs()) do
		applyATMESP(atm)
	end

end

Workspace.DescendantAdded:Connect(function(descendant)

	if not scriptRunning then
		return
	end

	if descendant:IsA("Model") and descendant.Name == "ATM" then

		task.wait(0.5)

		applyATMESP(descendant)

	end

end)

ATMESPButton.MouseButton1Click:Connect(function()

	atmEspEnabled = not atmEspEnabled

	if atmEspEnabled then

		ATMESPButton.Text = "ATM ESP: ON"

		-- BUTON DA MAVİ
		ATMESPButton.BackgroundColor3 = atmBlueColor

	else

		ATMESPButton.Text = "ATM ESP: OFF"
		ATMESPButton.BackgroundColor3 = redColor

	end

	updateATMESP()

end)

--------------------------------------------------
-- HEARTBEAT
--------------------------------------------------

RunService.Heartbeat:Connect(function(deltaTime)

	if not scriptRunning then
		return
	end

	-- SPEED
	if speedEnabled and character and hrp and humanoid then

		if humanoid.Health > 0 then

			local moveDirection = humanoid.MoveDirection

			if moveDirection.Magnitude > 0 then

				hrp.AssemblyLinearVelocity =
					(moveDirection * currentSpeed)
					+ Vector3.new(
						0,
						hrp.AssemblyLinearVelocity.Y,
						0
					)

			end

		end

	end

	-- SPIN
	if spinEnabled and character then

		local rootPart =
			character:FindFirstChild("HumanoidRootPart")

		local hum =
			character:FindFirstChildOfClass("Humanoid")

		if rootPart and hum and hum.Health > 0 then

			if hum.AutoRotate then
				hum.AutoRotate = false
			end

			guncelAci =
				(guncelAci + (SPIN_SPEED * deltaTime))
				% (math.pi * 2)

			rootPart.CFrame =
				CFrame.new(rootPart.Position)
				* CFrame.Angles(0, guncelAci, 0)

		end

	end

end)

--------------------------------------------------
-- PLAYER ESP TEMİZLE
--------------------------------------------------

local function removeAllESP()

	for _, pl in ipairs(Players:GetPlayers()) do

		if pl ~= player and pl.Character then

			local highlight =
				pl.Character:FindFirstChild("ESPHighlight")

			if highlight then
				highlight:Destroy()
			end

			local head =
				pl.Character:FindFirstChild("Head")

			if head then

				local tag =
					head:FindFirstChild("ESPNameTag")

				if tag then
					tag:Destroy()
				end

			end

		end

	end

end

--------------------------------------------------
-- DEALER ESP TEMİZLE
--------------------------------------------------

local function removeAllDealerESP()

	for _, obj in ipairs(Workspace:GetDescendants()) do

		if obj.Name == "DealerHighlight" then
			obj:Destroy()
		end

	end

end

--------------------------------------------------
-- ATM ESP TEMİZLE
--------------------------------------------------

local function removeAllATMESP()

	for _, obj in ipairs(Workspace:GetDescendants()) do

		if obj.Name == "AtmHighlight" then
			obj:Destroy()
		end

	end

end

--------------------------------------------------
-- CLOSE
--------------------------------------------------

CloseButton.MouseButton1Click:Connect(function()

	scriptRunning = false

	espEnabled = false
	speedEnabled = false
	spinEnabled = false
	dealerEspEnabled = false
	atmEspEnabled = false

	removeAllESP()
	removeAllDealerESP()
	removeAllATMESP()

	if humanoid then
		humanoid.AutoRotate = true
	end

	ScreenGui:Destroy()

end)
