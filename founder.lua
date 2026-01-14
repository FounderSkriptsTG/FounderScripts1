-- [[ BODYCAM NPC ESP FIXED ]] --
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")

-- 1. ЭФФЕКТ BODYCAM (FOV и Тряска)
Camera.FieldOfView = 110
RunService.RenderStepped:Connect(function()
    local char = game.Players.LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then
        local move = char.Humanoid.MoveDirection.Magnitude
        local sway = math.sin(tick() * 8) * 0.04 * move
        Camera.CFrame = Camera.CFrame * CFrame.Angles(0, 0, sway)
    end
end)

-- 2. ESP НА БОТОВ (Ищет всех NPC в Workspace)
local function ApplyNpcEsp(obj)
    -- Проверяем, что это бот (есть Humanoid и это не ты)
    if obj:IsA("Model") and obj:FindFirstChild("Humanoid") and not game.Players:GetPlayerFromCharacter(obj) then
        
        -- Убираем старый ESP, если есть
        if obj:FindFirstChild("BotHighlight") then obj.BotHighlight:Destroy() end

        local highlight = Instance.new("Highlight")
        highlight.Name = "BotHighlight"
        highlight.Parent = obj
        highlight.Adornee = obj
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.FillColor = Color3.fromRGB(255, 0, 0) -- Враги КРАСНЫЕ
        highlight.FillTransparency = 0.4
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    end
end

-- Сканируем весь мир на наличие ботов
local function ScanWorld()
    for _, item in pairs(workspace:GetDescendants()) do
        ApplyNpcEsp(item)
    end
end

-- Постоянная проверка новых ботов
workspace.DescendantAdded:Connect(ApplyNpcEsp)

-- Запуск сканирования
task.spawn(function()
    while true do
        ScanWorld()
        task.wait(5) -- Обновляем раз в 5 сек, чтобы не лагало на Delta
    end
end)

print("NPC ESP LOADED - Враги-боты теперь красные")
