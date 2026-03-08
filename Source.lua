-- Asterios Kick - GUI nativa Roblox (draggable + bordes redondeados)
-- Se puede mover arrastrando el frame

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "AsteriosKick"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
gui.IgnoreGuiInset = true  -- para que se vea bien en móviles/PC

-- Frame principal (fondo negro)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 180)
frame.Position = UDim2.new(0.5, -140, 0.5, -90)  -- centrado al inicio
frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
frame.BorderSizePixel = 0
frame.Parent = gui

-- Bordes redondeados
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = frame

-- Borde gris claro / blanco fusionado
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(180, 180, 180)
stroke.Thickness = 2.5
stroke.Transparency = 0.25
stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
stroke.Parent = frame

-- Título
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "Asterios Kick"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 28
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Center
title.Parent = frame

-- Enlace Discord pequeño
local discord = Instance.new("TextLabel")
discord.Size = UDim2.new(1, 0, 0, 20)
discord.Position = UDim2.new(0, 0, 0, 50)
discord.BackgroundTransparency = 1
discord.Text = "https://discord.gg/QW9W2k3u"
discord.TextColor3 = Color3.fromRGB(200, 200, 200)
discord.TextSize = 14
discord.Font = Enum.Font.Gotham
discord.TextXAlignment = Enum.TextXAlignment.Center
discord.Parent = frame

-- Botón leave game
local button = Instance.new("TextButton")
button.Size = UDim2.new(0.8, 0, 0, 50)
button.Position = UDim2.new(0.1, 0, 0.55, 0)
button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
button.BorderSizePixel = 0
button.Text = "leave game"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextSize = 22
button.Font = Enum.Font.GothamSemibold
button.Parent = frame

local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 8)
btnCorner.Parent = button

local btnStroke = Instance.new("UIStroke")
btnStroke.Color = Color3.fromRGB(100, 100, 100)
btnStroke.Thickness = 1.5
btnStroke.Parent = button

-- Funcionalidad del botón (kick)
button.MouseButton1Click:Connect(function()
    player:Kick("Kicked by Asterios Bot | https://discord.gg/QW9W2k3u")
end)

-- ────────────────────────────────────────────────
-- Hacer el frame DRAGGABLE (mover con mouse/touch)
-- ────────────────────────────────────────────────

local UserInputService = game:GetService("UserInputService")
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

-- Función para actualizar posición al arrastrar
local function updateInput(input)
    local delta = input.Position - dragStart
    local newPosX = startPos.X.Offset + delta.X
    local newPosY = startPos.Y.Offset + delta.Y
    frame.Position = UDim2.new(startPos.X.Scale, newPosX, startPos.Y.Scale, newPosY)
end

-- Iniciar drag (al presionar en cualquier parte del frame)
frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

-- Actualizar mientras se mueve el mouse/touch
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateInput(input)
    end
end)

print("Asterios Kick - GUI draggable cargada!")
