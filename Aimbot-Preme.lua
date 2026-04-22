-- Khởi tạo Thư viện Giao diện (Rayfield)
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Biến lưu trữ trạng thái
local SpinSpeed = 5
local SpeedValue = 16
local InfJumpEnabled = false

-- Cấu hình cửa sổ Key System
local Window = Rayfield:CreateWindow({
   Name = "PREMIUM HUB | AIMBOT SYSTEM",
   LoadingTitle = "Đang kiểm tra bảo mật...",
   LoadingSubtitle = "Aimbot",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "KeySystem"
   },
   KeySystem = true, -- Bật hệ thống Key
   KeySettings = {
      Title = "Hệ Thống Xác Thực Key",
      Subtitle = "Vui lòng nhập Key để tiếp tục",
      Note = "Key là: aimbot-001",
      FileName = "KeyConfig",
      SaveKey = true,
      GrabKeyFromSite = false, -- Bạn có thể dùng link pastebin nếu muốn
      Key = {"aimbot-001"} -- ĐÂY LÀ KEY CỦA BẠN
   }
})

-- THÔNG BÁO KHI VÀO THÀNH CÔNG
Rayfield:Notify({
   Title = "Xác thực thành công!",
   Content = "Chào mừng bạn đến với Premium Hub",
   Duration = 5,
   Image = 4483362458,
})

-- TABS CHỨC NĂNG
local MainTab = Window:CreateTab("🎯 Chiến Đấu", 4483362458)
local VisualTab = Window:CreateTab("👁️ Hiển Thị", 4483362458)
local MoveTab = Window:CreateTab("⚡ Di Chuyển", 4483362458)
local MiscTab = Window:CreateTab("🛠️ Khác", 4483362458)

--- [ PHẦN 1: CHIẾN ĐẤU ] ---
MainTab:CreateSection("Aimbot & Aimlock")

MainTab:CreateToggle({
   Name = "Bật Aimlock (Khóa mục tiêu)",
   CurrentValue = false,
   Callback = function(Value)
      _G.Aimlock = Value
      -- Logic Aimlock thường yêu cầu Script bên ngoài phức tạp hơn tùy game
   end,
})

MainTab:CreateSection("Xoay 360°")
MainTab:CreateToggle({
   Name = "Xoay Nhân Vật (Spinbot)",
   CurrentValue = false,
   Callback = function(Value)
      _G.Spinning = Value
      spawn(function()
         while _G.Spinning do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
               game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(SpinSpeed), 0)
            end
            task.wait()
         end
      end)
   end,
})

MainTab:CreateSlider({
   Name = "Tốc độ xoay",
   Range = {1, 100},
   Increment = 1,
   CurrentValue = 5,
   Callback = function(Value)
      SpinSpeed = Value
   end,
})

--- [ PHẦN 2: HIỂN THỊ (ESP) ] ---
VisualTab:CreateSection("ESP Options")
VisualTab:CreateToggle({
   Name = "Bật ESP Tia (Tracer)",
   CurrentValue = false,
   Callback = function(Value)
      -- Code vẽ tia nối người chơi ở đây
      Rayfield:Notify({Title = "ESP", Content = "Đã thay đổi trạng thái ESP", Duration = 2})
   end,
})

--- [ PHẦN 3: DI CHUYỂN ] ---
MoveTab:CreateSection("Tùy Chỉnh Tốc Độ")
MoveTab:CreateSlider({
   Name = "Tốc độ (Speed)",
   Range = {1, 200},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

MoveTab:CreateSection("Khác")
MoveTab:CreateToggle({
   Name = "Nhảy vô hạn (Inf Jump)",
   CurrentValue = false,
   Callback = function(Value)
      InfJumpEnabled = Value
   end,
})

-- Logic Inf Jump
game:GetService("UserInputService").JumpRequest:Connect(function()
   if InfJumpEnabled then
      game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
   end
end)

--- [ PHẦN 4: KHÁC (ANTI) ] ---
MiscTab:CreateSection("Bảo Mật")
MiscTab:CreateButton({
   Name = "Kích hoạt Anti-Kick (Local)",
   Callback = function()
      -- Chặn các script nội bộ kick bạn
      local mt = getrawmetatable(game)
      setreadonly(mt, false)
      local old = mt.__namecall
      mt.__namecall = newcclosure(function(self, ...)
         local method = getnamecallmethod()
         if method == "Kick" then return nil end
         return old(self, ...)
      end)
      Rayfield:Notify({Title = "Bảo Mật", Content = "Đã kích hoạt Anti-Kick cục bộ", Duration = 3})
   end,
})

MiscTab:CreateLabel("Lưu ý: Anti-Ban chỉ làm giảm tỉ lệ, không an toàn 100%")

Rayfield:LoadConfiguration()
