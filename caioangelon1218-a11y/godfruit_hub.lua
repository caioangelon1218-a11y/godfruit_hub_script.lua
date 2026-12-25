--========================================
--        GODFRUIT HUB  V7
--     Interface azul neon/preto
--          Criador: Caio
--  Farm + Missão + Combate + Anti-dano
--   Ilhas separadas por Sea
--========================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui", 10)

local old = PlayerGui:FindFirstChild("GodFruitHub")
if old then old:Destroy() end

-- CORES
local Neon   = Color3.fromRGB(0, 200, 255)
local Neon2  = Color3.fromRGB(0, 140, 220)
local Black  = Color3.fromRGB(10, 10, 14)
local Black2 = Color3.fromRGB(18, 18, 24)
local White  = Color3.fromRGB(240, 245, 255)
local Green  = Color3.fromRGB(0, 230, 130)
local Red    = Color3.fromRGB(255, 60, 90)
local Yellow = Color3.fromRGB(255, 220, 60)

--========================================
--                GUI
--========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GodFruitHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 520, 0, 400)
Main.Position = UDim2.new(0.5, -260, 0.5, -200)
Main.BackgroundColor3 = Black
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Neon
Stroke.Thickness = 2
Stroke.Parent = Main

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 42)
TitleBar.BackgroundColor3 = Black2
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 16, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "GODFRUIT HUB  •  V7  •  by Caio"
Title.TextColor3 = Neon
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = TitleBar

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 32, 0, 32)
Minimize.Position = UDim2.new(1, -38, 0, 5)
Minimize.BackgroundColor3 = Black
Minimize.Text = "–"
Minimize.TextColor3 = Neon
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 20
Minimize.BorderSizePixel = 0
Minimize.Parent = TitleBar
Instance.new("UICorner", Minimize).CornerRadius = UDim.new(0, 8)
local minStroke = Instance.new("UIStroke")
minStroke.Color = Neon2
minStroke.Thickness = 1
minStroke.Parent = Minimize

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 140, 1, -54)
Sidebar.Position = UDim2.new(0, 12, 0, 50)
Sidebar.BackgroundColor3 = Black2
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 10)

local SidebarList = Instance.new("UIListLayout")
SidebarList.Padding = UDim.new(0, 6)
SidebarList.Parent = Sidebar

local SidebarPad = Instance.new("UIPadding")
SidebarPad.PaddingTop = UDim.new(0, 10)
SidebarPad.PaddingLeft = UDim.new(0, 8)
SidebarPad.PaddingRight = UDim.new(0, 8)
SidebarPad.Parent = Sidebar

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -170, 1, -54)
Content.Position = UDim2.new(0, 160, 0, 50)
Content.BackgroundColor3 = Black2
Content.BorderSizePixel = 0
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 10)

local PageHolder = Instance.new("Frame")
PageHolder.Size = UDim2.new(1, -16, 1, -40)
PageHolder.Position = UDim2.new(0, 8, 0, 8)
PageHolder.BackgroundTransparency = 1
PageHolder.Parent = Content

local LogBar = Instance.new("TextLabel")
LogBar.Size = UDim2.new(1, -16, 0, 22)
LogBar.Position = UDim2.new(0, 8, 1, -30)
LogBar.BackgroundColor3 = Black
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
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.BackgroundColor3 = Black
    btn.Text = name
    btn.TextColor3 = White
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    btn.AutoButtonColor = false
    btn.Parent = Sidebar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = Neon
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
            t.BackgroundColor3 = Black
            t.TextColor3 = White
        end
        page.Visible = true
        btn.BackgroundColor3 = Neon
        btn.TextColor3 = Black
    end)
    return page
end

local function AddButton(page, text, cb)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -8, 0, 32)
    b.BackgroundColor3 = Black
    b.Text = text
    b.TextColor3 = White
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.BorderSizePixel = 0
    b.AutoButtonColor = false
    b.Parent = page
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    local stroke = Instance.new("UIStroke")
    stroke.Color = Neon2
    stroke.Thickness = 1
    stroke.Parent = b

    b.MouseButton1Click:Connect(function()
        b.BackgroundColor3 = Neon
        b.TextColor3 = Black
        task.delay(0.15, function()
            if b and b.Parent then
                b.BackgroundColor3 = Black
                b.TextColor3 = White
            end
        end)
        local ok, err = pcall(cb)
        if not ok then Log("ERRO: " .. tostring(err), Red) end
    end)
    return b
end

local function AddLabel(page, text, color)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -8, 0, 20)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = color or Neon
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = page
    return l
