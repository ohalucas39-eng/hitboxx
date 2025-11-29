-- Hitbox Genişletici - KARE SORUNU FIX + GELİŞMİŞ HEDEF SİSTEMİ
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- Ayarlar
local HeadSize = 50
local Enabled = false
local Transparency = 0.7
local HitboxColor = "Really red"
local HitboxMaterial = "Neon"
local TargetPlayer = "" -- Hedef oyuncu ismi

-- Menü değişkenleri
local scriptEnabled = true
local menuMinimized = false
local originalSize = UDim2.new(0, 300, 0, 350)

-- Orijinal boyutları saklamak için
local originalSizes = {}

-- GUI Oluşturma
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "HitboxExpanderGUI"
screenGui.Parent = player.PlayerGui

-- Ana Menü
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = originalSize
mainFrame.Position = UDim2.new(0, 50, 0, 100)
mainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainFrame.BorderSizePixel = 2
mainFrame.BorderColor3 = Color3.fromRGB(100, 100, 100)
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui

-- Başlık Çubuğu
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 30)
titleBar.Position = UDim2.new(0, 0, 0, 0)
titleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleText = Instance.new("TextLabel")
titleText.Name = "TitleText"
titleText.Size = UDim2.new(0, 200, 1, 0)
titleText.Position = UDim2.new(0, 10, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "Hitbox Genişletici"
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.TextSize = 16
titleText.Font = Enum.Font.GothamBold
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

-- Kapatma Butonu
local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Size = UDim2.new(0, 25, 0, 25)
closeButton.Position = UDim2.new(1, -30, 0, 2)
closeButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 14
closeButton.Font = Enum.Font.GothamBold
closeButton.Parent = titleBar

-- Minimal Buton
local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "MinimizeButton"
minimizeButton.Size = UDim2.new(0, 25, 0, 25)
minimizeButton.Position = UDim2.new(1, -60, 0, 2)
minimizeButton.BackgroundColor3 = Color3.fromRGB(50, 150, 255)
minimizeButton.Text = "_"
minimizeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeButton.TextSize = 16
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.Parent = titleBar

-- Hedef Oyuncu
local targetLabel = Instance.new("TextLabel")
targetLabel.Name = "TargetLabel"
targetLabel.Size = UDim2.new(0, 120, 0, 25)
targetLabel.Position = UDim2.new(0, 20, 0, 50)
targetLabel.BackgroundTransparency = 1
targetLabel.Text = "Hedef Oyuncu:"
targetLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
targetLabel.TextSize = 14
targetLabel.Font = Enum.Font.Gotham
targetLabel.TextXAlignment = Enum.TextXAlignment.Left
targetLabel.Parent = mainFrame

local targetBox = Instance.new("TextBox")
targetBox.Name = "TargetBox"
targetBox.Size = UDim2.new(0, 150, 0, 25)
targetBox.Position = UDim2.new(0, 120, 0, 50)
targetBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
targetBox.TextColor3 = Color3.fromRGB(0, 0, 0)
targetBox.Text = TargetPlayer
targetBox.TextSize = 14
targetBox.Font = Enum.Font.Gotham
targetBox.PlaceholderText = "İsim/takma ad (boş=tüm)"
targetBox.Parent = mainFrame

-- Hitbox Boyutu
local sizeLabel = Instance.new("TextLabel")
sizeLabel.Name = "SizeLabel"
sizeLabel.Size = UDim2.new(0, 120, 0, 25)
sizeLabel.Position = UDim2.new(0, 20, 0, 90)
sizeLabel.BackgroundTransparency = 1
sizeLabel.Text = "Hitbox Boyutu:"
sizeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeLabel.TextSize = 14
sizeLabel.Font = Enum.Font.Gotham
sizeLabel.TextXAlignment = Enum.TextXAlignment.Left
sizeLabel.Parent = mainFrame

local sizeBox = Instance.new("TextBox")
sizeBox.Name = "SizeBox"
sizeBox.Size = UDim2.new(0, 60, 0, 25)
sizeBox.Position = UDim2.new(0, 150, 0, 90)
sizeBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sizeBox.TextColor3 = Color3.fromRGB(0, 0, 0)
sizeBox.Text = tostring(HeadSize)
sizeBox.TextSize = 14
sizeBox.Font = Enum.Font.Gotham
sizeBox.PlaceholderText = "1-100"
sizeBox.Parent = mainFrame

-- Saydamlık
local transparencyLabel = Instance.new("TextLabel")
transparencyLabel.Name = "TransparencyLabel"
transparencyLabel.Size = UDim2.new(0, 120, 0, 25)
transparencyLabel.Position = UDim2.new(0, 20, 0, 130)
transparencyLabel.BackgroundTransparency = 1
transparencyLabel.Text = "Saydamlık:"
transparencyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
transparencyLabel.TextSize = 14
transparencyLabel.Font = Enum.Font.Gotham
transparencyLabel.TextXAlignment = Enum.TextXAlignment.Left
transparencyLabel.Parent = mainFrame

local transparencyBox = Instance.new("TextBox")
transparencyBox.Name = "TransparencyBox"
transparencyBox.Size = UDim2.new(0, 60, 0, 25)
transparencyBox.Position = UDim2.new(0, 150, 0, 130)
transparencyBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
transparencyBox.TextColor3 = Color3.fromRGB(0, 0, 0)
transparencyBox.Text = tostring(math.floor(Transparency * 255))
transparencyBox.TextSize = 14
transparencyBox.Font = Enum.Font.Gotham
transparencyBox.PlaceholderText = "0-255"
transparencyBox.Parent = mainFrame

-- Renk Seçimi
local colorLabel = Instance.new("TextLabel")
colorLabel.Name = "ColorLabel"
colorLabel.Size = UDim2.new(0, 120, 0, 25)
colorLabel.Position = UDim2.new(0, 20, 0, 170)
colorLabel.BackgroundTransparency = 1
colorLabel.Text = "Renk:"
colorLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
colorLabel.TextSize = 14
colorLabel.Font = Enum.Font.Gotham
colorLabel.TextXAlignment = Enum.TextXAlignment.Left
colorLabel.Parent = mainFrame

-- Renk butonları
local redButton = Instance.new("TextButton")
redButton.Name = "RedButton"
redButton.Size = UDim2.new(0, 40, 0, 25)
redButton.Position = UDim2.new(0, 150, 0, 170)
redButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
redButton.Text = "Kırmızı"
redButton.TextColor3 = Color3.fromRGB(255, 255, 255)
redButton.TextSize = 10
redButton.Font = Enum.Font.Gotham
redButton.Parent = mainFrame

local blueButton = Instance.new("TextButton")
blueButton.Name = "BlueButton"
blueButton.Size = UDim2.new(0, 40, 0, 25)
blueButton.Position = UDim2.new(0, 195, 0, 170)
blueButton.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
blueButton.Text = "Mavi"
blueButton.TextColor3 = Color3.fromRGB(255, 255, 255)
blueButton.TextSize = 10
blueButton.Font = Enum.Font.Gotham
blueButton.Parent = mainFrame

-- Mod Seçimi
local modeLabel = Instance.new("TextLabel")
modeLabel.Name = "ModeLabel"
modeLabel.Size = UDim2.new(0, 120, 0, 25)
modeLabel.Position = UDim2.new(0, 20, 0, 210)
modeLabel.BackgroundTransparency = 1
modeLabel.Text = "Mod:"
modeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
modeLabel.TextSize = 14
modeLabel.Font = Enum.Font.Gotham
modeLabel.TextXAlignment = Enum.TextXAlignment.Left
modeLabel.Parent = mainFrame

local allPlayersButton = Instance.new("TextButton")
allPlayersButton.Name = "AllPlayersButton"
allPlayersButton.Size = UDim2.new(0, 80, 0, 25)
allPlayersButton.Position = UDim2.new(0, 150, 0, 210)
allPlayersButton.BackgroundColor3 = Color3.fromRGB(60, 200, 80)
allPlayersButton.Text = "Tüm Oyuncular"
allPlayersButton.TextColor3 = Color3.fromRGB(255, 255, 255)
allPlayersButton.TextSize = 10
allPlayersButton.Font = Enum.Font.Gotham
allPlayersButton.Parent = mainFrame

local targetOnlyButton = Instance.new("TextButton")
targetOnlyButton.Name = "TargetOnlyButton"
targetOnlyButton.Size = UDim2.new(0, 80, 0, 25)
targetOnlyButton.Position = UDim2.new(0, 235, 0, 210)
targetOnlyButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
targetOnlyButton.Text = "Sadece Hedef"
targetOnlyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
targetOnlyButton.TextSize = 10
targetOnlyButton.Font = Enum.Font.Gotham
targetOnlyButton.Parent = mainFrame

-- Aktif/Pasif Butonu
local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0, 200, 0, 40)
toggleButton.Position = UDim2.new(0, 50, 0, 250)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
toggleButton.Text = "Hile Pasif (H: Aç)"
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Parent = mainFrame

