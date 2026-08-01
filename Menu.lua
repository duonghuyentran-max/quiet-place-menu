local ScreenGui = Instance.new("ScreenGui")
local MainMenu = Instance.new("Frame")
local CloseBtn = Instance.new("TextButton")
local Title = Instance.new("TextLabel")
local MiniLogo = Instance.new("ImageButton")
local UICorner1 = Instance.new("UICorner")
local UICorner2 = Instance.new("UICorner")
local UICorner3 = Instance.new("UICorner")

-- Hệ thống chống mất giao diện khi nhân vật Reset
local ParentContainer = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Parent = ParentContainer
ScreenGui.ResetOnSpawn = false

-- THIẾT LẬP MENU CHÍNH
MainMenu.Name = "MainMenu"
MainMenu.Parent = ScreenGui
MainMenu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainMenu.Position = UDim2.new(0.5, -125, 0.5, -135)
MainMenu.Size = UDim2.new(0, 250, 0, 270) -- Tăng chiều cao để chứa đủ 3 nút bấm
MainMenu.Active = true

-- Hệ thống kéo thả chống lỗi cảm ứng trên Delta
local UserInputService = game:GetService("UserInputService")
local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end
makeDraggable(MainMenu)

UICorner1.CornerRadius = UDim.new(0, 12)
UICorner1.Parent = MainMenu

