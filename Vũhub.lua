-- [[ VŨ HUB V4 - ULTIMATE UPDATE ]]
-- Key: nganvu336

local correctKey = "nganvu336"
local player = game.Players.LocalPlayer
local runService = game:GetService("RunService")
local savedLocation = nil -- Biến lưu vị trí tòa độ nhân vật

-- HỆ THỐNG KIỂM TRA KEY
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "VuHubKeyV4"
KeyGui.Parent = game:GetService("CoreGui")

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 320, 0, 160)
KeyFrame.Position = UDim2.new(0.5, -160, 0.4, -80)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = KeyGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12)
UICorner.Parent = KeyFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(255, 60, 60)
UIStroke.Thickness = 2
UIStroke.Parent = KeyFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "★ VŨ HUB V4 ★"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18
Title.Font = Enum.Font.GothamBold
Title.BackgroundTransparency = 1
Title.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0, 260, 0, 35)
KeyInput.Position = UDim2.new(0.5, -130, 0.4, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.PlaceholderText = "Nhập Key: nganvu336"
KeyInput.Text = ""
KeyInput.TextSize = 14
KeyInput.Font = Enum.Font.Gotham
KeyInput.Parent = KeyFrame

local UICorner2 = Instance.new("UICorner")
UICorner2.CornerRadius = UDim.new(0, 8)
UICorner2.Parent = KeyInput

local CheckBtn = Instance.new("TextButton")
CheckBtn.Size = UDim2.new(0, 140, 0, 35)
CheckBtn.Position = UDim2.new(0.5, -70, 0.7, 10)
CheckBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckBtn.Text = "KÍCH HOẠT V4"
CheckBtn.TextSize = 14
CheckBtn.Font = Enum.Font.GothamBold
CheckBtn.Parent = KeyFrame

local UICorner3 = Instance.new("UICorner")
UICorner3.CornerRadius = UDim.new(0, 8)
UICorner3.Parent = CheckBtn

-- HÀM KHỞI CHẠY MENU CHÍNH
local function CreateMainHub()
    KeyGui:Destroy()
    
    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local Window = Rayfield:CreateWindow({
        Name = "VŨ HUB V4 ★ MENU SIÊU CẤP",
        LoadingTitle = "Đang tải Vũ Hub V4...",
        LoadingSubtitle = "by NganVu",
        ConfigurationSaving = { Enabled = false },
        KeySystem = false
    })
    
    -- TAB DỊCH CHUYỂN VẬT PHẨM (ĐÃ SỬA LỖI & THÊM TÍNH NĂNG)
    local TeleportTab = Window:CreateTab("Dịch Chuyển Vật Phẩm", 4483362458)
    
    -- Hàm sửa lỗi quét diện rộng (tìm chính xác cả tên vật phẩm thường, Tool, hoặc Model đạn/súng)
    local function TeleportToItem(keywords, displayName)
        local found = false
        for _, obj in pairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") or obj:IsA("Tool") or obj:IsA("Model") then
                local nameLower = string.lower(obj.Name)
                local match = false
                
                -- Kiểm tra danh sách từ khóa
                for _, kw in pairs(keywords) do
                    if string.find(nameLower, string.lower(kw)) then
                        match = true
                        break
                    end
                end
                
                if match then
                    -- Lấy tọa độ gốc để dịch chuyển
                    local targetCFrame = nil
                    if obj:IsA("BasePart") then
                        targetCFrame = obj.CFrame
                    elseif obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                        targetCFrame = obj.Handle.CFrame
                    elseif obj:IsA("Model") and obj.PrimaryPart then
                        targetCFrame = obj.PrimaryPart.CFrame
                    elseif obj:FindFirstChildOfClass("BasePart") then
                        targetCFrame = obj:FindFirstChildOfClass("BasePart").CFrame
                    end
                    
                    if targetCFrame and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                        player.Character.HumanoidRootPart.CFrame = targetCFrame + Vector3.new(0, 3, 0)
                        found = true
                        break
                    end
                end
            end
        end
        
        if found then
            Rayfield:Notify({Title = "Vũ Hub V4", Content = "Đã bay đến: " .. displayName, Duration = 2})
        else
            Rayfield:Notify({Title = "Vũ Hub V4", Content = "Không tìm thấy " .. displayName .. " trên bản đồ!", Duration = 2})
        end
    end

    -- Các nút dịch chuyển vật phẩm cũ và mới
    TeleportTab:CreateButton({Name = "🔨 Bay đến Búa (Hammer)", Callback = function() TeleportToItem({"hammer", "bua"}, "Búa") end})
    TeleportTab:CreateButton({Name = "🛑 Bay đến Súng Shotgun", Callback = function() TeleportToItem({"shotgun", "remington", "pump"}, "Súng Shotgun") end})
    TeleportTab:CreateButton({Name = "🔫 Bay đến Súng Thường/Súng lục", Callback = function() TeleportToItem({"gun", "pistol", "glock", "m9", "weapon"}, "Súng") end})
    TeleportTab:CreateButton({Name = "🔴 SỬA LỖI: Bay đến Đạn Shotgun (Shotgun Ammo)", Callback = function() TeleportToItem({"shotgunammo", "shotgun_ammo", "redammo", "shell"}, "Đạn Shotgun") end})
    TeleportTab:CreateButton({Name = "🟢 SỬA LỖI: Bay đến Đạn Súng Lục (Pistol Ammo)", Callback = function() TeleportToItem({"pistolammo", "pistol_ammo", "blueammo", "bullet"}, "Đạn Súng Lục") end})
    TeleportTab:CreateButton({Name = "💡 Bay đến Đèn (Lantern/Flashlight)", Callback = function() TeleportToItem({"light", "lantern", "flashlight"}, "Đèn") end})
    TeleportTab:CreateButton({Name = "💵 Bay đến Tiền (Cash/Money/Coin)", Callback = function() TeleportToItem({"money", "cash", "coin"}, "Tiền") end})
    TeleportTab:CreateButton({Name = "🏏 Bay đến Gậy Bóng Chày (Bat)", Callback = function() TeleportToItem({"bat", "baseball"}, "Gậy bóng chày") end})
    TeleportTab:CreateButton({Name = "🩸 Bay đến Hộp Máu (Medkit/Heal)", Callback = function() TeleportToItem({"med", "medkit", "heal", "blood"}, "Hộp máu") end})
    TeleportTab:CreateButton({Name = "🍔 Bay đến Đồ Ăn (Food/Apple/Bread)", Callback = function() TeleportToItem({"food", "eat", "apple", "bread"}, "Đồ ăn") end})

    -- TAB TÍNH NĂNG NHÂN VẬT & LƯU VỊ TRÍ
    local PlayerTab = Window:CreateTab("Tính Năng Người Chơi", 4483362458)
    
    -- Hệ thống Lưu và Dịch chuyển vị trí
    PlayerTab:CreateButton({
        Name = "💾 Lưu Vị Trí Hiện Tại",
        Callback = function()
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                savedLocation = player.Character.HumanoidRootPart.CFrame
                Rayfield:Notify({Title = "Vũ Hub V4", Content = "Đã lưu vị trí thành công!", Duration = 2})
            else
                Rayfield:Notify({Title = "Vũ Hub V4", Content = "Không thể lưu vị trí lúc này!", Duration = 2})
            end
        end
    })

    PlayerTab:CreateButton({
        Name = "🌀 Dịch Chuyển Về Vị Trí Đã Lưu",
        Callback = function()
            if savedLocation then
                if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                    player.Character.HumanoidRootPart.CFrame = savedLocation
                    Rayfield:Notify({Title = "Vũ Hub V4", Content = "Đã bay về vị trí cũ!", Duration = 2})
                end
            else
                Rayfield:Notify({Title = "Vũ Hub V4", Content = "Bạn chưa lưu vị trí nào trước đó!", Duration = 2})
            end
        end
    })

    -- Các chức năng hỗ trợ gian lận nhân vật khác
    local noclipEnabled = false
    PlayerTab:CreateToggle({
        Name = "🧱 Xuyên Tường (Noclip)",
        CurrentValue = false,
        Flag = "NoclipToggle",
        Callback = function(Value)
            noclipEnabled = Value
            if noclipEnabled then
                runService.Stepped:Connect(function()
                    if noclipEnabled and player.Character then
                        for _, part in pairs(player.Character:GetDescendants()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end)
            end
        end
    })
    
    local lightConnection
    PlayerTab:CreateToggle({
        Name = "👁️ Nhìn Trong Bóng Tối (Fullbright)",
        CurrentValue = false,
        Flag = "FullbrightToggle",
        Callback = function(Value)
            if Value then
                lightConnection = runService.RenderStepped:Connect(function()
                    game:GetService("Lighting").Brightness = 2
                    game:GetService("Lighting").ClockTime = 14
                    game:GetService("Lighting").FogEnd = 999999
                    game:GetService("Lighting").GlobalShadows = false
                    game:GetService("Lighting").Ambient = Color3.fromRGB(255, 255, 255)
                end)
            else
                if lightConnection then lightConnection:Disconnect() end
                game:GetService("Lighting").Brightness = 1
                game:GetService("Lighting").GlobalShadows = true
                game:GetService("Lighting").Ambient = Color3.fromRGB(0, 0, 0)
            end
        end
    })

    PlayerTab:CreateToggle({
        Name = "🏃 Siêu Tốc Độ (Speed)",
        CurrentValue = false,
        Callback = function(Value)
            local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.WalkSpeed = Value and 80 or 16 end
        end
    })

    PlayerTab:CreateToggle({
        Name = "🦘 Nhảy Cao Vô Hạn",
        CurrentValue = false,
        Callback = function(Value)
            _G.InfJump = Value
            game:GetService("UserInputService").JumpRequest:Connect(function()
                if _G.InfJump and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
                    player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
                end
            end)
        end
    })
end

-- KIỂM TRA KEY ĐỂ CHẠY
CheckBtn.MouseButton1Click:Connect(function()
    if KeyInput.Text == correctKey then
        CreateMainHub()
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "Sai Key rồi bạn ơi!"
    end
end)