end

--========================================
--  HELPERS
--========================================
local function GetChar()
    local char = Player.Character
    if not char then return nil, nil, nil end
    return char, char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
end

local function GetNPCPosition(npc)
    if not npc then return nil end
    local hrp = npc:FindFirstChild("HumanoidRootPart")
    if hrp then return hrp.Position end
    if npc:IsA("Model") then return npc:GetPivot().Position end
    return npc.Position
end

--========================================
--  NÍVEL
--========================================
local function GetPlayerLevel()
    local ls = Player:FindFirstChild("leaderstats")
    if ls then
        for _, obj in ipairs(ls:GetChildren()) do
            local n = obj.Name:lower()
            if (n:find("level") or n:find("nivel") or n == "lv" or n:find("lvl")) and
               (obj:IsA("IntValue") or obj:IsA("NumberValue")) then
                if obj.Value > 0 then return obj.Value end
            end
        end
    end

    local char = Player.Character
    for _, src in ipairs({Player, char}) do
        if src then
            for k, v in pairs(src:GetAttributes()) do
                local n = k:lower()
                if (n:find("level") or n:find("nivel") or n == "lv" or n:find("lvl")) and type(v) == "number" then
                    if v > 0 then return v end
                end
            end
        end
    end

    for _, obj in ipairs(Player:GetDescendants()) do
        if obj:IsA("IntValue") or obj:IsA("NumberValue") then
            local n = obj.Name:lower()
            if n:find("level") or n:find("nivel") or n:find("lvl") then
                if obj.Value > 0 then return obj.Value end
            end
        end
    end

    if char then
        for _, obj in ipairs(char:GetDescendants()) do
            if obj:IsA("IntValue") or obj:IsA("NumberValue") then
                local n = obj.Name:lower()
                if n:find("level") or n:find("nivel") or n:find("lvl") then
                    if obj.Value > 0 then return obj.Value end
                end
            end
        end
    end

    return nil
end

--========================================
--  ILHAS SEPARADAS POR SEA
--========================================
local FirstSea = {
    {"Jungle",           15,   {"bandit", "bandido", "pirate", "pirata"}},
    {"Pirate Village",   30,   {"pirate", "pirata", "bandit", "bandido"}},
    {"Desert",           60,   {"bandit", "bandido", "camel", "camelo"}},
    {"Frozen Village",   90,   {"bandit", "bandido", "snow", "neve"}},
    {"Middle Town",      100,  {"bandit", "bandido", "pirate", "pirata"}},
    {"Marine Fortress",  120,  {"marine", "fuzileiro", "soldier", "soldado"}},
    {"Skylands",         150,  {"bandit", "bandido", "shandian", "guerreiro"}},
    {"Prison",           190,  {"prisoner", "prisioneiro", "guard", "guarda"}},
    {"Colosseum",        225,  {"gladiator", "gladiador", "bandit", "bandido"}},
    {"Magma Village",    300,  {"bandit", "bandido", "magma"}},
    {"Underwater City",  375,  {"bandit", "bandido", "fishman", "homem-peixe"}},
    {"Fountain City",    625,  {"bandit", "bandido", "guard", "guarda"}},
}

local SecondSea = {
    {"Kingdom of Rose",  700,  {"bandit", "bandido", "pirate", "pirata"}},
    {"Green Zone",       875,  {"bandit", "bandido", "rebel", "rebelde"}},
    {"Graveyard",        925,  {"zombie", "zumbi", "bandit", "bandido"}},
    {"Snow Mountain",    1000, {"bandit", "bandido", "snow", "neve"}},
    {"Cursed Ship",      1000, {"zombie", "zumbi", "pirate", "pirata"}},
    {"Ice Castle",       1350, {"bandit", "bandido", "ice", "gelo"}},
    {"Forgotten Island", 1425, {"bandit", "bandido", "pirate", "pirata"}},
    {"Port Town",        1500, {"bandit", "bandido", "pirate", "pirata"}},
}

local ThirdSea = {
    {"Hydra Island",     1575, {"bandit", "bandido", "hydra", "hidra"}},
    {"Great Tree",       1700, {"bandit", "bandido", "tree", "arvore"}},
    {"Floating Turtle",  1775, {"bandit", "bandido", "turtle", "tartaruga"}},
    {"Haunted Castle",   1975, {"ghost", "fantasma", "bandit", "bandido"}},
    {"Sea of Treats",    2075, {"bandit", "bandido", "candy", "doce"}},
    {"Tiki Outpost",     2450, {"bandit", "bandido", "tiki"}},
}

