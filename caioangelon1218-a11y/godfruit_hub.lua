--========================================
--            GODFRUIT HUB
--          INTERFACE ORGANIZADA
--             Criador: Caio
--         Ajustado para Delta Mobile
--========================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui", 10)

local old = PlayerGui:FindFirstChild("GodFruitHub")
if old then old:Destroy() end

-- CORES: AZUL NEON + PRETO
local Neon   = Color3.fromRGB(0, 200, 255)
local Neon2  = Color3.fromRGB(0, 150, 220)
local Dark   = Color3.fromRGB(10, 12, 16)
local Dark2  = Color3.fromRGB(20, 24, 32)
local White  = Color3.fromRGB(235, 240, 250)
local Green  = Color3.fromRGB(60, 190, 110)
local Red    = Color3.fromRGB(210, 70, 70)
local Yellow = Color3.fromRGB(230, 200, 70)

--========================================
--  CONFIGURAÇÃO
--========================================
local FORCE_SEA   = 1
local FORCE_LEVEL = nil
local MAX_LEVEL   = 2800

--========================================
--                GUI
--========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GodFruitHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 460, 0, 360)
Main.Position = UDim2.new(0.5, -230, 0.5, -180)
Main.BackgroundColor3 = Dark
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local StrokeOuter = Instance.new("UIStroke")
StrokeOuter.Color = Neon
StrokeOuter.Thickness = 2
StrokeOuter.Transparency = 0.3
StrokeOuter.Parent = Main

local StrokeInner = Instance.new("UIStroke")
StrokeInner.Color = Neon
StrokeInner.Thickness = 1
StrokeInner.Transparency = 0
StrokeInner.Parent = Main

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 36)
TitleBar.BackgroundColor3 = Neon
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "GODFRUIT HUB  •  Caio"
Title.TextColor3 = Dark
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = TitleBar

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 30, 0, 30)
Minimize.Position = UDim2.new(1, -34, 0, 3)
Minimize.BackgroundColor3 = Dark
Minimize.Text = "–"
Minimize.TextColor3 = Neon
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 18
Minimize.BorderSizePixel = 0
Minimize.Parent = TitleBar
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 6)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 130, 1, -46)
Sidebar.Position = UDim2.new(0, 10, 0, 44)
Sidebar.BackgroundColor3 = Dark2
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 8)

local SidebarList = Instance.new("UIListLayout")
SidebarList.Padding = UDim.new(0, 6)
SidebarList.Parent = Sidebar

local SidebarPad = Instance.new("UIPadding")
SidebarPad.PaddingTop = UDim.new(0, 8)
SidebarPad.PaddingLeft = UDim.new(0, 8)
SidebarPad.PaddingRight = UDim.new(0, 8)
SidebarPad.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -155, 1, -46)
Content.Position = UDim2.new(0, 145, 0, 44)
Content.BackgroundColor3 = Dark2
Content.BorderSizePixel = 0
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

local PageHolder = Instance.new("Frame")
PageHolder.Size = UDim2.new(1, -16, 1, -38)
PageHolder.Position = UDim2.new(0, 8, 0, 8)
PageHolder.BackgroundTransparency = 1
PageHolder.Parent = Content

local LogBar = Instance.new("TextLabel")
LogBar.Size = UDim2.new(1, -16, 0, 22)
LogBar.Position = UDim2.new(0, 8, 1, -30)
LogBar.BackgroundColor3 = Color3.fromRGB(5, 8, 12)
LogBar.BorderSizePixel = 0
LogBar.Text = "Pronto."
LogBar.TextColor3 = Yellow
LogBar.Font = Enum.Font.Code
LogBar.TextSize = 11
LogBar.TextXAlignment = Enum.TextXAlignment.Left
LogBar.Parent = Content
Instance.new("UICorner", LogBar).CornerRadius = UDim.new(0, 6)

local function Log(msg, cor)
    if LogBar and LogBar.Parent then
        LogBar.Text = "• " .. tostring(msg)
        LogBar.TextColor3 = cor or Yellow
    end
    print("[GodFruit] " .. tostring(msg))
end

--========================================
--          SISTEMA DE ABAS
--========================================
local Tabs, Pages = {}, {}

local function CreateTab(name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 28)
    btn.BackgroundColor3 = Dark
    btn.Text = name
    btn.TextColor3 = White
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 11
    btn.BorderSizePixel = 0
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = PageHolder

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 5)
    layout.Parent = page
    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 8)
    end)

    Tabs[name] = btn
    Pages[name] = page
    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Pages) do p.Visible = false end
        for _, t in pairs(Tabs) do
            t.BackgroundColor3 = Dark
            t.TextColor3 = White
        end
        page.Visible = true
        btn.BackgroundColor3 = Neon
        btn.TextColor3 = Dark
    end)
    return page
end

local function AddButton(page, text, cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 28)
    b.BackgroundColor3 = Dark
    b.Text = text
    b.TextColor3 = White
    b.Font = Enum.Font.Gotham
    b.TextSize = 11
    b.BorderSizePixel = 0
    b.Parent = page
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)

    local bs = Instance.new("UIStroke")
    bs.Color = Neon2
    bs.Thickness = 1
    bs.Transparency = 0.5
    bs.Parent = b

    b.MouseButton1Click:Connect(function()
        b.BackgroundColor3 = Neon
        b.TextColor3 = Dark
        bs.Transparency = 0
        task.delay(0.15, function()
            if b and b.Parent then
                b.BackgroundColor3 = Dark
                b.TextColor3 = White
                bs.Transparency = 0.5
            end
        end)
        local ok, err = pcall(cb)
        if not ok then Log("ERRO: " .. tostring(err), Red) end
    end)
    return b
end

local function AddLabel(page, text, color)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -8, 0, 18)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or White
    l.Font = Enum.Font.Gotham
    l.TextSize = 10
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = page
    return l
end

