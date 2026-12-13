-- TUTUA HUB - catálogo visual para uma experiência própria no Roblox Studio
-- Rendimentos base: https://stealaneggindex.com/ (sem mutações)
-- Fotos: preencha os IDs de imagens Roblox autorizadas; não há IDs verificados aqui.
local Players = game:GetService("Players")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local velho = playerGui:FindFirstChild("TutuaCatalogo")
if velho then velho:Destroy() end

local pets = {
    {"Koi", "$12M/s", "Cosmic", ""},
    {"Cthulhu", "$3B/s", "Divine", ""},
    {"Axolotl", "$2.8K/s", "Legendary", ""},
    {"Fox", "$180/s", "Epic", ""},
    {"Chicken", "$1/s", "Common", ""},
}

local gui = Instance.new("ScreenGui")
gui.Name = "TutuaCatalogo"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local painel = Instance.new("Frame")
painel.Size = UDim2.fromOffset(320, 360)
painel.Position = UDim2.new(0.5, -160, 0.5, -180)
painel.BackgroundColor3 = Color3.fromRGB(20, 26, 42)
painel.Parent = gui
Instance.new("UICorner", painel)

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -45, 0, 42)
titulo.BackgroundTransparency = 1
titulo.Text = "TUTUA HUB - BICHOS"
titulo.TextColor3 = Color3.new(1, 1, 1)
titulo.Font = Enum.Font.GothamBold
titulo.TextSize = 17
titulo.Parent = painel

local fechar = Instance.new("TextButton")
fechar.Size = UDim2.fromOffset(40, 40)
fechar.Position = UDim2.new(1, -40, 0, 0)
fechar.BackgroundTransparency = 1
fechar.Text = "X"
fechar.TextColor3 = Color3.new(1, 1, 1)
fechar.TextSize = 20
fechar.Parent = painel
fechar.Activated:Connect(function() gui:Destroy() end)

local lista = Instance.new("ScrollingFrame")
lista.Position = UDim2.fromOffset(8, 45)
lista.Size = UDim2.new(1, -16, 1, -53)
lista.BackgroundTransparency = 1
lista.ScrollBarThickness = 5
lista.CanvasSize = UDim2.fromOffset(0, #pets * 72)
lista.Parent = painel
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 4)
layout.Parent = lista

for _, pet in ipairs(pets) do
    local linha = Instance.new("Frame")
    linha.Size = UDim2.new(1, -5, 0, 68)
    linha.BackgroundColor3 = Color3.fromRGB(34, 43, 64)
    linha.Parent = lista
    Instance.new("UICorner", linha)

    local imagem = Instance.new("ImageLabel")
    imagem.Size = UDim2.fromOffset(58, 58)
    imagem.Position = UDim2.fromOffset(5, 5)
    imagem.BackgroundColor3 = Color3.fromRGB(49, 59, 82)
    imagem.Image = pet[4]
    imagem.Parent = linha
    Instance.new("UICorner", imagem)
    if pet[4] == "" then
        local aviso = Instance.new("TextLabel")
        aviso.Size = UDim2.fromScale(1, 1)
        aviso.BackgroundTransparency = 1
        aviso.Text = "SEM\nFOTO"
        aviso.TextColor3 = Color3.new(1, 1, 1)
        aviso.TextSize = 10
        aviso.Parent = imagem
    end

    local texto = Instance.new("TextLabel")
    texto.Position = UDim2.fromOffset(72, 0)
    texto.Size = UDim2.new(1, -77, 1, 0)
    texto.BackgroundTransparency = 1
    texto.TextXAlignment = Enum.TextXAlignment.Left
    texto.TextColor3 = Color3.new(1, 1, 1)
    texto.TextSize = 14
    texto.Font = Enum.Font.Gotham
    texto.Text = pet[1] .. "  |  " .. pet[2] .. "\n" .. pet[3]
    texto.Parent = linha
end
