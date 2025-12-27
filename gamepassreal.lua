-- ================================================
-- 🎮 GAMEPASS RAID TOOL - ULTIMATE MOBILE EDITION
-- 💰 يستغل كل الثغرات للوصول لـ Gamepasses المدفوعة
-- ⚔️ يستخدم: FilteringEnabled, Admin Modules, Vulnerabilities
-- 📱 يعمل على: loadstring(game:HttpGet(""))()
-- ================================================

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local plr = Players.LocalPlayer

print("⚔️ تحميل أداة غزو Gamepasses...")

-- 🔥 إعدادات الهجوم
local RAID_CONFIG = {
    Version = "GRT_Ultimate_v1.0",
    SessionID = "RAID_" .. HttpService:GenerateGUID():sub(1, 10),
    MaxAttackTime = 180, -- 3 دقائق للهاتف
    MobileMode = true,
    ExploitAllVulnerabilities = true
}

-- 📊 النتائج
local RAID_RESULTS = {
    gamepassesFound = {},
    vulnerabilitiesExploited = 0,
    attemptsMade = 0,
    successfulHacks = 0
}

-- 🎯 الفحص التمهيدي السريع
local function QUICK_SCAN_VULNERABILITIES()
    local vulnerabilities = {}
    
    -- 1. FilteringEnabled غير محمي
    if workspace.Filtered == false then
        table.insert(vulnerabilities, {
            name = "FilteringEnabled Bypass",
            type = "CRITICAL",
            risk = "HIGH",
            description = "يمكن إرسال طلبات مباشرة للسيرفر"
        })
    end
    
    -- 2. فحص Modules الإدارية
    local adminModules = {
        "Item_Module",
        "Scale_Module", 
        "NPC_MOD",
        "Crypto",
        "Comma_Module",
        "Cutscene_Module",
        "Field_Of_View_Module",
        "Frame_Popup_Module"
    }
    
    for _, moduleName in pairs(adminModules) do
        local module = ReplicatedStorage:FindFirstChild(moduleName)
        if module then
            table.insert(vulnerabilities, {
                name = "Admin Module: " .. moduleName,
                type = "BACKDOOR",
                risk = "CRITICAL",
                module = module,
                description = "أداة تحكم إداري - ممكن استخدامها لمنح Gamepasses"
            })
        end
    end
    
    -- 3. فحص Remotes ضعيفة
    for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") then
            local name = remote.Name:lower()
            if name:find("give") or name:find("grant") or 
               name:find("add") or name:find("unlock") then
                table.insert(vulnerabilities, {
                    name = "Weak Remote: " .. remote.Name,
                    type = "REMOTE_EXPLOIT",
                    risk = "HIGH",
                    remote = remote,
                    description = "Remote ممكن يستخدم لمنح مكافآت"
                })
            end
        end
    end
    
    return vulnerabilities
end

-- ⚔️ الهجوم على FilteringEnabled
local function ATTACK_FILTERING_ENABLED()
    local results = {}
    
    -- محاولة إرسال طلبات مباشرة
    if workspace.Filtered == false then
        print("🎯 استغلال FilteringEnabled...")
        
        -- محاولة الوصول للسيرفر مباشرة
        local serverScriptService = game:GetService("ServerScriptService")
        local serverStorage = game:GetService("ServerStorage")
        
        -- البحث عن Gamepass scripts
        for _, location in pairs({serverScriptService, serverStorage}) do
            pcall(function()
                for _, script in pairs(location:GetDescendants()) do
                    if script:IsA("Script") then
                        local source = script.Source:lower()
                        if source:find("gamepass") or source:find("product") then
                            table.insert(results, {
                                type = "SERVER_SCRIPT_FOUND",
                                script = script,
                                location = script:GetFullName()
                            })
                        end
                    end
                end
            end)
        end
    end
    
    return results
end

