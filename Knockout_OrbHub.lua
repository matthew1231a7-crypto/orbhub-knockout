--[[
    Orb Hub | Knockout
    Key: orbhub
    Discord: https://discord.gg/AG9bjcurht
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Workspace        = game:GetService("Workspace")
local Lighting         = game:GetService("Lighting")
local ReplicatedStorage= game:GetService("ReplicatedStorage")

local lp = Players.LocalPlayer

pcall(function()
    for _, name in ipairs({"OrbHub_KeyUI", "OrbHub_Knockout"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-------------------------------------------------------------------------
-- KEY SYSTEM
-------------------------------------------------------------------------
local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name           = "OrbHub_KeyUI"
KeyGui.ResetOnSpawn   = false
KeyGui.IgnoreGuiInset = true
KeyGui.Parent         = CoreGui

Instance.new("Frame", KeyGui).Size                   = UDim2.new(1,0,1,0)
local Overlay = KeyGui:FindFirstChildOfClass("Frame")
Overlay.BackgroundColor3       = Color3.fromRGB(4,6,10)
Overlay.BackgroundTransparency = 0.25
Overlay.BorderSizePixel        = 0

local Blur = Instance.new("BlurEffect")
Blur.Size = 20; Blur.Parent = Lighting

local Card = Instance.new("Frame")
Card.Size             = UDim2.new(0,340,0,270)
Card.Position         = UDim2.new(0.5,-170,0.5,-135)
Card.BackgroundColor3 = Color3.fromRGB(10,13,20)
Card.BorderSizePixel  = 0
Card.Parent           = KeyGui
Instance.new("UICorner", Card).CornerRadius = UDim.new(0,16)
local cs = Instance.new("UIStroke", Card)
cs.Color = Color3.fromRGB(35,125,255); cs.Thickness = 2

local GlowBar = Instance.new("Frame", Card)
GlowBar.Size             = UDim2.new(1,0,0,4)
GlowBar.BackgroundColor3 = Color3.fromRGB(35,125,255)
GlowBar.BorderSizePixel  = 0
Instance.new("UICorner", GlowBar).CornerRadius = UDim.new(0,16)

local function makeLabel(parent, text, color, size, posY, font)
    local l = Instance.new("TextLabel", parent)
    l.Size = UDim2.new(1,0,0,size); l.Position = UDim2.new(0,0,0,posY)
    l.BackgroundTransparency = 1; l.Text = text; l.TextColor3 = color
    l.Font = font or Enum.Font.Gotham; l.TextSize = size == 42 and 24 or 12
    return l
end

makeLabel(Card, "⚡  Orb Hub",       Color3.fromRGB(35,125,255), 42, 16, Enum.Font.GothamBold)
makeLabel(Card, "Knockout",           Color3.fromRGB(100,120,160), 22, 56)

local Div = Instance.new("Frame", Card)
Div.Size = UDim2.new(0.85,0,0,1); Div.Position = UDim2.new(0.075,0,0,85)
Div.BackgroundColor3 = Color3.fromRGB(30,38,55); Div.BorderSizePixel = 0

makeLabel(Card, "🔗  Get your key by joining our Discord", Color3.fromRGB(140,160,200), 32, 95)

local CopyBtn = Instance.new("TextButton", Card)
CopyBtn.Size = UDim2.new(0.85,0,0,36); CopyBtn.Position = UDim2.new(0.075,0,0,128)
CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242); CopyBtn.TextColor3 = Color3.new(1,1,1)
CopyBtn.Text = "📋  Copy Discord Link"; CopyBtn.Font = Enum.Font.GothamBold
CopyBtn.TextSize = 13; CopyBtn.BorderSizePixel = 0
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0,8)
CopyBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    CopyBtn.Text = "✅  Copied!"; CopyBtn.BackgroundColor3 = Color3.fromRGB(50,180,100)
    task.wait(2); CopyBtn.Text = "📋  Copy Discord Link"; CopyBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
end)

local KeyBox = Instance.new("TextBox", Card)
KeyBox.Size = UDim2.new(0.85,0,0,38); KeyBox.Position = UDim2.new(0.075,0,0,175)
KeyBox.BackgroundColor3 = Color3.fromRGB(16,20,30); KeyBox.TextColor3 = Color3.new(1,1,1)
KeyBox.PlaceholderText = "Enter key..."; KeyBox.PlaceholderColor3 = Color3.fromRGB(65,80,110)
KeyBox.Text = ""; KeyBox.Font = Enum.Font.GothamBold; KeyBox.TextSize = 14
KeyBox.ClearTextOnFocus = false; KeyBox.BorderSizePixel = 0
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0,8)
local kbs = Instance.new("UIStroke", KeyBox)
kbs.Color = Color3.fromRGB(35,125,255); kbs.Thickness = 1; kbs.Transparency = 0.5

local StatusLbl = Instance.new("TextLabel", Card)
StatusLbl.Size = UDim2.new(0.85,0,0,24); StatusLbl.Position = UDim2.new(0.075,0,0,218)
StatusLbl.BackgroundTransparency = 1; StatusLbl.Text = ""
StatusLbl.TextColor3 = Color3.fromRGB(220,70,70); StatusLbl.Font = Enum.Font.Gotham
StatusLbl.TextSize = 11; StatusLbl.TextWrapped = true

local SubmitBtn = Instance.new("TextButton", Card)
SubmitBtn.Size = UDim2.new(0.85,0,0,38); SubmitBtn.Position = UDim2.new(0.075,0,0,222)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(35,125,255); SubmitBtn.TextColor3 = Color3.new(1,1,1)
SubmitBtn.Text = "Unlock"; SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.TextSize = 14; SubmitBtn.BorderSizePixel = 0
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0,8)