local IslandData = {}
for _, isl in ipairs(FirstSea) do table.insert(IslandData, isl) end
for _, isl in ipairs(SecondSea) do table.insert(IslandData, isl) end
for _, isl in ipairs(ThirdSea) do table.insert(IslandData, isl) end

local function PickIslandForLevel(lv)
    if not lv or lv <= 0 then return nil end
    local best, bestLv = nil, 0
    for _, isl in ipairs(IslandData) do
        if isl[2] <= lv and isl[2] > bestLv then
            bestLv = isl[2]
            best = isl
        end
    end
    return best
end

local function FindIslandPart(islandName)
    local kw = islandName:lower()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            local n = obj.Name:lower()
            if n:find(kw, 1, true) then return obj end
        end
    end
    return nil
end

local function GetIslandPos(island)
    if not island then return nil end
    local part = FindIslandPart(island[1])
    if part then return part.Position end
    local char, hrp = GetChar()
    return hrp and hrp.Position or nil
end

local function FindNearestQuestNPC()
    local char, hrp = GetChar()
    if not hrp then return nil, nil, math.huge end

    local terms = {"quest", "mission", "missao", "missão", "giver", "npc"}
    local best, bestDist, bestIslandName = nil, math.huge, nil

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") or obj:IsA("BasePart") then
            local n = obj.Name:lower()
            local isQuest = false
            for _, t in ipairs(terms) do
                if n:find(t, 1, true) then isQuest = true; break end
            end
            if not isQuest then
                for _, isl in ipairs(IslandData) do
                    if n:find(isl[1]:lower(), 1, true) then
                        isQuest = true
                        break
                    end
                end
            end
            if isQuest then
                local pos = obj:IsA("Model") and obj:GetPivot().Position or obj.Position
                local d = (pos - hrp.Position).Magnitude
                if d < bestDist then
                    bestDist = d
                    best = obj
                    for _, isl in ipairs(IslandData) do
                        if n:find(isl[1]:lower(), 1, true) then
                            bestIslandName = isl[1]
                            break
                        end
                    end
                end
            end
        end
    end
    return best, bestIslandName, bestDist
end

local function FindQuestNPC(island, originPos)
    local terms = {"quest", "mission", "missao", "missão", "giver", "npc", island[1]:lower()}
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

--========================================
--  TELEPORTE + VOO
--========================================
local FlyConfig = {
    heightOffset = 8,
    minDistance = 6,
    maxDistance = 10,
    flyDuration = 0.35,
    recheckDistance = 12
}

local function TeleportToPos(pos)
    if not pos then return false end
    local char, root, hum = GetChar()
    if not root then return false end
    local cf = CFrame.new(pos)
    for i = 1, 3 do
        root.CFrame = cf
        pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
        if hum then
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landed) end)
        end
        task.wait(0.15)
        if (root.Position - pos).Magnitude < 10 then return true end
    end
    return (root.Position - pos).Magnitude < 20
end

local function FlyToAbove(npc, duration)
    if not npc then return false end
    duration = duration or FlyConfig.flyDuration
    local targetPos = GetNPCPosition(npc)
    if not targetPos then return false end
    local above = targetPos + Vector3.new(0, FlyConfig.heightOffset, 0)
    local char, root, hum = GetChar()
    if not root then return false end
    local startPos = root.Position
    local t0 = tick()

    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    bv.Velocity = Vector3.zero
    bv.Parent = root

    local conn
    conn = RunService.Heartbeat:Connect(function()
        local elapsed = tick() - t0
        local alpha = math.clamp(elapsed / duration, 0, 1)
        local nowPos = GetNPCPosition(npc)
        local currentTarget = above
        if nowPos then
            currentTarget = nowPos + Vector3.new(0, FlyConfig.heightOffset, 0)
        end
        local pos = startPos:Lerp(currentTarget, alpha)
        if root and root.Parent then
            root.CFrame = CFrame.new(pos)
            if bv and bv.Parent then bv.Velocity = Vector3.zero end
        end
    end)

    task.wait(duration + 0.05)
    if conn then conn:Disconnect() end
    if bv and bv.Parent then bv:Destroy() end

    if root and root.Parent then
        local finalPos = GetNPCPosition(npc) or targetPos
        local finalAbove = finalPos + Vector3.new(0, FlyConfig.heightOffset, 0)
        if (root.Position - finalAbove).Magnitude > FlyConfig.maxDistance then
            root.CFrame = CFrame.new(finalAbove)
        end
    end
    return true
end