--========================================
--  NÍVEL
--========================================
local function GetPlayerLevel()
    if FORCE_LEVEL then return FORCE_LEVEL end
    local ls = Player:FindFirstChild("leaderstats")
    if ls then
        local lv = ls:FindFirstChild("Level")
        if lv and typeof(lv.Value) == "number" then return lv.Value end
    end
    local data = Player:FindFirstChild("Data")
    if data then
        local lv = data:FindFirstChild("Level")
        if lv and typeof(lv.Value) == "number" then return lv.Value end
    end
    return 1
end

--========================================
--  SEA
--========================================
local function GetRealSea()
    local pid = game.PlaceId
    if pid == 2753915549 then return 1
    elseif pid == 4442272183 then return 2
    elseif pid == 7449423635 then return 3
    end
    local lv = GetPlayerLevel()
    if lv >= 1500 then return 3
    elseif lv >= 700 then return 2
    elseif lv > 0 then return 1
    end
    return 0
end

local function IsCorrectSea()
    local real = GetRealSea()
    if real == 0 then return true end
    if real ~= FORCE_SEA then
        Log("Você está no Sea " .. real .. ", não no Sea " .. FORCE_SEA, Red)
        return false
    end
    return true
end

--========================================
--  ILHAS POR SEA
--========================================
local SeaIslands = {
    [1] = {
        {"WindMill", CFrame.new(1071.28, 16.31, 1426.87)},
        {"Marine", CFrame.new(-2573.34, 6.89, 2046.99)},
        {"Middle Town", CFrame.new(-655.82, 7.89, 1436.68)},
        {"Jungle", CFrame.new(-1249.77, 11.89, 341.36)},
        {"Pirate Village", CFrame.new(-1122.35, 4.79, 3855.92)},
        {"Desert", CFrame.new(1094.15, 6.5, 4192.89)},
        {"Snow Island", CFrame.new(1198.01, 27.01, -1211.73)},
        {"MarineFord", CFrame.new(-4505.38, 20.69, 4260.56)},
        {"Colosseum", CFrame.new(-1428.35, 7.39, -3014.37)},
        {"Sky Island 1", CFrame.new(-4970.22, 717.71, -2622.35)},
        {"Sky Island 2", CFrame.new(-4813.02, 903.71, -1912.69)},
        {"Sky Island 3", CFrame.new(-7952.31, 5545.53, -320.70)},
        {"Prison", CFrame.new(4854.16, 5.69, 740.19)},
        {"Magma Village", CFrame.new(-5231.76, 8.62, 8467.88)},
        {"Under Water Island", CFrame.new(61163.85, 11.78, 1819.78)},
        {"Fountain City", CFrame.new(5132.94, 4.54, 4037.83)},
    },
    [2] = {
        {"The Cafe", CFrame.new(-317, 331, 597)},
        {"Flamingo Mansion", CFrame.new(2283, 15, 867)},
        {"Green Zone", CFrame.new(-6509, 83, -133)},
        {"Cursed Ship", CFrame.new(923.4, 125.0, 32853.8)},
        {"Ice Castle", CFrame.new(6148.41, 294.39, -6741.12)},
        {"Forgotten Island", CFrame.new(-3032.76, 317.90, -10075.37)},
        {"Ussop Island", CFrame.new(4816.86, 8.46, 2863.82)},
        {"Mini Sky Island", CFrame.new(-7264.19, 139.24, -4052.89)},
    },
    [3] = {
        {"Port Town", CFrame.new(-290.74, 6.73, 5343.55)},
        {"Hydra Island", CFrame.new(5228.88, 604.23, 345.04)},
        {"Great Tree", CFrame.new(2681.27, 1682.81, -7190.99)},
        {"Floating Turtle", CFrame.new(-13274.53, 531.82, -7579.22)},
        {"Haunted Castle", CFrame.new(-9515.37, 164.01, 5786.06)},
        {"Sea of Treats", CFrame.new(-1014.42, 149.11, -14555.96)},
        {"Tiki Outpost", CFrame.new(-16218.68, 9.09, 445.62)},
        {"Castle On The Sea", CFrame.new(-5074.46, 314.52, -2991.05)},
        {"Mansion", CFrame.new(-12471.17, 374.94, -7551.68)},
    },
}

--========================================
--  TELEPORTE
--========================================
local function TeleportToCFrame(cf)
    if not IsCorrectSea() then return false end
    local char = Player.Character
    if not char then return false end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")

    for i = 1, 3 do
        root.CFrame = cf
        pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
        if hum then
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed) end)
        end
        task.wait(0.15)
        if (root.Position - cf.Position).Magnitude < 10 then return true end
    end
    return (root.Position - cf.Position).Magnitude < 20
end

local function TeleportToIsland(islandName)
    if not IsCorrectSea() then return false end
    local sea = GetRealSea()
    if sea == 0 then Log("Sea não reconhecido", Red); return false end
    for _, isl in ipairs(SeaIslands[sea]) do
        if isl[1] == islandName then
            return TeleportToCFrame(isl[2])
        end
    end
    Log("Ilha não encontrada: " .. tostring(islandName), Red)
    return false
end

