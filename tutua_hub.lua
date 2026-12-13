local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
for _, nome in ipairs({"TutuaHubAFK", "TutuaHubAtualizado"}) do
    local anterior = playerGui:FindFirstChild(nome)
    if anterior then anterior:Destroy() end
end
local gui = Instance.new("ScreenGui")
gui.Name = "TutuaHubAtualizado"
gui.ResetOnSpawn = false
gui.Parent = playerGui
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 370)
frame.Position = UDim2.new(0.5, -150, 0.5, -185)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local function label(texto, y, altura)
    local l = Instance.new("TextLabel")
    l.Position = UDim2.fromOffset(10, y)
    l.Size = UDim2.new(1, -20, 0, altura)
    l.BackgroundTransparency = 1
    l.Font = Enum.Font.GothamBold
    l.TextSize = 14
    l.TextColor3 = Color3.new(1, 1, 1)
    l.TextWrapped = true
    l.Text = texto
    l.Parent = frame
    return l
end
local function botao(texto, y, cor)
    local b = Instance.new("TextButton")
    b.Position = UDim2.fromOffset(15, y)
    b.Size = UDim2.new(1, -30, 0, 34)
    b.BackgroundColor3 = cor
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.Text = texto
    b.Parent = frame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end
label("TUTUA HUB", 8, 24)
local status = label("Escolha uma opcao", 33, 30)
status.TextSize = 12
local cinza = Color3.fromRGB(70, 70, 80)
local azul = Color3.fromRGB(55, 95, 150)
local bSteal = botao("AUTO STEAL: indisponivel", 67, cinza)
local bCollect = botao("AUTO COLLECT: indisponivel", 105, cinza)
local bSpeed = botao("SUPER SPEED: desligado", 143, azul)
local bTrap = botao("DESVIAR DE TRAPS: indisponivel", 181, cinza)
local bGuard = botao("DOMAR GUARDIOES: indisponivel", 219, cinza)
local bAfk = botao("ANTI-AFK: desligado", 257, azul)
local bFechar = botao("FECHAR", 310, Color3.fromRGB(140, 60, 70))
local ativo = false
local afkAtivo = false
local conexaoAfk
local personagemConexao
local humanoidAtual
local velocidadeOriginal
local function restaurar()
    if humanoidAtual and humanoidAtual.Parent and velocidadeOriginal then
        humanoidAtual.WalkSpeed = velocidadeOriginal
    end
    humanoidAtual = nil
    velocidadeOriginal = nil
end
local function aplicarVelocidade(personagem)
    local humanoid = personagem:FindFirstChildOfClass("Humanoid")
        or personagem:WaitForChild("Humanoid", 5)
    if not ativo or not humanoid or not gui.Parent then return end
    restaurar()
    humanoidAtual = humanoid
    velocidadeOriginal = humanoid.WalkSpeed
    humanoid.WalkSpeed = 32
end
bSpeed.MouseButton1Click:Connect(function()
    ativo = not ativo
    if ativo then
        bSpeed.Text = "SUPER SPEED: ligado"
        status.Text = "Velocidade 32 solicitada; o jogo pode bloquear"
        if player.Character then aplicarVelocidade(player.Character) end
    else
        restaurar()
        bSpeed.Text = "SUPER SPEED: desligado"
        status.Text = "Velocidade anterior restaurada"
    end
end)
personagemConexao = player.CharacterAdded:Connect(function(personagem)
    if ativo then aplicarVelocidade(personagem) end
end)
bAfk.MouseButton1Click:Connect(function()
    afkAtivo = not afkAtivo
    if afkAtivo then
        bAfk.Text = "ANTI-AFK: ligado"
        status.Text = "Anti-AFK ligado, sem garantia de funcionar"
        conexaoAfk = player.Idled:Connect(function()
            local ok = pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
            if not ok then status.Text = "Anti-AFK indisponivel aqui" end
        end)
    else
        if conexaoAfk then conexaoAfk:Disconnect(); conexaoAfk = nil end
        bAfk.Text = "ANTI-AFK: desligado"
        status.Text = "Anti-AFK desligado"
    end
end)
local function indisponivel(nome)
    status.Text = nome .. ": nao implementado"
end
bSteal.MouseButton1Click:Connect(function() indisponivel("Auto Steal") end)
bCollect.MouseButton1Click:Connect(function() indisponivel("Auto Collect") end)
bTrap.MouseButton1Click:Connect(function() indisponivel("Desviar de traps") end)
bGuard.MouseButton1Click:Connect(function() indisponivel("Domar guardioes") end)
gui.Destroying:Connect(function()
    ativo = false
    restaurar()
    if conexaoAfk then conexaoAfk:Disconnect() end
    if personagemConexao then personagemConexao:Disconnect() end
end)
bFechar.MouseButton1Click:Connect(function() gui:Destroy() end)