local function IsInFavorableRange(npc)
    if not npc then return false end
    local npcPos = GetNPCPosition(npc)
    if not npcPos then return false end
    local char, root = GetChar()
    if not root then return false end
    local dist = (root.Position - npcPos).Magnitude
    return dist >= FlyConfig.minDistance and dist <= FlyConfig.maxDistance
end

--========================================
--  ANTI-DANO
--========================================
local InvulnEnabled = false
local InvulnConn = nil
local InvulnLoop = nil
local GodModeEnabled = false
local GodModeLoop = nil
local GodHookInstalled = false
local KnockbackEnabled = false
local KnockbackConn = nil

local function StartInvulnerability()
    if InvulnEnabled then return end
    InvulnEnabled = true
    InvulnLoop = task.spawn(function()
        while InvulnEnabled do
            local char, root, hum = GetChar()
            if hum then
                local maxHp = hum.MaxHealth
                if hum.Health < maxHp then hum.Health = maxHp end
            end
            task.wait(0.05)
        end
    end)
    InvulnConn = RunService.Heartbeat:Connect(function()
        local char, root, hum = GetChar()
        if hum then
            pcall(function()
                hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                hum:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
            end)
        end
    end)
    Log("Invulnerabilidade ON", Green)
end

local function StopInvulnerability()
    InvulnEnabled = false
    if InvulnLoop then pcall(function() task.cancel(InvulnLoop) end); InvulnLoop = nil end
    if InvulnConn then pcall(function() InvulnConn:Disconnect() end); InvulnConn = nil end
    Log("Invulnerabilidade OFF", Yellow)
end

local function StartAntiKnockback()
    if KnockbackEnabled then return end
    KnockbackEnabled = true
    KnockbackConn = RunService.Heartbeat:Connect(function()
        local char, root = GetChar()
        if root then
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.zero
                root.AssemblyAngularVelocity = Vector3.zero
            end)
        end
    end)
    Log("Anti-knockback ON", Green)
end

local function StopAntiKnockback()
    KnockbackEnabled = false
    if KnockbackConn then pcall(function() KnockbackConn:Disconnect() end); KnockbackConn = nil end
    Log("Anti-knockback OFF", Yellow)
end

local function StartGodMode()
    if GodModeEnabled then return end
    GodModeEnabled = true
    if hookmetamethod and not GodHookInstalled then
        GodHookInstalled = true
        local oldIndex = hookmetamethod(game, "__index", function(self, key)
            if GodModeEnabled and key == "Health" then
                if self and self:IsA("Humanoid") and self:IsDescendantOf(Player.Character) then
                    return self.MaxHealth
                end
            end
            return oldIndex(self, key)
        end)
        if getnamecallmethod then
            local oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                local method = getnamecallmethod()
                if GodModeEnabled and method == "TakeDamage" then
                    if self and self:IsA("Humanoid") and self:IsDescendantOf(Player.Character) then
                        return 0
                    end
                end
                return oldNamecall(self, ...)
            end)
        end
    else
        Log("hookmetamethod indisponível", Yellow)
    end
    GodModeLoop = task.spawn(function()
        while GodModeEnabled do
            local char, root, hum = GetChar()
            if hum then pcall(function() hum.Health = hum.MaxHealth end) end
            task.wait(0.05)
        end
    end)
    Log("God mode ON", Green)
end

local function StopGodMode()
    GodModeEnabled = false
    if GodModeLoop then pcall(function() task.cancel(GodModeLoop) end); GodModeLoop = nil end
    Log("God mode OFF", Yellow)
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
    if AutoClickLoop then pcall(function() task.cancel(AutoClickLoop) end); AutoClickLoop = nil end
    Log("Auto click OFF", Yellow)
end

--========================================
--  AUTO ACEITAR (melhorado)
--========================================
local AcceptEnabled = false
local AcceptLoop = nil
local AcceptTerms = {
    "aceitar", "accept", "yes", "sim", "ok", "confirmar", "confirm",
    "start", "iniciar", "começar", "comecar", "begin", "go", "ir",
    "quest", "missão", "missao", "take", "pegar",
    "prosseguir", "continuar", "vamos", "bora", "fazer", "do",
    "receber", "receive", "entrar", "join",
}
local BadTerms = {
    "fechar", "close", "cancelar", "cancel", "voltar", "back",
    "sair", "exit", "no", "não", "nao", "decline", "recusar"
}

