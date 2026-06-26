--[[
    VŨ HUB — GERT ULTIMATE (CẬP NHẬT CỬA HÀNG)
    Tính năng: 
    - Thêm chức năng bay thẳng đến Cửa hàng / Quầy mua đồ.
    - Giữ nguyên bộ fix lỗi kẹt lệnh, nhặt tiền và tự động diệt quái.
]]

local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local Players = game:GetService("Players")
local lp = Players.LocalPlayer
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local uis = game:GetService("UserInputService")

local walkSpeedValue = 16
local noclipEnabled = false
local isBaying = false
local autoKillEnemies = false
local currentTween = nil

local function Round(obj, r)
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, r or 8); c.Parent = obj
end

-- --- 1. NÚT ĐÓNG / MỞ BẢNG ---
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 55, 0, 55)
ToggleBtn.Position = UDim2.new(0, 15, 0.4, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
ToggleBtn.Text = "🌸"
ToggleBtn.TextSize = 25
ToggleBtn.ZIndex = 10
Round(ToggleBtn, 100)

-- --- 2. KHUNG GIAO DIỆN ANIME ---
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.ClipsDescendants = true
Round(MainFrame, 14)

local AnimeBg = Instance.new("ImageLabel", MainFrame)
AnimeBg.Size = UDim2.new(1, 0, 1, 0)
AnimeBg.Image = "rbxassetid://13414163731" 
AnimeBg.ScaleType = Enum.ScaleType.Crop
AnimeBg.ImageTransparency = 0.55
Round(AnimeBg, 14)

-- Kéo thả UI mượt mà
local dragging, dragInput, dragStart, startPos
MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = MainFrame.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
MainFrame.InputChanged:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end end)
uis.InputChanged:Connect(function(input) if input == dragInput and dragging then local delta = input.Position - dragStart; MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y) end end)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "🌸 VŨ HUB — SHOP UPDATE 🌸"
Title.TextColor3 = Color3.fromRGB(255, 182, 193)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.BackgroundTransparency = 1

local Container = Instance.new("ScrollingFrame", MainFrame)
Container.Size = UDim2.new(1, -20, 1, -55)
Container.Position = UDim2.new(0, 10, 0, 45)
Container.BackgroundTransparency = 1
Container.ScrollBarThickness = 3
Container.CanvasSize = UDim2.new(0, 0, 0, 620)

local UIList = Instance.new("UIListLayout", Container)
UIList.Padding = UDim.new(0, 10)

local function CreateButton(text, callback)
    local btn = Instance.new("TextButton", Container)
    btn.Size = UDim2.new(1, -6, 0, 42)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    btn.BackgroundTransparency = 0.2
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    Round(btn, 8)
    btn.Activated:Connect(function() callback(btn) end)
    return btn
end

-- --- 3. ĐỘNG CƠ BAY ĐÈ LỆNH AN TOÀN ---
local function BayToiLayDo(targetPart)
    local char = lp.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    if currentTween then currentTween:Cancel() end
    isBaying = true
    
    local targetCFrame = targetPart.CFrame * CFrame.new(0, 3.2, 0)
    local distance = (root.Position - targetCFrame.Position).Magnitude
    local speed = 85 
    local duration = distance / speed
    
    local oldNoclip = noclipEnabled
    noclipEnabled = true
    
    local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear)
    currentTween = tweenService:Create(root, tweenInfo, {CFrame = targetCFrame})
    currentTween:Play()
    
    currentTween.Completed:Connect(function(playbackState)
        if playbackState == Enum.PlaybackState.Completed then
            noclipEnabled = false
            root.Velocity = Vector3.new(0, 0, 0)
            task.wait(0.04)
            
            local prompt = targetPart:FindFirstChildOfClass("ProximityPrompt") or targetPart.Parent:FindFirstChildOfClass("ProximityPrompt")
            if prompt and fireproximityprompt then
                fireproximityprompt(prompt)
            end
            
            task.wait(0.08)
            noclipEnabled = oldNoclip
            isBaying = false
            currentTween = nil
        end
    end)
end

-- --- 4. HỆ THỐNG QUÉT MỤC TIÊU ---
local function QuetVatPhamSieuCap(danhSachTuKhoa)
    if currentTween then currentTween:Cancel() end
    isBaying = false

    local found = false
    for _, obj in ipairs(workspace:GetDescendants()) do
        local checkName = obj.Name:lower()
        local matches = false
        
        for _, word in ipairs(danhSachTuKhoa) do
            if checkName:match(word) then matches = true; break end
        end
        
        if obj:IsA("ProximityPrompt") then
            local oText = obj.ObjectText:lower()
            local aText = obj.ActionText:lower()
            for _, word in ipairs(danhSachTuKhoa) do
                if oText:match(word) or aText:match(word) or (obj.Parent and obj.Parent.Name:lower():match(word)) then 
                    matches = true; break 
                end
            end
        end
        
        if matches then
            if obj:IsA("ProximityPrompt") and obj.Parent:IsA("BasePart") then
                BayToiLayDo(obj.Parent); found = true; break
            elseif obj:IsA("BasePart") and not obj:IsDescendantOf(lp.Character) then
                BayToiLayDo(obj); found = true; break
            elseif obj:IsA("Model") and obj:FindFirstChildOfClass("BasePart") then
                BayToiLayDo(obj:FindFirstChildOfClass("BasePart")); found = true; break
            end
        end
    end
    
    if not found then
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "VŨ HUB INFO",
            Text = "Không định vị được mục tiêu này!",
            Duration = 2
        })
    end
