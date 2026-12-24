--========================================
--            GODFRUIT HUB
--          INTERFACE ORGANIZADA
--             Criador: Caio
--         Ajustado para Delta Mobile
--========================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")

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
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = Dark
    btn.Text = name
    btn.TextColor3 = White
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 13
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
    layout.Padding = UDim.new(0, 6)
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
    b.Size = UDim2.new(1, -8, 0, 32)
    b.BackgroundColor3 = Dark
    b.Text = text
    b.TextColor3 = White
    b.Font = Enum.Font.Gotham
    b.TextSize = 13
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
    l.Size = UDim2.new(1, -8, 0, 22)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or White
    l.Font = Enum.Font.Gotham
    l.TextSize = 12
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = page
    return l
end

--========================================
--  DETECÇÃO DE SEA VIA PLACEID
--========================================
local Sea1 = game.PlaceId == 2753915549
local Sea2 = game.PlaceId == 4442272183
local Sea3 = game.PlaceId == 7449423635

local function GetCurrentSea()
    if Sea1 then return 1
    elseif Sea2 then return 2
    elseif Sea3 then return 3
    else return 0 end
end

--========================================
--  ILHAS POR SEA (CFrame estilo Redz)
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
        {"Shank Room", CFrame.new(2282.0, 15.0, 1221.0)},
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
--  TELEPORTE ESTILO REDZ HUB
--========================================
local function TeleportToCFrame(cf)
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
    local sea = GetCurrentSea()
    if sea == 0 then
        Log("Sea não reconhecido", Red)
        return false
    end
    for _, isl in ipairs(SeaIslands[sea]) do
        if isl[1] == islandName then
            return TeleportToCFrame(isl[2])
        end
    end
    Log("Ilha não encontrada: " .. tostring(islandName), Red)
    return false
end

--========================================
--  NÍVEL
--========================================
local function GetPlayerLevel()
    local ls = Player:FindFirstChild("leaderstats")
    if ls then
        for _, obj in ipairs(ls:GetChildren()) do
            local n = obj.Name:lower()
            if (n:find("level") or n:find("nivel") or n == "lv") and
               (obj:IsA("IntValue") or obj:IsA("NumberValue")) then
                return obj.Value
            end
        end
    end
    local char = Player.Character
    for _, src in ipairs({Player, char}) do
        if src then
            for k, v in pairs(src:GetAttributes()) do
                local n = k:lower()
                if (n:find("level") or n:find("nivel") or n == "lv") and type(v) == "number" then
                    return v
                end
            end
        end
    end
    for _, obj in ipairs(Player:GetDescendants()) do
        if obj:IsA("IntValue") or obj:IsA("NumberValue") then
            local n = obj.Name:lower()
            if n:find("level") or n:find("nivel") then
                return obj.Value
            end
        end
    end
    return 0
end

--========================================
--  ILHAS PARA FARM (por nível)
--========================================
local FarmIslands = {
    {15, "Jungle"},
    {30, "Pirate Village"},
    {60, "Desert"},
    {90, "Snow Island"},
    {120, "MarineFord"},
    {190, "Prison"},
    {225, "Colosseum"},
    {300, "Magma Village"},
    {375, "Under Water Island"},
    {625, "Fountain City"},
    {700, "Green Zone"},
    {875, "Green Zone"},
    {1000, "Cursed Ship"},
    {1350, "Ice Castle"},
    {1425, "Forgotten Island"},
    {1500, "Port Town"},
    {1575, "Hydra Island"},
    {1700, "Great Tree"},
    {1775, "Floating Turtle"},
    {1975, "Haunted Castle"},
    {2075, "Sea of Treats"},
    {2450, "Tiki Outpost"},
}

local function PickIslandForLevel(lv)
    local best = nil
    for _, entry in ipairs(FarmIslands) do
        if entry[1] <= lv then best = entry[2] end
    end
    return best
end

--========================================
--  ENCONTRAR NPC E INIMIGOS
--========================================
local function FindQuestNPC(islandName, originPos)
    local terms = {"quest", "mission", "missao", "missão", "giver", "npc", islandName:lower()}
    local best, bestDist = nil, math.huge
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("BasePart") then
            local n = obj.Name:lower()
            for _, t in ipairs(terms) do
                if n:find(t, 1, true) then
                    local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
                    if originPos then
                        local d = (pos - originPos).Magnitude
                        if d < bestDist then bestDist = d; best = obj end
                    else
                        best = obj
                    end
                    break
                end
            end
        end
    end
    return best
end