local keyPassed = false
local function shakeCard()
    local orig = Card.Position
    for i = 1,6 do Card.Position = orig + UDim2.new(0,(i%2==0 and 6 or -6),0,0) task.wait(0.04) end
    Card.Position = orig
end
local function checkKey()
    local entered = KeyBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        StatusLbl.TextColor3 = Color3.fromRGB(50,200,100); StatusLbl.Text = "✅ Correct! Loading..."
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50,180,100); SubmitBtn.Text = "✅ Verified"
        task.wait(1.2); Blur:Destroy(); KeyGui:Destroy()
    else
        shakeCard()
        StatusLbl.TextColor3 = Color3.fromRGB(220,70,70); StatusLbl.Text = "❌ Wrong key! Join Discord to get it."
    end
end
SubmitBtn.MouseButton1Click:Connect(checkKey)
KeyBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.1) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do if k~="Parent" then pcall(function() obj[k]=v end) end end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local COLORS = {
    MainBG=Color3.fromRGB(11,14,20), TabBG=Color3.fromRGB(15,20,28),
    Border=Color3.fromRGB(35,125,255), TextActive=Color3.fromRGB(35,125,255),
    TextInactive=Color3.fromRGB(140,140,140), RowBG=Color3.fromRGB(18,24,35),
    ToggleOff=Color3.fromRGB(40,45,55), Green=Color3.fromRGB(50,200,100),
    Red=Color3.fromRGB(230,60,60),
}

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragStart, startPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging=true; dragStart=i.Position; startPos=frame.Position
            i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dragging=false end end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
            local d=i.Position-dragStart
            frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
        end
    end)
end

local ScreenGui = new("ScreenGui",{Name="OrbHub_Knockout",ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,Parent=CoreGui})

local ToggleIcon = new("TextButton",{
    Size=UDim2.new(0,45,0,45),Position=UDim2.new(0.05,0,0.2,0),
    BackgroundColor3=COLORS.MainBG,Text="O",TextColor3=COLORS.Border,
    Font=Enum.Font.GothamBold,TextSize=20,Parent=ScreenGui,
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=ToggleIcon})
new("UIStroke",{Color=COLORS.Border,Thickness=1.5,Parent=ToggleIcon})

