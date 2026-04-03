local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local GUI_NAME = "PLAYER_DISPLAYNAME_ESP"

if getgenv().PLAYER_NAME_VISIBLE == nil then
    getgenv().PLAYER_NAME_VISIBLE = false
end

local function applyNameESP(player)
    if player == LocalPlayer then
        return
    end

    local char = player.Character
    if not char then
        return
    end

    local head = char:FindFirstChild("Head")
    if not head then
        return
    end

    local gui = head:FindFirstChild(GUI_NAME)

    if not gui then
        gui = Instance.new("BillboardGui")
        gui.Name = GUI_NAME
        gui.Size = UDim2.new(0, 120, 0, 28) -- tamaño fijo
        gui.StudsOffset = Vector3.new(0, 2.5, 0)
        gui.AlwaysOnTop = true
        gui.Parent = head

        local label = Instance.new("TextLabel")
        label.Name = "DisplayNameLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = player.DisplayName
        label.TextSize = 18 -- tamaño fijo
        label.TextScaled = false
        label.TextColor3 = Color3.fromRGB(255, 0, 0)
        label.TextStrokeTransparency = 0
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.Font = Enum.Font.SourceSansBold
        label.Parent = gui
    else
        local label = gui:FindFirstChild("DisplayNameLabel")
        if label then
            label.Text = player.DisplayName
        end
    end

    gui.Enabled = getgenv().PLAYER_NAME_VISIBLE
end

local function updateAll()
    for _, player in pairs(Players:GetPlayers()) do
        applyNameESP(player)
    end
end

-- toggle
getgenv().PLAYER_NAME_VISIBLE = not getgenv().PLAYER_NAME_VISIBLE

updateAll()

if not getgenv().PLAYER_NAME_CONNECTIONS then
    getgenv().PLAYER_NAME_CONNECTIONS = true

    Players.PlayerAdded:Connect(function(player)
        player.CharacterAdded:Connect(function()
            task.wait(0.5)
            applyNameESP(player)
        end)
    end)

    for _, player in pairs(Players:GetPlayers()) do
        player.CharacterAdded:Connect(function()
            task.wait(0.5)
            applyNameESP(player)
        end)
    end
end
