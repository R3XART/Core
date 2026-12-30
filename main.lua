
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MESSI_SYSTEM"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local correctKey = "MESSI"
local closed = false
local busy = false

local BLUE = Color3.fromRGB(35, 125, 255)
local BLACK = Color3.fromRGB(5, 10, 22)

-- NUMERO 10
local pattern = {
    "00100001110",
    "01100010001",
    "00100010001",
    "00100010001",
    "00100010001",
    "00100010001",
    "01110001110"
}

local function createTen(parent, dotSize, gap, position)
    local container = Instance.new("Frame")
    container.Size = UDim2.fromOffset(
        11 * (dotSize + gap),
        7 * (dotSize + gap)
    )
    container.Position = position
    container.BackgroundTransparency = 1
    container.Parent = parent

    for row = 1, 7 do
        for col = 1, 11 do
            if pattern[row]:sub(col, col) == "1" then
                local dot = Instance.new("Frame")
                dot.Size = UDim2.fromOffset(dotSize, dotSize)
                dot.Position = UDim2.fromOffset(
                    (col - 1) * (dotSize + gap),
                    (row - 1) * (dotSize + gap)
                )

                dot.BackgroundColor3 =
                    ((row + col) % 2 == 0)
                    and BLUE
                    or Color3.fromRGB(15, 20, 35)

                dot.BorderSizePixel = 0
                dot.Parent = container

                Instance.new("UICorner", dot).CornerRadius =
                    UDim.new(1, 0)
            end
        end
    end

    return container
end

-- VENTANA PRINCIPAL
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(430, 350)
frame.Position = UDim2.new(0.5, -215, 0.5, -175)
frame.BackgroundColor3 = BLACK
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 14)

local outline = Instance.new("UIStroke", frame)
outline.Color = BLUE
outline.Thickness = 2.5

-- TITULO
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -55, 0, 45)
title.Position = UDim2.fromOffset(15, 5)
title.BackgroundTransparency = 1
title.Text = "MESSI SYSTEM"
title.TextColor3 = BLUE
title.TextSize = 27
title.Font = Enum.Font.GothamBold
title.Parent = frame

-- BOTON CERRAR
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(38, 38)
close.Position = UDim2.new(1, -48, 0, 9)
close.BackgroundColor3 = Color3.fromRGB(15, 50, 100)
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.TextSize = 18
close.Font = Enum.Font.GothamBold
close.Parent = frame

Instance.new("UICorner", close).CornerRadius =
    UDim.new(0, 8)

close.MouseButton1Click:Connect(function()
    closed = true
    gui:Destroy()
end)

-- NUMERO 10
createTen(
    frame,
    9,
    4,
    UDim2.new(0.5, -71, 0, 65)
)

-- CONTRASEÑA
local input = Instance.new("TextBox")
input.Size = UDim2.new(1, -60, 0, 45)
input.Position = UDim2.fromOffset(30, 165)
input.BackgroundColor3 = Color3.fromRGB(12, 28, 55)
input.PlaceholderText = "ENTER PASSWORD..."
input.Text = ""
input.TextColor3 = Color3.new(1, 1, 1)
input.TextSize = 17
input.Font = Enum.Font.Gotham
input.Parent = frame

Instance.new("UICorner", input).CornerRadius =
    UDim.new(0, 8)

-- BOTON VERIFY
local verify = Instance.new("TextButton")
verify.Size = UDim2.new(1, -60, 0, 45)
verify.Position = UDim2.fromOffset(30, 225)
verify.BackgroundColor3 = Color3.fromRGB(20, 95, 210)
verify.Text = "VERIFY KEY"
verify.TextColor3 = Color3.new(1, 1, 1)
verify.TextSize = 17
verify.Font = Enum.Font.GothamBold
verify.Parent = frame

Instance.new("UICorner", verify).CornerRadius =
    UDim.new(0, 8)

-- MENSAJE
local message = Instance.new("TextLabel")
message.Size = UDim2.new(1, -30, 0, 30)
message.Position = UDim2.fromOffset(15, 290)
message.BackgroundTransparency = 1
message.Text = ""
message.TextColor3 = Color3.fromRGB(255, 75, 75)
message.TextSize = 14
message.Font = Enum.Font.GothamBold
message.Parent = frame

