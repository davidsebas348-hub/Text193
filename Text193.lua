local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local character = nil
local usedThisLife = false

-- Simular Q
local function pressQ()
	VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
	task.wait(0.05)
	VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
end

-- Revisar si hay tool válida y usar Q
local function checkTool()
	if not character or usedThisLife then return end

	for _, child in ipairs(character:GetChildren()) do
		if child:IsA("Tool") then
			if child.Name ~= "Knife" then
				usedThisLife = true
				pressQ()
				return
			end
		end
	end
end

-- Cuando respawnea
local function onCharacterAdded(char)
	character = char
	usedThisLife = false

	-- Chequeo inmediato (por si la tool ya está)
	task.wait(0.1)
	checkTool()

	-- Chequeo si entra después
	character.ChildAdded:Connect(function(child)
		if child:IsA("Tool") then
			checkTool()
		end
	end)
end

player.CharacterAdded:Connect(onCharacterAdded)
if player.Character then
	onCharacterAdded(player.Character)
end