local function FindAcceptButton()
    -- 1) Por texto
    for _, gui in ipairs(PlayerGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "GodFruitHub" and gui.Enabled then
            for _, obj in ipairs(gui:GetDescendants()) do
                if (obj:IsA("TextButton") or obj:IsA("ImageButton")) and obj.Visible then
                    if obj.AbsoluteSize.X > 15 and obj.AbsoluteSize.Y > 15 then
                        local txt = (obj.Text or obj.Name or ""):lower()
                        for _, term in ipairs(AcceptTerms) do
                            if txt:find(term, 1, true) then return obj end
                        end
                    end
                end
            end
        end
    end
    -- 2) Por exclusão (botão grande que não é "fechar")
    for _, gui in ipairs(PlayerGui:GetChildren()) do
        if gui:IsA("ScreenGui") and gui.Name ~= "GodFruitHub" and gui.Enabled then
            for _, obj in ipairs(gui:GetDescendants()) do
                if (obj:IsA("TextButton") or obj:IsA("ImageButton")) and obj.Visible then
                    if obj.AbsoluteSize.X > 60 and obj.AbsoluteSize.Y > 25 then
                        local txt = (obj.Text or obj.Name or ""):lower()
                        local isBad = false
                        for _, bad in ipairs(BadTerms) do
                            if txt:find(bad, 1, true) then isBad = true; break end
                        end
                        if not isBad and txt ~= "" then return obj end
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
        task.wait(0.08)
        VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
    end)
    if ok then return true end
    ok = pcall(function()
        VirtualUser:ClickButton1(Vector2.new(x, y))
    end)
    if ok then return true end
    ok = pcall(function()
        if mouse1click then mouse1click() end
    end)
    return ok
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
                task.wait(0.4)
            end
            task.wait(0.2)
        end
    end)
    Log("Auto-aceitar ON", Green)
end

local function StopAutoAccept()
    AcceptEnabled = false
    if AcceptLoop then pcall(function() task.cancel(AcceptLoop) end); AcceptLoop = nil end
    Log("Auto-aceitar OFF", Yellow)
end

local function TryAcceptMission(timeout)
    timeout = timeout or 6
    local t0 = tick()
    while tick() - t0 < timeout do
        if not FarmEnabled and not AcceptEnabled then return false end
        local btn = FindAcceptButton()
        if btn then
            Log("Aceitando: " .. (btn.Text or btn.Name), Green)
            ClickGuiButton(btn)
            task.wait(0.4)
            -- se botão sumiu = aceitou
            if not btn.Parent or not btn.Visible then return true end
            ClickGuiButton(btn)
            task.wait(0.3)
            return true
        end
        task.wait(0.15)
    end
    return false
end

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
--  PEGAR MISSÃO MAIS PRÓXIMA
--========================================
local function TakeNearestMission()
    local npc, islandName, dist = FindNearestQuestNPC()
    if not npc then Log("Nenhum NPC de missão encontrado", Red); return false, nil end

    local npcPos = npc:IsA("Model") and npc:GetPivot().Position or npc.Position
    Log(string.format("NPC mais próximo: %s (%.0fm)", npc.Name, dist), Yellow)

    TeleportToPos(npcPos)
    task.wait(0.8)

    local char, hrp = GetChar()
    if not hrp then return false, islandName end

    local fired = 0
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") then
            local parent = obj.Parent
            if parent and parent:IsA("BasePart") then
                if (parent.Position - hrp.Position).Magnitude < 15 then
                    FirePrompt(obj); fired = fired + 1; task.wait(0.2)
                end
            end
        elseif obj:IsA("ClickDetector") then
            local parent = obj.Parent
            if parent and parent:IsA("BasePart") then
                if (parent.Position - hrp.Position).Magnitude < 15 then
                    pcall(function() fireclickdetector(obj) end)
                    fired = fired + 1; task.wait(0.2)
                end
            end
        end
    end
    Log("Prompts: " .. fired, fired > 0 and Green or Red)

    local camera = Workspace.CurrentCamera
    if camera then
        local screenPos, onScreen = camera:WorldToViewportPoint(npcPos)
        if onScreen then
            local x, y = math.floor(screenPos.X), math.floor(screenPos.Y)
            Log("Clicando NPC em " .. x .. "," .. y, Yellow)
            local ok = pcall(function()
                VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
                task.wait(0.08)
                VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
            end)
            if not ok then
                pcall(function()
                    VirtualUser:ClickButton1(Vector2.new(x, y))
                end)
            end
            pcall(function()
                if mouse1click then mouse1click() end
            end)
            task.wait(0.3)
        end
    end

    Log("Procurando Aceitar...", Yellow)
    local accepted = TryAcceptMission(6)

    StartAutoClick()
    task.wait(1.0)
    StopAutoClick()

    Log("Saindo do NPC missão...", Yellow)
    TeleportToPos(npcPos + Vector3.new(0, 5, 20))
    task.wait(0.5)

    Log(accepted and "Missão ACEITA" or "Sem botão Aceitar", accepted and Green or Yellow)
    return accepted or fired > 0, islandName