--========================================
--  MISSÕES (NPCs CORRETOS - extraídos de zasw1010923/Blox-fruits)
--========================================
local QuestData = {
    -- Sea 1
    {1, 9, "BanditQuest1", 1, CFrame.new(1059.99, 16.92, 1549.28)},
    {10, 14, "JungleQuest", 1, CFrame.new(-1598.09, 35.55, 153.38)},
    {15, 29, "JungleQuest", 2, CFrame.new(-1598.09, 35.55, 153.38)},
    {30, 39, "BuggyQuest1", 1, CFrame.new(-1141.07, 4.10, 3831.55)},
    {40, 59, "BuggyQuest1", 2, CFrame.new(-1141.07, 4.10, 3831.55)},
    {60, 74, "DesertQuest", 1, CFrame.new(894.48, 5.14, 4392.43)},
    {75, 89, "DesertQuest", 2, CFrame.new(894.48, 5.14, 4392.43)},
    {90, 99, "SnowQuest", 1, CFrame.new(1389.74, 88.15, -1298.90)},
    {100, 119, "SnowQuest", 2, CFrame.new(1389.74, 88.15, -1298.90)},
    {120, 149, "MarineQuest2", 1, CFrame.new(-5039.58, 27.35, 4324.68)},
    {150, 174, "SkyQuest", 1, CFrame.new(-4839.53, 716.36, -2619.44)},
    {175, 189, "SkyQuest", 2, CFrame.new(-4839.53, 716.36, -2619.44)},
    {190, 224, "PrisonerQuest", 1, CFrame.new(5310.61, 8.36, 474.83)},
    {225, 299, "ColosseumQuest", 1, CFrame.new(-1578.95, 7.79, -2985.79)},
    {300, 374, "MagmaQuest", 1, CFrame.new(-5319.16, 12.65, 8519.51)},
    {375, 624, "FishmanQuest", 1, CFrame.new(61122.06, 12.07, 1569.56)},
    {625, 699, "FountainQuest", 1, CFrame.new(5259.42, 38.03, 4051.88)},
    -- Sea 2 (CFrames reais de zasw1010923/Blox-fruits)
    {700, 724, "RaiderQuest", 1, CFrame.new(-4418.86, 38.49, 3426.11)},
    {725, 774, "MercenaryQuest", 1, CFrame.new(-4418.86, 38.49, 3426.11)},
    {775, 799, "SwanPirateQuest", 1, CFrame.new(-4418.86, 38.49, 3426.11)},
    {800, 849, "FactoryStaffQuest", 1, CFrame.new(-4418.86, 38.49, 3426.11)},
    {850, 874, "JeremyQuest", 1, CFrame.new(-4418.86, 38.49, 3426.11)},
    {875, 899, "MarineLieutenantQuest", 1, CFrame.new(-6509.83, 83.0, -133.0)},
    {900, 924, "MarineCaptainQuest", 1, CFrame.new(-6509.83, 83.0, -133.0)},
    {925, 949, "OrbitusQuest", 1, CFrame.new(-6509.83, 83.0, -133.0)},
    {950, 974, "ZombieQuest", 1, CFrame.new(5696.35, 35.01, -648.19)},
    {975, 999, "VampireQuest", 1, CFrame.new(5696.35, 35.01, -648.19)},
    {1000, 1049, "SnowTrooperQuest", 1, CFrame.new(1103.70, 44.35, -1758.55)},
    {1050, 1099, "WinterWarriorQuest", 1, CFrame.new(1103.70, 44.35, -1758.55)},
    {1100, 1124, "LabSubordinateQuest", 1, CFrame.new(-317.0, 331.0, 597.0)},
    {1125, 1174, "HornedWarriorQuest", 1, CFrame.new(-317.0, 331.0, 597.0)},
    {1175, 1199, "MagmaNinjaQuest", 1, CFrame.new(-317.0, 331.0, 597.0)},
    {1200, 1249, "LavaPirateQuest", 1, CFrame.new(-317.0, 331.0, 597.0)},
    {1250, 1274, "ShipDeckhandQuest", 1, CFrame.new(923.4, 125.0, 32853.8)},
    {1275, 1299, "ShipEngineerQuest", 1, CFrame.new(923.4, 125.0, 32853.8)},
    {1300, 1324, "ShipStewardQuest", 1, CFrame.new(923.4, 125.0, 32853.8)},
    {1325, 1349, "ShipOfficerQuest", 1, CFrame.new(923.4, 125.0, 32853.8)},
    {1350, 1374, "ArcticWarriorQuest", 1, CFrame.new(6148.41, 294.39, -6741.12)},
    {1375, 1424, "FrostQuest", 2, CFrame.new(5667.65, 26.79, -6486.08)},
    {1425, 1449, "ForgottenQuest", 1, CFrame.new(-3054.44, 235.54, -10142.81)},
    {1450, 1474, "WaterFighterQuest", 1, CFrame.new(-3032.76, 317.90, -10075.37)},
    {1475, 1499, "TideKeeperQuest", 1, CFrame.new(-3032.76, 317.90, -10075.37)},
    -- Sea 3 (CFrames reais de zasw1010923/Blox-fruits)
    {1500, 1524, "PiratePortQuest", 1, CFrame.new(-290.07, 42.90, 5581.58)},
    {1525, 1574, "PiratePortQuest", 2, CFrame.new(-290.07, 42.90, 5581.58)},
    {1575, 1599, "DragonCrewQuest", 1, CFrame.new(6735.11, 126.99, -711.09)},
    {1600, 1624, "DragonCrewQuest", 2, CFrame.new(6735.11, 126.99, -711.09)},
    {1625, 1649, "VenomCrewQuest", 1, CFrame.new(6735.11, 126.99, -711.09)},
    {1650, 1674, "VenomCrewQuest", 2, CFrame.new(6735.11, 126.99, -711.09)},
    {1675, 1699, "HauntedQuest1", 1, CFrame.new(-9515.37, 164.01, 5786.06)},
    {1700, 1724, "HauntedQuest2", 2, CFrame.new(-9515.37, 164.01, 5786.06)},
    {1725, 1774, "NutsIslandQuest", 1, CFrame.new(-2104.39, 38.10, -10194.21)},
    {1775, 1799, "NutsIslandQuest", 2, CFrame.new(-2104.39, 38.10, -10194.21)},
    {1800, 1824, "DeepForestIsland3", 2, CFrame.new(-10581.65, 330.87, -8761.18)},
    {1825, 1849, "DeepForestIsland", 1, CFrame.new(-13234.04, 331.48, -7625.40)},
    {1850, 1874, "DeepForestIsland", 2, CFrame.new(-13234.04, 331.48, -7625.40)},
    {1875, 1924, "CocoaIslandQuest", 1, CFrame.new(-1014.42, 149.11, -14555.96)},
    {1925, 1974, "CandyIslandQuest", 1, CFrame.new(-1014.42, 149.11, -14555.96)},
    {1975, 1999, "HauntedQuest1", 1, CFrame.new(-9479.21, 141.21, 5566.09)},
    {2000, 2024, "HauntedQuest1", 2, CFrame.new(-9479.21, 141.21, 5566.09)},
    {2025, 2074, "TikiQuest", 1, CFrame.new(-16218.68, 9.09, 445.62)},
    {2075, 2099, "NutsIslandQuest", 1, CFrame.new(-2104.39, 38.10, -10194.21)},
    {2100, 2124, "NutsIslandQuest", 2, CFrame.new(-2104.39, 38.10, -10194.21)},
    {2125, 2149, "IceCreamIslandQuest", 1, CFrame.new(-820.64, 65.81, -10965.79)},
    {2150, 2199, "IceCreamIslandQuest", 2, CFrame.new(-820.64, 65.81, -10965.79)},
    {2200, 2249, "CakeIslandQuest", 1, CFrame.new(-1884.77, 19.33, -11666.90)},
    {2250, 2299, "CakeIslandQuest", 2, CFrame.new(-1884.77, 19.33, -11666.90)},
    {2300, 2349, "CocoaIslandQuest", 2, CFrame.new(87.94, 73.55, -12319.46)},
    {2350, 2399, "CandyIslandQuest", 2, CFrame.new(-1014.42, 149.11, -14555.96)},
    {2400, 2450, "TikiQuest", 2, CFrame.new(-16218.68, 9.09, 445.62)},
}