local function FindIslandEnemies(islandName, originPos, radius)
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
--  AUTO ACEITAR MISSÃO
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
                            if txt:find(term, 1, true) then
                                return obj
                            end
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
    pcall(function()
        VirtualUser:ClickButton1(Vector2.new(x, y))
    end)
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

local function TryAcceptMission(timeout)
    timeout = timeout or 4
    local t0 = tick()
    while tick() - t0 < timeout do
        local btn = FindAcceptButton()
        if btn then
            Log("Aceitando: " .. (btn.Text or btn.Name), Green)
            ClickGuiButton(btn)
            task.wait(0.3)
            return true
        end
        task.wait(0.15)
    end
    return false
end

--========================================
--  FIRE PROMPT
--========================================
local function FirePrompt(obj)
    pcall(function()
        if type(fireproximityprompt) == "function" then
            fireproximityprompt(obj)
            return
        end
    end)
    pcall(function()
        obj:InputHoldBegin()
        task.wait(0.1)
        obj:InputHoldEnd()
    end)
end

--========================================
--  PEGAR MISSÃO E SAIR DO NPC
--========================================
local function TakeMission(islandName, islandPos)
    if not islandPos then
        Log("Ilha não encontrada", Red)
        return false
    end

    local npc = FindQuestNPC(islandName, islandPos)
    if npc then
        local npcPos = npc:IsA("Model") and npc:GetPivot().Position or npc.Position
        Log("TP no NPC missão: " .. npc.Name, Yellow)
        TeleportToCFrame(CFrame.new(npcPos))
        task.wait(0.6)
    else
        Log("NPC missão não achado", Yellow)
        TeleportToCFrame(CFrame.new(islandPos))
        task.wait(0.6)
    end

    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end

    local fired = 0
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") then
            local parent = obj.Parent
            if parent and parent:IsA("BasePart") then
                if (parent.Position - hrp.Position).Magnitude < 15 then
                    FirePrompt(obj)
                    fired = fired + 1
                    task.wait(0.15)
                end
            end
        elseif obj:IsA("ClickDetector") then
            local parent = obj.Parent
            if parent and parent:IsA("BasePart") then
                if (parent.Position - hrp.Position).Magnitude < 15 then
                    pcall(function() fireclickdetector(obj) end)
                    fired = fired + 1
                    task.wait(0.15)
                end
            end
        end
    end
    Log("Prompts: " .. fired, fired > 0 and Green or Red)

    Log("Procurando botão Aceitar...", Yellow)
    local accepted = TryAcceptMission(4)

    StartAutoClick()
    task.wait(1.0)
    StopAutoClick()

    Log("Saindo do NPC missão...", Yellow)
    local awayPos = npc and (npc:IsA("Model") and npc:GetPivot().Position or npc.Position) or hrp.Position
    TeleportToCFrame(CFrame.new(awayPos + Vector3.new(0, 5, 20)))
    task.wait(0.5)

    Log(accepted and "Missão ACEITA" or "Sem botão Aceitar", accepted and Green or Yellow)
    return accepted or fired > 0
end

--========================================
--  FARM DE COMBATE
--========================================
local CombatEnabled = false
local CombatLoop = nil

