-- ==========================================
-- واجهة المطور زيـاد🌙 المتكاملة لماب البيوت
-- ==========================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZiadHubV2"
ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false -- لكي لا تختفي الواجهة عند موت الشخصية

-- إنشاء الإطار الرئيسي (Main Frame)
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 400)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- لون خلفية غامق واحترافي
MainFrame.BorderSizePixel = 2
MainFrame.BorderColor3 = Color3.fromRGB(255, 215, 0) -- إطار ذهبي مميز يناسب الشعار
MainFrame.Active = true
MainFrame.Draggable = true -- ميزة جعل الواجهة قابلة للتحريك بسحب الماوس
MainFrame.Parent = ScreenGui

-- إضافة زوايا ناعمة للإطار الرئيسي
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = MainFrame

-- عنوان الواجهة باسم المطور
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0.15, 0)
Title.Text = "المطور زيـاد🌙"
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(255, 215, 0) -- لون ذهبي متناسق
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

-- دالة مساعدة لإنشاء الأزرار بشكل متناسق وتلقائي
local function createButton(name, position, color)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.85, 0, 0.13, 0)
    btn.Position = position
    btn.Text = name
    btn.TextSize = 18
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = color or Color3.fromRGB(50, 50, 50)
    btn.Font = Enum.Font.SourceSansBold
    
    -- إضافة تأثير زوايا ناعمة للأزرار
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(0, 8)
    uiCorner.Parent = btn
    
    btn.Parent = MainFrame
    return btn
end

-- [1] زر تغيير لون الشخصية (ميزة تجريبية تجميلية)
local btnColor = createButton("تغيير لون الشخصية 🎨", UDim2.new(0.075, 0, 0.25, 0), Color3.fromRGB(70, 130, 180))

btnColor.MouseButton1Click:Connect(function()
    local character = game.Players.LocalPlayer.Character
    if character then
        for _, part in pairs(character:GetChildren()) do
            if part:IsA("BasePart") then
                part.Color = Color3.new(math.random(), math.random(), math.random())
            end
        end
        print("تم تغيير لون الشخصية بنجاح! - المطور زيـاد🌙")
    end
end)

-- [2] زر تشغيل سكربت ماب البيوت (Brookhaven) المطلوب من قبلك
local btnScript = createButton("تشغيل سكربت ماب البيوت 🏡", UDim2.new(0.075, 0, 0.45, 0), Color3.fromRGB(46, 139, 87))

btnScript.MouseButton1Click:Connect(function()
    local success, err = pcall(function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-Hexagon-hub-63150"))()
    end)
    
    if success then
        print("تم استدعاء وتشغيل سكربت Brookhaven بنجاح بواسطة المطور زياد🌙")
    else
        warn("حدث خطأ أثناء تحميل السكربت الخارجي: " .. tostring(err))
    end
end)

-- [3] زر إغلاق الواجهة بالكامل وحذفها من الشاشة
local btnClose = createButton("إغلاق الواجهة ❌", UDim2.new(0.075, 0, 0.8, 0), Color3.fromRGB(178, 34, 34))

btnClose.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
    print("تم إغلاق واجهة المطور زياد🌙 بنجاح.")
end)
