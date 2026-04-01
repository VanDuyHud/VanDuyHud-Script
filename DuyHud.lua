--[[
    VAN DUY HUD - PHIÊN BẢN TỔNG HỢP 3 TRONG 1
    Màu sắc: Xanh Dương (SkyBlue)
    Ngôn ngữ: Tiếng Việt 100%
    Tính năng: Speed Hub (Farm) + Redz (Raid/Boss) + Hoho (Tiện ích)
]]

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("⭐ VAN DUY HUD - SIÊU TỔNG HỢP ⭐", "SkyBlue")

-- 1. NÚT TRÒN XANH DƯƠNG (ẨN/HIỆN MENU)
local ScreenGui = Instance.new("ScreenGui")
local ImageButton = Instance.new("ImageButton")
local UICorner = Instance.new("UICorner")

ScreenGui.Parent = game.CoreGui
ImageButton.Parent = ScreenGui
ImageButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
ImageButton.Position = UDim2.new(0.1, 0, 0.1, 0)
ImageButton.Size = UDim2.new(0, 50, 0, 50)
ImageButton.Image = "rbxassetid://6031094678" -- Icon hình tròn
ImageButton.Draggable = true 
ImageButton.Active = true
UICorner.CornerRadius = UDim2.new(1, 0)
UICorner.Parent = ImageButton

ImageButton.MouseButton1Click:Connect(function()
    Library:ToggleLib() -- Bấm nút tròn để ẩn/hiện menu xanh dương
end)

-- 2. TỔNG HỢP CÁC TAB TIẾNG VIỆT
-- TAB FARM (DÙNG LÕI SPEED HUB)
local Tab1 = Window:NewTab("Cày Cấp Siêu Tốc")
local Section1 = Tab1:NewSection("Lõi Speed Hub - Farm Mượt Nhất")

Section1:NewButton("🚀 Bật Auto Farm Level", "Tự động nhận nhiệm vụ và farm quái siêu nhanh", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV9S/SpeedHub/main/SpeedHub.lua"))()
end)

-- TAB RAID & BOSS (DÙNG LÕI REDZ HUB)
local Tab2 = Window:NewTab("Diệt Boss & Raid")
local Section2 = Tab2:NewSection("Lõi Redz Hub - Quái Ra Là Chết")

Section2:NewButton("⚔️ Bật Diệt Quái Tức Thì", "Quái và Boss vừa hiện là chết luôn", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/realredz/BloxFruits/main/Source.lua"))()
end)

-- TAB TIỆN ÍCH (DÙNG LÕI HOHO HUB)
local Tab3 = Window:NewTab("Tiện Ích Tổng Hợp")
local Section3 = Tab3:NewSection("Lõi Hoho Hub - Tìm Trái & Nhiệm Vụ")

Section3:NewButton("🔥 Mở Menu Tiện ÍCH Hoho", "Lấy mọi tính năng còn lại của Hoho Hub", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/acsu123/HOHO_HUB/main/Hoho_v3.lua"))()
end)

-- TAB HỆ THỐNG
local Tab4 = Window:NewTab("Cài Đặt")
local Section4 = Tab4:NewSection("Thông Tin Bản Hack Của Duy")
Section4:NewLabel("Chủ sở hữu: VĂN DUY")
Section4:NewLabel("Phiên bản: Full Tiếng Việt")
Section4:NewKeybind("Phím tắt ẩn hiện", "Phím Control Bên Phải", Enum.KeyCode.RightControl, function()
	Library:ToggleLib()
end)

-- Thông báo khi chạy thành công
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "VAN DUY HUD";
    Text = "Đã kết hợp 3 bản hack thành công! Chúc Duy cày cấp vui vẻ.";
    Duration = 5;
})
