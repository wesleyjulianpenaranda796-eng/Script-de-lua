-- Wesley Brainrot Obby Helper HUB

local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local UIS = game:GetService("UserInputService")

-- GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "WesleyBrainrotHub"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,250,0,300)
frame.Position = UDim2.new(0,20,0.5,-150)
frame.BackgroundColor3 = Color3.fromRGB(40,40,40)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1,0,0,40)
title.Text = "Wesley Brainrot HUB"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(80,80,80)

-- Botón ocultar
local toggle = Instance.new("TextButton", gui)
toggle.Size = UDim2.new(0,100,0,30)
toggle.Position = UDim2.new(0,20,0.5,160)
toggle.Text = "Mostrar / Ocultar"

toggle.MouseButton1Click:Connect(function()
	frame.Visible = not frame.Visible
end)

-- Infinite Jump
local infJump = false
local btnJump = Instance.new("TextButton", frame)
btnJump.Size = UDim2.new(1,0,0,40)
btnJump.Position = UDim2.new(0,0,0,50)
btnJump.Text = "Infinite Jump"

btnJump.MouseButton1Click:Connect(function()
	infJump = not infJump
end)

UIS.JumpRequest:Connect(function()
	if infJump then
		char:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
	end
end)

-- Velocidad
local btnSpeed = Instance.new("TextButton", frame)
btnSpeed.Size = UDim2.new(1,0,0,40)
btnSpeed.Position = UDim2.new(0,0,0,100)
btnSpeed.Text = "Speed 350"

btnSpeed.MouseButton1Click:Connect(function()
	char:FindFirstChildOfClass("Humanoid").WalkSpeed = 350
end)

-- Guardar lugar
local savedPos = nil
local saveBtn = Instance.new("TextButton", frame)
saveBtn.Size = UDim2.new(1,0,0,40)
saveBtn.Position = UDim2.new(0,0,0,150)
saveBtn.Text = "Guardar Lugar"

saveBtn.MouseButton1Click:Connect(function()
	savedPos = char.HumanoidRootPart.CFrame
end)

-- Volver al lugar
local tpBtn = Instance.new("TextButton", frame)
tpBtn.Size = UDim2.new(1,0,0,40)
tpBtn.Position = UDim2.new(0,0,0,200)
tpBtn.Text = "Ir al Lugar"

tpBtn.MouseButton1Click:Connect(function()
	if savedPos then
		char.HumanoidRootPart.CFrame = savedPos
	end
end)