-- SISTEMA DE CARGA
local function startLoading()

    frame.Visible = false

    local overlay = Instance.new("Frame")
    overlay.Size = UDim2.fromScale(1, 1)
    overlay.BackgroundTransparency = 1
    overlay.BorderSizePixel = 0
    overlay.Parent = gui

    -- PANEL
    local panel = Instance.new("Frame")
    panel.Size = UDim2.fromOffset(340, 100)
    panel.Position = UDim2.new(0.5, -170, 0.5, -50)
    panel.BackgroundTransparency = 1
    panel.Parent = overlay

    -- TEXTO
    local loading = Instance.new("TextLabel")
    loading.Size = UDim2.new(1, 0, 0, 35)
    loading.BackgroundTransparency = 1
    loading.Text = "LOADING MESSI SYSTEM"
    loading.TextColor3 = BLUE
    loading.TextSize = 20
    loading.Font = Enum.Font.GothamBold
    loading.Parent = panel

    -- PUNTOS
    local dots = {}

    for i = 1, 5 do
        local dot = Instance.new("Frame")
        dot.Size = UDim2.fromOffset(12, 12)
        dot.Position = UDim2.new(
            0.5,
            (i - 1) * 22 - 55,
            0,
            55
        )
        dot.BackgroundColor3 = BLUE
        dot.BackgroundTransparency = 0.75
        dot.BorderSizePixel = 0
        dot.Parent = panel

        Instance.new("UICorner", dot).CornerRadius =
            UDim.new(1, 0)

        table.insert(dots, dot)
    end

    -- PARPADEO SUAVE DEL TEXTO
    local blink = TweenService:Create(
        loading,
        TweenInfo.new(
            0.45,
            Enum.EasingStyle.Sine,
            Enum.EasingDirection.InOut,
            -1,
            true
        ),
        {TextTransparency = 0.65}
    )

    blink:Play()

    -- ANIMACION DE PUNTOS
    local running = true

    task.spawn(function()
        while running do
            for _, dot in ipairs(dots) do
                if not running then break end

                dot.BackgroundTransparency = 0
                task.wait(0.12)
                dot.BackgroundTransparency = 0.75
            end
        end
    end)

    -- DURACION EXACTA: 8 SEGUNDOS
    task.wait(8)

    running = false
    blink:Cancel()

    if closed then return end

    overlay:Destroy()

    -- PANTALLA FINAL
    local shutdown = Instance.new("Frame")
    shutdown.Size = UDim2.fromScale(1, 1)
    shutdown.BackgroundColor3 = Color3.fromRGB(0, 0, 5)
    shutdown.BorderSizePixel = 0
    shutdown.Parent = gui

    local shutdownText = Instance.new("TextLabel")
    shutdownText.Size = UDim2.new(1, 0, 0, 150)
    shutdownText.Position = UDim2.new(0, 0, 0.5, -75)
    shutdownText.BackgroundTransparency = 1
    shutdownText.Text =
        "MESSI SYSTEM\n\nACCESS DENIED\n\nCLOSING SESSION..."
    shutdownText.TextColor3 = BLUE
    shutdownText.TextSize = 25
    shutdownText.Font = Enum.Font.GothamBold
    shutdownText.Parent = shutdown

    task.wait(3)

    if not closed then
        player:Kick("MESSI SYSTEM - SESSION CLOSED")
    end
end

-- VERIFICAR KEY
verify.MouseButton1Click:Connect(function()

    if busy or closed then return end

    if input.Text == correctKey then

        busy = true

        message.TextColor3 =
            Color3.fromRGB(80, 255, 140)

        message.Text = "KEY ACCEPTED!"

        verify.Active = false
        input.Active = false

        task.wait(0.5)

        if not closed then
            startLoading()
        end

    else

        message.TextColor3 =
            Color3.fromRGB(255, 75, 75)

        message.Text = "INVALID PASSWORD!"

    end
end)
