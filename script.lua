-- MATH PITFALLS 
-- UserId: 9044008046 | @Find_Nulla0.2

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local REVIVE_REMOTE = ReplicatedStorage:WaitForChild("RemoteEvents"):FindFirstChild("Revive")
local TITLE_REMOTE = ReplicatedStorage:WaitForChild("RemoteEvents"):FindFirstChild("UseTitle")
local INVIS_REMOTE = ReplicatedStorage:WaitForChild("RemoteEvents"):FindFirstChild("Invisibility")

-- === GUI ===
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "MathPitfallsGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 200, 0, 260)
frame.Position = UDim2.new(0.5, -100, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
frame.Active = true
frame.Draggable = true
frame.BorderSizePixel = 0
frame.Parent = screenGui

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0.18, 0)
title.BackgroundTransparency = 1
title.Text = "Math Pitfalls"
title.TextColor3 = Color3.new(1,1,1)
title.TextScaled = true
title.Font = Enum.Font.SourceSansBold
title.Parent = frame

-- TextBox Tag
local tagTextBox = Instance.new("TextBox")
tagTextBox.Size = UDim2.new(0.8, 0, 0.18, 0)
tagTextBox.Position = UDim2.new(0.1, 0, 0.20, 0)
tagTextBox.BackgroundColor3 = Color3.fromRGB(50,50,50)
tagTextBox.TextColor3 = Color3.new(1,1,1)
tagTextBox.PlaceholderText = "Tag"
tagTextBox.Text = "novisual"
tagTextBox.Font = Enum.Font.SourceSansBold
tagTextBox.TextScaled = true
tagTextBox.Parent = frame

-- Botão Tag
local tagButton = Instance.new("TextButton")
tagButton.Size = UDim2.new(0.8, 0, 0.18, 0)
tagButton.Position = UDim2.new(0.1, 0, 0.40, 0)
tagButton.BackgroundColor3 = Color3.fromRGB(50,150,250)
tagButton.Text = "Ativar Tag"
tagButton.TextColor3 = Color3.new(1,1,1)
tagButton.TextScaled = true
tagButton.Font = Enum.Font.SourceSansBold
tagButton.Parent = frame

-- Botão Revive
local reviveButton = Instance.new("TextButton")
reviveButton.Size = UDim2.new(0.8, 0, 0.18, 0)
reviveButton.Position = UDim2.new(0.1, 0, 0.60, 0)
reviveButton.BackgroundColor3 = Color3.fromRGB(200,50,50)
reviveButton.Text = "Revive Now"
reviveButton.TextColor3 = Color3.new(1,1,1)
reviveButton.TextScaled = true
reviveButton.Font = Enum.Font.SourceSansBold
reviveButton.Parent = frame

-- Botão Invisible (PRA TODOS)
local invisButton = Instance.new("TextButton")
invisButton.Size = UDim2.new(0.8, 0, 0.18, 0)
invisButton.Position = UDim2.new(0.1, 0, 0.80, 0)
invisButton.BackgroundColor3 = Color3.fromRGB(50,200,50)
invisButton.Text = "Invisible (OFF)"
invisButton.TextColor3 = Color3.new(1,1,1)
invisButton.TextScaled = true
invisButton.Font = Enum.Font.SourceSansBold
invisButton.Parent = frame

-- === DRAG / HOVER / MOBILE ===
local dragging = false
local dragStart, startPos
frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end
end)
frame.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

local function addHover(btn, on, off)
    if UserInputService.MouseEnabled then
        btn.MouseEnter:Connect(function() btn.BackgroundColor3 = on end)
        btn.MouseLeave:Connect(function() btn.BackgroundColor3 = off end)
    end
end
addHover(tagButton, Color3.fromRGB(70,170,255), Color3.fromRGB(50,150,250))
addHover(reviveButton, Color3.fromRGB(220,70,70), Color3.fromRGB(200,50,50))
addHover(invisButton, Color3.fromRGB(70,220,70), Color3.fromRGB(50,200,50))

if UserInputService.TouchEnabled then
    frame.Size = UDim2.new(0, 240, 0, 300)
end

-- === ESTADOS ===
local invisActive = false
local tagActive = false

-- === INVISIBLE (FUNCIONA PRA TODOS) ===
invisButton.MouseButton1Click:Connect(function()
    if invisActive then
        INVIS_REMOTE:FireServer(false)
        invisActive = false
        invisButton.Text = "Invisible (OFF)"
        invisButton.BackgroundColor3 = Color3.fromRGB(50,200,50)
        title.Text = "Invisibilidade desativada!"
    else
        INVIS_REMOTE:FireServer(true)
        invisActive = true
        invisButton.Text = "Invisible (ON)"
        invisButton.BackgroundColor3 = Color3.fromRGB(200,50,50)
        title.Text = "INVISIBLE ATIVADO"
        print("INVISIBLE ATIVADO SEM ADMIN!")
    end
    wait(2)
    title.Text = "Math Pitfalls"
end)

-- === TAG TOGGLE ===
tagButton.MouseButton1Click:Connect(function()
    if tagActive then
        TITLE_REMOTE:FireServer("")
        tagActive = false
        tagButton.Text = "Ativar Tag"
        tagButton.BackgroundColor3 = Color3.fromRGB(50,150,250)
    else
        local tag = tagTextBox.Text ~= "" and tagTextBox.Text or "novisual"
        TITLE_REMOTE:FireServer(tag)
        tagActive = true
        tagButton.Text = "Desativar Tag"
        tagButton.BackgroundColor3 = Color3.fromRGB(255,100,100)
    end
    title.Text = tagActive and "Tag ativada!" or "Tag desativada!"
    wait(2)
    title.Text = "Math Pitfalls"
end)

-- === REVIVE ===
reviveButton.MouseButton1Click:Connect(function()
    if REVIVE_REMOTE then
        REVIVE_REMOTE:FireServer()
        title.Text = "Revive enviado!"
        wait(2)
        title.Text = "Math Pitfalls"
    end
end)

-- === CONFIRMAÇÃO NO CONSOLE ===
INVISIBLE.OnClientEvent:Connect(function()
    print("SERVIDOR CONFIRMOU INVISIBILIDADE → É REAL!")
end)

print("MATH PITFALLS v4.0 – INVISIBLE FUNCIONA PRA TODOS!")