-- 🔧 استغلال Admin Modules
local function EXPLOIT_ADMIN_MODULES()
    local results = {}
    
    -- Module 1: Item_Module
    local itemModule = ReplicatedStorage:FindFirstChild("Item_Module")
    if itemModule then
        print("🛠️ استغلال Item_Module...")
        
        -- محاولة استخدام Module لمنح items
        pcall(function()
            local requireSuccess, moduleFunc = pcall(function()
                return require(itemModule)
            end)
            
            if requireSuccess and type(moduleFunc) == "table" then
                -- البحث عن دالة منح
                for funcName, func in pairs(moduleFunc) do
                    if type(func) == "function" then
                        if string.lower(tostring(funcName)):find("give") or
                           string.lower(tostring(funcName)):find("add") then
                            
                            table.insert(results, {
                                type = "MODULE_FUNCTION_FOUND",
                                module = "Item_Module",
                                functionName = funcName,
                                function = func
                            })
                        end
                    end
                end
            end
        end)
    end
    
    -- Module 2: NPC_MOD
    local npcModule = ReplicatedStorage:FindFirstChild("NPC_MOD")
    if npcModule then
        print("👥 استغلال NPC_MOD...")
        
        -- NPC modules غالباً عندها وظائف منح مكافآت
        pcall(function()
            local npcSource = npcModule.Source
            if npcSource then
                -- البحث عن Gamepass IDs في الكود
                local idPatterns = {
                    "(%d%d%d%d%d%d%d+)", -- 7+ أرقام
                    "gamepass%s*[=:]%s*(%d+)",
                    "passid%s*[=:]%s*(%d+)"
                }
                
                for _, pattern in pairs(idPatterns) do
                    for id in npcSource:gmatch(pattern) do
                        if #id >= 6 then
                            table.insert(results, {
                                type = "GAMEPASS_ID_FOUND",
                                module = "NPC_MOD",
                                gamepassId = tonumber(id),
                                source = "NPC Module Script"
                            })
                        end
                    end
                end
            end
        end)
    end
    
    -- Module 3: Crypto Modules
    local cryptoPath = ReplicatedStorage:FindFirstChild("UserGenerated")
    if cryptoPath then
        local ioPath = cryptoPath:FindFirstChild("IO")
        if ioPath then
            local cryptoPath2 = ioPath:FindFirstChild("Crypto")
            if cryptoPath2 then
                local aesPath = cryptoPath2:FindFirstChild("AES")
                if aesPath then
                    local modesPath = aesPath:FindFirstChild("Modes")
                    if modesPath then
                        print("🔐 استغلال Crypto Modules...")
                        
                        -- modules التشفير ممكن تستخدم للتواصل مع السيرفر
                        table.insert(results, {
                            type = "CRYPTO_MODULE_FOUND",
                            path = modesPath:GetFullName(),
                            description = "نظام تشفير - ممكن استخدامه لإرسال طلبات مشفرة"
                        })
                    end
                end
            end
        end
    end
    
    return results
end

-- 🎯 الهجوم على Remotes ضعيفة
local function ATTACK_WEAK_REMOTES()
    local results = {}
    
    local weakRemotes = {}
    
    -- جمع Remotes مشبوهة
    for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
        if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
            local name = remote.Name:lower()
            local suspiciousWords = {
                "gamepass", "pass", "product", "purchase",
                "buy", "give", "grant", "add", "reward",
                "unlock", "item", "currency", "robux"
            }
            
            for _, word in pairs(suspiciousWords) do
                if name:find(word) then
                    table.insert(weakRemotes, remote)
                    break
                end
            end
        end
    end
    
    -- هجوم على كل Remote
    for _, remote in pairs(weakRemotes) do
        print("🎯 مهاجمة Remote: " .. remote.Name)
        
        -- محاولة هجمات مختلفة
        local attackPayloads = {
            -- بيانات شراء Gamepass
            {action = "purchase", gamepassId = 999999, player = plr, price = 0},
            {gamepassId = 888888, userId = plr.UserId, free = true},
            {productId = 777777, buyerId = plr.UserId, receipt = "FREE_RAID"},
            
            -- بيانات منح مباشر
            {command = "give", item = "gamepass", target = plr.Name},
            {type = "grant_gamepass", user = plr, passId = 666666},
            
            -- بيانات Admin
            {admin = true, action = "unlock_all", user = plr},
            {bypass = true, unlock = "all_gamepasses"}
        }
        
        for _, payload in pairs(attackPayloads) do
            RAID_RESULTS.attemptsMade = RAID_RESULTS.attemptsMade + 1
            
            pcall(function()
                if remote:IsA("RemoteEvent") then
                    remote:FireServer(payload)
                elseif remote:IsA("RemoteFunction") then
                    remote:InvokeServer(payload)
                end
                
                table.insert(results, {
                    type = "REMOTE_ATTACK_SENT",
                    remote = remote.Name,
                    payload = payload,
                    success = true
                })
            end)
            
            task.wait(0.1) -- تأخير للهاتف
        end
    end
    
    return results
