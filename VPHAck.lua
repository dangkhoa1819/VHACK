-- VHACK Speed & Jump GUI with Animation
local TweenService = game:GetService("TweenService")
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "VHACK_GUI"
gui.ResetOnSpawn = false

-- Toggle Button to show menu
local toggleButton = Instance.new("TextButton", gui)
toggleButton.Size = UDim2.new(0, 100, 0, 35)
toggleButton.Position = UDim2.new(0, 20, 0.5, -20)
toggleButton.Text = "VHACK"
toggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.GothamBold
toggleButton.TextSize = 20
toggleButton.Name = "ToggleButton"

-- Main Menu
local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 250, 0, 160)
frame.Position = UDim2.new(0, -300, 0.5, -80)
frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
frame.Visible = false
frame.Name = "MainMenu"
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

-- Close Button
local closeButton = Instance.new("TextButton", frame)
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.Text = "X"
closeButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
closeButton.TextColor3 = Color3.new(1, 1, 1)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 20

-- Speed Label
local speedLabel = Instance.new("TextLabel", frame)
speedLabel.Size = UDim2.new(0, 120, 0, 25)
speedLabel.Position = UDim2.new(0, 10, 0, 50)
speedLabel.Text = "Speed"
speedLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
speedLabel.BackgroundTransparency = 1
speedLabel.Font = Enum.Font.GothamBold
speedLabel.TextSize = 18

-- Speed Buttons
local speedDown = Instance.new("TextButton", frame)
speedDown.Size = UDim2.new(0, 25, 0, 25)
speedDown.Position = UDim2.new(0, 140, 0, 50)
speedDown.Text = "-"
speedDown.Font = Enum.Font.GothamBold
speedDown.TextSize = 20

local speedUp = speedDown:Clone()
speedUp.Text = "+"
speedUp.Position = UDim2.new(0, 170, 0, 50)
speedUp.Parent = frame
speedDown.Parent = frame

-- Jump Label
local jumpLabel = speedLabel:Clone()
jumpLabel.Text = "Jump"
jumpLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
jumpLabel.Position = UDim2.new(0, 10, 0, 90)
jumpLabel.Parent = frame

-- Jump Buttons
local jumpDown = speedDown:Clone()
jumpDown.Position = UDim2.new(0, 140, 0, 90)
jumpDown.Parent = frame

local jumpUp = speedUp:Clone()
jumpUp.Position = UDim2.new(0, 170, 0, 90)
jumpUp.Parent = frame

-- Toggle animation
toggleButton.MouseButton1Click:Connect(function()
	frame.Visible = true
	toggleButton.Visible = false
	TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
		Position = UDim2.new(0, 20, 0.5, -80)
	}):Play()
end)

-- Close menu
closeButton.MouseButton1Click:Connect(function()
	TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
		Position = UDim2.new(0, -300, 0.5, -80)
	}):Play()
	task.wait(0.4)
	frame.Visible = false
	toggleButton.Visible = true
end)
closeButton.Parent = frame

-- Modify speed/jump values
local speedInc = 5
local jumpInc = 5

speedDown.MouseButton1Click:Connect(function()
	humanoid.WalkSpeed = math.max(0, humanoid.WalkSpeed - speedInc)
end)
speedUp.MouseButton1Click:Connect(function()
	humanoid.WalkSpeed += speedInc
end)
jumpDown.MouseButton1Click:Connect(function()
	humanoid.JumpPower = math.max(0, humanoid.JumpPower - jumpInc)
end)
jumpUp.MouseButton1Click:Connect(function()
	humanoid.JumpPower += jumpInc
end)