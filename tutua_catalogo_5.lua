do end
-- TUTUA HUB - catálogo visual para uma experiência própria no Roblox Studio
-- Rendimentos base: https://eggping.com/pets (sem mutações)
-- Fotos: preencha os IDs de imagens Roblox autorizadas; não há IDs verificados aqui.
local Players = game:GetService("Players")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
local velho = playerGui:FindFirstChild("TutuaCatalogo")
if velho then velho:Destroy() end

local compactado = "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"
local alfabeto = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local tabela, mapa = {}, {}
for i = 0, 255 do tabela[i] = string.char(i) end
for i = 1, #alfabeto do mapa[alfabeto:sub(i, i)] = i - 1 end
local anterior, proximo, partes = nil, 256, {}
for i = 1, #compactado, 2 do
    local codigo = mapa[compactado:sub(i,i)] * 64 + mapa[compactado:sub(i+1,i+1)]
    local atual = tabela[codigo]
    if not atual and codigo == proximo and anterior then atual = anterior .. anterior:sub(1,1) end
    assert(atual, "Dados do catalogo invalidos")
    partes[#partes + 1] = atual
    if anterior and proximo < 4096 then
        tabela[proximo] = anterior .. atual:sub(1,1)
        proximo = proximo + 1
    end
    anterior = atual
end
local dados = table.concat(partes)
local icones = { Chicken = "rbxassetid://87733160598688", Axolotl = "rbxassetid://84193700181481" }
-- IDs acima não verificados: preservados apenas para conferência, não para exibição.
local usarIconesNaoVerificados = false
local pets = {}
for linha in dados:gmatch("[^\n]+") do
    local nome, valor, raridade = linha:match("^([^|]+)|([^|]+)|([^|]+)$")
    if nome then table.insert(pets, {nome, valor, raridade, (usarIconesNaoVerificados and icones[nome]) or ""}) end
end

local gui = Instance.new("ScreenGui")
gui.Name = "TutuaCatalogo"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local painel = Instance.new("Frame")
painel.Size = UDim2.fromOffset(320, 360)
painel.Position = UDim2.new(0.5, -160, 0.5, -180)
painel.BackgroundColor3 = Color3.fromRGB(14, 14, 16)
painel.Parent = gui
Instance.new("UICorner", painel)

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -45, 0, 42)
titulo.BackgroundTransparency = 1
titulo.Text = "TUTUA HUB - BICHOS"
titulo.TextColor3 = Color3.fromRGB(255, 46, 53)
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
    linha.BackgroundColor3 = Color3.fromRGB(30, 29, 36)
    linha.Parent = lista
    Instance.new("UICorner", linha)

    local imagem = Instance.new("ImageLabel")
    imagem.Size = UDim2.fromOffset(58, 58)
    imagem.Position = UDim2.fromOffset(5, 5)
    imagem.BackgroundColor3 = Color3.fromRGB(45, 44, 50)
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
    texto.Text = pet[1] .. "\n" .. pet[3] .. "  |  " .. pet[2]
    texto.Parent = linha
end

-- Melhorias adicionadas ao catálogo; código anterior preservado.
lista.Position = UDim2.fromOffset(8, 120)
lista.Size = UDim2.new(1, -16, 1, -128)
local busca = Instance.new("TextBox")
busca.Name = "Busca"
busca.Position = UDim2.fromOffset(8, 44)
busca.Size = UDim2.new(1, -16, 0, 32)
busca.BackgroundColor3 = Color3.fromRGB(45, 20, 20)
busca.TextColor3 = Color3.new(1, 1, 1)
busca.PlaceholderText = "Buscar nome, raridade ou renda"
busca.ClearTextOnFocus = false
busca.Text = ""
busca.TextSize = 14
busca.Parent = painel
Instance.new("UICorner", busca)
local filtro = Instance.new("TextButton")
filtro.Name = "FiltroFotos"
filtro.Position = UDim2.fromOffset(8, 80)
filtro.Size = UDim2.fromOffset(110, 32)
filtro.BackgroundColor3 = Color3.fromRGB(255, 46, 53)
filtro.TextColor3 = Color3.new(1, 1, 1)
filtro.TextSize = 13
filtro.Parent = painel
Instance.new("UICorner", filtro)
local contagem = Instance.new("TextLabel")
contagem.Name = "Contagem"
contagem.Position = UDim2.fromOffset(124, 80)
contagem.Size = UDim2.new(1, -132, 0, 32)
contagem.BackgroundTransparency = 1
contagem.TextColor3 = Color3.new(1, 1, 1)
contagem.TextSize = 13
contagem.Parent = painel
contagem.Visible = false -- solicitado: esconder a quantidade de bichos
local soFotos = false
local function atualizarBusca()
    local termo = string.lower(busca.Text)
    local quantidade = 0
    filtro.Text = soFotos and "Com foto: SIM" or "Com foto: NÃO"
    for _, linha in ipairs(lista:GetChildren()) do
        if linha:IsA("Frame") then
            local texto, imagem = linha:FindFirstChildOfClass("TextLabel"), linha:FindFirstChildOfClass("ImageLabel")
            local corresponde = texto and string.find(string.lower(texto.Text), termo, 1, true) ~= nil
            linha.Visible = not not (corresponde and (not soFotos or (imagem and imagem.Image ~= "")))
            if linha.Visible then quantidade = quantidade + 1 end
        end
    end
    contagem.Text = quantidade .. " / " .. #pets .. " bichos"
    lista.CanvasSize = UDim2.fromOffset(0, quantidade * 72)
    lista.CanvasPosition = Vector2.new(0, 0)
end
busca:GetPropertyChangedSignal("Text"):Connect(atualizarBusca)
filtro.Activated:Connect(function() soFotos = not soFotos; atualizarBusca() end)
atualizarBusca()

-- Atalhos extras de busca por raridade.
lista.Size = UDim2.new(1, -16, 1, -174)
local atalhos = {{"Todos", ""}, {"Divine", "Divine"}, {"Eternal", "Eternal"}, {"Secret", "Secret"}, {"Cosmic", "Cosmic"}}
for indice, item in ipairs(atalhos) do
    local botao = Instance.new("TextButton")
    botao.Name = "Atalho" .. item[1]
    botao.Size = UDim2.new(0.2, -3, 0, 36)
    botao.Position = UDim2.new((indice - 1) * 0.2, 2, 1, -40)
    botao.BackgroundColor3 = Color3.fromRGB(255, 46, 53)
    botao.TextColor3 = Color3.new(1, 1, 1)
    botao.TextSize = 11
    botao.Text = item[1]
    botao.Parent = painel
    Instance.new("UICorner", botao)
    botao.Activated:Connect(function() busca.Text = item[2] end)
end
