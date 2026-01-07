

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local PlayerScroll = Instance.new("ScrollingFrame")
local UIListLayout = Instance.new("UIListLayout")
local Title = Instance.new("TextLabel")
local Credits = Instance.new("TextLabel")
local SuckBtn = Instance.new("TextButton")
local SoloBtn = Instance.new("TextButton")

-- GUI Core Setup
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

MainFrame.Name = "WestTeamSikiciEdition"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(255, 165, 0)
MainFrame.Position = UDim2.new(0.35, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 280, 0, 480)
MainFrame.Active = true
MainFrame.Draggable = true

Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 50)
Title.Text = "team dex🟠"
Title.TextColor3 = Color3.fromRGB(255, 165, 0)
Title.TextSize = 22
Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)

-- İSTEDİĞİN CREDİT KISMI
Credits.Parent = MainFrame
Credits.Position = UDim2.new(0, 0, 0.9, 0)
Credits.Size = UDim2.new(1, 0, 0, 40)
Credits.Text = "team dex"
Credits.TextColor3 = Color3.fromRGB(255, 165, 0)
Credits.TextSize = 13
Credits.Font = Enum.Font.SourceSansBold
Credits.BackgroundTransparency = 1

PlayerScroll.Parent = MainFrame
PlayerScroll.Position = UDim2.new(0.05, 0, 0.12, 0)
PlayerScroll.Size = UDim2.new(0.9, 0, 0.4, 0)
PlayerScroll.CanvasSize = UDim2.new(0, 0, 5, 0)
UIListLayout.Parent = PlayerScroll

local selectedPlayer = nil
local suckActive = false
local soloActive = false

-- Brookhaven Kupa Alma Fix
local function getTrophy()
    pcall(function()
        local remote = game:GetService("ReplicatedStorage"):FindFirstChild("RE") and game:GetService("ReplicatedStorage").RE:FindFirstChild("1Post1ing1Even1t")
        if remote then
            remote:FireServer("PickingTool", "Trophy")
        end
    end)
end

-- No-Clip & Sabitleme
game:GetService("RunService").RenderStepped:Connect(function()
    if suckActive or soloActive then
        local char = game.Players.LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.Velocity = Vector3.new(0,0,0)
            for _, v in pairs(char:GetDescendants()) do
                if v:IsA("BasePart") then v.CanCollide = false end
            end
        end
    end
end)

-- Oyuncu Listesi
local function updateList()
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer then
            local pBtn = Instance.new("TextButton")
            pBtn.Parent = PlayerScroll
            pBtn.Size = UDim2.new(1, 0, 0, 30)
            pBtn.Text = p.Name
            pBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
            pBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            pBtn.MouseButton1Click:Connect(function()
                selectedPlayer = p.Name
                Title.Text = "Hedef: " .. p.Name
            end)
        end
    end
end
updateList()

-- BUTONLAR
SuckBtn.Parent = MainFrame
SuckBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
SuckBtn.Size = UDim2.new(0.8, 0, 0, 50)
SuckBtn.Text = "KUPAYLA SUCK"
SuckBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
SuckBtn.Font = Enum.Font.SourceSansBold

SuckBtn.MouseButton1Click:Connect(function()
    if not selectedPlayer then return end
    suckActive = not suckActive
    if suckActive then
        getTrophy()
        SuckBtn.Text = "DURDUR"
        task.spawn(function()
            while suckActive do
                local target = game.Players:FindFirstChild(selectedPlayer)
                local lp = game.Players.LocalPlayer
                if target and target.Character and target.Character:FindFirstChild("Head") then
                    local tHead = target.Character.Head
                    local hrp = lp.Character.HumanoidRootPart
                    for i = 1, 12 do
                        if not suckActive then break end
                        hrp.CFrame = tHead.CFrame * CFrame.new(0, -0.7, -0.2 - (i/40)) * CFrame.Angles(0, math.pi, 0)
                        task.wait(0.02)
                    end
                    for i = 1, 12 do
                        if not suckActive then break end
                        hrp.CFrame = tHead.CFrame * CFrame.new(0, -0.7, -0.2 + (i/40)) * CFrame.Angles(0, math.pi, 0)
                        task.wait(0.02)
                    end
                else suckActive = false end
                task.wait()
            end
            SuckBtn.Text = "KUPAYLA SUCK"
        end)
    end
end)

SoloBtn.Parent = MainFrame
SoloBtn.Position = UDim2.new(0.1, 0, 0.72, 0)
SoloBtn.Size = UDim2.new(0.8, 0, 0, 50)
SoloBtn.Text = "KUPAYLA 31 ÇEK"
SoloBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SoloBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SoloBtn.Font = Enum.Font.SourceSansBold

SoloBtn.MouseButton1Click:Connect(function()
    soloActive = not soloActive
    if soloActive then
        getTrophy()
        SoloBtn.Text = "DURDUR"
        task.spawn(function()
            local char = game.Players.LocalPlayer.Character
            while soloActive do
                if char and char:FindFirstChild("Torso") then
                    char.Torso["Right Shoulder"].C0 = char.Torso["Right Shoulder"].C0 * CFrame.Angles(0, 0, 0.4)
                    task.wait(0.03)
                    char.Torso["Right Shoulder"].C0 = char.Torso["Right Shoulder"].C0 * CFrame.Angles(0, 0, -0.4)
                    task.wait(0.03)
                end
                task.wait()
            end
            SoloBtn.Text = "KUPAYLA 31 ÇEK"
        end)
    end
end)