local function GetQuestForLevel(lv)
    for _, q in ipairs(QuestData) do
        if lv >= q[1] and lv <= q[2] then return q end
    end
    return nil
end

--========================================
--  ILHAS PARA FARM
--========================================
local FarmIslands = {
    {15, "Jungle"}, {30, "Pirate Village"}, {60, "Desert"}, {90, "Snow Island"},
    {120, "MarineFord"}, {190, "Prison"}, {225, "Colosseum"}, {300, "Magma Village"},
    {375, "Under Water Island"}, {625, "Fountain City"}, {700, "Green Zone"},
    {1000, "Cursed Ship"}, {1350, "Ice Castle"}, {1425, "Forgotten Island"},
    {1500, "Port Town"}, {1575, "Hydra Island"}, {1700, "Great Tree"},
    {1775, "Floating Turtle"}, {1975, "Haunted Castle"}, {2075, "Sea of Treats"},
    {2450, "Tiki Outpost"},
}

local function PickIslandForLevel(lv)
    if lv >= MAX_LEVEL then return nil end
    local best = nil
    for _, entry in ipairs(FarmIslands) do
        if entry[1] <= lv then best = entry[2] end
    end
    return best
end

--========================================
--  VOO (FLY) - estilo mobile
--========================================
local FlyEnabled = false
local FlyBV, FlyBG = nil, nil

local function StartFly()
    if FlyEnabled then return end
    local char = Player.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hrp or not hum then return end

    FlyEnabled = true
    FlyBV = Instance.new("BodyVelocity")
    FlyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    FlyBV.Velocity = Vector3.zero
    FlyBV.Parent = hrp

    FlyBG = Instance.new("BodyGyro")
    FlyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    FlyBG.P = 12500
    FlyBG.Parent = hrp

    hum.PlatformStand = true
    Log("Voo ATIVADO", Green)
end

local function StopFly()
    if not FlyEnabled then return end
    FlyEnabled = false
    if FlyBV then FlyBV:Destroy(); FlyBV = nil end
    if FlyBG then FlyBG:Destroy(); FlyBG = nil end
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
    Log("Voo DESATIVADO", Yellow)
end

-- Loop de voo (segue a câmera)
task.spawn(function()
    while true do
        if FlyEnabled then
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp and FlyBV and FlyBG then
                local cam = Workspace.CurrentCamera
                FlyBV.Velocity = cam.CFrame.LookVector * 50
                FlyBG.CFrame = cam.CFrame
            end
        end
        task.wait()
    end
end)

--========================================
--  AUTO CLICK
--========================================
local AutoClickEnabled = false
local AutoClickLoop = nil

local function DoClick()
    local vp = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
    local x, y = math.floor(vp.X/2), math.floor(vp.Y/2)
    local ok = pcall(function()
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
    end)
    if ok then
        task.wait(0.05)
        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
        end)
        return
    end
    ok = pcall(function()
        VirtualUser:ClickButton1(Vector2.new(x, y))
    end)
    if ok then return end
    pcall(function()
        if mouse1click then mouse1click() end
    end)
end

local function StartAutoClick()
    if AutoClickEnabled then return end
    AutoClickEnabled = true
    AutoClickLoop = task.spawn(function()
        while AutoClickEnabled do
            pcall(DoClick)
            task.wait(0.35)
        end
    end)
    Log("Auto click ON", Green)
end

local function StopAutoClick()
    AutoClickEnabled = false
    if AutoClickLoop then
        pcall(function() task.cancel(AutoClickLoop) end)
        AutoClickLoop = nil
    end
    Log("Auto click OFF", Yellow)
end

--========================================
--  AUTO ACEITAR
--========================================
local AcceptEnabled = false
local AcceptLoop = nil
local AcceptTerms = {
    "aceitar", "accept", "yes", "sim", "ok", "confirmar", "confirm",
    "start", "iniciar", "começar", "comecar", "begin", "go", "ir",
    "quest", "missão", "missao", "take", "pegar"
}