local MainFrame = new("Frame",{
    Size=UDim2.new(0,360,0,430),Position=UDim2.new(0.5,-180,0.5,-215),
    BackgroundColor3=COLORS.MainBG,BackgroundTransparency=0.1,
    ClipsDescendants=true,Visible=false,Parent=ScreenGui,
})
new("UICorner",{CornerRadius=UDim.new(0,12),Parent=MainFrame})
new("UIStroke",{Color=COLORS.Border,Thickness=2,Parent=MainFrame})

local Header = new("Frame",{Size=UDim2.new(1,0,0,45),BackgroundTransparency=1,Parent=MainFrame})
new("TextLabel",{Text="Orb Hub  |  Knockout",TextColor3=COLORS.Border,Font=Enum.Font.GothamBold,TextSize=16,Size=UDim2.new(0.75,0,1,0),Position=UDim2.new(0.04,0,0,0),BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=Header})
new("TextLabel",{Text="v1.0",TextColor3=Color3.fromRGB(70,80,100),Font=Enum.Font.Gotham,TextSize=11,Size=UDim2.new(0.15,0,1,0),Position=UDim2.new(0.83,0,0,0),BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Right,Parent=Header})

local TabContainer = new("Frame",{Size=UDim2.new(0.92,0,0,30),Position=UDim2.new(0.04,0,0.11,0),BackgroundColor3=COLORS.TabBG,Parent=MainFrame})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=TabContainer})
new("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,Parent=TabContainer})

local PageContainer = new("Frame",{Size=UDim2.new(1,0,0.83,0),Position=UDim2.new(0,0,0.17,0),BackgroundTransparency=1,Parent=MainFrame})

makeDraggable(MainFrame,Header); makeDraggable(ToggleIcon)
ToggleIcon.MouseButton1Click:Connect(function() MainFrame.Visible=not MainFrame.Visible end)

local Pages,TabButtons,activeTab={},{},nil
local function createPage(name)
    local Page=new("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Visible=false,ScrollBarThickness=3,ScrollBarImageColor3=COLORS.Border,AutomaticCanvasSize=Enum.AutomaticSize.Y,Parent=PageContainer})
    new("UIListLayout",{HorizontalAlignment=Enum.HorizontalAlignment.Center,Padding=UDim.new(0,6),Parent=Page})
    new("UIPadding",{PaddingTop=UDim.new(0,6),Parent=Page})
    Pages[name]=Page
    local TabBtn=new("TextButton",{Size=UDim2.new(0.24,0,1,0),BackgroundTransparency=1,Text=name,TextColor3=COLORS.TextInactive,Font=Enum.Font.GothamBold,TextSize=10,Parent=TabContainer})
    TabBtn.MouseButton1Click:Connect(function()
        if activeTab==name then return end; activeTab=name
        for n,p in pairs(Pages) do p.Visible=(n==name) end
        for n,b in pairs(TabButtons) do b.TextColor3=(n==name) and COLORS.TextActive or COLORS.TextInactive end
    end)
    TabButtons[name]=TabBtn
end

for _,t in ipairs({"Combat","Visual","Player","Misc"}) do createPage(t) end
activeTab="Combat"; Pages["Combat"].Visible=true; TabButtons["Combat"].TextColor3=COLORS.TextActive

local function addToggle(pageName,label,default,callback)
    local active=default
    local Row=new("Frame",{Size=UDim2.new(0.92,0,0,48),BackgroundColor3=COLORS.RowBG,BackgroundTransparency=0.4,Parent=Pages[pageName]})
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Row})
    new("UIStroke",{Color=COLORS.Border,Thickness=1,Transparency=0.8,Parent=Row})
    new("TextLabel",{Text=label,Size=UDim2.new(0.65,0,1,0),Position=UDim2.new(0.05,0,0,0),TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=12,BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left,Parent=Row})
    local TglBg=new("Frame",{Size=UDim2.new(0,42,0,20),Position=UDim2.new(1,-52,0.5,-10),BackgroundColor3=active and COLORS.Border or COLORS.ToggleOff,Parent=Row})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=TglBg})
    local Circle=new("Frame",{Size=UDim2.new(0,16,0,16),Position=active and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8),BackgroundColor3=Color3.new(1,1,1),Parent=TglBg})
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=Circle})
    local Btn=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",Parent=Row})
    local function setState(state)
        active=state
        local ti=TweenInfo.new(0.18,Enum.EasingStyle.Quad)
        TweenService:Create(TglBg,ti,{BackgroundColor3=active and COLORS.Border or COLORS.ToggleOff}):Play()
        TweenService:Create(Circle,ti,{Position=active and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,2,0.5,-8)}):Play()
        pcall(callback,active)
    end
    if default then pcall(callback,true) end
    Btn.MouseButton1Click:Connect(function() setState(not active) end)
    return setState
