-- [[ ZAPXHUB - Телепорт с кнопкой Закрыть ]] --

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Удаляем старую копию перед запуском
local oldUi = LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("ZapxHubTeleport")
if oldUi then oldUi:Destroy() end

-- Создаем GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZapxHubTeleport"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- Главное окно
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 420, 0, 300)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -150)
MainFrame.BackgroundColor3 = Color3.fromRGB(5, 15, 5)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true 
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(80, 255, 80)
MainStroke.Thickness = 3
MainStroke.Parent = MainFrame

-- КНОПКА ЗАКРЫТЬ (Крестик)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseButton"
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 10)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(200, 50, 50) -- Красный крестик
CloseBtn.TextSize = 20
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Parent = MainFrame

-- Логика закрытия окна
CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Логотип ZAPXHUB (сдвинут чуть левее кнопки закрыть)
local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(0, 100, 0, 30)
LogoText.Position = UDim2.new(1, -140, 0, 10)
LogoText.BackgroundTransparency = 1
LogoText.Text = "ZAPXHUB"
LogoText.TextColor3 = Color3.fromRGB(80, 255, 80)
LogoText.TextSize = 18
LogoText.Font = Enum.Font.FredokaOne
LogoText.Parent = MainFrame

-- Поле поиска
local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(0, 180, 0, 30)
SearchBox.Position = UDim2.new(0, 15, 0, 10)
SearchBox.BackgroundColor3 = Color3.fromRGB(10, 35, 10)
SearchBox.Text = ""
SearchBox.PlaceholderText = "SEARCH PLAYER.."
SearchBox.PlaceholderColor3 = Color3.fromRGB(40, 100, 40)
SearchBox.TextColor3 = Color3.fromRGB(80, 255, 80)
SearchBox.TextSize = 14
SearchBox.Font = Enum.Font.SourceSansBold
SearchBox.ClearTextOnFocus = false
SearchBox.Parent = MainFrame

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 10)
SearchCorner.Parent = SearchBox

local SearchStroke = Instance.new("UIStroke")
SearchStroke.Color = Color3.fromRGB(40, 120, 40)
SearchStroke.Thickness = 1
SearchStroke.Parent = SearchBox

-- Зона прокрутки
local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -30, 1, -100)
ScrollFrame.Position = UDim2.new(0, 15, 0, 55)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 255, 80)
ScrollFrame.Parent = MainFrame

local ListLayout = Instance.new("UIListLayout")
ListLayout.Padding = UDim.new(0, 6)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder
ListLayout.Parent = ScrollFrame

-- Зелёная кнопка Телепорта
local TeleportBtn = Instance.new("TextButton")
TeleportBtn.Name = "TeleportButton"
TeleportBtn.Size = UDim2.new(0, 200, 0, 35)
TeleportBtn.Position = UDim2.new(0.5, -100, 1, -42)
TeleportBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 50)
TeleportBtn.Text = "TELEPORT PLAYER"
TeleportBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportBtn.TextSize = 15
TeleportBtn.Font = Enum.Font.SourceSansBold
TeleportBtn.Visible = false
TeleportBtn.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 10)
BtnCorner.Parent = TeleportBtn

local SelectedPlayer = nil

ListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, ListLayout.AbsoluteContentSize.Y + 10)
end)

-- Создание карточки игрока
local function createPlayerCard(player)
    if player == LocalPlayer then return end

    local Card = Instance.new("TextButton")
    Card.Name = player.Name
    Card.Size = UDim2.new(1, -4, 0, 45)
    Card.BackgroundColor3 = Color3.fromRGB(10, 25, 10)
    Card.Text = ""
    Card.Parent = ScrollFrame

    local CardCorner = Instance.new("UICorner")
    CardCorner.CornerRadius = UDim.new(0, 10)
    CardCorner.Parent = Card

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Color = Color3.fromRGB(30, 80, 30)
    CardStroke.Thickness = 1
    CardStroke.Parent = Card

    -- Иконка профиля
    local IconLabel = Instance.new("TextLabel")
    IconLabel.Size = UDim2.new(0, 30, 1, 0)
    IconLabel.Position = UDim2.new(0, 10, 0, 0)
    IconLabel.BackgroundTransparency = 1
    IconLabel.Text = "👤"
    IconLabel.TextSize = 18
    IconLabel.Parent = Card

    -- Имя
    local NameLabel = Instance.new("TextLabel")
    NameLabel.Size = UDim2.new(1, -90, 1, 0)
    NameLabel.Position = UDim2.new(0, 45, 0, 0)
    NameLabel.BackgroundTransparency = 1
    NameLabel.Text = player.DisplayName .. " (@" .. player.Name .. ")"
    NameLabel.TextColor3 = Color3.fromRGB(80, 255, 80)
    NameLabel.TextSize = 14
    NameLabel.Font = Enum.Font.SourceSansBold
    NameLabel.TextXAlignment = Enum.TextXAlignment.Left
    NameLabel.Parent = Card

    -- Индикатор галочки
    local CheckLabel = Instance.new("TextLabel")
    CheckLabel.Name = "CheckLabel"
    CheckLabel.Size = UDim2.new(0, 30, 1, 0)
    CheckLabel.Position = UDim2.new(1, -40, 0, 0)
    CheckLabel.BackgroundTransparency = 1
    CheckLabel.Text = "[  ]"
    CheckLabel.TextColor3 = Color3.fromRGB(40, 100, 40)
    CheckLabel.TextSize = 14
    CheckLabel.Font = Enum.Font.SourceSansBold
    CheckLabel.Parent = Card

    -- Клик по игроку
    Card.MouseButton1Click:Connect(function()
        for _, child in ipairs(ScrollFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 = Color3.fromRGB(10, 25, 10)
                child.UIStroke.Color = Color3.fromRGB(30, 80, 30)
                if child:FindFirstChild("CheckLabel") then
                    child.CheckLabel.Text = "[  ]"
                    child.CheckLabel.TextColor3 = Color3.fromRGB(40, 100, 40)
                end
            end
        end

        SelectedPlayer = player
        Card.BackgroundColor3 = Color3.fromRGB(15, 45, 15)
        Card.UIStroke.Color = Color3.fromRGB(80, 255, 80)
        CheckLabel.Text = "[✓]"
        CheckLabel.TextColor3 = Color3.fromRGB(80, 255, 80)

        TeleportBtn.Visible = true
    end)
end

local function refreshList()
    for _, child in ipairs(ScrollFrame:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        createPlayerCard(player)
    end
end

Players.PlayerAdded:Connect(refreshList)
Players.PlayerRemoving:Connect(function(player)
    if SelectedPlayer == player then
        SelectedPlayer = nil
        TeleportBtn.Visible = false
    end
    refreshList()
end)
refreshList()

-- Поиск
SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
    local text = SearchBox.Text:lower()
    for _, card in ipairs(ScrollFrame:GetChildren()) do
        if card:IsA("TextButton") then
            local p = Players:FindFirstChild(card.Name)
            if p then
                if text == "" or p.Name:lower():sub(1, #text) == text or p.DisplayName:lower():sub(1, #text) == text then
                    card.Visible = true
                else
                    card.Visible = false
                end
            end
        end
    end
end)

-- Телепортация
TeleportBtn.MouseButton1Click:Connect(function()
    if SelectedPlayer and SelectedPlayer.Character then
        local targetRoot = SelectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        
        if myRoot and targetRoot then
            myRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 3.5, 0)
        end
    end
end)