local function FindAcceptButton()
    for _, gui in ipairs(PlayerGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "GodFruitHub" and gui.Enabled then
            for _, obj in ipairs(gui:GetDescendants()) do
                if (obj:IsA("TextButton") or obj:IsA("ImageButton")) and obj.Visible then
                    if obj.AbsoluteSize.X > 20 and obj.AbsoluteSize.Y > 20 then
                        local txt = (obj.Text or obj.Name or ""):lower()
                        for _, term in ipairs(AcceptTerms) do
                            if txt:find(term, 1, true) then return obj end
                        end
                    end
                end
            end
        end
    end
    return nil
end

local function ClickGuiButton(btn)
    if not btn then return false end
    local pos = btn.AbsolutePosition
    local size = btn.AbsoluteSize
    local x = math.floor(pos.X + size.X / 2)
    local y = math.floor(pos.Y + size.Y / 2)
    local ok = pcall(function()
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
        task.wait(0.05)
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
    end)
    if ok then return true end
    pcall(function() VirtualUser:ClickButton1(Vector2.new(x, y)) end)
    return false
end

local function StartAutoAccept()
    if AcceptEnabled then return end
    AcceptEnabled = true
    AcceptLoop = task.spawn(function()
        while AcceptEnabled do
            local btn = FindAcceptButton()
            if btn then
                Log("Aceitando: " .. (btn.Text or btn.Name), Green)
                ClickGuiButton(btn)
                task.wait(0.3)
            end
            task.wait(0.2)
        end
    end)
    Log("Auto-aceitar ON", Green)
end

local function StopAutoAccept()
    AcceptEnabled = false
    if AcceptLoop then
        pcall(function() task.cancel(AcceptLoop) end)
        AcceptLoop = nil
    end
    Log("Auto-aceitar OFF", Yellow)
end

--========================================
--  PEGAR MISSÃO (NPC correto)
--========================================
local function TakeMission()
    if not IsCorrectSea() then return false end
    local lv = GetPlayerLevel()
    if lv >= MAX_LEVEL then
        Log("Nível " .. lv .. " - teto 2800. 2800-3000 via Island Secrets", Yellow)
        return false
    end
    local q = GetQuestForLevel(lv)
    if not q then Log("Sem missão para nível " .. lv, Red); return false end

    Log("Missão nv " .. lv .. ": " .. q[3] .. " idx " .. q[4], Yellow)
    TeleportToCFrame(q[5])
    task.wait(0.6)

    local ok = pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", q[3], q[4])
    end)
    if ok then Log("Missão aceita: " .. q[3], Green)
    else Log("Falha ao aceitar missão", Red) end

    task.wait(0.4)
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        TeleportToCFrame(CFrame.new(hrp.Position + Vector3.new(0, 5, 20)))
        task.wait(0.4)
    end
    return ok
end

--========================================
--  AUTO FARM CHEST
--========================================
local ChestFarmEnabled = false
local ChestFarmLoop = nil

local function StartChestFarm()
    if ChestFarmEnabled then return end
    ChestFarmEnabled = true
    Log("Auto Chest INICIADO", Green)
    ChestFarmLoop = task.spawn(function()
        while ChestFarmEnabled do
            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local chests = {}
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("BasePart") and obj.Name:find("Chest") then
                        local d = (obj.Position - hrp.Position).Magnitude
                        if d < 500 then table.insert(chests, {obj = obj, dist = d}) end
                    end
                end
                table.sort(chests, function(a, b) return a.dist < b.dist end)
                for _, c in ipairs(chests) do
                    if not ChestFarmEnabled then break end
                    TeleportToCFrame(CFrame.new(c.obj.Position + Vector3.new(0, 5, 0)))
                    task.wait(0.3)
                    if not AutoClickEnabled then StartAutoClick() end
                    task.wait(0.5)
                end
            end
            task.wait(1)
        end
    end)
end

local function StopChestFarm()
    ChestFarmEnabled = false
    if ChestFarmLoop then
        pcall(function() task.cancel(ChestFarmLoop) end)
        ChestFarmLoop = nil
    end
    Log("Auto Chest PARADO", Yellow)
end

--========================================
--  AUTO STATS
--========================================
local AutoStatsEnabled = false
local AutoStatsLoop = nil
local AutoStatsPriority = {"Melee", "Defense", "Sword", "Gun", "Blox Fruit"}
local AutoStatsCurrent = "Melee"

local function DistributeStat(statName)
    local ok = pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", statName, 1)
    end)
    return ok
end

local function StartAutoStats()
    if AutoStatsEnabled then return end
    AutoStatsEnabled = true
    Log("Auto Stats INICIADO (" .. AutoStatsCurrent .. ")", Green)
    AutoStatsLoop = task.spawn(function()
        while AutoStatsEnabled do
            local points = 0
            local ls = Player:FindFirstChild("leaderstats")
            if ls then
                local pts = ls:FindFirstChild("Points")
                if pts then points = pts.Value end
            end
            if points > 0 then
                DistributeStat(AutoStatsCurrent)
            end
            task.wait(0.5)
        end
    end)
end

local function StopAutoStats()
    AutoStatsEnabled = false
    if AutoStatsLoop then
        pcall(function() task.cancel(AutoStatsLoop) end)
        AutoStatsLoop = nil
    end
    Log("Auto Stats PARADO", Yellow)
end

--========================================
--  ESP (desligado ao executar)
--========================================
local ESP = {
    Enabled = false,
    Chests = true, Fruits = true, Players = true, Bosses = true,
    MaxDistance = 500,
    Drawings = {},
}

