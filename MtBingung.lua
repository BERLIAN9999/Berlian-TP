repeat wait() until game:IsLoaded()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("KINGBERLIAN_GUI") then
	PlayerGui.KINGBERLIAN_GUI:Destroy()
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KINGBERLIAN_GUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = PlayerGui

local frame = Instance.new("Frame", screenGui)
frame.Size = UDim2.new(0, 180, 0, 70)
frame.Position = UDim2.new(0.5, -90, 0, 30)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BackgroundTransparency = 0.25
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0
frame.ClipsDescendants = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 25)
title.Position = UDim2.new(0, 0, 0, 0)
title.Text = "👑KING BERLIAN👑"
title.TextColor3 = Color3.fromRGB(0, 170, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.SourceSansBold
title.TextScaled = true

local statusLabel = Instance.new("TextLabel", frame)
statusLabel.Size = UDim2.new(1, 0, 0, 35)
statusLabel.Position = UDim2.new(0, 0, 0, 28)
statusLabel.Text = "Muncak: ON 🔥"
statusLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
statusLabel.BackgroundTransparency = 1
statusLabel.Font = Enum.Font.SourceSansBold
statusLabel.TextScaled = true

local checkpoints = {
	Vector3.new(199, 9, 128),
	Vector3.new(228, 128, -212),
	Vector3.new(230, 145, -563),
	Vector3.new(339, 131, -988),
	Vector3.new(393, 118, -1415),
	Vector3.new(346, 189, -2695),
	Vector3.new(351, 242, -3066),
	Vector3.new(-3, 258, -3430),
	Vector3.new(54, 372, -3834),
	Vector3.new(-348, 504, -4968),
	Vector3.new(-839, 505, -4985),
	Vector3.new(-828, 567, -5726),
	Vector3.new(-831, 573, -6427),
	Vector3.new(-289, 654, -6804),
	Vector3.new(675, 736, -7249),
	Vector3.new(711, 774, -7437)
}

local delayTime = 3
local running = true

local function createBlueFlash(pos)
	local part = Instance.new("Part")
	part.Size = Vector3.new(4, 4, 4)
	part.Anchored = true
	part.CanCollide = false
	part.Transparency = 0.5
	part.CFrame = CFrame.new(pos)
	part.Color = Color3.fromRGB(0, 170, 255)
	part.Parent = workspace
	local particle = Instance.new("ParticleEmitter", part)
	particle.Texture = "rbxassetid://243660364"
	particle.Lifetime = NumberRange.new(0.3)
	particle.Speed = NumberRange.new(0)
	particle.Rate = 200
	particle.Size = NumberSequence.new(2.5)
	particle.Color = ColorSequence.new(Color3.fromRGB(0, 170, 255))
	game:GetService("Debris"):AddItem(part, 0.5)
end

local function teleportTo(pos)
	local character = LocalPlayer.Character
	if character and character:FindFirstChild("HumanoidRootPart") then
		local hrp = character.HumanoidRootPart
		hrp.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
		wait(0.05)
		hrp.CFrame = CFrame.new(pos)
		createBlueFlash(pos)
	end
end

local function respawnPlayer()
	local humanoid = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid.Health = 0
	end
end

local function waitForAliveCharacter()
	local char = LocalPlayer.Character
	if not char then
		char = LocalPlayer.CharacterAdded:Wait()
	end
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local timeout = 0
	while not (humanoid and hrp and humanoid.Health > 0) do
		if not LocalPlayer.Character then
			char = LocalPlayer.CharacterAdded:Wait()
		else
			char = LocalPlayer.Character
		end
		humanoid = char:FindFirstChildOfClass("Humanoid")
		hrp = char:FindFirstChild("HumanoidRootPart")
		wait(0.5)
		timeout = timeout + 0.5
		if timeout > 30 then
			break
		end
	end
end

spawn(function()
	while running do
		waitForAliveCharacter()
		for _, pos in ipairs(checkpoints) do
			teleportTo(pos)
			wait(delayTime)
		end
		wait(0.5)
		respawnPlayer()
		local newChar = LocalPlayer.CharacterAdded:Wait()
		local newHum = newChar:WaitForChild("Humanoid")
		local newHrp = newChar:WaitForChild("HumanoidRootPart")
		while not (newHum and newHrp and newHum.Health > 0) do
			wait(0.5)
		end
		wait(0.5)
	end
end)
