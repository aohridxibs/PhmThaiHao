-- ==========================================================
-- GIAO DIỆN HIỂN THỊ THÊM (ThaiHao bnn & FPS Counter)
-- ==========================================================
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")

-- Xóa UI cũ nếu có để tránh bị trùng lặp khi chạy lại script
if CoreGui:FindFirstChild("ThaiHao_Overlay") then
    CoreGui.ThaiHao_Overlay:Destroy()
end

-- Tạo ScreenGui
local sgui = Instance.new("ScreenGui")
sgui.Name = "ThaiHao_Overlay"
sgui.ResetOnSpawn = false
sgui.Parent = CoreGui

-- Tạo Khung Chứa (Frame)
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 70)
frame.Position = UDim2.new(0, 10, 1, -80) -- Nằm ở góc dưới cùng bên trái
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BackgroundTransparency = 0.3
frame.BorderSizePixel = 0
frame.Parent = sgui

-- Bo góc cho đẹp
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame

-- Dòng chữ "ThaiHao bnn"
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, 0, 0, 35)
titleLabel.Position = UDim2.new(0, 0, 0, 5)
titleLabel.Text = "ThaiHao bnn"
titleLabel.TextColor3 = Color3.fromRGB(0, 255, 150) -- Màu xanh Neon
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 22
titleLabel.BackgroundTransparency = 1
titleLabel.Parent = frame

-- Dòng chữ hiển thị FPS
local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(1, 0, 0, 25)
fpsLabel.Position = UDim2.new(0, 0, 0, 35)
fpsLabel.Text = "FPS: Calculating..."
fpsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
fpsLabel.Font = Enum.Font.SourceSans
fpsLabel.TextSize = 16
fpsLabel.BackgroundTransparency = 1
fpsLabel.Parent = frame

-- Logic tính toán FPS thực tế
local fpsCount = 0
local lastUpdate = os.clock()

RunService.RenderStepped:Connect(function()
    fpsCount = fpsCount + 1
    local now = os.clock()
    if now - lastUpdate >= 1 then
        fpsLabel.Text = "FPS: " .. tostring(fpsCount)
        fpsCount = 0
        lastUpdate = now
    end
end)

-- ==========================================================
-- ĐOẠN SCRIPT GỐC ĐÃ TỐI ƯU CỦA BẠN
-- ==========================================================
if not game:IsLoaded() then
    game.Loaded:Wait()
end
local Players = game:GetService("Players")
while not Players.LocalPlayer do
    task.wait()
end

getgenv().Key = ""
getgenv().SettingFarm = {
    ["Hide UI"] = false,
    ["Reset Teleport"] = {
        ["Enabled"] = false,
        ["Delay Reset"] = 3,
        ["Item Dont Reset"] = {
            ["Fruit"] = {
                ["Enabled"] = true,
                ["All Fruit"] = true, 
                ["Select Fruit"] = {
                    ["Enabled"] = false,
                    ["Fruit"] = {},
                },
            },
        },
    },
    ["White Screen"] = false,
    ["Lock Fps"] = {
        ["Enabled"] = true,
        ["FPS"] = 40,
    },
    ["Get Items"] = {
        ["Saber"] = true,
        ["Godhuman"] =  true,
        ["Skull Guitar"] = true,
        ["Mirror Fractal"] = true,
        ["Cursed Dual Katana"] = true,
        ["Upgrade Race V2-V3"] = true,
        ["Auto Pull Lever"] = true,
        ["Shark Anchor"] = false,
    },
    ["Get Rare Items"] = {
        ["Rengoku"] = false,
        ["Dragon Trident"] = false, 
        ["Pole (1st Form)"] = false,
        ["Gravity Blade"]  = false,
    },
    ["Farm Fragments"] = {
        ["Enabled"]  = false,
        ["Fragment"] = 60000,
    },
    ["Auto Chat"] = {
        ["Enabled"] = false,
        ["Text"] = "",
    },
    ["Auto Summon Rip Indra"] = true,
    ["Select Hop"] = { 
        ["Hop Server If Have Player Near"] = false, 
        ["Hop Find Rip Indra Get Valkyrie Helm or Get Tushita"] = true, 
        ["Hop Find Dough King Get Mirror Fractal"] = false,
        ["Hop Find Raids Castle [CDK]"] = true,
        ["Hop Find Cake Queen [CDK]"] = true,
        ["Hop Find Soul Reaper [CDK]"] = true,
        ["Hop Find Darkbeard [SG]"] = true,
        ["Hop Find Mirage [ Pull Lever ]"] = false,
    },
    ["Farm Mastery"] = {
        ["Melee"] = false,
        ["Sword"] = false,
    },
    ["Buy Haki"] = {
        ["Enhancement"] = true,
        ["Skyjump"] = true,
        ["Flash Step"] = true,
        ["Observation"] = true,
    },
    ["Sniper Fruit Shop"] = {
        ["Enabled"] = true,
        ["Fruit"] = {"Leopard-Leopard","Kitsune-Kitsune","Dragon-Dragon","Yeti-Yeti","Gas-Gas"},
    },
    ["Lock Fruit"] = {},
    ["Webhook"] = {
        ["Enabled"] = false,
        ["WebhookUrl"] = "",
    }
}

loadstring(game:HttpGet("https://raw.githubusercontent.com/obiiyeuem/vthangsitink/main/BananaCat-kaitunBF.lua"))()
