-- SERVIÇOS
local player = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local runService = game:GetService("RunService")
local userInput = game:GetService("UserInputService")

-- VARIÁVEIS
local active = false
local humanoid, root

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "FakeLagGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.fromScale(0.2, 0.08)
button.Position = UDim2.fromScale(0.05, 0.8)
button.BackgroundColor3 = Color3.fromRGB(40,40,40)
button.TextColor3 = Color3.fromRGB(255,255,255)
button.TextScaled = true
button.Text = "FAKE LAG OFF"
button.Parent = gui

-- FUNÇÕES
local function enable()
	local char = player.Character or player.CharacterAdded:Wait()
	humanoid = char:WaitForChild("Humanoid")
	root = char:WaitForChild("HumanoidRootPart")

	-- corpo travado
	root.Anchored = true
	humanoid.AutoRotate = false

	-- imortal
	humanoid.Health = math.huge
	humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead, false)

	-- câmera livre
	camera.CameraType = Enum.CameraType.Scriptable

	button.Text = "FAKE LAG ON"
	active = true
end

local function disable()
	if not humanoid or not root then return end

	-- corpo vai pra posição da câmera
	root.Anchored = false
	root.CFrame = CFrame.new(camera.CFrame.Position)
	humanoid.AutoRotate = true

	camera.CameraType = Enum.CameraType.Custom

	button.Text = "FAKE LAG OFF"
	active = false
end

-- BOTÃO
button.MouseButton1Click:Connect(function()
	if active then
		disable()
	else
		enable()
	end
end)

-- MOVIMENTO DA CÂMERA (MOBILE + PC)
runService.RenderStepped:Connect(function(dt)
	if not active then return end

	local speed = 40
	local dir = Vector3.zero

	if userInput.TouchEnabled then
		-- mobile: move pra frente sempre
		dir = camera.CFrame.LookVector
	else
		if userInput:IsKeyDown(Enum.KeyCode.W) then dir += camera.CFrame.LookVector end
		if userInput:IsKeyDown(Enum.KeyCode.S) then dir -= camera.CFrame.LookVector end
		if userInput:IsKeyDown(Enum.KeyCode.A) then dir -= camera.CFrame.RightVector end
		if userInput:IsKeyDown(Enum.KeyCode.D) then dir += camera.CFrame.RightVector end
	end

	camera.CFrame += dir * speed * dt
end)
