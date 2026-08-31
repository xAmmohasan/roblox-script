local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("CRMHub_Movement") then
	playerGui.CRMHub_Movement:Destroy()
end

local running = true
local espEnabled = false
local speedEnabled = false
local spinEnabled = false
local jumpEnabled = false

local speed = 50
local spinSpeed = 35
local jumpPower = 50
local angle = 0

local green = Color3.fromRGB(46, 204, 113)
local red = Color3.fromRGB(200, 50, 50)
local dark = Color3.fromRGB(45, 45, 45)

local character = player.Character or player.CharacterAdded:Wait()
local hrp = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")

local normalJumpPower = humanoid.JumpPower
local normalJumpHeight = humanoid.JumpHeight
local usingJumpPower = humanoid.UseJumpPower

local characterConnection

characterConnection = player.CharacterAdded:Connect(function(char)
	if not running then
		return
	end

	character = char
	hrp = char:WaitForChild("HumanoidRootPart")
	humanoid = char:WaitForChild("Humanoid")
	angle = 0

	normalJumpPower = humanoid.JumpPower
	normalJumpHeight = humanoid.JumpHeight
	usingJumpPower = humanoid.UseJumpPower

	if jumpEnabled then
		humanoid.UseJumpPower = true
		humanoid.JumpPower = jumpPower
	end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "CRMHub_Movement"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 230, 0, 390)
frame.Position = UDim2.new(0.5, -115, 0.5, -195)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = frame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -45, 0, 35)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "CRM Hub"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local close = Instance.new("TextButton")
close.Size = UDim2.new(0, 28, 0, 28)
close.Position = UDim2.new(1, -33, 0, 4)
close.Text = "X"
close.BackgroundColor3 = red
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.SourceSansBold
close.TextSize = 16
close.BorderSizePixel = 0
close.Parent = frame

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = close

local function makeButton(text, y)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, -30, 0, 40)
	b.Position = UDim2.new(0, 15, 0, y)
	b.Text = text
	b.BackgroundColor3 = red
	b.TextColor3 = Color3.new(1, 1, 1)
	b.Font = Enum.Font.SourceSansBold
	b.TextSize = 14
	b.BorderSizePixel = 0
	b.Parent = frame

	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = b

	return b
end

local function makeValueControl(y, value)
	local minus = Instance.new("TextButton")
	minus.Size = UDim2.new(0, 55, 0, 32)
	minus.Position = UDim2.new(0, 15, 0, y)
	minus.Text = "-"
	minus.BackgroundColor3 = dark
	minus.TextColor3 = Color3.new(1, 1, 1)
	minus.Font = Enum.Font.SourceSansBold
	minus.TextSize = 18
	minus.BorderSizePixel = 0
	minus.Parent = frame

	local mc = Instance.new("UICorner")
	mc.CornerRadius = UDim.new(0, 5)
	mc.Parent = minus

	local valueLabel = Instance.new("TextLabel")
	valueLabel.Size = UDim2.new(0, 70, 0, 32)
	valueLabel.Position = UDim2.new(0.5, -35, 0, y)
	valueLabel.Text = tostring(value)
	valueLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	valueLabel.TextColor3 = Color3.new(1, 1, 1)
	valueLabel.Font = Enum.Font.SourceSansBold
	valueLabel.TextSize = 14
	valueLabel.BorderSizePixel = 0
	valueLabel.Parent = frame

	local vc = Instance.new("UICorner")
	vc.CornerRadius = UDim.new(0, 5)
	vc.Parent = valueLabel

	local plus = Instance.new("TextButton")
	plus.Size = UDim2.new(0, 55, 0, 32)
	plus.Position = UDim2.new(1, -70, 0, y)
	plus.Text = "+"
	plus.BackgroundColor3 = dark
	plus.TextColor3 = Color3.new(1, 1, 1)
	plus.Font = Enum.Font.SourceSansBold
	plus.TextSize = 18
	plus.BorderSizePixel = 0
	plus.Parent = frame

	local pc = Instance.new("UICorner")
	pc.CornerRadius = UDim.new(0, 5)
	pc.Parent = plus

	return minus, valueLabel, plus
end

local espButton = makeButton("PLAYER ESP: OFF", 45)

local speedButton = makeButton("SPEED: OFF", 95)
local speedMinus, speedValue, speedPlus = makeValueControl(140, speed)

local spinButton = makeButton("SPIN: OFF", 185)
local spinMinus, spinValue, spinPlus = makeValueControl(230, spinSpeed)

local jumpButton = makeButton("JUMP: OFF", 275)
local jumpMinus, jumpValue, jumpPlus = makeValueControl(320, jumpPower)

local function applyESP(char, pl)
	if not char or pl == player then
		return
	end

	local highlight = char:FindFirstChild("ESPHighlight")

	if not highlight then
		highlight = Instance.new("Highlight")
		highlight.Name = "ESPHighlight"
		highlight.FillColor = Color3.new(1, 1, 1)
		highlight.FillTransparency = 0.5
		highlight.OutlineColor = Color3.new(1, 1, 1)
		highlight.OutlineTransparency = 0
		highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		highlight.Parent = char
	end

	highlight.Enabled = espEnabled

	local head = char:FindFirstChild("Head")

	if head then
		local tag = head:FindFirstChild("ESPNameTag")

		if not tag then
			tag = Instance.new("BillboardGui")
			tag.Name = "ESPNameTag"
			tag.Size = UDim2.new(0, 200, 0, 40)
			tag.StudsOffset = Vector3.new(0, 2.5, 0)
			tag.AlwaysOnTop = true
			tag.Parent = head

			local label = Instance.new("TextLabel")
			label.Size = UDim2.new(1, 0, 1, 0)
			label.BackgroundTransparency = 1
			label.Text = pl.Name
			label.TextColor3 = Color3.new(1, 1, 1)
			label.TextStrokeTransparency = 0.5
			label.Font = Enum.Font.SourceSansBold
			label.TextSize = 14
			label.Parent = tag
		end

		tag.Enabled = espEnabled
	end
