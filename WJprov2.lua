-- ============================================
-- 🌸 WJ PRO v2 - ЗАГРУЗЧИК (ФИНАЛ)
-- ============================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local HttpService = game:GetService("HttpService")

-- ===== ССЫЛКИ (ЗАМЕНИ НА СВОИ) =====

-- Ссылка на API твоего бота в Railway (НЕ МЕНЯЙ, ЕСЛИ НЕ МЕНЯЛ БОТА)
local API_URL = "https://nodejs-production-2460.up.railway.app/check_key"

-- ⚠️ СЮДА ВСТАВЬ ССЫЛКУ НА СВОЙ ПЕРВЫЙ (ОБЫЧНЫЙ) СКРИПТ
-- (Тот, где одежда, аксессуары, FLY, спидхак, админ-панель)
local STANDART_URL = "https://raw.githubusercontent.com/ТВОЙ_АККАУНТ/НАЗВАНИЕ_РЕПО/main/ТВОЙ_СКРИПТ.lua"

-- ⚠️ СЮДА ВСТАВЬ ССЫЛКУ НА ВТОРОЙ (ПРЕМИУМ) СКРИПТ
-- (Мы НИЧЕГО не меняем внутри, он грузится как есть)
local PREMIUM_URL = "https://raw.githubusercontent.com/Fake50/loader/refs/heads/main/obf_29922uiF8RSAq66127z6Tf7OOh6K88vbkiCs80v37DY7b3f6T581HLo6O1D7416W%20(1).lua"

-- ============================================

-- ФУНКЦИЯ ПРОВЕРКИ КЛЮЧА ЧЕРЕЗ БОТА
local function checkKey(key)
    local success, response = pcall(function()
        return request({
            Url = API_URL,
            Method = "POST",
            Headers = {["Content-Type"] = "application/json"},
            Body = HttpService:JSONEncode({key = key})
        })
    end)

    if success and response and response.Body then
        local data = HttpService:JSONDecode(response.Body)
        return data.success, data.tariff
    end
    return false, nil
end

-- ============================================
-- ВЕСЬ ТВОЙ СТАРЫЙ КОД (С ПРИВЕТСТВИЕМ, ВЫБОРОМ ТАРИФА И Т.Д.)
-- ТЫ ВСТАВЛЯЕШЬ ЕГО СЮДА ВМЕСТО МОЕГО ПРИМЕРА
-- ============================================

local function showActivation()
    -- ===== ПРИМЕР ПРОСТОГО ИНТЕРФЕЙСА =====
    -- Ты можешь заменить это на своё красивое меню
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "WJ_Loader"
    gui.Parent = LocalPlayer.PlayerGui
    gui.ResetOnSpawn = false

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 400, 0, 220)
    frame.Position = UDim2.new(0.5, -200, 0.5, -110)
    frame.BackgroundColor3 = Color3.fromRGB(18, 12, 32)
    frame.BorderSizePixel = 2
    frame.BorderColor3 = Color3.fromRGB(255, 100, 200)
    frame.Parent = gui
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 14)
    corner.Parent = frame

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.Text = "🌸 WJ PRO v2"
    title.TextColor3 = Color3.fromRGB(255, 150, 200)
    title.BackgroundTransparency = 1
    title.Font = Enum.Font.GothamBold
    title.TextSize = 18
    title.Parent = frame

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0.8, 0, 0, 35)
    box.Position = UDim2.new(0.1, 0, 0.25, 0)
    box.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.PlaceholderText = "Введите ключ из Telegram"
    box.Font = Enum.Font.Gotham
    box.TextSize = 15
    box.Parent = frame
    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 8)
    bCorner.Parent = box

    local enter = Instance.new("TextButton")
    enter.Size = UDim2.new(0.3, 0, 0, 35)
    enter.Position = UDim2.new(0.35, 0, 0.65, 0)
    enter.BackgroundColor3 = Color3.fromRGB(30, 80, 200)
    enter.TextColor3 = Color3.fromRGB(255, 255, 255)
    enter.Text = "Войти"
    enter.Font = Enum.Font.GothamBold
    enter.TextSize = 15
    enter.Parent = frame
    local eCorner = Instance.new("UICorner")
    eCorner.CornerRadius = UDim.new(0, 8)
    eCorner.Parent = enter

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(0.9, 0, 0, 20)
    status.Position = UDim2.new(0.05, 0, 0.85, 0)
    status.Text = "Введите ключ из Telegram"
    status.TextColor3 = Color3.fromRGB(200, 180, 200)
    status.BackgroundTransparency = 1
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    status.Parent = frame

    -- ЛОГИКА НАЖАТИЯ
    enter.MouseButton1Click:Connect(function()
        local key = box.Text
        status.Text = "⏳ Проверка..."
        status.TextColor3 = Color3.fromRGB(255, 255, 100)

        local isValid, tariff = checkKey(key)

        if isValid then
            status.Text = "✅ Ключ верный! Загрузка..."
            status.TextColor3 = Color3.fromRGB(100, 255, 100)
            task.wait(0.5)
            gui:Destroy()

            if tariff == "Premium" then
                -- ПРЕМИУМ ЗАГРУЖАЕТСЯ БЕЗ ИЗМЕНЕНИЙ
                loadstring(game:HttpGet(PREMIUM_URL))()
            else
                -- ОБЫЧНЫЙ ЗАГРУЖАЕТСЯ ПО ТВОЕЙ ССЫЛКЕ
                loadstring(game:HttpGet(STANDART_URL))()
            end
        else
            status.Text = "❌ Неверный ключ!"
            status.TextColor3 = Color3.fromRGB(255, 100, 100)
        end
    end)
end

-- ===== ЗАПУСК =====
showActivation()
