-- 住宅大屠杀 英文脚本中文翻译器
-- 和主脚本一起执行即可

local Translations = {
    -- 通用功能
    ["God Mode"] = "无敌模式",
    ["Godmode"] = "无敌模式",
    ["Infinite Stamina"] = "无限体力",
    ["Inf Stamina"] = "无限体力",
    ["Infinite Oxygen"] = "无限氧气",
    ["Inf Oxygen"] = "无限氧气",
    ["Inf O2"] = "无限氧气",
    ["Infinite Flashlight"] = "无限手电筒电量",
    ["Fullbright"] = "全亮",
    ["Full Bright"] = "全亮",
    ["Noclip"] = "穿墙",
    ["No Clip"] = "穿墙",
    ["Speed Hack"] = "加速",
    ["Speed"] = "速度",
    ["ESP"] = "透视",
    ["Player ESP"] = "玩家透视",
    ["Larry ESP"] = "Larry透视",
    ["Mutant ESP"] = "变异体透视",
    ["Stalker ESP"] = "潜行者透视",
    ["Zombie ESP"] = "僵尸透视",
    ["Item ESP"] = "物品透视",
    ["Teleport"] = "传送",
    ["Teleports"] = "传送",
    ["Auto Farm"] = "自动挂机",
    ["AutoFarm"] = "自动挂机",
    ["Auto Win"] = "自动通关",
    ["Anti Kick"] = "防踢",
    ["Kill Aura"] = "杀戮光环",
    
    -- 常见标签页
    ["Main"] = "主要",
    ["Visuals"] = "视觉",
    ["Player"] = "玩家",
    ["Character"] = "角色",
    ["Misc"] = "杂项",
    ["Settings"] = "设置",
    ["Teleports"] = "传送",
    ["ESP"] = "透视",
    ["Auto"] = "自动",
    ["Camera"] = "镜头",
    
    -- 住宅大屠杀专用
    ["Larry"] = "Larry",
    ["Mutant"] = "变异体",
    ["Stalker"] = "潜行者",
    ["Generator"] = "发电机",
    ["Fuse Box"] = "保险丝盒",
    ["Safe Spot"] = "安全点",
    ["House"] = "房子",
    ["Night 1"] = "第一晚",
    ["Night 2"] = "第二晚",
    ["Night 3"] = "第三晚",
    ["Mansion Incident"] = "大宅事件",
    ["Bunker"] = "地堡",
    ["Infinity Danger"] = "无限危险值",
    ["Disable Temperature"] = "关闭温度",
    ["Anti Cold"] = "防寒冷",
    ["Collect All Items"] = "收集全部物品",
    ["Auto Repair"] = "自动修理",
    ["Wires Auto Repair"] = "自动修电线",
    ["Fuse Box Auto Repair"] = "自动修保险丝",
    ["Kid Detector"] = "小孩检测",
    ["Notifications"] = "通知",
    
    -- 其他常见
    ["Enable"] = "开启",
    ["Disable"] = "关闭",
    ["Toggle"] = "开关",
    ["On"] = "开",
    ["Off"] = "关",
    ["Save"] = "保存",
    ["Load"] = "加载",
    ["Reset"] = "重置",
    ["Close"] = "关闭",
    ["Minimize"] = "最小化",
}

-- 翻译函数
local function TranslateText(text)
    if not text or typeof(text) \~= "string" then return text end
    
    -- 精确匹配
    if Translations[text] then
        return Translations[text]
    end
    
    -- 模糊匹配（包含关键词）
    for eng, chi in pairs(Translations) do
        if string.find(string.lower(text), string.lower(eng)) then
            return string.gsub(text, eng, chi)
        end
    end
    
    return text
end

-- 持续扫描并翻译UI
local function TranslateUI()
    for _, gui in pairs(game:GetService("CoreGui"):GetDescendants()) do
        if gui:IsA("TextLabel") or gui:IsA("TextButton") or gui:IsA("TextBox") then
            local success, result = pcall(function()
                local original = gui.Text
                local translated = TranslateText(original)
                if translated \~= original then
                    gui.Text = translated
                end
            end)
        end
    end
    
    -- 也扫描PlayerGui（有些脚本放这里）
    local player = game:GetService("Players").LocalPlayer
    if player and player:FindFirstChild("PlayerGui") then
        for _, gui in pairs(player.PlayerGui:GetDescendants()) do
            if gui:IsA("TextLabel") or gui:IsA("TextButton") or gui:IsA("TextBox") then
                pcall(function()
                    local original = gui.Text
                    local translated = TranslateText(original)
                    if translated \~= original then
                        gui.Text = translated
                    end
                end)
            end
        end
    end
end

-- 循环执行翻译
task.spawn(function()
    while true do
        pcall(TranslateUI)
        task.wait(1) -- 每秒扫描一次
    end
end)

print("✅ 中文翻译脚本已加载！正在自动翻译英文界面...")