local BossNames = {
    [1] = {"Gorilla King", "Chef", "The Saw", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Swan", "Magma Admiral", "Fishman Lord", "Sky Warlord", "Lightning God", "Cyborg"},
    [2] = {"Diamond", "Jeremy", "Orbitus", "Don Swan", "Smoke Admiral", "Awakened Ice Admiral", "Tide Keeper"},
    [3] = {"Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Longma", "Cursed Skeleton Boss", "Cake Queen", "Heaven's Guardian", "Hell's Messenger"},
}

local FruitNames = {"Dragon", "Leopard", "Kitsune", "Dough", "Venom", "Shadow", "Control", "Spirit", "Portal", "Rumble", "Blizzard", "Pain", "Love", "Spider", "Sound", "Phoenix", "Buddha", "Quake", "Magma", "Ice", "Light", "Dark", "Flame", "Sand", "Rubber", "Barrier", "Diamond", "Door", "Spring", "Bomb", "Smoke", "Spike", "Falcon", "Chop", "Spin", "Blade", "Ghost", "Rocket"}

local function IsFruit(name)
    for _, fn in ipairs(FruitNames) do
        if name:find(fn) then return true end
    end
    return false
end

local function IsBoss(name, sea)
    local list = BossNames[sea]
    if not list then return false end
    for _, bn in ipairs(list) do
        if name == bn or name:find(bn) then return true end
    end
    return false
end

local function CreateESP(obj, color, label)
    if ESP.Drawings[obj] then return end
    local box = Drawing.new("Square")
    box.Thickness = 1; box.Color = color; box.Filled = false; box.Visible = false
    local text = Drawing.new("Text")
    text.Size = 14; text.Center = true; text.Outline = true; text.Color = color; text.Visible = false
    ESP.Drawings[obj] = {box = box, text = text, label = label}
end

local function RemoveESP(obj)
    local d = ESP.Drawings[obj]
    if d then d.box:Remove(); d.text:Remove(); ESP.Drawings[obj] = nil end
end

local function ScanESP()
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local myPos = hrp.Position
    local sea = GetRealSea()

    for obj, d in pairs(ESP.Drawings) do
        if not obj.Parent then RemoveESP(obj) end
    end

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if not ESP.Enabled then break end
        local shouldESP = false
        local color = Color3.fromRGB(255, 255, 255)
        local label = obj.Name

        if ESP.Chests and obj:IsA("BasePart") and obj.Name:find("Chest") then
            shouldESP = true; color = Color3.fromRGB(255, 215, 0); label = "Chest"
        end
        if ESP.Fruits and obj:IsA("BasePart") and IsFruit(obj.Name) then
            shouldESP = true; color = Color3.fromRGB(255, 100, 255); label = obj.Name
        end
        if ESP.Bosses and obj:IsA("Model") and IsBoss(obj.Name, sea) then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                shouldESP = true; color = Color3.fromRGB(255, 50, 50); label = obj.Name
            end
        end
        if ESP.Players and obj:IsA("Model") then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local plr = Players:GetPlayerFromCharacter(obj)
                if plr and plr ~= Player then
                    shouldESP = true; color = Color3.fromRGB(0, 255, 100); label = plr.Name
                end
            end
        end

        if shouldESP then
            local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
            local dist = (pos - myPos).Magnitude
            if dist <= ESP.MaxDistance then
                if not ESP.Drawings[obj] then CreateESP(obj, color, label) end
                local d = ESP.Drawings[obj]
                local screenPos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(pos)
                if onScreen then
                    d.box.Visible = true; d.text.Visible = true
                    d.box.Position = Vector2.new(screenPos.X - 15, screenPos.Y - 15)
                    d.box.Size = Vector2.new(30, 30)
                    d.text.Position = Vector2.new(screenPos.X, screenPos.Y - 25)
                    d.text.Text = label .. " [" .. math.floor(dist) .. "m]"
                else
                    d.box.Visible = false; d.text.Visible = false
                end
            else
                local d = ESP.Drawings[obj]
                if d then d.box.Visible = false; d.text.Visible = false end
            end
        end
    end
end

task.spawn(function()
    while true do
        if ESP.Enabled then pcall(ScanESP) end
        task.wait(0.4)
    end
end)

--========================================
--  FARM DE COMBATE
--========================================
local CombatEnabled = false
local CombatLoop = nil

local function FindEnemiesNear(originPos, radius)
    radius = radius or 250
    local terms = {"bandit", "bandido", "pirate", "pirata", "marine",
                   "fuzileiro", "soldier", "soldado", "zombie", "zumbi",
                   "gladiator", "gladiador", "enemy", "inimigo", "mob"}
    local enemies = {}
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local n = obj.Name:lower()
                for _, t in ipairs(terms) do
                    if n:find(t, 1, true) then
                        local pos = obj:GetPivot().Position
                        if not originPos or (pos - originPos).Magnitude < radius then
                            table.insert(enemies, obj)
                        end
                        break
                    end
                end
            end
        end
    end
    return enemies
end

local function StartCombatFarm()
    if not IsCorrectSea() then return end
    if CombatEnabled then return end
    CombatEnabled = true
    Log("Combate INICIADO", Green)
    CombatLoop = task.spawn(function()
        while CombatEnabled do
            if not IsCorrectSea() then CombatEnabled = false; break end
            local char = Player.Character
            local myHrp = char and char:FindFirstChild("HumanoidRootPart")
            local myPos = myHrp and myHrp.Position or Vector3.new(0, 0, 0)
            local enemies = FindEnemiesNear(myPos, 250)
            if #enemies > 0 then
                local killed = 0
                for _, npc in ipairs(enemies) do
                    if not CombatEnabled then break end
                    local hum = npc:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local hrp = npc:FindFirstChild("HumanoidRootPart")
                        local pos = hrp and hrp.Position or npc:GetPivot().Position
                        TeleportToCFrame(CFrame.new(pos + Vector3.new(0, 6, 0)))
                        task.wait(0.2)
                        if not AutoClickEnabled then StartAutoClick() end
                        local t0 = tick()
                        while tick() - t0 < 20 do
                            if not CombatEnabled then break end
                            hum = npc:FindFirstChildOfClass("Humanoid")
                            if not hum or hum.Health <= 0 then
                                killed = killed + 1
                                Log("Matou: " .. npc.Name .. " (" .. killed .. ")", Green)
                                break
                            end
                            local npcHrp = npc:FindFirstChild("HumanoidRootPart")
                            local myChar = Player.Character
                            local myHrp2 = myChar and myChar:FindFirstChild("HumanoidRootPart")
                            if npcHrp and myHrp2 then
                                if (npcHrp.Position - myHrp2.Position).Magnitude > 8 then
                                    TeleportToCFrame(CFrame.new(npcHrp.Position + Vector3.new(0, 6, 0)))
                                end
                            end
                            task.wait(0.4)
                        end
                    end
                end
                if killed > 0 then Log("Ciclo: " .. killed .. " mortos", Green) end
            else
                task.wait(2)
            end
            task.wait(0.5)
        end
    end)
end

local function StopCombatFarm()
    CombatEnabled = false
    if CombatLoop then
        pcall(function() task.cancel(CombatLoop) end)
        CombatLoop = nil
    end
    Log("Combate PARADO", Yellow)
end

--========================================
--  FARM LEVEL COMPLETO (com VOO)
--========================================
local FarmEnabled = false
local FarmLoop = nil
local CurrentIsland = nil
local LastLevel = 0

local function FarmTick()
    if not IsCorrectSea() then return end
    local lv = GetPlayerLevel()
    if lv <= 0 then Log("Nível não detectado", Red); return end
    if lv ~= LastLevel then Log("Nível: " .. lv, Green); LastLevel = lv end
    if lv >= MAX_LEVEL then
        Log("Nível " .. lv .. " - teto 2800. 2800-3000 via Island Secrets", Yellow)
        return
    end
    local islandName = PickIslandForLevel(lv)
    if not islandName then Log("Sem ilha para nv " .. lv, Red); return end

    if islandName ~= CurrentIsland then
        Log("→ Ilha: " .. islandName, Yellow)
        local ok = TeleportToIsland(islandName)
        if ok then
            StopCombatFarm()
            task.wait(0.3)
            TakeMission()
            CurrentIsland = islandName
            task.wait(0.3)
            StartCombatFarm()
        else
            Log("TP falhou: " .. islandName, Red)
        end
    end
    if not CombatEnabled and CurrentIsland then StartCombatFarm() end
end

local function StartFarm()
    if not IsCorrectSea() then return end
    if FarmEnabled then return end
    FarmEnabled = true
    CurrentIsland = nil
    LastLevel = 0
    StartAutoAccept()
    StartFly()  -- VOO ATIVADO JUNTO COM O FARM
    Log("Farm completo INICIADO (com voo)", Green)
    FarmLoop = task.spawn(function()
        while FarmEnabled do
            pcall(FarmTick)
            task.wait(2)
        end
    end)
end

local function StopFarm()
    FarmEnabled = false
    if FarmLoop then
        pcall(function() task.cancel(FarmLoop) end)
        FarmLoop = nil
    end
    StopCombatFarm()
    StopAutoAccept()
    StopAutoClick()
    StopFly()  -- VOO DESATIVADO JUNTO
    Log("Farm PARADO (voo desligado)", Yellow)
end

--========================================
--  TROCA AUTOMÁTICA
--========================================
local AutoSwitchEnabled = false
local AutoSwitchLoop = nil

local function SwitchIslandNow()
    if not IsCorrectSea() then return end
    local lv = GetPlayerLevel()
    if lv <= 0 then Log("Nv 0", Red); return end
    if lv >= MAX_LEVEL then Log("Nível máximo atingido", Yellow); return end
    local islandName = PickIslandForLevel(lv)
    if not islandName then Log("Sem ilha", Red); return end
    if TeleportToIsland(islandName) then Log("TP → " .. islandName, Green)
    else Log("TP falhou: " .. islandName, Red) end
end

local function StartAutoSwitch(interval)
    if not IsCorrectSea() then return end
    if AutoSwitchEnabled then return end
    AutoSwitchEnabled = true
    AutoSwitchLoop = task.spawn(function()
        while AutoSwitchEnabled do
            pcall(SwitchIslandNow)
            task.wait(interval or 5)
        end
    end)
end

local function StopAutoSwitch()
    AutoSwitchEnabled = false
    if AutoSwitchLoop then
        pcall(function() task.cancel(AutoSwitchLoop) end)
        AutoSwitchLoop = nil
    end
end

--========================================
--           POPULAR A UI
--========================================
local farmPage = CreateTab("Farm")
AddLabel(farmPage, "Farm Level completo", Neon)
AddButton(farmPage, "▶ INICIAR Farm (com voo)", StartFarm)
AddButton(farmPage, "⏹ PARAR Farm", StopFarm)
AddButton(farmPage, "▶ Combate", StartCombatFarm)
AddButton(farmPage, "⏹ Parar combate", StopCombatFarm)
AddButton(farmPage, "✅ Auto-aceitar ON", StartAutoAccept)
AddButton(farmPage, "❌ Auto-aceitar OFF", StopAutoAccept)
AddButton(farmPage, "🖱 Auto Click ON", StartAutoClick)
AddButton(farmPage, "🖱 Auto Click OFF", StopAutoClick)
local lvlLabel = AddLabel(farmPage, "Nível: —", Green)
AddButton(farmPage, "🔄 Ler nível", function()
    local lv = GetPlayerLevel()
    lvlLabel.Text = "Nível: " .. lv
    Log("Nível: " .. lv, lv > 0 and Green or Red)
end)

local missionPage = CreateTab("Missão")
AddLabel(missionPage, "Pegar missão (NPC correto)", Neon)
AddButton(missionPage, "📜 Pegar missão automática", TakeMission)
AddButton(missionPage, "📜 Sair do NPC e combater", function()
    if not IsCorrectSea() then return end
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if hrp then
        TeleportToCFrame(CFrame.new(hrp.Position + Vector3.new(0, 5, 20)))
        task.wait(0.3)
    end
    StartCombatFarm()
end)

local chestPage = CreateTab("Chest")
AddLabel(chestPage, "Auto Farm Chest (baús do Sea)", Neon)
AddButton(chestPage, "▶ INICIAR Auto Chest", StartChestFarm)
AddButton(chestPage, "⏹ PARAR Auto Chest", StopChestFarm)

local statsPage = CreateTab("Stats")
AddLabel(statsPage, "Auto Stats (distribui pontos)", Neon)
AddButton(statsPage, "▶ Auto Stats: SOCO", function()
    AutoStatsCurrent = "Melee"
    StartAutoStats()
end)
AddButton(statsPage, "▶ Auto Stats: DEFESA", function()
    AutoStatsCurrent = "Defense"
    StartAutoStats()
end)
AddButton(statsPage, "▶ Auto Stats: ESPADA", function()
    AutoStatsCurrent = "Sword"
    StartAutoStats()
end)
AddButton(statsPage, "▶ Auto Stats: ARMA", function()
    AutoStatsCurrent = "Gun"
    StartAutoStats()
end)
AddButton(statsPage, "▶ Auto Stats: BLOX FRUIT", function()
    AutoStatsCurrent = "Blox Fruit"
    StartAutoStats()
end)
AddButton(statsPage, "⏹ PARAR Auto Stats", StopAutoStats)

local tpPage = CreateTab("Ilhas")
AddLabel(tpPage, "Selecione o Sea:", Neon)
AddButton(tpPage, "1 - Sea Um", function()
    FORCE_SEA = 1
    Log("Sea 1 selecionado", Green)
    tpPage:ClearAllChildren()
    AddLabel(tpPage, "Sea 1 - Ilhas", Neon)
    for _, isl in ipairs(SeaIslands[1]) do
        AddButton(tpPage, "🏝 " .. isl[1], function()
            if TeleportToCFrame(isl[2]) then Log("TP → " .. isl[1], Green)
            else Log("TP falhou: " .. isl[1], Red) end
        end)
    end
end)
AddButton(tpPage, "2 - Sea Dois", function()
    FORCE_SEA = 2
    Log("Sea 2 selecionado", Green)
    tpPage:ClearAllChildren()
    AddLabel(tpPage, "Sea 2 - Ilhas", Neon)
    for _, isl in ipairs(SeaIslands[2]) do
        AddButton(tpPage, "🏝 " .. isl[1], function()
            if TeleportToCFrame(isl[2]) then Log("TP → " .. isl[1], Green)
            else Log("TP falhou: " .. isl[1], Red) end
        end)
    end
end)
AddButton(tpPage, "3 - Sea Três", function()
    FORCE_SEA = 3
    Log("Sea 3 selecionado", Green)
    tpPage:ClearAllChildren()
    AddLabel(tpPage, "Sea 3 - Ilhas", Neon)
    for _, isl in ipairs(SeaIslands[3]) do
        AddButton(tpPage, "🏝 " .. isl[1], function()
            if TeleportToCFrame(isl[2]) then Log("TP → " .. isl[1], Green)
            else Log("TP falhou: " .. isl[1], Red) end
        end)
    end
end)

local espPage = CreateTab("ESP")
AddLabel(espPage, "ESP (desligado ao executar)", Neon)
AddButton(espPage, "ESP Geral: ON/OFF", function()
    ESP.Enabled = not ESP.Enabled
    if not ESP.Enabled then
        for obj, _ in pairs(ESP.Drawings) do RemoveESP(obj) end
    end
    Log("ESP: " .. (ESP.Enabled and "ON" or "OFF"), ESP.Enabled and Green or Yellow)
end)
AddButton(espPage, "Baús: ON/OFF", function()
    ESP.Chests = not ESP.Chests
    Log("Baús ESP: " .. (ESP.Chests and "ON" or "OFF"), Green)
end)
AddButton(espPage, "Frutas: ON/OFF", function()
    ESP.Fruits = not ESP.Fruits
    Log("Frutas ESP: " .. (ESP.Fruits and "ON" or "OFF"), Green)
end)
AddButton(espPage, "Jogadores: ON/OFF", function()
    ESP.Players = not ESP.Players
    Log("Jogadores ESP: " .. (ESP.Players and "ON" or "OFF"), Green)
end)
AddButton(espPage, "Bosses: ON/OFF", function()
    ESP.Bosses = not ESP.Bosses
    Log("Bosses ESP: " .. (ESP.Bosses and "ON" or "OFF"), Green)
end)

local cfgPage = CreateTab("Config")
AddLabel(cfgPage, "GodFruit Hub • Caio", White)
AddLabel(cfgPage, "Sea: " .. tostring(FORCE_SEA), Neon)
AddLabel(cfgPage, "Sea real: " .. tostring(GetRealSea()), Yellow)
AddLabel(cfgPage, "PlaceId: " .. tostring(game.PlaceId), Yellow)
AddButton(cfgPage, "🔁 Trocar ilha (nível)", SwitchIslandNow)
AddButton(cfgPage, "▶ Auto troca (5s)", function() StartAutoSwitch(5) end)
AddButton(cfgPage, "⏹ Parar auto troca", StopAutoSwitch)
AddButton(cfgPage, "❌ Fechar Hub", function()
    StopFarm()
    StopAutoSwitch()
    ScreenGui:Destroy()
end)

Tabs["Farm"].BackgroundColor3 = Neon
Tabs["Farm"].TextColor3 = Dark
Pages["Farm"].Visible = true

local minimized = false
Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Main.Size = minimized and UDim2.new(0, 180, 0, 36) or UDim2.new(0, 460, 0, 360)
    Sidebar.Visible = not minimized
    Content.Visible = not minimized
    Minimize.Text = minimized and "+" or "–"
end)

local Float = Instance.new("TextButton")
Float.Size = UDim2.new(0, 46, 0, 46)
Float.Position = UDim2.new(0, 12, 0.5, -23)
Float.BackgroundColor3 = Neon
Float.Text = "G"
Float.TextColor3 = Dark
Float.Font = Enum.Font.GothamBold
Float.TextSize = 20
Float.BorderSizePixel = 0
Float.Parent = ScreenGui
Instance.new("UICorner", Float).CornerRadius = UDim.new(1, 0)
local FloatStroke = Instance.new("UIStroke")
FloatStroke.Color = Neon
FloatStroke.Thickness = 2
FloatStroke.Transparency = 0.3
FloatStroke.Parent = Float
Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Log("GodFruit Hub • Caio carregado (ESP OFF)", Green)