end

local function addLabel(pageName,text)
    new("TextLabel",{Size=UDim2.new(0.92,0,0,20),BackgroundTransparency=1,Text=text,TextColor3=Color3.fromRGB(80,90,110),Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,Parent=Pages[pageName]})
end

-------------------------------------------------------------------------
-- HELPERS
-------------------------------------------------------------------------
local function getLocalHRP() local c=lp.Character return c and c:FindFirstChild("HumanoidRootPart") end
local function getLocalHum() local c=lp.Character return c and c:FindFirstChildOfClass("Humanoid") end

local function getNearestEnemy(fromPos, maxDist)
    local nearest,nearDist,nearHRP=nil,maxDist or math.huge,nil
    for _,p in ipairs(Players:GetPlayers()) do
        if p~=lp and p.Character then
            local hrp=p.Character:FindFirstChild("HumanoidRootPart")
            local hum=p.Character:FindFirstChild("Humanoid")
            if hrp and hum and hum.Health>0 then
                local d=(hrp.Position-fromPos).Magnitude
                if d<nearDist then nearest=p.Character; nearDist=d; nearHRP=hrp end
            end
        end
    end
    return nearest,nearHRP,nearDist
end

-------------------------------------------------------------------------
-- MODULE: AUTO PUNCH
-------------------------------------------------------------------------
local AutoPunch={Enabled=false,Range=8,Cooldown=0.1,lastPunch=0,Conn=nil}

local function enableAutoPunch()
    if AutoPunch.Conn then return end
    AutoPunch.Enabled=true
    AutoPunch.Conn=RunService.Heartbeat:Connect(function()
        if not AutoPunch.Enabled then return end
        if tick()-AutoPunch.lastPunch < AutoPunch.Cooldown then return end
        AutoPunch.lastPunch=tick()
        local myHRP=getLocalHRP()
        if not myHRP then return end
        local _,tHRP,dist=getNearestEnemy(myHRP.Position, AutoPunch.Range)
        if not tHRP then return end
        -- Activate all tools (punching tools)
        pcall(function()
            local char=lp.Character
            if not char then return end
            for _,tool in pairs(char:GetChildren()) do
                if tool:IsA("Tool") then tool:Activate() end
            end
        end)
        -- Fire punch/hit remotes
        pcall(function()
            for _,remote in pairs(ReplicatedStorage:GetDescendants()) do
                if remote:IsA("RemoteEvent") then
                    local n=remote.Name:lower()
                    if n:find("punch") or n:find("hit") or n:find("attack") or n:find("damage") or n:find("knock") then
                        remote:FireServer(tHRP.Parent, tHRP.Position)
                    end
                end
            end
        end)
    end)
end

local function disableAutoPunch()
    AutoPunch.Enabled=false
    if AutoPunch.Conn then AutoPunch.Conn:Disconnect() AutoPunch.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: KILL AURA
-------------------------------------------------------------------------
local KillAura={Enabled=false,Range=12,Cooldown=0.12,lastHit=0,Conn=nil}