-- Durum Bilgisi
local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "StatusLabel"
statusLabel.Size = UDim2.new(0, 250, 0, 20)
statusLabel.Position = UDim2.new(0, 25, 0, 300)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Durum: Pasif | Mod: Tüm Oyuncular"
statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.TextSize = 12
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = mainFrame

-- Tüm menü elementlerini bir tabloda tutalım (küçültme için)
local menuElements = {
    targetLabel, targetBox, sizeLabel, sizeBox, transparencyLabel, transparencyBox, 
    colorLabel, redButton, blueButton, modeLabel, allPlayersButton, targetOnlyButton,
    toggleButton, statusLabel
}

-- FONKSİYONLAR
local function findTargetPlayer(partialName)
    if partialName == "" then
        return nil
    end
    
    local lowerPartialName = string.lower(partialName)
    local foundPlayers = {}
    
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= player then
            local playerName = string.lower(v.Name)
            local displayName = string.lower(v.DisplayName)
            
            -- Hem kullanıcı adında hem de takma adda arama yap
            local usernameMatch = string.find(playerName, lowerPartialName, 1, true)
            local displayNameMatch = string.find(displayName, lowerPartialName, 1, true)
            
            if usernameMatch or displayNameMatch then
                table.insert(foundPlayers, {
                    Player = v,
                    IsUsernameMatch = usernameMatch ~= nil,
                    IsDisplayNameMatch = displayNameMatch ~= nil,
                    Username = v.Name,
                    DisplayName = v.DisplayName
                })
            end
        end
    end
    
    -- Eğer sadece 1 kişi bulunduysa onu döndür
    if #foundPlayers == 1 then
        return foundPlayers[1].Player
    end
    
    -- Eğer birden fazla kişi bulunduysa, öncelik sırasına göre seç
    if #foundPlayers > 1 then
        -- Önce tam kullanıcı adı eşleşmesine bak
        for _, found in ipairs(foundPlayers) do
            if found.Username == partialName then
                return found.Player
            end
        end
        
        -- Sonra tam takma ad eşleşmesine bak
        for _, found in ipairs(foundPlayers) do
            if found.DisplayName == partialName then
                return found.Player
            end
        end
        
        -- Sonra kullanıcı adıyla başlayanlara bak
        for _, found in ipairs(foundPlayers) do
            if string.lower(string.sub(found.Username, 1, #partialName)) == lowerPartialName then
                return found.Player
            end
        end
        
        -- Sonra takma adıyla başlayanlara bak
        for _, found in ipairs(foundPlayers) do
            if string.lower(string.sub(found.DisplayName, 1, #partialName)) == lowerPartialName then
                return found.Player
            end
        end
        
        -- Hiçbiri değilse ilk bulunanı döndür
        return foundPlayers[1].Player
    end
    
    return nil
end

local function getTargetInfo()
    if TargetPlayer == "" then
        return "Tüm Oyuncular"
    end
    
    local targetPlayerObj = findTargetPlayer(TargetPlayer)
    if targetPlayerObj then
        local info = targetPlayerObj.Name
        if targetPlayerObj.DisplayName ~= targetPlayerObj.Name then
            info = info .. " (" .. targetPlayerObj.DisplayName .. ")"
        end
        return info
    else
        return "Hedef Bulunamadı: " .. TargetPlayer
    end
end

local function saveOriginalSize(character)
    if not character then return end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart and not originalSizes[character] then
        originalSizes[character] = {
            Size = humanoidRootPart.Size,
            Transparency = humanoidRootPart.Transparency,
            BrickColor = humanoidRootPart.BrickColor,
            Material = humanoidRootPart.Material,
            CanCollide = humanoidRootPart.CanCollide
        }
    end
end

local function updateHitboxes()
    if not scriptEnabled or not Enabled then return end
    
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= player then
            pcall(function()
                local character = v.Character
                if character then
                    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
                    if humanoidRootPart then
                        -- Eğer hedef belirlenmişse ve bu oyuncu hedef değilse, atla
                        if TargetPlayer ~= "" then
                            local targetPlayerObj = findTargetPlayer(TargetPlayer)
                            if targetPlayerObj and v ~= targetPlayerObj then
                                restoreOriginalSize(character)
                                return
                            end
                        end
                        
                        -- Orijinal boyutu kaydet
                        saveOriginalSize(character)
                        
                        -- Hitbox'u güncelle
                        humanoidRootPart.Size = Vector3.new(HeadSize, HeadSize, HeadSize)
                        humanoidRootPart.Transparency = Transparency
                        humanoidRootPart.BrickColor = BrickColor.new(HitboxColor)
                        humanoidRootPart.Material = HitboxMaterial
                        humanoidRootPart.CanCollide = false
                    end
                end
            end)
        end
    end
end

local function restoreOriginalSize(character)
    if not character then return end
    
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if humanoidRootPart and originalSizes[character] then
        local original = originalSizes[character]
        humanoidRootPart.Size = original.Size
        humanoidRootPart.Transparency = original.Transparency
        humanoidRootPart.BrickColor = original.BrickColor
        humanoidRootPart.Material = original.Material
        humanoidRootPart.CanCollide = original.CanCollide
    elseif humanoidRootPart then
        -- Eğer kayıtlı orijinal boyut yoksa, standart boyutlara döndür
        humanoidRootPart.Size = Vector3.new(2, 2, 1)
        humanoidRootPart.Transparency = 0
        humanoidRootPart.BrickColor = BrickColor.new("Medium stone grey")
        humanoidRootPart.Material = "Plastic"
        humanoidRootPart.CanCollide = true
    end
end

local function resetHitboxes()
    for _, v in pairs(Players:GetPlayers()) do
        if v ~= player then
            pcall(function()
                local character = v.Character
                if character then
                    restoreOriginalSize(character)
                end
            end)
        end
    end
end

local function toggleHitbox()
    if not scriptEnabled then return end
    
    Enabled = not Enabled
    
    if Enabled then
        toggleButton.BackgroundColor3 = Color3.fromRGB(60, 200, 80)
        toggleButton.Text = "Hile Aktif (H: Kapat)"
        
        local targetInfo = getTargetInfo()
        statusLabel.Text = "Durum: Aktif | Boyut: " .. HeadSize .. " | " .. targetInfo
        
        -- Mevcut karakterlerin orijinal boyutlarını kaydet
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= player and v.Character then
                saveOriginalSize(v.Character)
            end
        end
        
        updateHitboxes()
    else
        toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
        toggleButton.Text = "Hile Pasif (H: Aç)"
        statusLabel.Text = "Durum: Pasif | Mod: " .. (TargetPlayer == "" and "Tüm Oyuncular" or "Sadece Hedef")
        resetHitboxes()
    end
end

local function disableScript()
    scriptEnabled = false
    Enabled = false
    
    -- Tüm hitbox'ları sıfırla
    resetHitboxes()
    
    -- GUI'yi kaldır
    screenGui:Destroy()
    
    print("Hitbox Genişletici tamamen kapatıldı!")
end

local function toggleMinimize()
    if not scriptEnabled then return end
    
    menuMinimized = not menuMinimized
    
    if menuMinimized then
        -- Menüyü küçült
        mainFrame.Size = UDim2.new(0, 300, 0, 30)
        minimizeButton.Text = "+"
        
        -- Tüm elementleri gizle
        for _, element in pairs(menuElements) do
            element.Visible = false
        end
    else
        -- Menüyü genişlet
        mainFrame.Size = originalSize
        minimizeButton.Text = "_"
        
        -- Tüm elementleri göster
        for _, element in pairs(menuElements) do
            element.Visible = true
        end
    end
end

local function setAllPlayersMode()
    TargetPlayer = ""
    targetBox.Text = ""
    allPlayersButton.BackgroundColor3 = Color3.fromRGB(60, 200, 80)
    targetOnlyButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
    
    if Enabled then
        statusLabel.Text = "Durum: Aktif | Boyut: " .. HeadSize .. " | Tüm Oyuncular"
        updateHitboxes()
    else
        statusLabel.Text = "Durum: Pasif | Mod: Tüm Oyuncular"
    end
end

local function setTargetOnlyMode()
    local targetName = targetBox.Text
    if targetName == "" then
        statusLabel.Text = "Durum: Pasif | Lütfen hedef ismi girin!"
        return
    end
    
    local targetPlayerObj = findTargetPlayer(targetName)
    if targetPlayerObj then
        TargetPlayer = targetName
        allPlayersButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
        targetOnlyButton.BackgroundColor3 = Color3.fromRGB(60, 200, 80)
        
        if Enabled then
            local targetInfo = getTargetInfo()
            statusLabel.Text = "Durum: Aktif | Boyut: " .. HeadSize .. " | " .. targetInfo
            updateHitboxes()
        else
            statusLabel.Text = "Durum: Pasif | Mod: Sadece Hedef"
        end
    else
        statusLabel.Text = "Durum: Pasif | Hedef bulunamadı: " .. targetName
    end
end

-- EVENT HANDLER'LAR

-- Hedef kutusu
targetBox.FocusLost:Connect(function(enterPressed)
    local text = targetBox.Text
    if text ~= "" then
        setTargetOnlyMode()
    else
        setAllPlayersMode()
    end
end)

-- Boyut kutusu
sizeBox.FocusLost:Connect(function(enterPressed)
    local text = sizeBox.Text
    local num = tonumber(text)
    
    if num and num >= 1 and num <= 100 then
        HeadSize = num
        sizeBox.Text = tostring(HeadSize)
        if Enabled then
            updateHitboxes()
            local targetInfo = getTargetInfo()
            statusLabel.Text = "Durum: Aktif | Boyut: " .. HeadSize .. " | " .. targetInfo
        end
    else
        sizeBox.Text = tostring(HeadSize)
    end
end)

-- Saydamlık kutusu
transparencyBox.FocusLost:Connect(function(enterPressed)
    local text = transparencyBox.Text
    local num = tonumber(text)
    
    if num and num >= 0 and num <= 255 then
        Transparency = num / 255
        transparencyBox.Text = tostring(num)
        if Enabled then
            updateHitboxes()
        end
    else
        transparencyBox.Text = tostring(math.floor(Transparency * 255))
    end
end)

-- Renk butonları
redButton.MouseButton1Click:Connect(function()
    HitboxColor = "Really red"
    if Enabled then
        updateHitboxes()
    end
end)

blueButton.MouseButton1Click:Connect(function()
    HitboxColor = "Really blue"
    if Enabled then
        updateHitboxes()
    end
end)

-- Mod butonları
allPlayersButton.MouseButton1Click:Connect(setAllPlayersMode)
targetOnlyButton.MouseButton1Click:Connect(setTargetOnlyMode)

-- Ana butonlar
toggleButton.MouseButton1Click:Connect(toggleHitbox)

closeButton.MouseButton1Click:Connect(disableScript)

minimizeButton.MouseButton1Click:Connect(toggleMinimize)

-- H tuşu kontrolü
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not scriptEnabled then return end
    if gameProcessed then return end
    
    if input.KeyCode == Enum.KeyCode.H then
        toggleHitbox()
    end
end)

-- Yeni oyuncuları takip et
Players.PlayerAdded:Connect(function(newPlayer)
    newPlayer.CharacterAdded:Connect(function(character)
        wait(0.5) -- Karakterin yüklenmesini bekle
        
        if Enabled then
            -- Eğer hedef modu aktifse ve bu oyuncu hedef değilse, atla
            if TargetPlayer ~= "" then
                local targetPlayerObj = findTargetPlayer(TargetPlayer)
                if targetPlayerObj and newPlayer ~= targetPlayerObj then
                    saveOriginalSize(character)
                    return
                end
            end
            
            -- Orijinal boyutu kaydet ve hitbox uygula
            saveOriginalSize(character)
            updateHitboxes()
        else
            -- Orijinal boyutu kaydet
            saveOriginalSize(character)
        end
    end)
end)

-- Ana güncelleme döngüsü
RunService.RenderStepped:Connect(function()
    if scriptEnabled and Enabled then
        updateHitboxes()
    end
end)

-- Başlangıçta mevcut oyuncular için
for _, existingPlayer in pairs(Players:GetPlayers()) do
    if existingPlayer ~= player then
        existingPlayer.CharacterAdded:Connect(function(character)
            wait(0.5)
            if Enabled then
                -- Eğer hedef modu aktifse ve bu oyuncu hedef değilse, atla
                if TargetPlayer ~= "" then
                    local targetPlayerObj = findTargetPlayer(TargetPlayer)
                    if targetPlayerObj and existingPlayer ~= targetPlayerObj then
                        saveOriginalSize(character)
                        return
                    end
                end
                
                saveOriginalSize(character)
                updateHitboxes()
            else
                saveOriginalSize(character)
            end
        end)
        
        -- Mevcut karakterin orijinal boyutunu kaydet
        if existingPlayer.Character then
            saveOriginalSize(existingPlayer.Character)
        end
    end
end

-- Başlangıçta modu ayarla
setAllPlayersMode()

print("=== Hitbox Genişletici Yüklendi ===")
print("H tuşu: Aç/Kapat")
print("Hedef: İsim/takma ad yaz (boş=tüm oyuncular)")
print("Boyut: 1-100 (TextBox'a yaz)")
print("Saydamlık: 0-255 (TextBox'a yaz)")
print("Renk: Kırmızı/Mavi butonları")
print("Mod: Tüm Oyuncular/Sadece Hedef")
print("_ butonu: Menüyü küçült")
print("X butonu: Tamamen kapat")
print("🎯 GELİŞMİŞ HEDEF SİSTEMİ AKTİF!")
print("✅ KARE SORUNU FIXLENDİ!")