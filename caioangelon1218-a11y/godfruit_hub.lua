--========================================
--        ATEMP HUB - FINAL v6
--   TP NPC → Aceitar → Voar cabeça alvo
--========================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui", 10)

local old = PlayerGui:FindFirstChild("AtempHub")
if old then old:Destroy() end

local Purple = Color3.fromRGB(130, 65, 190)
local Dark   = Color3.fromRGB(22, 22, 28)
local Dark2  = Color3.fromRGB(32, 32, 40)
local White  = Color3.fromRGB(240, 240, 245)
local Green  = Color3.fromRGB(60, 190, 110)
local Red    = Color3.fromRGB(210, 70, 70)
local Yellow = Color3.fromRGB(230, 200, 70)

--========================================
--                GUI
--========================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AtempHub"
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

local Stroke = Instance.new("UIStroke")
Stroke.Color = Purple
Stroke.Thickness = 1.5
Stroke.Parent = Main

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 36)
TitleBar.BackgroundColor3 = Purple
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Main
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "ATEMP HUB  •  Ighor"
Title.TextColor3 = White
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = TitleBar

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 30, 0, 30)
Minimize.Position = UDim2.new(1, -34, 0, 3)
Minimize.BackgroundColor3 = Dark2
Minimize.Text = "–"
Minimize.TextColor3 = White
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
LogBar.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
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
    print("[Atemp] " .. tostring(msg))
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
        for _, t in pairs(Tabs) do t.BackgroundColor3 = Dark end
        page.Visible = true
        btn.BackgroundColor3 = Purple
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
    b.MouseButton1Click:Connect(function()
        b.BackgroundColor3 = Purple
        task.delay(0.15, function()
            if b and b.Parent then b.BackgroundColor3 = Dark end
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
--  ILHAS
--========================================
local IslandData = {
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
    {"Kingdom of Rose",  700,  {"bandit", "bandido", "pirate", "pirata"}},
    {"Green Zone",       875,  {"bandit", "bandido", "rebel", "rebelde"}},
    {"Graveyard",        925,  {"zombie", "zumbi", "bandit", "bandido"}},
    {"Snow Mountain",    1000, {"bandit", "bandido", "snow", "neve"}},
    {"Cursed Ship",      1000, {"zombie", "zumbi", "pirate", "pirata"}},
    {"Ice Castle",       1350, {"bandit", "bandido", "ice", "gelo"}},
    {"Forgotten Island", 1425, {"bandit", "bandido", "pirate", "pirata"}},
    {"Port Town",        1500, {"bandit", "bandido", "pirate", "pirata"}},
    {"Hydra Island",     1575, {"bandit", "bandido", "hydra", "hidra"}},
    {"Great Tree",       1700, {"bandit", "bandido", "tree", "arvore"}},
    {"Floating Turtle",  1775, {"bandit", "bandido", "turtle", "tartaruga"}},
    {"Haunted Castle",   1975, {"ghost", "fantasma", "bandit", "bandido"}},
    {"Sea of Treats",    2075, {"bandit", "bandido", "candy", "doce"}},
    {"Tiki Outpost",     2450, {"bandit", "bandido", "tiki"}},
}

local function PickIslandForLevel(lv)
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
            if n:find(kw, 1, true) then
                return obj
            end
        end
    end
    return nil
end

local function GetIslandPos(island)
    if not island then return nil end
    local part = FindIslandPart(island[1])
    if part then return part.Position end
    local char = Player.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    return hrp and hrp.Position or nil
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

local function FindIslandEnemies(island, originPos, radius)
    if not island then return {} end
    radius = radius or 250
    local terms = island[3] or {}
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
--  TELEPORTE + VOO ATÉ CABEÇA
--========================================
local function GetChar()
    local char = Player.Character
    if not char then return nil, nil, nil end
    return char, char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
end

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

-- VOO suave até a cabeça do NPC
local function FlyToAbove(npc, duration)
    if not npc then return false end
    duration = duration or 0.6
    local npcHrp = npc:FindFirstChild("HumanoidRootPart")
    local targetPos
    if npcHrp then
        targetPos = npcHrp.Position
    elseif npc:IsA("Model") then
        targetPos = npc:GetPivot().Position
    else
        targetPos = npc.Position
    end
    -- em cima da cabeça
    local above = targetPos + Vector3.new(0, 6, 0)

    local char, root, hum = GetChar()
    if not root then return false end

    local startPos = root.Position
    local t0 = tick()

    -- desliga física enquanto voa
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    bv.Velocity = Vector3.zero
    bv.Parent = root

    local conn
    conn = RunService.Heartbeat:Connect(function()
        local elapsed = tick() - t0
        local alpha = math.clamp(elapsed / duration, 0, 1)
        local currentTarget = above
        -- re-verifica posição do NPC (se moveu)
        local npcHrpNow = npc:FindFirstChild("HumanoidRootPart")
        if npcHrpNow then
            currentTarget = npcHrpNow.Position + Vector3.new(0, 6, 0)
        end
        local pos = startPos:Lerp(currentTarget, alpha)
        if root and root.Parent then
            root.CFrame = CFrame.new(pos)
            if bv and bv.Parent then
                bv.Velocity = Vector3.zero
            end
        end
    end)

    task.wait(duration + 0.05)
    if conn then conn:Disconnect() end
    if bv and bv.Parent then bv:Destroy() end

    -- ajusta final
    if root and root.Parent then
        root.CFrame = CFrame.new(above)
    end
    return true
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
        if gui:IsA("ScreenGui") and gui.Name ~= "AtempHub" and gui.Enabled then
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
--  PEGAR MISSÃO DIRETO NO NPC
--========================================
local function TakeMissionDirect(island)
    if not island then
        Log("Ilha inválida", Red)
        return false
    end

    -- 1) acha o NPC da missão (sem precisar do centro da ilha)
    local npc = FindQuestNPC(island, nil)
    if not npc then
        Log("NPC missão não achado p/ " .. island[1], Red)
        return false
    end

    local npcPos = npc:IsA("Model") and npc:GetPivot().Position or npc.Position
    Log("TP direto NPC: " .. npc.Name, Yellow)

    -- 2) TP DIRETO no NPC (sem passar pela ilha)
    TeleportToPos(npcPos)
    task.wait(0.6)

    -- 3) dispara prompts/clickdetectors próximos
    local char, hrp = GetChar()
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

    -- 4) aceita automaticamente
    Log("Procurando Aceitar...", Yellow)
    local accepted = TryAcceptMission(4)

    StartAutoClick()
    task.wait(1.0)
    StopAutoClick()

    -- 5) sai de cima do NPC da missão
    Log("Saindo do NPC missão...", Yellow)
    TeleportToPos(npcPos + Vector3.new(0, 5, 20))
    task.wait(0.5)

    Log(accepted and "Missão ACEITA" or "Sem botão Aceitar", accepted and Green or Yellow)
    return accepted or fired > 0
