local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- pon aquí el color que quieras
getgenv().COLOR_NOMBRE = getgenv().COLOR_NOMBRE or "RED"

local colorMap = {
    RED = Color3.fromRGB(255, 0, 0),
    GREEN = Color3.fromRGB(0, 255, 0),
    BLUE = Color3.fromRGB(0, 0, 255),
    CYAN = Color3.fromRGB(0, 255, 255),
    YELLOW = Color3.fromRGB(255, 255, 0),
    PURPLE = Color3.fromRGB(128, 0, 255),
    PINK = Color3.fromRGB(255, 192, 203),
    ORANGE = Color3.fromRGB(255, 165, 0),
    WHITE = Color3.fromRGB(255, 255, 255),
    BLACK = Color3.fromRGB(0, 0, 0)
}

local selectedColor = colorMap[getgenv().COLOR_NOMBRE] or Color3.fromRGB(255, 0, 0)

-- guardar para que el ESP use este color al respawn
getgenv().CURRENT_ESP_COLOR = selectedColor

-- aplicar a todos los highlights ya creados
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer and player.Character then
        local hl = player.Character:FindFirstChild("PLAYER_RED_ESP")
        if hl and hl:IsA("Highlight") then
            hl.FillColor = selectedColor
            hl.OutlineColor = selectedColor
        end
    end
end
