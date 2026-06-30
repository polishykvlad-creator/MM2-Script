--====================================================================--
--           MM2 VISUAL TRADE SPOOFER v6.0 (HOTKEY EDITION)           --
--====================================================================--
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")

-- Повне очищення попередніх скриптів
if PlayerGui:FindFirstChild("MM2_V6_Final") then 
    PlayerGui["MM2_V6_Final"]:Destroy() 
end

-- Створення класичного UI (1-в-1 як перша версія)
local sg = Instance.new("ScreenGui")
sg.Name = "MM2_V6_Final"
sg.ResetOnSpawn = false
sg.DisplayOrder = 999999 -- Максимальний пріоритет поверх усіх вікон геймплею
sg.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 290, 0, 150)
MainFrame.Position = UDim2.new(0.5, -145, 0.12, 0) -- Піднято вгору, щоб не перекривати центр трейду
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MainFrame.BorderSizePixel = 1
MainFrame.BorderColor3 = Color3.fromRGB(200, 50, 50) -- Класична червона рамка
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = sg

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 35)
Title.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
Title.Text = "  MM2 Spoof v6.0 | Academic Project"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = MainFrame

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 40)
StatusLabel.Position = UDim2.new(0, 10, 0, 45)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "СПОСТЕРЕЖЕННЯ [ Гарячі клавіші активні ]"
StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
StatusLabel.Font = Enum.Font.SourceSans
StatusLabel.TextSize = 14
StatusLabel.Parent = MainFrame

local InstructionLabel = Instance.new("TextLabel")
InstructionLabel.Size = UDim2.new(1, -20, 0, 50)
InstructionLabel.Position = UDim2.new(0, 10, 0, 90)
InstructionLabel.BackgroundTransparency = 1
InstructionLabel.Text = "Натисни [ X ] у трейді — ЗАМОРОЗИТИ НІЖ\nНатисни [ Z ] — СКИДАННЯ СИСТЕМИ"
InstructionLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
InstructionLabel.Font = Enum.Font.SourceSansItalic
InstructionLabel.TextSize = 13
InstructionLabel.Parent = MainFrame

-- Округлення елементів структури
pcall(function()
    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 6)
end)

-- Сповіщення про успішну ініціалізацію в чат
pcall(function()
    game:GetService("StarterGui"):SetCore("ChatMakeSystemMessage", {
        Text = "[PROJECT 6.0]: Скрипт успішно запущено. Використовуй клавіші X та Z під час трейду.",
        Color = Color3.fromRGB(200, 50, 50),
        Font = Enum.Font.SourceSansBold,
        TextSize = 15
    })
end)

--====================================================================--
--                      КЛІЄНТСЬКА ЛОГІКА ХОТКЕЇВ                      --
--====================================================================--
local isSpoofingActive = false
local tradeCache = {}

-- Функція фіксації та підміни візуальних даних
local function runVisualSpoof()
    pcall(function()
        local tradeGui = PlayerGui:FindFirstChild("Trade", true) or PlayerGui:FindFirstChild("TradeGui", true) or PlayerGui:FindFirstChild("Trading", true)
        
        if tradeGui and tradeGui.Visible then
            local mySlots = tradeGui:FindFirstChild("YourOffer", true) or tradeGui:FindFirstChild("MySlots", true) or tradeGui:FindFirstChild("Container", true)
            
            if mySlots then
                for _, slot in pairs(mySlots:GetChildren()) do
                    local img = slot:IsA("ImageLabel") and slot or slot:FindFirstChildOfClass("ImageLabel")
                    
                    -- Якщо режим увімкнено і ми знайшли картинку — запам'ятовуємо її
                    if img and img.Image ~= "" and img.Image ~= "rbxassetid://0" then
                        if not tradeCache[slot] then
                            tradeCache[slot] = img.Image
                        end
                    end
                    
                    -- Спроба гри очистити слот (коли ти забрала ніж) перехоплюється тут:
                    if slot and tradeCache[slot] and (not img or img.Image == "" or img.Image == "rbxassetid://0") then
                        if img then
                            img.Image = tradeCache[slot]
                            img.ImageTransparency = 0
                            img.Visible = true
                        end
                        
                        local textLabel = slot:FindFirstChildOfClass("TextLabel") or slot:FindFirstChild("ItemName")
                        if textLabel then
                            textLabel.Visible = true
                            textLabel.TextTransparency = 0
                        end
                    end
                end
            end
        end
    end)
end

-- Постійне фонове відстеження процесу
task.spawn(function()
    while true do
        if isSpoofingActive then
            runVisualSpoof()
        end
        task.wait(0.05) -- Надвисока частота опитування пам'яті для ідеальної плавності
    end
end)

-- Обробка натискань клавіш (Захищає від перекриття мишкою)
UserInputService.InputBegan:Connect(function(input, gameProcessedEvent)
    -- Натискання клавіші X активує заморозку картинок
    if input.KeyCode == Enum.KeyCode.X then
        isSpoofingActive = true
        StatusLabel.Text = "СТАТУС: ФЕЙК-ТРЕЙД АКТИВОВАНО (ЗАМОРОЖЕНО)"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 120) -- Зелений
        
    -- Натискання клавіші Z повністю очищає кеш і повертає все як було
    elseif input.KeyCode == Enum.KeyCode.Z then
        isSpoofingActive = false
        tradeCache = {}
        StatusLabel.Text = "СТАТУС: СИСТЕМУ СКИНУТО. ОЧІКУВАННЯ КЛАВІШІ X"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 255, 0) -- Жовтий
    end
end)
