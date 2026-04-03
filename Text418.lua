if getgenv().ESP_COLOR_MANAGER_LOADED then
    return
end
getgenv().ESP_COLOR_MANAGER_LOADED = true

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

getgenv().CURRENT_ESP_COLOR = getgenv().CURRENT_ESP_COLOR or Color3.fromRGB(255,0,0)
getgenv().PLAYER_ESP_RAINBOW = false
getgenv().PLAYER_ESP_COLOR_INDEX = getgenv().PLAYER_ESP_COLOR_INDEX or 0

local colors = {
    Color3.fromRGB(0,255,0),
    Color3.fromRGB(255,0,0),
    Color3.fromRGB(0,255,255),
    Color3.fromRGB(255,255,0),
    Color3.fromRGB(255,0,255),
    Color3.fromRGB(255,165,0),
    Color3.fromRGB(128,0,255),
    Color3.fromRGB(255,192,203),
    Color3.fromRGB(0,0,255),
    Color3.fromRGB(255,255,255),
    Color3.fromRGB(0,0,0),
    "RAINBOW"
}

local function applyColorToAll(color)
    getgenv().CURRENT_ESP_COLOR = color

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hl = player.Character:FindFirstChild("PLAYER_RED_ESP")
            if hl then
                hl.FillColor = color
                hl.OutlineColor = color
            end
        end
    end
end

local function hookPlayer(player)
    player.CharacterAdded:Connect(function(char)
        task.wait(0.5)

        local hl = char:FindFirstChild("PLAYER_RED_ESP")
        if hl then
            hl.FillColor = getgenv().CURRENT_ESP_COLOR
            hl.OutlineColor = getgenv().CURRENT_ESP_COLOR
        end
    end)
end

for _, p in pairs(Players:GetPlayers()) do
    if p ~= LocalPlayer then
        hookPlayer(p)
    end
end

Players.PlayerAdded:Connect(hookPlayer)

getgenv().CAMBIAR_COLOR = function()
    getgenv().PLAYER_ESP_COLOR_INDEX += 1

    if getgenv().PLAYER_ESP_COLOR_INDEX > #colors then
        getgenv().PLAYER_ESP_COLOR_INDEX = 1
    end

    local selected = colors[getgenv().PLAYER_ESP_COLOR_INDEX]

    if selected == "RAINBOW" then
        getgenv().PLAYER_ESP_RAINBOW = true

        task.spawn(function()
            while getgenv().PLAYER_ESP_RAINBOW do
                local color = Color3.fromHSV((tick() % 5)/5,1,1)
                applyColorToAll(color)
                task.wait(0.05)
            end
        end)

        return
    end

    getgenv().PLAYER_ESP_RAINBOW = false
    applyColorToAll(selected)
end