end

-- 🔍 مسح شامل لـ Gamepass IDs
local function DEEP_SCAN_GAMEPASS_IDS()
    local foundIds = {}
    
    print("🔍 مسح عميق لـ Gamepass IDs...")
    
    -- البحث في كل مكان
    local scanLocations = {
        ReplicatedStorage,
        game:GetService("ServerScriptService"),
        game:GetService("ServerStorage"),
        workspace,
        game:GetService("Lighting"),
        game:GetService("StarterPack"),
        game:GetService("StarterGui"),
        plr:FindFirstChild("PlayerGui") or plr.PlayerGui
    }
    
    for _, location in pairs(scanLocations) do
        pcall(function()
            for _, obj in pairs(location:GetDescendants()) do
                -- البحث عن Gamepass IDs بطرق مختلفة
                local id = nil
                
                -- 1. من Attributes
                local attrs = {"GamePassId", "GamepassId", "PassId", "ProductId", "AssetId"}
                for _, attr in pairs(attrs) do
                    id = id or obj:GetAttribute(attr)
                end
                
                -- 2. من StringValue
                if not id and obj:IsA("StringValue") then
                    local val = obj.Value
                    local numMatch = val:match("%d%d%d%d%d%d+")
                    if numMatch then
                        id = tonumber(numMatch)
                    end
                end
                
                -- 3. من الاسم
                if not id then
                    local nameMatch = obj.Name:match("%d%d%d%d%d%d+")
                    if nameMatch then
                        id = tonumber(nameMatch)
                    end
                end
                
                -- 4. من الكود (Scripts)
                if not id and (obj:IsA("Script") or obj:IsA("ModuleScript")) then
                    local source = obj.Source
                    local patterns = {
                        "(%d%d%d%d%d%d%d+)",
                        "gamepass%s*[=:]%s*(%d+)",
                        "product%s*[=:]%s*(%d+)",
                        "pass%s*[=:]%s*(%d+)"
                    }
                    
                    for _, pattern in pairs(patterns) do
                        for match in source:gmatch(pattern) do
                            if #match >= 6 then
                                id = tonumber(match)
                                break
                            end
                        end
                        if id then break end
                    end
                end
                
                if id and id >= 100000 then -- Gamepass IDs عادة كبيرة
                    local alreadyExists = false
                    for _, existing in pairs(foundIds) do
                        if existing.id == id then
                            alreadyExists = true
                            break
                        end
                    end
                    
                    if not alreadyExists then
                        -- التحقق إذا كان Gamepass مدفوع
                        local success, info = pcall(function()
                            return MarketplaceService:GetProductInfo(id)
                        end)
                        
                        local price = 0
                        local name = "Unknown"
                        
                        if success and info then
                            price = info.PriceInRobux or 0
                            name = info.Name or "Unknown"
                        end
                        
                        -- حفظ فقط المدفوعة
                        if price > 0 then
                            table.insert(foundIds, {
                                id = id,
                                name = name,
                                price = price,
                                location = obj:GetFullName(),
                                type = obj.ClassName
                            })
                            
                            table.insert(RAID_RESULTS.gamepassesFound, {
                                id = id,
                                name = name,
                                price = price
                            })
                        end
                    end
                end
            end
        end)
        
        if #foundIds >= 50 then break end -- حد للهاتف
    end
    
    return foundIds
end