local function enableKillAura()
    if KillAura.Conn then return end
    KillAura.Enabled=true
    KillAura.Conn=RunService.Heartbeat:Connect(function()
        if not KillAura.Enabled then return end
        if tick()-KillAura.lastHit < KillAura.Cooldown then return end
        KillAura.lastHit=tick()
        local myHRP=getLocalHRP()
        if not myHRP then return end
        for _,p in ipairs(Players:GetPlayers()) do
            if p~=lp and p.Character then
                local tHRP=p.Character:FindFirstChild("HumanoidRootPart")
                local tHum=p.Character:FindFirstChild("Humanoid")
                if tHRP and tHum and tHum.Health>0 then
                    if (tHRP.Position-myHRP.Position).Magnitude<=KillAura.Range then
                        pcall(function()
                            local char=lp.Character
                            if char then
                                for _,tool in pairs(char:GetChildren()) do
                                    if tool:IsA("Tool") then tool:Activate() end
                                end
                            end
                        end)
                        pcall(function()
                            for _,remote in pairs(ReplicatedStorage:GetDescendants()) do
                                if remote:IsA("RemoteEvent") then
                                    local n=remote.Name:lower()
                                    if n:find("punch") or n:find("hit") or n:find("attack") or n:find("knock") or n:find("damage") then
                                        remote:FireServer(p.Character, tHRP.Position)
                                    end
                                end
                            end
                        end)
                    end
                end
            end
        end
    end)
end

local function disableKillAura()
    KillAura.Enabled=false
    if KillAura.Conn then KillAura.Conn:Disconnect() KillAura.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: SPEED HACK
-------------------------------------------------------------------------
local SpeedHack={Enabled=false,Speed=55,Conn=nil,CharConn=nil,hrp=nil,hum=nil}

local function setupSpeedChar(char)
    SpeedHack.hrp=char:WaitForChild("HumanoidRootPart")
    SpeedHack.hum=char:WaitForChild("Humanoid")
end

local function enableSpeedHack()
    if SpeedHack.Conn then return end
    SpeedHack.Enabled=true
    if lp.Character then setupSpeedChar(lp.Character) end
    if SpeedHack.CharConn then SpeedHack.CharConn:Disconnect() end
    SpeedHack.CharConn=lp.CharacterAdded:Connect(setupSpeedChar)
    SpeedHack.Conn=RunService.Heartbeat:Connect(function()
        if not SpeedHack.Enabled then return end
        local hrp=SpeedHack.hrp; local hum=SpeedHack.hum
        if not hrp or not hum then return end
        local dir=hum.MoveDirection
        if dir.Magnitude>0.1 then
            hrp.AssemblyLinearVelocity=Vector3.new(dir.X*SpeedHack.Speed,hrp.AssemblyLinearVelocity.Y,dir.Z*SpeedHack.Speed)
        end
    end)
end

local function disableSpeedHack()
    SpeedHack.Enabled=false
    if SpeedHack.Conn then SpeedHack.Conn:Disconnect() SpeedHack.Conn=nil end
    if SpeedHack.CharConn then SpeedHack.CharConn:Disconnect() SpeedHack.CharConn=nil end
end

-------------------------------------------------------------------------
-- MODULE: INFINITE JUMP
-------------------------------------------------------------------------
local InfJump={Enabled=false,lastJump=0,Conn=nil}

local function enableInfJump()
    if InfJump.Conn then return end
    InfJump.Enabled=true
    InfJump.Conn=UserInputService.JumpRequest:Connect(function()
        local char=lp.Character
        local hrp=char and char:FindFirstChild("HumanoidRootPart")
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.FloorMaterial==Enum.Material.Air then
            local now=tick()
            if now-InfJump.lastJump>=0.15 then
                InfJump.lastJump=now
                hrp.AssemblyLinearVelocity=Vector3.new(hrp.AssemblyLinearVelocity.X,50,hrp.AssemblyLinearVelocity.Z)
            end
        end
    end)
end

local function disableInfJump()
    InfJump.Enabled=false
    if InfJump.Conn then InfJump.Conn:Disconnect() InfJump.Conn=nil end
end

-------------------------------------------------------------------------
-- MODULE: NOCLIP
-------------------------------------------------------------------------
local NoclipConn=nil