end

local function setupPlayer(pl)
	if pl == player then
		return
	end

	if pl.Character then
		applyESP(pl.Character, pl)
	end

	pl.CharacterAdded:Connect(function(char)
		if running then
			task.wait(0.2)
			applyESP(char, pl)
		end
	end)
end

for _, pl in ipairs(Players:GetPlayers()) do
	setupPlayer(pl)
end

Players.PlayerAdded:Connect(setupPlayer)

espButton.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled

	espButton.Text = espEnabled and "PLAYER ESP: ON" or "PLAYER ESP: OFF"
	espButton.BackgroundColor3 = espEnabled and green or red

	for _, pl in ipairs(Players:GetPlayers()) do
		if pl ~= player and pl.Character then
			applyESP(pl.Character, pl)
		end
	end
end)

speedButton.MouseButton1Click:Connect(function()
	speedEnabled = not speedEnabled

	speedButton.Text = speedEnabled and "SPEED: ON" or "SPEED: OFF"
	speedButton.BackgroundColor3 = speedEnabled and green or red
end)

speedMinus.MouseButton1Click:Connect(function()
	if speed > 5 then
		speed -= 5
		speedValue.Text = tostring(speed)
	end
end)

speedPlus.MouseButton1Click:Connect(function()
	speed += 5
	speedValue.Text = tostring(speed)
end)

spinButton.MouseButton1Click:Connect(function()
	spinEnabled = not spinEnabled

	spinButton.Text = spinEnabled and "SPIN: ON" or "SPIN: OFF"
	spinButton.BackgroundColor3 = spinEnabled and green or red

	if not spinEnabled and humanoid then
		humanoid.AutoRotate = true
	end
end)

spinMinus.MouseButton1Click:Connect(function()
	if spinSpeed > 5 then
		spinSpeed -= 5
		spinValue.Text = tostring(spinSpeed)
	end
end)

spinPlus.MouseButton1Click:Connect(function()
	spinSpeed += 5
	spinValue.Text = tostring(spinSpeed)
end)

jumpButton.MouseButton1Click:Connect(function()
	if not running then
		return
	end

	jumpEnabled = not jumpEnabled

	if jumpEnabled then
		jumpButton.Text = "JUMP: ON"
		jumpButton.BackgroundColor3 = green

		if humanoid and humanoid.Parent then
			humanoid.UseJumpPower = true
			humanoid.JumpPower = jumpPower
		end
	else
		jumpButton.Text = "JUMP: OFF"
		jumpButton.BackgroundColor3 = red

		if humanoid and humanoid.Parent then
			humanoid.UseJumpPower = usingJumpPower

			if usingJumpPower then
				humanoid.JumpPower = normalJumpPower
			else
				humanoid.JumpHeight = normalJumpHeight
			end
		end
	end
end)

jumpMinus.MouseButton1Click:Connect(function()
	if not running then
		return
	end

	jumpPower -= 5
	jumpValue.Text = tostring(jumpPower)

	if jumpEnabled and humanoid and humanoid.Parent then
		humanoid.UseJumpPower = true
		humanoid.JumpPower = jumpPower
	end
end)

jumpPlus.MouseButton1Click:Connect(function()
	if not running then
		return
	end

	jumpPower += 5
	jumpValue.Text = tostring(jumpPower)

	if jumpEnabled and humanoid and humanoid.Parent then
		humanoid.UseJumpPower = true
		humanoid.JumpPower = jumpPower
	end
end)

RunService.Heartbeat:Connect(function(dt)
	if not running then
		return
	end

	if speedEnabled and humanoid and hrp and humanoid.Health > 0 then
		local direction = humanoid.MoveDirection

		if direction.Magnitude > 0 then
			hrp.AssemblyLinearVelocity =
				direction * speed +
				Vector3.new(0, hrp.AssemblyLinearVelocity.Y, 0)
		end
	end

	if spinEnabled and humanoid and hrp and humanoid.Health > 0 then
		humanoid.AutoRotate = false

		angle = (angle + spinSpeed * dt) % (math.pi * 2)

		hrp.CFrame =
			CFrame.new(hrp.Position) *
			CFrame.Angles(0, angle, 0)
	end
end)

close.MouseButton1Click:Connect(function()
	running = false

	espEnabled = false
	speedEnabled = false
	spinEnabled = false
	jumpEnabled = false

	if humanoid and humanoid.Parent then
		humanoid.AutoRotate = true
		humanoid.UseJumpPower = usingJumpPower

		if usingJumpPower then
			humanoid.JumpPower = normalJumpPower
		else
			humanoid.JumpHeight = normalJumpHeight
		end
	end

	for _, pl in ipairs(Players:GetPlayers()) do
		if pl.Character then
			local highlight = pl.Character:FindFirstChild("ESPHighlight")

			if highlight then
				highlight:Destroy()
			end

			local head = pl.Character:FindFirstChild("Head")

			if head then
				local tag = head:FindFirstChild("ESPNameTag")

				if tag then
					tag:Destroy()
				end
			end
		end
	end

	if characterConnection then
		characterConnection:Disconnect()
		characterConnection = nil
	end

	gui:Destroy()
end)