Title.Name = "Title"
Title.Parent = MainMenu
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 12, 0, 10)
Title.Size = UDim2.new(0, 180, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "QUIET PLACE CHEAT"
Title.TextColor3 = Color3.fromRGB(255, 60, 60)
Title.TextSize = 16

CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = MainMenu
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Position = UDim2.new(1, -35, 0, 12)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 14
UICorner2.CornerRadius = UDim.new(0, 6)
UICorner2.Parent = CloseBtn

-- THIẾT LẬP LOGO THU NHỎ
MiniLogo.Name = "MiniLogo"
MiniLogo.Parent = ScreenGui
MiniLogo.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MiniLogo.Position = UDim2.new(0.05, 0, 0.2, 0)
MiniLogo.Size = UDim2.new(0, 50, 0, 50)
MiniLogo.Image = "rbxassetid://6015091849"
MiniLogo.Visible = false
MiniLogo.Active = true
makeDraggable(MiniLogo)
UICorner3.CornerRadius = UDim.new(1, 0)
UICorner3.Parent = MiniLogo

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- BỘ TỪ ĐIỂN TỰ ĐỘNG DỊCH TIẾNG VIỆT CHO ĐỒ VẬT (Bổ sung thêm từ tùy ý bạn)
local TranslationTable = {
    ["Brick"] = "Cục Gạch",
    ["Stone"] = "Viên Đá",
    ["Rock"] = "Hòn Đá",
    ["Flashlight"] = "Đèn Pin",
    ["Battery"] = "Cục Pin",
    ["Medkit"] = "Hộp Y Tế",
    ["Bandage"] = "Băng Gạc",
    ["Water"] = "Chai Nước",
    ["Bottle"] = "Chai Thủy Tinh",
    ["Gun"] = "Khẩu Súng",
    ["Pistol"] = "Súng Lục",
    ["Shotgun"] = "Súng Săn",
    ["Ammo"] = "Hộp Đạn",
    ["Key"] = "Chìa Khóa",
    ["Coin"] = "Đồng Xu",
    ["Sound Meter"] = "Máy Đo Tiếng Ồn"
}

local function translateName(englishName)
    for eng, vie in pairs(TranslationTable) do
        if string.find(string.lower(englishName), string.lower(eng)) then
            return vie
        end
    end
    return englishName -- Nếu đồ vật lạ không có trong từ điển thì giữ nguyên tên gốc của game
end

-- ==========================================
-- 3. NÚT 1: ESP QUÁI VẬT (MÀU ĐỎ)
-- ==========================================
local EspMonsterButton = Instance.new("TextButton")
local UICornerBtn1 = Instance.new("UICorner")
EspMonsterButton.Parent = MainMenu
EspMonsterButton.Size = UDim2.new(0, 210, 0, 45)
EspMonsterButton.Position = UDim2.new(0, 20, 0, 60)
EspMonsterButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
EspMonsterButton.Font = Enum.Font.GothamBold
EspMonsterButton.Text = "ESP Quái: OFF 🔴"
EspMonsterButton.TextColor3 = Color3.fromRGB(220, 220, 220)
EspMonsterButton.TextSize = 14
UICornerBtn1.CornerRadius = UDim.new(0, 8)
UICornerBtn1.Parent = EspMonsterButton

local MonsterEspEnabled = false
EspMonsterButton.MouseButton1Click:Connect(function()
    MonsterEspEnabled = not MonsterEspEnabled
    if MonsterEspEnabled then
        EspMonsterButton.Text = "ESP Quái: ON 🟢"
        EspMonsterButton.BackgroundColor3 = Color3.fromRGB(35, 120, 35)
    else
        EspMonsterButton.Text = "ESP Quái: OFF 🔴"
        EspMonsterButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        for _, model in pairs(workspace:GetDescendants()) do
            if model.Name == "Monster_ESP_Gui" then model:Destroy() end
        end
    end
end)

-- ==========================================
-- 4. NÚT 2: ESP NGƯỜI CHƠI (MÀU XANH LÁ)
-- ==========================================
local EspPlayerButton = Instance.new("TextButton")
local UICornerBtn2 = Instance.new("UICorner")
EspPlayerButton.Parent = MainMenu
EspPlayerButton.Size = UDim2.new(0, 210, 0, 45)
EspPlayerButton.Position = UDim2.new(0, 20, 0, 115)
EspPlayerButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
EspPlayerButton.Font = Enum.Font.GothamBold
EspPlayerButton.Text = "ESP Người: OFF 🔴"
EspPlayerButton.TextColor3 = Color3.fromRGB(220, 220, 220)
EspPlayerButton.TextSize = 14
UICornerBtn2.CornerRadius = UDim.new(0, 8)
UICornerBtn2.Parent = EspPlayerButton

local PlayerEspEnabled = false
EspPlayerButton.MouseButton1Click:Connect(function()
    PlayerEspEnabled = not PlayerEspEnabled
    if PlayerEspEnabled then
        EspPlayerButton.Text = "ESP Người: ON 🟢"
        EspPlayerButton.BackgroundColor3 = Color3.fromRGB(35, 120, 35)
    else
        EspPlayerButton.Text = "ESP Người: OFF 🔴"
        EspPlayerButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        for _, model in pairs(workspace:GetDescendants()) do
            if model.Name == "Player_ESP_Gui" then model:Destroy() end
        end
    end
end)

-- ==========================================
-- 5. NÚT 3: ESP ĐỒ VẬT (MÀU XANH DƯƠNG - KHÔNG MÉT - DỊCH TIẾNG VIỆT)
-- ==========================================
local EspItemButton = Instance.new("TextButton")
local UICornerBtn3 = Instance.new("UICorner")
EspItemButton.Parent = MainMenu
EspItemButton.Size = UDim2.new(0, 210, 0, 45)
EspItemButton.Position = UDim2.new(0, 20, 0, 170) -- Nằm dưới nút ESP Người
EspItemButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
EspItemButton.Font = Enum.Font.GothamBold
EspItemButton.Text = "ESP Đồ Vật: OFF 🔴"
EspItemButton.TextColor3 = Color3.fromRGB(220, 220, 220)
EspItemButton.TextSize = 14
UICornerBtn3.CornerRadius = UDim.new(0, 8)
UICornerBtn3.Parent = EspItemButton

local ItemEspEnabled = false
EspItemButton.MouseButton1Click:Connect(function()
    ItemEspEnabled = not ItemEspEnabled
    if ItemEspEnabled then
        EspItemButton.Text = "ESP Đồ Vật: ON 🟢"
        EspItemButton.BackgroundColor3 = Color3.fromRGB(35, 120, 35)
    else
        EspItemButton.Text = "ESP Đồ Vật: OFF 🔴"
        EspItemButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        for _, model in pairs(workspace:GetDescendants()) do
            if model.Name == "Item_ESP_Gui" then model:Destroy() end
        end
    end
end)

-- ==========================================
-- 6. HỆ THỐNG QUÉT MULTI-ESP THÔNG MINH
-- ==========================================
task.spawn(function()
    while true do
        local localChar = LocalPlayer.Character
        local localRoot = localChar and localChar:FindFirstChild("HumanoidRootPart")
        
        for _, obj in pairs(workspace:GetDescendants()) do
            -- A. QUÉT QUÁI VẬT VÀ NGƯỜI CHƠI (Cơ chế Model Character)
            if obj:IsA("Model") and obj ~= localChar and obj:FindFirstChild("Humanoid") and obj:FindFirstChild("HumanoidRootPart") then
                local targetRoot = obj.HumanoidRootPart
                local targetPlayer = Players:GetPlayerFromCharacter(obj)
                
                -- ESP QUÁI VẬT
                if not targetPlayer and MonsterEspEnabled then
                    local espGui = obj:FindFirstChild("Monster_ESP_Gui")
                    if not espGui then
                        espGui = Instance.new("BillboardGui")
                        espGui.Name = "Monster_ESP_Gui"
                        espGui.AlwaysOnTop = true
                        espGui.Size = UDim2.new(0, 100, 0, 100)
                        espGui.Adornee = targetRoot
                        espGui.Parent = obj
                        
                        local dot = Instance.new("Frame")
                        local dotCorner = Instance.new("UICorner")
                        dot.Size = UDim2.new(0, 12, 0, 12)
                        dot.Position = UDim2.new(0.5, -6, 0.5, -6)
                        dot.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        dotCorner.CornerRadius = UDim.new(1, 0)
                        dotCorner.Parent = dot; dot.Parent = espGui
                        
                        local labelName = Instance.new("TextLabel")
                        labelName.Size = UDim2.new(1, 0, 0, 20)
                            