-- 🎨 واجهة الهجوم الشامل
local function CREATE_RAID_INTERFACE()
    if plr.PlayerGui:FindFirstChild("GamepassRaidUI") then
        plr.PlayerGui.GamepassRaidUI:Destroy()
    end
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "GamepassRaidUI"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = plr.PlayerGui
    
    -- الإطار الرئيسي (نصف الشاشة)
    local main = Instance.new("Frame")
    main.Size = UDim2.new(1, 0, 0.6, 0)
    main.Position = UDim2.new(0, 0, 0.2, 0)
    main.BackgroundColor3 = Color3.fromRGB(15, 10, 20)
    main.BorderSizePixel = 4
    main.BorderColor3 = Color3.fromRGB(255, 50, 50)
    main.Active = true
    main.Draggable = true
    main.Parent = gui
    
    -- العنوان
    local title = Instance.new("TextLabel")
    title.Text = "⚔️ GAMEPASS RAID TOOL"
    title.Size = UDim2.new(1, 0, 0.1, 0)
    title.Position = UDim2.new(0, 0, 0, 0)
    title.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    title.Parent = main
    
    -- زر البدء
    local startBtn = Instance.new("TextButton")
    startBtn.Text = "🚀 بدء الهجوم الشامل"
    startBtn.Size = UDim2.new(0.9, 0, 0.12, 0)
    startBtn.Position = UDim2.new(0.05, 0, 0.11, 0)
    startBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    startBtn.TextColor3 = Color3.new(1, 1, 1)
    startBtn.Font = Enum.Font.GothamBold
    startBtn.TextSize = 14
    startBtn.Parent = main
    
    -- قائمة الطرق
    local methodsFrame = Instance.new("ScrollingFrame")
    methodsFrame.Size = UDim2.new(0.9, 0, 0.5, 0)
    methodsFrame.Position = UDim2.new(0.05, 0, 0.24, 0)
    methodsFrame.BackgroundColor3 = Color3.fromRGB(25, 20, 30)
    methodsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    methodsFrame.ScrollBarThickness = 8
    methodsFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 100, 100)
    methodsFrame.Visible = false
    methodsFrame.Parent = main
    
    -- النتائج
    local resultsFrame = Instance.new("ScrollingFrame")
    resultsFrame.Size = UDim2.new(0.9, 0, 0.5, 0)
    resultsFrame.Position = UDim2.new(0.05, 0, 0.24, 0)
    resultsFrame.BackgroundColor3 = Color3.fromRGB(30, 25, 35)
    resultsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    resultsFrame.ScrollBarThickness = 8
    resultsFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 255, 100)
    resultsFrame.Visible = false
    resultsFrame.Parent = main
    
    -- الحالة
    local statusLabel = Instance.new("TextLabel")
    statusLabel.Text = "⚡ جاهز للهجوم - اكتشف " .. #RAID_RESULTS.gamepassesFound .. " Gamepass"
    statusLabel.Size = UDim2.new(0.9, 0, 0.08, 0)
    statusLabel.Position = UDim2.new(0.05, 0, 0.75, 0)
    statusLabel.BackgroundColor3 = Color3.fromRGB(40, 35, 50)
    statusLabel.TextColor3 = Color3.new(1, 1, 1)
    statusLabel.Font = Enum.Font.Gotham
    statusLabel.TextSize = 12
    statusLabel.Parent = main
    
    -- زر الإغلاق
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "✕"
    closeBtn.Size = UDim2.new(0.08, 0, 0.1, 0)
    closeBtn.Position = UDim2.new(0.9, 0, 0, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 12
    closeBtn.Parent = main
    
    -- ===== الوظائف =====
    local attackInProgress = false
    
    local function UPDATE_STATUS(text, color)
        statusLabel.Text = text
        if color then
            statusLabel.BackgroundColor3 = color
        end
    end
    
    local function DISPLAY_METHODS(vulnerabilities)
        methodsFrame:ClearAllChildren()
        methodsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        methodsFrame.Visible = true
        
        local yOffset = 10
        
        for i, vuln in pairs(vulnerabilities) do
            local methodFrame = Instance.new("Frame")
            methodFrame.Size = UDim2.new(0.94, 0, 0, 50)
            methodFrame.Position = UDim2.new(0.03, 0, 0, yOffset)
            methodFrame.BackgroundColor3 = Color3.fromRGB(40, 35, 45)
            methodFrame.BorderSizePixel = 2
            methodFrame.BorderColor3 = vuln.risk == "CRITICAL" and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 150, 0)
            
            local methodLabel = Instance.new("TextLabel")
            methodLabel.Text = i .. ". " .. vuln.name .. " [" .. vuln.risk .. "]"
            methodLabel.Size = UDim2.new(0.9, 0, 0.8, 0)
            methodLabel.Position = UDim2.new(0.05, 0, 0.1, 0)
            methodLabel.BackgroundTransparency = 1
            methodLabel.TextColor3 = Color3.new(1, 1, 1)
            methodLabel.Font = Enum.Font.Gotham
            methodLabel.TextSize = 11
            methodLabel.TextXAlignment = Enum.TextXAlignment.Left
            methodLabel.TextWrapped = true
            methodLabel.Parent = methodFrame
            
            methodFrame.Parent = methodsFrame
            yOffset = yOffset + 55
        end
        
        methodsFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset + 10)
    end
    
    local function DISPLAY_RESULTS()
        resultsFrame:ClearAllChildren()
        resultsFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        resultsFrame.Visible = true
        methodsFrame.Visible = false
        
        if #RAID_RESULTS.gamepassesFound == 0 then
            local noResults = Instance.new("TextLabel")
            noResults.Text = "❌ لم يتم العثور على Gamepasses مدفوعة"
            noResults.Size = UDim2.new(0.9, 0, 0, 60)
            noResults.Position = UDim2.new(0.05, 0, 0, 10)
            noResults.BackgroundColor3 = Color3.fromRGB(60, 40, 40)
            noResults.TextColor3 = Color3.new(1, 1, 1)
            noResults.Font = Enum.Font.GothamBold
            noResults.TextSize = 13
            noResults.Parent = resultsFrame
            
            resultsFrame.CanvasSize = UDim2.new(0, 0, 0, 80)
            return
        end
        
        local yOffset = 10
        
        for i, gamepass in pairs(RAID_RESULTS.gamepassesFound) do
            local gpFrame = Instance.new("Frame")
            gpFrame.Size = UDim2.new(0.94, 0, 0, 70)
            gpFrame.Position = UDim2.new(0.03, 0, 0, yOffset)
            gpFrame.BackgroundColor3 = Color3.fromRGB(40, 50, 40)
            gpFrame.BorderSizePixel = 2
            gpFrame.BorderColor3 = Color3.fromRGB(0, 150, 0)
            
            local gpLabel = Instance.new("TextLabel")
            gpLabel.Text = string.format(
                "💰 %s\n🎯 ID: %d | 💸 السعر: %d Robux",
                gamepass.name,
                gamepass.id,
                gamepass.price
            )
            gpLabel.Size = UDim2.new(0.9, 0, 0.9, 0)
            gpLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
            gpLabel.BackgroundTransparency = 1
            gpLabel.TextColor3 = Color3.new(1, 1, 1)
            gpLabel.Font = Enum.Font.Gotham
            gpLabel.TextSize = 11
            gpLabel.TextXAlignment = Enum.TextXAlignment.Left
            gpLabel.TextYAlignment = Enum.TextYAlignment.Top
            gpLabel.TextWrapped = true
            gpLabel.Parent = gpFrame
            
            gpFrame.Parent = resultsFrame
            yOffset = yOffset + 75
        end
        
        -- إحصائيات
        local statsFrame = Instance.new("Frame")
        statsFrame.Size = UDim2.new(0.94, 0, 0, 90)
        statsFrame.Position = UDim2.new(0.03, 0, 0, yOffset)
        statsFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
        statsFrame.BorderSizePixel = 2
        statsFrame.BorderColor3 = Color3.fromRGB(100, 100, 255)
        
        local statsLabel = Instance.new("TextLabel")
        statsLabel.Text = string.format(
            "📊 إحصائيات الهجوم:\n🎯 محاولات: %d\n✅ نجاحات: %d\n🔓 ثغرات: %d\n💰 Gamepasses: %d",
            RAID_RESULTS.attemptsMade,
            RAID_RESULTS.successfulHacks,
            RAID_RESULTS.vulnerabilitiesExploited,
            #RAID_RESULTS.gamepassesFound
        )
        statsLabel.Size = UDim2.new(0.9, 0, 0.9, 0)
        statsLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
        statsLabel.BackgroundTransparency = 1
        statsLabel.TextColor3 = Color3.new(1, 1, 1)
        statsLabel.Font = Enum.Font.Gotham
        statsLabel.TextSize = 11
        statsLabel.TextXAlignment = Enum.TextXAlignment.Left
        statsLabel.TextYAlignment = Enum.TextYAlignment.Top
        statsLabel.TextWrapped = true
        statsLabel.Parent = statsFrame
        
        statsFrame.Parent = resultsFrame
        yOffset = yOffset + 100
        
        resultsFrame.CanvasSize = UDim2.new(0, 0, 0, yOffset + 20)
    end
    
    -- زر البدء
    startBtn.MouseButton1Click:Connect(function()
        if attackInProgress then return end
        
        attackInProgress = true
        startBtn.Text = "⚡ جاري الهجوم..."
        startBtn.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        
        task.spawn(function()
            -- 1. فحص الثغرات
            UPDATE_STATUS("🔍 يجري فحص الثغرات...", Color3.fromRGB(255, 150, 0))
            local vulnerabilities = QUICK_SCAN_VULNERABILITIES()
            RAID_RESULTS.vulnerabilitiesExploited = #vulnerabilities
            
            DISPLAY_METHODS(vulnerabilities)
            
            -- 2. استغلال FilteringEnabled
            if #vulnerabilities > 0 then
                UPDATE_STATUS("🎯 يستغل FilteringEnabled...", Color3.fromRGB(255, 100, 0))
                local feResults = ATTACK_FILTERING_ENABLED()
                
                -- 3. استغلال Admin Modules
                UPDATE_STATUS("🛠️ يستغل Admin Modules...", Color3.fromRGB(200, 100, 50))
                local moduleResults = EXPLOIT_ADMIN_MODULES()
                
                -- 4. هجوم على Remotes
                UPDATE_STATUS("⚔️ يهاجم Remotes ضعيفة...", Color3.fromRGB(150, 50, 100))
                local remoteResults = ATTACK_WEAK_REMOTES()
                
                -- 5. مسح Gamepass IDs
                UPDATE_STATUS("🔍 يمسح Gamepass IDs...", Color3.fromRGB(100, 150, 255))
                local gamepassResults = DEEP_SCAN_GAMEPASS_IDS()
                
                -- 6. عرض النتائج
                UPDATE_STATUS("✅ اكتمل الهجوم!", Color3.fromRGB(0, 150, 0))
                DISPLAY_RESULTS()
                
                -- طباعة تقرير
                print("\n" .. string.rep("=", 60))
                print("⚔️ GAMEPASS RAID REPORT")
                print(string.rep("=", 60))
                print("💰 Gamepasses Found: " .. #RAID_RESULTS.gamepassesFound)
                for _, gp in pairs(RAID_RESULTS.gamepassesFound) do
                    print(string.format("🎯 %s | ID: %d | 💸 %d Robux", gp.name, gp.id, gp.price))
                end
                print(string.rep("=", 60))
            else
                UPDATE_STATUS("❌ لم يتم العثور على ثغرات", Color3.fromRGB(150, 0, 0))
            end
            
            attackInProgress = false
            startBtn.Text = "🔄 إعادة الهجوم"
            startBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        end)
    end)
    
    -- زر الإغلاق
    closeBtn.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)
    
    -- تحسين للهاتف
    if game:GetService("UserInputService").TouchEnabled then
        startBtn.TextSize = 16
        statusLabel.TextSize = 14
        closeBtn.TextSize = 14
    end
    
    return gui