end

local function TakeMissionDirect(island)
    if not island then Log("Ilha inválida", Red); return false end
    local npc = FindQuestNPC(island, nil)
    if not npc then Log("NPC missão não achado p/ " .. island[1], Red); return false end
    local npcPos = npc:IsA("Model") and npc:GetPivot().Position or npc.Position
    Log("TP direto NPC: " .. npc.Name, Yellow)
    TeleportToPos(npcPos)
    task.wait(0.8)

    local char, hrp = GetChar()
    if not hrp then return false end

    local fired = 0
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt") then
            local parent = obj.Parent
            if parent and parent:IsA("BasePart") then
                if (parent.Position - hrp.Position).Magnitude < 15 then
                    FirePrompt(obj); fired = fired + 1; task.wait(0.2)
                end
            end
        elseif obj:IsA("ClickDetector") then
            local parent = obj.Parent
            if parent and parent:IsA("BasePart") then
                if (parent.Position - hrp.Position).Magnitude < 15 then
                    pcall(function() fireclickdetector(obj) end)
                    fired = fired + 1; task.wait(0.2)
                end
            end
        end
    end
    Log("Prompts: " .. fired, fired > 0 and Green or Red)

    local camera = Workspace.CurrentCamera
    if camera then
        local screenPos, onScreen = camera:WorldToViewportPoint(npcPos)
        if onScreen then
            local x, y = math.floor(screenPos.X), math.floor(screenPos.Y)
            Log("Clicando NPC em " .. x .. "," .. y, Yellow)
            local ok = pcall(function()
                VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
                task.wait(0.08)
                VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
            end)
            if not ok then
                pcall(function()
                    VirtualUser:ClickButton1(Vector2.new(x, y))
                end)
            end
            pcall(function()
                if mouse1click then mouse1click() end
            end)
            task.wait(0.3)
        end
    end

    Log("Procurando Aceitar...", Yellow)
    local accepted = TryAcceptMission(6)

    StartAutoClick()
    task.wait(1.0)
    StopAutoClick()

    Log("Saindo do NPC missão...", Yellow)
    TeleportToPos(npcPos + Vector3.new(0, 5, 20))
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
    StartInvulnerability()
    StartAntiKnockback()
    StartGodMode()
    Log("Combate INICIADO", Green)
    CombatLoop = task.spawn(function()
        while CombatEnabled do
            local char, hrp = GetChar()
            if hrp then
                local enemies = {}
                local allTerms = {}
                for _, isl in ipairs(IslandData) do
                    for _, t in ipairs(isl[3]) do
                        table.insert(allTerms, t)
                    end
                end
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("Model") then
                        local hum = obj:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            local n = obj.Name:lower()
                            for _, t in ipairs(allTerms) do
                                if n:find(t, 1, true) then
                                    local pos = obj:GetPivot().Position
                                    if (pos - hrp.Position).Magnitude < 300 then
                                        table.insert(enemies, obj)
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
                if #enemies > 0 then
                    local killed = 0
                    for _, npc in ipairs(enemies) do
                        if not CombatEnabled then break end
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            Log("Voando p/ " .. npc.Name, Yellow)
                            FlyToAbove(npc)
                            local tWait = tick()
                            while tick() - tWait < 1 do
                                if IsInFavorableRange(npc) then break end
                                task.wait(0.1)
                            end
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
                                if not IsInFavorableRange(npc) then FlyToAbove(npc) end
                                local char2, root = GetChar()
                                local npcPos = GetNPCPosition(npc)
                                if root and npcPos then
                                    local targetAbove = npcPos + Vector3.new(0, FlyConfig.heightOffset, 0)
                                    if (root.Position - targetAbove).Magnitude > FlyConfig.maxDistance then
                                        FlyToAbove(npc)
                                    end
                                end
                                task.wait(0.4)
                            end
                        end
                    end
                    if killed > 0 then Log("Ciclo: " .. killed .. " mortos", Green) end
                else
                    Log("Sem inimigos por perto", Yellow)
                    task.wait(2)
                end
            end
            task.wait(0.5)
        end
    end)
end

