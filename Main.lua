-- مفلح هب - team OP🏹
-- GUI + نوكليب + تليبورت + إعطاء القنبلة أمام اللاعب

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- إنشاء GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 250, 0, 250) -- صغر الواجهة
Frame.Position = UDim2.new(0.35,0,0.35,0)
Frame.BackgroundColor3 = Color3.fromRGB(20,20,20)
Frame.BorderSizePixel = 2
Frame.Parent = ScreenGui
Frame.Active = true
Frame.Draggable = true

-- رينبو حواف
local UIStroke = Instance.new("UIStroke", Frame)
UIStroke.Thickness = 4
task.spawn(function()
	while true do
		for i = 0,1,0.01 do
			UIStroke.Color = Color3.fromHSV(i,1,1)
			task.wait(0.03)
		end
	end
end)

-- نوكليب
local noclip = false
local btnNoClip = Instance.new("TextButton", Frame)
btnNoClip.Size = UDim2.new(0.8,0,0,40)
btnNoClip.Position = UDim2.new(0.1,0,0.05,0)
btnNoClip.Text = "نو كليب OFF"
btnNoClip.BackgroundColor3 = Color3.fromRGB(30,30,30)
btnNoClip.TextColor3 = Color3.fromRGB(255,255,255)

btnNoClip.MouseButton1Click:Connect(function()
	noclip = not noclip
	btnNoClip.Text = noclip and "نو كليب ON" or "نو كليب OFF"
end)

RunService.Stepped:Connect(function()
	if noclip and LocalPlayer.Character then
		for _,v in pairs(LocalPlayer.Character:GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

-- تليبورت فوق الماب
local btnTP = Instance.new("TextButton", Frame)
btnTP.Size = UDim2.new(0.8,0,0,40)
btnTP.Position = UDim2.new(0.1,0,0.3,0)
btnTP.Text = "تليبور فوق الماب"
btnTP.BackgroundColor3 = Color3.fromRGB(30,30,30)
btnTP.TextColor3 = Color3.fromRGB(255,255,255)

btnTP.MouseButton1Click:Connect(function()
	if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
		LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0,100,0)
	end
end)

-- إعطاء القنبلة → ينتقل أمام أقرب لاعب
local btnBomb = Instance.new("TextButton", Frame)
btnBomb.Size = UDim2.new(0.8,0,0,40)
btnBomb.Position = UDim2.new(0.1,0,0.55,0)
btnBomb.Text = "إعطاء القنبلة"
btnBomb.BackgroundColor3 = Color3.fromRGB(30,30,30)
btnBomb.TextColor3 = Color3.fromRGB(255,255,255)

btnBomb.MouseButton1Click:Connect(function()
	if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
	local root = LocalPlayer.Character.HumanoidRootPart
	local nearest, dist = nil, math.huge

	for _,plr in pairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
			local d = (plr.Character.HumanoidRootPart.Position - root.Position).Magnitude
			if d < dist then
				dist = d
				nearest = plr
			end
		end
	end

	if nearest then
		local targetHRP = nearest.Character.HumanoidRootPart
		-- وضع الشخصية أمام اللاعب مباشرة (2 studs)
		root.CFrame = targetHRP.CFrame * CFrame.new(0,0,-2)
	end
end)

-- حقوق
local Credit = Instance.new("TextLabel", Frame)
Credit.Size = UDim2.new(0.8,0,0,30)
Credit.Position = UDim2.new(0.1,0,0.85,0)
Credit.Text = "Team OP🏹"
Credit.BackgroundTransparency = 1
Credit.TextColor3 = Color3.fromRGB(0,255,0)
Credit.TextScaled = true