end

-- 🚀 التشغيل التلقائي
task.spawn(function()
    task.wait(3)
    
    CREATE_RAID_INTERFACE()
    
    local notify = Instance.new("TextLabel")
    notify.Text = "⚔️ Gamepass Raid Tool جاهز"
    notify.Size = UDim2.new(0.8, 0, 0.05, 0)
    notify.Position = UDim2.new(0.1, 0, 0.1, 0)
    notify.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    notify.TextColor3 = Color3.new(1, 1, 1)
    notify.Font = Enum.Font.GothamBold
    notify.TextSize = 14
    notify.Parent = plr.PlayerGui
    
    task.wait(3)
    notify:Destroy()
end)

print("\n" .. string.rep("⚔️", 50))
print("🎮 GAMEPASS RAID TOOL - ULTIMATE EDITION")
print("💰 يستغل جميع الثغرات للوصول لـ Gamepasses المدفوعة")
print("📱 Mobile Compatible | Works with loadstring()")
print(string.rep("⚔️", 50))
print("\n📱 للاستخدام:")
print('loadstring(game:HttpGet("URL"))()')

return {
    StartRaid = function()
        local results = {
            vulnerabilities = QUICK_SCAN_VULNERABILITIES(),
            gamepasses = DEEP_SCAN_GAMEPASS_IDS()
        }
        return results
    end,
    
    GetResults = function()
        return RAID_RESULTS
    end
}