local function StopCombatFarm()
    CombatEnabled = false
    if CombatLoop then pcall(function() task.cancel(CombatLoop) end); CombatLoop = nil end
    StopInvulnerability()
    StopAntiKnockback()
    StopGodMode()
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
    if not FarmEnabled then return end
    local lv = GetPlayerLevel()
    if not lv or lv <= 0 then
        Log("Nível não detectado — aguardando...", Red)
        return
    end
    if lv ~= LastLevel then
        Log("Nível: " .. lv, Green)
        LastLevel = lv
    end
    if not CurrentIsland then
        Log("→ Pegando missão mais próxima", Yellow)
        StopCombatFarm()
        task.wait(0.3)
        local ok, islandName = TakeNearestMission()
        CurrentIsland = islandName or "near"
        task.wait(0.3)
        StartCombatFarm()
    end
    if not CombatEnabled and CurrentIsland then
        StartCombatFarm()
    end
    if FarmEnabled and not AcceptEnabled then
        StartAutoAccept()
    end
end

local function StartFarm()
    if FarmEnabled then return end
    FarmEnabled = true
    CurrentIsland = nil
    LastLevel = 0
    if not AcceptEnabled then StartAutoAccept() end
    Log("Farm completo INICIADO (auto-aceitar ligado)", Green)
    FarmLoop = task.spawn(function()
        while FarmEnabled do
            pcall(FarmTick)
            task.wait(2)
        end
    end)
end

local function StopFarm()
    FarmEnabled = false
    if FarmLoop then pcall(function() task.cancel(FarmLoop) end); FarmLoop = nil end
    StopCombatFarm()
    if AcceptEnabled then StopAutoAccept() end
    StopAutoClick()
    StopInvulnerability()
    StopAntiKnockback()
    StopGodMode()
    Log("Farm PARADO (auto-aceitar desligado)", Yellow)
end

--========================================
--  TROCA AUTOMÁTICA
--========================================
local AutoSwitchEnabled = false
local AutoSwitchLoop = nil

local function SwitchIslandNow()
    local lv = GetPlayerLevel()
    if not lv then Log("Nv nil", Red); return end
    local island = PickIslandForLevel(lv)
    if not island then Log("Sem ilha", Red); return end
    local pos = GetIslandPos(island)
    if pos then TeleportToPos(pos); Log("TP → " .. island[1], Green) end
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
    if AutoSwitchLoop then pcall(function() task.cancel(AutoSwitchLoop) end); AutoSwitchLoop = nil end
end

--========================================
--           POPULAR A UI
--========================================
local farmPage = CreateTab("Farm")
AddLabel(farmPage, "Farm Level completo", Neon)
AddButton(farmPage, "▶ INICIAR Farm completo", StartFarm)
AddButton(farmPage, "⏹ PARAR Farm", StopFarm)
AddButton(farmPage, "📜 Pegar missão mais próxima", function()
    StopCombatFarm()
    task.wait(0.2)
    local ok, islandName = TakeNearestMission()
    CurrentIsland = islandName or "near"
    task.wait(0.2)
    StartCombatFarm()
end)
AddButton(farmPage, "▶ Combate (voo cabeça)", StartCombatFarm)
AddButton(farmPage, "⏹ Parar combate", StopCombatFarm)
AddButton(farmPage, "🖱 Auto Click ON", StartAutoClick)
AddButton(farmPage, "🖱 Auto Click OFF", StopAutoClick)
local lvlLabel = AddLabel(farmPage, "Nível: —", Green)
AddButton(farmPage, "🔄 Ler nível agora", function()
    local lv = GetPlayerLevel()
    if lv then
        lvlLabel.Text = "Nível: " .. lv
        lvlLabel.TextColor3 = Green
        Log("Nível lido: " .. lv, Green)
    else
        lvlLabel.Text = "Nível: nil (não detectado)"
        lvlLabel.TextColor3 = Red
        Log("Nível NÃO detectado", Red)
    end
end)

local missionPage = CreateTab("Missão")
AddLabel(missionPage, "Pegar missão", Neon)
AddButton(missionPage, "📜 Missão mais próxima", function()
    TakeNearestMission()
end)
AddLabel(missionPage, "Por ilha específica:", White)
for _, isl in ipairs(IslandData) do
    AddButton(missionPage, "📜 " .. isl[1], function()
        TakeMissionDirect(isl)
    end)
end