end

-- --- 5. TỰ ĐỘNG ĐÁNH QUÁI ---
task.spawn(function()
    while task.wait(0.2) do
        if autoKillEnemies and not isBaying then
            local char = lp.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local weapon = char and (char:FindFirstChildOfClass("Tool") or lp.Backpack:FindFirstChildOfClass("Tool"))
            
            if root then
                local targetMonster = nil
                local minDistance = math.huge
                
                for _, v in ipairs(workspace:GetDescendants()) do
                    if v:IsA("Humanoid") and v.Parent and v.Parent ~= char and not Players:GetPlayerFromCharacter(v.Parent) then
                        local mRoot = v.Parent:FindFirstChild("HumanoidRootPart") or v.Parent:FindFirstChildOfClass("BasePart")
                        if mRoot and v.Health > 0 then
                            local dist = (root.Position - mRoot.Position).Magnitude
                            if dist < minDistance then
                                minDistance = dist
                                targetMonster = mRoot
                            end
                        end
                    end
                end
                
                if targetMonster then
                    if weapon and weapon.Parent == lp.Backpack then weapon.Parent = char end
                    noclipEnabled = true
                    root.CFrame = targetMonster.CFrame * CFrame.new(0, 0.5, 3.2)
                    if weapon and weapon:IsA("Tool") then weapon:Activate() end
                end
            end
        end
    end
end)

-- --- 6. GIAO DIỆN NÚT BẤM ---
-- Chức năng bay đến Cửa hàng mới cập nhật
CreateButton("🏪 BAY ĐẾN CỬA HÀNG (SHOP)", function()
    QuetVatPhamSieuCap({"shop", "store", "buy", "merchant", "cửa hàng", "cua hang", "npc"})
end)

CreateButton("🔫 BAY ĐẾN LẤY SÚNG (ĐÃ FIX)", function()
    QuetVatPhamSieuCap({"gun", "pistol", "shotgun", "rifle", "weapon", "súng", "sung"})
end)

CreateButton("💵 BAY ĐẾN NHẶT TIỀN (ĐÃ FIX)", function()
    QuetVatPhamSieuCap({"cash", "money", "dollar", "coin", "tiền", "tien", "gold"})
end)

local KillBtn = CreateButton("⚔️ TỰ ĐỘNG DIỆT QUÁI (GEFs): TẮT", function(btn)
    autoKillEnemies = not autoKillEnemies
    if autoKillEnemies then
        btn.Text = "⚔️ TỰ ĐỘNG DIỆT QUÁI (GEFs): BẬT"
        btn.BackgroundColor3 = Color3.fromRGB(255, 69, 0)
    else
        btn.Text = "⚔️ TỰ ĐỘNG DIỆT QUÁI (GEFs): TẮT"
        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    end
end)

local GERT_ITEMS = {
    {display = "🔦 ĐÈN PIN (FLASHLIGHT)", codes = {"light", "flashlight", "đèn"}},
    {display = "🔑 CHÌA KHÓA (KEY)", codes = {"key", "khóa"}},
    {display = "🔋 PIN (BATTERY)", codes = {"bat", "battery", "pin"}},
    {display = "🧪 ĐỒ Y TẾ / MÁU", codes = {"med", "kit", "heal", "máu"}},
    {display = "🍔 ĐỒ ĂN / NƯỚC UỐNG", codes = {"food", "drink", "water", "bánh"}}
}

for _, item in ipairs(GERT_ITEMS) do
    CreateButton("🎁 BAY ĐẾN: " .. item.display, function()
        QuetVatPhamSieuCap(item.codes)
    end)
end

CreateButton("⚡ CHẠY BỘ NHANH (BẤM ĐỂ ĐỔI)", function(btn)
    if walkSpeedValue == 16 then walkSpeedValue = 40
    elseif walkSpeedValue == 40 then walkSpeedValue = 75
    else walkSpeedValue = 16 end
    btn.Text = "⚡ CHẠY BỘ NHANH: " .. tostring(walkSpeedValue)
end)

local NoclipBtn = CreateButton("🧱 XUYÊN TƯỜNG: TẮT", function(btn)
    noclipEnabled = not noclipEnabled
    btn.Text = noclipEnabled and "🧱 XUYÊN TƯỜNG: BẬT" or "🧱 XUYÊN TƯỜNG: TẮT"
end)

ToggleBtn.Activated:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

runService.Heartbeat:Connect(function()
    local char = lp.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum and not isBaying and not autoKillEnemies then hum.WalkSpeed = walkSpeedValue end
        if noclipEnabled or autoKillEnemies then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end
end)