local function enableNoclip()
    if NoclipConn then return end
    NoclipConn=RunService.Stepped:Connect(function()
        local char=lp.Character
        if not char then return end
        for _,p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end)
end

local function disableNoclip()
    if NoclipConn then NoclipConn:Disconnect() NoclipConn=nil end
    local char=lp.Character
    if char then
        for _,p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=true end
        end
    end
end

-------------------------------------------------------------------------
-- MODULE: PLAYER ESP + MOVEMENT PREDICTOR (see where they're going)
-------------------------------------------------------------------------
local ESPEnabled       = false
local ESPHighlights    = {}
local ESPBillboards    = {}
local ESPArrows        = {}   -- direction arrows showing where player is heading
local ESPConns         = {}

local function makeHighlight(char)
    local h=Instance.new("Highlight")
    h.Adornee=char; h.FillColor=Color3.fromRGB(255,100,100)
    h.FillTransparency=0.3; h.OutlineColor=Color3.fromRGB(255,100,100)
    h.OutlineTransparency=0; h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent=CoreGui
    return h
end

local function makeESPBillboard(char, player)
    local hrp=char:WaitForChild("HumanoidRootPart",5)
    if not hrp then return end

    local bb=Instance.new("BillboardGui")
    bb.Adornee=hrp; bb.AlwaysOnTop=true
    bb.Size=UDim2.new(0,140,0,56)
    bb.StudsOffsetWorldSpace=Vector3.new(0,4.5,0)
    bb.MaxDistance=800; bb.Parent=CoreGui

    local bg=new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.4,Parent=bb})
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=bg})

    -- Name
    local nameLbl=new("TextLabel",{
        Size=UDim2.new(1,0,0.38,0),BackgroundTransparency=1,
        Font=Enum.Font.GothamBold,TextSize=12,
        TextColor3=Color3.new(1,1,1),Text=player.DisplayName,Parent=bg,
    })

    -- HP bar background
    local hpBarBG=new("Frame",{
        Size=UDim2.new(0.9,0,0.18,0),Position=UDim2.new(0.05,0,0.4,0),
        BackgroundColor3=Color3.fromRGB(40,40,40),Parent=bg,
    })
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=hpBarBG})

    -- HP bar fill
    local hpBar=new("Frame",{
        Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(50,220,80),Parent=hpBarBG,
    })
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=hpBar})

    -- Info label (HP + distance)
    local infoLbl=new("TextLabel",{
        Size=UDim2.new(1,0,0.3,0),Position=UDim2.new(0,0,0.65,0),
        BackgroundTransparency=1,Font=Enum.Font.Gotham,TextSize=9,
        TextColor3=Color3.fromRGB(180,200,255),Text="",Parent=bg,
    })

    -- Direction label (where they're going)
    local dirLbl=new("TextLabel",{
        Size=UDim2.new(1,0,0.28,0),Position=UDim2.new(0,0,0.72,0),
        BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=9,
        TextColor3=Color3.fromRGB(255,220,80),Text="",Parent=bg,
    })

    -- Live updater
    RunService.RenderStepped:Connect(function()
        if not ESPEnabled then return end
        if not hrp or not hrp.Parent then return end

        local hum=char:FindFirstChildOfClass("Humanoid")
        local myHRP=getLocalHRP()

        -- HP bar
        if hum then
            local ratio=hum.Health/math.max(hum.MaxHealth,1)
            hpBar.Size=UDim2.new(ratio,0,1,0)
            hpBar.BackgroundColor3=Color3.fromRGB(
                math.floor((1-ratio)*255),
                math.floor(ratio*220),50
            )
            local dist=myHRP and math.floor((hrp.Position-myHRP.Position).Magnitude) or 0
            infoLbl.Text="HP: "..math.floor(hum.Health).."/"..math.floor(hum.MaxHealth).."  "..dist.."m"
        end

        -- Direction predictor
        if hum then
            local moveDir=hum.MoveDirection
            if moveDir.Magnitude>0.1 then
                -- Convert world direction to compass direction
                local angle=math.deg(math.atan2(moveDir.X, moveDir.Z))
                local dirs={
                    [1]="↑ N",[2]="↗ NE",[3]="→ E",[4]="↘ SE",
                    [5]="↓ S",[6]="↙ SW",[7]="← W",[8]="↖ NW",
                }
                local idx=math.floor(((angle+180+22.5)/45)%8)+1
                local speed=math.floor(moveDir.Magnitude*hum.WalkSpeed)
                dirLbl.Text="Moving: "..(dirs[idx] or "?").."  ("..speed.." spd)"
                dirLbl.TextColor3=Color3.fromRGB(255,220,80)
            else
                dirLbl.Text="Standing still"
                dirLbl.TextColor3=Color3.fromRGB(150,150,170)
            end
        end
    end)

    return bb
end

-- Direction arrow in world space (shows predicted path)
local function makeDirectionArrow(char, player)
    local hrp=char:WaitForChild("HumanoidRootPart",5)
    if not hrp then return end

    local arrow=new("Part",{
        Size=Vector3.new(0.3,0.3,4),
        Material=Enum.Material.Neon,
        Color=Color3.fromRGB(255,200,50),
        CanCollide=false,
        Anchored=true,
        CastShadow=false,
        Parent=Workspace,
    })
    new("SpecialMesh",{MeshType=Enum.MeshType.FileMesh,MeshId="rbxassetid://9756362",Scale=Vector3.new(0.5,0.5,2),Parent=arrow})

    RunService.RenderStepped:Connect(function()
        if not ESPEnabled or not hrp or not hrp.Parent then
            arrow.Transparency=1; return
        end
        local hum=char:FindFirstChildOfClass("Humanoid")
        if hum and hum.MoveDirection.Magnitude>0.1 then
            arrow.Transparency=0.2
            local dir=hum.MoveDirection
            arrow.CFrame=CFrame.new(hrp.Position+Vector3.new(0,0.5,0)+dir*3, hrp.Position+Vector3.new(0,0.5,0)+dir*6)
        else
            arrow.Transparency=1
        end
    end)

    return arrow
end

local function attachESP(player)
    if player==lp then return end
    local function apply(char)
        if ESPHighlights[player] then pcall(function() ESPHighlights[player]:Destroy() end) end
        if ESPBillboards[player] then pcall(function() ESPBillboards[player]:Destroy() end) end
        if ESPArrows[player]     then pcall(function() ESPArrows[player]:Destroy()     end) end
        ESPHighlights[player] = makeHighlight(char)
        ESPBillboards[player] = makeESPBillboard(char, player)
        ESPArrows[player]     = makeDirectionArrow(char, player)
    end
    if player.Character then apply(player.Character) end
    table.insert(ESPConns, player.CharacterAdded:Connect(apply))
end

local function enableESP()
    if ESPEnabled then return end
    ESPEnabled=true
    for _,p in ipairs(Players:GetPlayers()) do attachESP(p) end
    table.insert(ESPConns, Players.PlayerAdded:Connect(attachESP))
    table.insert(ESPConns, Players.PlayerRemoving:Connect(function(p)
        if ESPHighlights[p] then pcall(function() ESPHighlights[p]:Destroy() end) ESPHighlights[p]=nil end
        if ESPBillboards[p] then pcall(function() ESPBillboards[p]:Destroy() end) ESPBillboards[p]=nil end
        if ESPArrows[p]     then pcall(function() ESPArrows[p]:Destroy()     end) ESPArrows[p]=nil     end
    end))
end

local function disableESP()
    ESPEnabled=false
    for _,h in pairs(ESPHighlights) do pcall(function() h:Destroy() end) end
    for _,b in pairs(ESPBillboards) do pcall(function() b:Destroy() end) end
    for _,a in pairs(ESPArrows)     do pcall(function() a:Destroy() end) end
    for _,c in ipairs(ESPConns)     do pcall(function() c:Disconnect() end) end
    ESPHighlights,ESPBillboards,ESPArrows,ESPConns={},{},{},{}
end

-------------------------------------------------------------------------
-- BUILD UI
-------------------------------------------------------------------------

-- COMBAT
addLabel("Combat","  COMBAT")
addToggle("Combat","Auto Punch",   false,function(v) if v then enableAutoPunch() else disableAutoPunch() end end)
addToggle("Combat","Kill Aura",    false,function(v) if v then enableKillAura()  else disableKillAura()  end end)

new("TextLabel",{
    Size=UDim2.new(0.92,0,0,28),BackgroundColor3=COLORS.RowBG,BackgroundTransparency=0.5,
    TextColor3=Color3.fromRGB(120,140,170),Font=Enum.Font.Gotham,TextSize=10,TextWrapped=true,
    Text="  Auto Punch fires on nearest enemy within 8 studs.\n  Kill Aura hits all enemies within 12 studs.",
    TextXAlignment=Enum.TextXAlignment.Left,Parent=Pages["Combat"],
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Pages["Combat"]:FindFirstChildOfClass("TextLabel")})

-- VISUAL
addLabel("Visual","  PLAYERS")
addToggle("Visual","Player ESP",   false,function(v) if v then enableESP()       else disableESP()       end end)

new("TextLabel",{
    Size=UDim2.new(0.92,0,0,38),BackgroundColor3=COLORS.RowBG,BackgroundTransparency=0.5,
    TextColor3=Color3.fromRGB(120,140,170),Font=Enum.Font.Gotham,TextSize=10,TextWrapped=true,
    Text="  ESP shows: HP bar, distance, compass direction\n  they're moving + a glowing arrow in world space\n  pointing where they're heading.",
    TextXAlignment=Enum.TextXAlignment.Left,Parent=Pages["Visual"],
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=Pages["Visual"]:FindFirstChildOfClass("TextLabel")})

addLabel("Visual","  WORLD")
addToggle("Visual","Fullbright",   false,function(v)
    if v then
        _G.FBOrig={Ambient=Lighting.Ambient,OutdoorAmbient=Lighting.OutdoorAmbient,Brightness=Lighting.Brightness,GlobalShadows=Lighting.GlobalShadows}
        Lighting.Ambient=Color3.new(1,1,1); Lighting.OutdoorAmbient=Color3.new(1,1,1)
        Lighting.Brightness=2; Lighting.GlobalShadows=false
    else
        if _G.FBOrig then for k,val in pairs(_G.FBOrig) do pcall(function() Lighting[k]=val end) end end
    end
end)
addToggle("Visual","No Fog",       false,function(v)
    pcall(function()
        local atmo=Lighting:FindFirstChildOfClass("Atmosphere")
        if atmo then atmo.Density=v and 0 or 0.395 end
        Lighting.FogEnd=v and 1000000 or 100000
        Lighting.FogStart=v and 999999 or 0
    end)
end)

-- PLAYER
addLabel("Player","  MOVEMENT")
addToggle("Player","Speed Hack",   false,function(v) if v then enableSpeedHack() else disableSpeedHack() end end)
addToggle("Player","Inf Jump",     false,function(v) if v then enableInfJump()   else disableInfJump()   end end)
addToggle("Player","Noclip",       false,function(v) if v then enableNoclip()    else disableNoclip()    end end)

-- MISC
addLabel("Misc","  OTHER")
addToggle("Misc","Optimizer",      false,function(v)
    if v then
        Workspace.Terrain.WaterWaveSize=0; Lighting.GlobalShadows=false
        for _,obj in pairs(game:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then obj.Material=Enum.Material.Plastic
                elseif obj:IsA("Decal") then obj.Transparency=1 end
            end)
        end
    end
end)

local DR=new("Frame",{Size=UDim2.new(0.92,0,0,46),BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.3,Parent=Pages["Misc"]})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=DR})
new("UIStroke",{Color=Color3.fromRGB(88,101,242),Thickness=1,Transparency=0.5,Parent=DR})
local DRB=new("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="📋  Copy Discord Link",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=13,Parent=DR})
DRB.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    DRB.Text="✅  Copied!"; task.wait(2); DRB.Text="📋  Copy Discord Link"
end)