local function StartCombatFarm()
    if CombatEnabled then return end
    CombatEnabled = true
    Log("Combate INICIADO", Green)
    CombatLoop = task.spawn(function()
        while CombatEnabled do
            local lv = GetPlayerLevel()
            local islandName = PickIslandForLevel(lv)
            if islandName then
                local islandPos = nil
                local sea = GetCurrentSea()
                if sea > 0 then
                    for _, isl in ipairs(SeaIslands[sea]) do
                        if isl[1] == islandName then
                            islandPos = isl[2].Position
                            break
                        end
                    end
                end

                local enemies = FindIslandEnemies(islandName, islandPos, 250)

                if #enemies > 0 then
                    local killed = 0
                    for _, npc in ipairs(enemies) do
                        if not CombatEnabled then break end
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            Log("Atacando: " .. npc.Name, Yellow)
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
                                local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")
                                if npcHrp and myHrp then
                                    if (npcHrp.Position - myHrp.Position).Magnitude > 8 then
                                        TeleportToCFrame(CFrame.new(npcHrp.Position + Vector3.new(0, 6, 0)))
                                    end
                                end
                                task.wait(0.4)
                            end
                        end
                    end
                    if killed > 0 then
                        Log("Ciclo: " .. killed .. " mortos", Green)
                    end
                else
                    Log("Sem inimigos na ilha " .. islandName, Yellow)
                    task.wait(2)
                end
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
--  FARM LEVEL COMPLETO
--========================================
local FarmEnabled = false
local FarmLoop = nil
local CurrentIsland = nil
local LastLevel = 0

local function FarmTick()
    local lv = GetPlayerLevel()
    if lv <= 0 then
        Log("Nível não detectado", Red)
        return
    end
    if lv ~= LastLevel then
        Log("Nível: " .. lv, Green)
        LastLevel = lv
    end
    local islandName = PickIslandForLevel(lv)
    if not islandName then
        Log("Sem ilha para nv " .. lv, Red)
        return
    end

    if islandName ~= CurrentIsland then
        Log("→ Ilha: " .. islandName, Yellow)
        local ok = TeleportToIsland(islandName)
        if ok then
            StopCombatFarm()
            task.wait(0.3)

            local char = Player.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local islPos = hrp and hrp.Position or Vector3.new(0, 0, 0)

            TakeMission(islandName, islPos)

            CurrentIsland = islandName
            task.wait(0.3)

            StartCombatFarm()
        else
            Log("TP falhou: " .. islandName, Red)
        end
    end

    if not CombatEnabled and CurrentIsland then
        StartCombatFarm()
    end
end

local function StartFarm()
    if FarmEnabled then return end
    FarmEnabled = true
    CurrentIsland = nil
    LastLevel = 0
    StartAutoAccept()
    Log("Farm completo INICIADO", Green)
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
    Log("Farm PARADO", Yellow)
end

--========================================
--  TROCA AUTOMÁTICA DE ILHA
--========================================
local AutoSwitchEnabled = false
local AutoSwitchLoop = nil

local function SwitchIslandNow()
    local lv = GetPlayerLevel()
    if lv <= 0 then Log("Nv 0", Red); return end
    local islandName = PickIslandForLevel(lv)
    if not islandName then Log("Sem ilha", Red); return end
    if TeleportToIsland(islandName) then
        Log("TP → " .. islandName, Green)
    else
        Log("TP falhou: " .. islandName, Red)
    end
end

local function StartAutoSwitch(interval)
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
AddButton(farmPage, "▶ INICIAR Farm completo", StartFarm)
AddButton(farmPage, "⏹ PARAR Farm", StopFarm)
AddButton(farmPage, "▶ Combate (inimigos da ilha)", StartCombatFarm)
AddButton(farmPage, "⏹ Parar combate", StopCombatFarm)
AddButton(farmPage, "✅ Auto-aceitar ON", StartAutoAccept)
AddButton(farmPage, "❌ Auto-aceitar OFF", StopAutoAccept)
AddButton(farmPage, "🖱 Auto Click ON", StartAutoClick)
AddButton(farmPage, "🖱 Auto Click OFF", StopAutoClick)
local lvlLabel = AddLabel(farmPage, "Nível: —", Green)
AddButton(farmPage, "🔄 Ler nível agora", function()
    local lv = GetPlayerLevel()
    lvlLabel.Text = "Nível: " .. lv
    Log("Nível lido: " .. lv, lv > 0 and Green or Red)
end)

local missionPage = CreateTab("Missão")
AddLabel(missionPage, "Pegar missão", Neon)
AddButton(missionPage, "📜 Missão (ilha atual)", function()
    local lv = GetPlayerLevel()
    local name = PickIslandForLevel(lv)
    if name then
        local sea = GetCurrentSea()
        local pos = nil
        if sea > 0 then
            for _, isl in ipairs(SeaIslands[sea]) do
                if isl[1] == name then pos = isl[2].Position; break end
            end
        end
        TakeMission(name, pos)
    else
        Log("Sem ilha", Red)
    end
end)

local sea = GetCurrentSea()
if sea > 0 then
    for _, isl in ipairs(SeaIslands[sea]) do
        AddButton(missionPage, "📜 " .. isl[1], function()
            TakeMission(isl[1], isl[2].Position)
        end)
    end
end

local tpPage = CreateTab("Ilhas")
if sea == 0 then
    AddLabel(tpPage, "Sea não reconhecido", Red)
else
    AddLabel(tpPage, "Sea " .. sea .. " - Ilhas", Neon)
    for _, isl in ipairs(SeaIslands[sea]) do
        AddButton(tpPage, "🏝 " .. isl[1], function()
            if TeleportToCFrame(isl[2]) then
                Log("TP → " .. isl[1], Green)
            else
                Log("TP falhou: " .. isl[1], Red)
            end
        end)
    end
end

local cfgPage = CreateTab("Config")
AddLabel(cfgPage, "GodFruit Hub • Caio", White)
AddLabel(cfgPage, "Sea atual: " .. (sea > 0 and sea or "?"), Neon)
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

Log("GodFruit Hub • Caio carregado", Green)