end

--========================================
--  FARM DE COMBATE (voa até cabeça)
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
            local island = PickIslandForLevel(lv)
            if island then
                local islPos = GetIslandPos(island)
                local enemies = FindIslandEnemies(island, islPos, 300)

                if #enemies > 0 then
                    local killed = 0
                    for _, npc in ipairs(enemies) do
                        if not CombatEnabled then break end
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            Log("Voando p/ " .. npc.Name, Yellow)
                            FlyToAbove(npc, 0.5)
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
                                -- re-voo se afastou
                                local npcHrp = npc:FindFirstChild("HumanoidRootPart")
                                local myChar, myHrp = GetChar()
                                if npcHrp and myHrp then
                                    if (npcHrp.Position - myHrp.Position).Magnitude > 8 then
                                        FlyToAbove(npc, 0.3)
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
                    Log("Sem inimigos em " .. island[1], Yellow)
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
    local island = PickIslandForLevel(lv)
    if not island then
        Log("Sem ilha para nv " .. lv, Red)
        return
    end

    if island[1] ~= CurrentIsland then
        Log("→ Ilha: " .. island[1], Yellow)
        StopCombatFarm()
        task.wait(0.3)

        -- 1) TP direto no NPC + aceitar
        TakeMissionDirect(island)

        CurrentIsland = island[1]
        task.wait(0.3)

        -- 2) inicia combate (voa até cabeça dos inimigos)
        StartCombatFarm()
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
--  TROCA AUTOMÁTICA
--========================================
local AutoSwitchEnabled = false
local AutoSwitchLoop = nil

local function SwitchIslandNow()
    local lv = GetPlayerLevel()
    if lv <= 0 then Log("Nv 0", Red); return end
    local island = PickIslandForLevel(lv)
    if not island then Log("Sem ilha", Red); return end
    local pos = GetIslandPos(island)
    if pos then
        TeleportToPos(pos)
        Log("TP → " .. island[1], Green)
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
AddLabel(farmPage, "Farm Level completo", Purple)
AddButton(farmPage, "▶ INICIAR Farm completo", StartFarm)
AddButton(farmPage, "⏹ PARAR Farm", StopFarm)
AddButton(farmPage, "▶ Combate (voar cabeça)", StartCombatFarm)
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
AddLabel(missionPage, "Pegar missão", Purple)
AddButton(missionPage, "📜 Missão (ilha atual)", function()
    local lv = GetPlayerLevel()
    local island = PickIslandForLevel(lv)
    if island then TakeMissionDirect(island) else Log("Sem ilha", Red) end
end)
for _, isl in ipairs(IslandData) do
    AddButton(missionPage, "📜 " .. isl[1], function()
        TakeMissionDirect(isl)
    end)
end

local tpPage = CreateTab("Ilhas")
AddLabel(tpPage, "Teleporte", Purple)
for _, isl in ipairs(IslandData) do
    AddButton(tpPage, "🏝 " .. isl[1] .. " (nv " .. isl[2] .. ")", function()
        local pos = GetIslandPos(isl)
        if pos then
            TeleportToPos(pos)
            Log("TP → " .. isl[1], Green)
        else
            Log("Ilha " .. isl[1] .. " não achada", Red)
        end
    end)
end

local cfgPage = CreateTab("Config")
AddLabel(cfgPage, "Atemp Hub • Ighor", White)
AddButton(cfgPage, "🔁 Trocar ilha (nível)", SwitchIslandNow)
AddButton(cfgPage, "▶ Auto troca (5s)", function() StartAutoSwitch(5) end)
AddButton(cfgPage, "⏹ Parar auto troca", StopAutoSwitch)
AddButton(cfgPage, "❌ Fechar", function()
    StopFarm()
    StopAutoSwitch()
    StopCombatFarm()
    StopAutoAccept()
    StopAutoClick()
    ScreenGui:Destroy()
end)

Tabs["Farm"].BackgroundColor3 = Purple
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
Float.BackgroundColor3 = Purple
Float.Text = "A"
Float.TextColor3 = White
Float.Font = Enum.Font.GothamBold
Float.TextSize = 20
Float.BorderSizePixel = 0
Float.Parent = ScreenGui
Instance.new("UICorner", Float).CornerRadius = UDim.new(1, 0)
Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

Log("Carregado OK", Green)