local antiPage = CreateTab("Anti-Dano")
AddLabel(antiPage, "Proteções (auto quando farm ON)", Neon)
AddButton(antiPage, "🛡 Invulnerabilidade ON", StartInvulnerability)
AddButton(antiPage, "🛡 Invulnerabilidade OFF", StopInvulnerability)
AddButton(antiPage, "🚫 Anti-knockback ON", StartAntiKnockback)
AddButton(antiPage, "🚫 Anti-knockback OFF", StopAntiKnockback)
AddButton(antiPage, "👻 God mode ON", StartGodMode)
AddButton(antiPage, "👻 God mode OFF", StopGodMode)
AddLabel(antiPage, "Auto-aceitar (manual):", Yellow)
AddButton(antiPage, "✅ Auto-aceitar ON (manual)", StartAutoAccept)
AddButton(antiPage, "❌ Auto-aceitar OFF (manual)", StopAutoAccept)

--========================================
--  ABAS SEPARADAS POR SEA
--========================================
local function CreateSeaTab(seaName, seaData)
    local page = CreateTab(seaName)
    AddLabel(page, seaName .. " — Teleporte", Neon)
    for _, isl in ipairs(seaData) do
        AddButton(page, "🏝 " .. isl[1] .. " (nv " .. isl[2] .. ")", function()
            local pos = GetIslandPos(isl)
            if pos then TeleportToPos(pos); Log("TP → " .. isl[1], Green)
            else Log("Ilha " .. isl[1] .. " não achada", Red) end
        end)
    end
    AddLabel(page, seaName .. " — Missão", Yellow)
    for _, isl in ipairs(seaData) do
        AddButton(page, "📜 Missão " .. isl[1], function()
            TakeMissionDirect(isl)
        end)
    end
end

CreateSeaTab("Sea 1", FirstSea)
CreateSeaTab("Sea 2", SecondSea)
CreateSeaTab("Sea 3", ThirdSea)

local cfgPage = CreateTab("Config")
AddLabel(cfgPage, "GodFruit Hub V7 • by Caio", Neon)
AddLabel(cfgPage, "Interface azul neon/preto", White)
AddLabel(cfgPage, "Jogo: " .. tostring(MarketplaceService:GetProductInfo(game.PlaceId).Name), White)
AddButton(cfgPage, "🔁 Trocar ilha (nível)", SwitchIslandNow)
AddButton(cfgPage, "▶ Auto troca (5s)", function() StartAutoSwitch(5) end)
AddButton(cfgPage, "⏹ Parar auto troca", StopAutoSwitch)
AddButton(cfgPage, "🔍 Diagnosticar nível", function()
    local info = {}
    local ls = Player:FindFirstChild("leaderstats")
    if ls then
        for _, obj in ipairs(ls:GetChildren()) do
            table.insert(info, "leaderstats." .. obj.Name .. "=" .. tostring(obj.Value))
        end
    else
        table.insert(info, "leaderstats: NIL")
    end
    local char = Player.Character
    for k, v in pairs(Player:GetAttributes()) do
        table.insert(info, "attr(Player)." .. k .. "=" .. tostring(v))
    end
    if char then
        for k, v in pairs(char:GetAttributes()) do
            table.insert(info, "attr(Char)." .. k .. "=" .. tostring(v))
        end
    end
    local msg = table.concat(info, " | ")
    Log(msg, Yellow)
    print("[DIAG NIVEL] " .. msg)
end)
AddButton(cfgPage, "❌ Fechar Hub", function()
    StopFarm()
    StopAutoSwitch()
    StopCombatFarm()
    StopAutoAccept()
    StopAutoClick()
    StopInvulnerability()
    StopAntiKnockback()
    StopGodMode()
    ScreenGui:Destroy()
end)

Tabs["Farm"].BackgroundColor3 = Neon
Tabs["Farm"].TextColor3 = Black
Pages["Farm"].Visible = true

local minimized = false
Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    Main.Size = minimized and UDim2.new(0, 200, 0, 42) or UDim2.new(0, 520, 0, 400)
    Sidebar.Visible = not minimized
    Content.Visible = not minimized
    Minimize.Text = minimized and "+" or "–"
end)

local Float = Instance.new("TextButton")
Float.Size = UDim2.new(0, 48, 0, 48)
Float.Position = UDim2.new(0, 12, 0.5, -24)
Float.BackgroundColor3 = Neon
Float.Text = "G"
Float.TextColor3 = Black
Float.Font = Enum.Font.GothamBold
Float.TextSize = 22
Float.BorderSizePixel = 0
Float.Parent = ScreenGui
Instance.new("UICorner", Float).CornerRadius = UDim.new(1, 0)
local floatStroke = Instance.new("UIStroke")
floatStroke.Color = Neon2
floatStroke.Thickness = 2
floatStroke.Parent = Float
Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Log("GodFruit Hub V7 by Caio — Carregado OK", Green)
