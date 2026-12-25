local UI_URL = "https://raw.githubusercontent.com/gZE66/ObsidianUi-Mini/refs/heads/main/ObsidianUi%20Mini.lua"

local function LoadMiniUI()
    local Source = game:HttpGet(UI_URL)
    local Chunk, CompileError = loadstring(Source)

    if not Chunk then
        error("Obsidian Mini UI 编译失败: " .. tostring(CompileError))
    end

    local Mini = Chunk()

    if not Mini then
        error("Obsidian Mini UI 没有返回实例")
    end

    return Mini
end

local Mini = LoadMiniUI()
local Library = Mini.Library
local GroupboxOne = Mini.Groupbox1
local GroupboxTwo = Mini.Groupbox2

GroupboxOne:AddToggle("ExampleToggle", {
    Text = "功能开关",
    Tooltip = "原版 Obsidian Toggle",
    Default = true,
    Callback = function(Value)
        print("ExampleToggle:", Value)
    end,
}):AddColorPicker("ExampleToggleColor", {
    Default = Color3.fromRGB(125, 85, 255),
    Title = "开关颜色",
    Callback = function(Value)
        print("ExampleToggleColor:", Value)
    end,
})

GroupboxOne:AddCheckbox("ExampleCheckbox", {
    Text = "复选框",
    Default = false,
    Callback = function(Value)
        print("ExampleCheckbox:", Value)
    end,
})

local MainButton = GroupboxOne:AddButton({
    Text = "主按钮",
    Tooltip = "原版 Obsidian Button",
    Func = function()
        Mini:Notify({
            Title = "示例",
            Description = "主按钮已触发",
            Time = 3,
            Icon = "check-circle",
        })
    end,
})

MainButton:AddButton({
    Text = "子按钮",
    Func = function()
        Mini:Notify({
            Title = "示例",
            Description = "子按钮已触发",
            Time = 3,
            Icon = "corner-down-right",
        })
    end,
})

GroupboxOne:AddInput("ExampleInput", {
    Text = "输入框",
    Default = "",
    Placeholder = "请输入内容",
    Numeric = false,
    Finished = false,
    ClearTextOnFocus = false,
    Callback = function(Value)
        print("ExampleInput:", Value)
    end,
})

GroupboxOne:AddSlider("ExampleSlider", {
    Text = "滑块",
    Default = 75,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Suffix = "%",
    Callback = function(Value)
        print("ExampleSlider:", Value)
    end,
})

GroupboxOne:AddDivider()
GroupboxOne:AddLabel("以上控件由示例脚本创建")

GroupboxTwo:AddDropdown("ExampleDropdown", {
    Text = "下拉菜单",
    Values = { "选项一", "选项二", "选项三" },
    Default = 1,
    Multi = false,
    Searchable = false,
    Callback = function(Value)
        print("ExampleDropdown:", Value)
    end,
})

GroupboxTwo:AddDropdown("ExampleSearchDropdown", {
    Text = "可搜索下拉菜单",
    Values = { "苹果", "香蕉", "橙子", "葡萄", "西瓜" },
    Default = 1,
    Multi = false,
    Searchable = true,
    Callback = function(Value)
        print("ExampleSearchDropdown:", Value)
    end,
})

GroupboxTwo:AddDropdown("ExampleMultiDropdown", {
    Text = "多选下拉菜单",
    Values = { "项目 A", "项目 B", "项目 C", "项目 D" },
    Default = { "项目 A" },
    Multi = true,
    Searchable = true,
    Callback = function(Value)
        print("ExampleMultiDropdown:", Value)
    end,
})

GroupboxTwo:AddLabel("颜色选择器"):AddColorPicker("ExampleColorPicker", {
    Default = Color3.fromRGB(125, 85, 255),
    Title = "选择颜色",
    Transparency = 0,
    Callback = function(Value)
        print("ExampleColorPicker:", Value)
    end,
})

GroupboxTwo:AddLabel("按键绑定"):AddKeyPicker("ExampleKeyPicker", {
    Default = "F",
    Mode = "Toggle",
    Text = "测试按键",
    NoUI = false,
    Callback = function(Value)
        print("ExampleKeyPicker:", Value)
    end,
})

local ExampleTabbox = GroupboxTwo:AddTabbox({
    Side = 1,
    Name = "示例 Tabbox",
})

local TabOne = ExampleTabbox:AddTab("子页一")
local TabTwo = ExampleTabbox:AddTab("子页二")

TabOne:AddToggle("ExampleTabToggle", {
    Text = "Tabbox 内开关",
    Default = false,
})

TabOne:AddButton({
    Text = "Tabbox 内按钮",
    Func = function()
        Mini:Notify("Tabbox 按钮已触发", 3)
    end,
})

TabTwo:AddSlider("ExampleTabSlider", {
    Text = "Tabbox 滑块",
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 0,
})

GroupboxTwo:AddDivider()

GroupboxTwo:AddButton({
    Text = "隐藏分组框",
    Func = function()
        Mini:SetVisible(false)
    end,
})

GroupboxTwo:AddButton({
    Text = "显示分组框",
    Func = function()
        Mini:SetVisible(true)
    end,
})

GroupboxTwo:AddButton({
    Text = "销毁整个 UI",
    Tooltip = "销毁 UI 并清理原版 Obsidian 资源",
    Func = function()
        Mini:Destroy()
    end,
})

getgenv().ObsidianMiniExample = {
    Mini = Mini,
    Library = Library,
    Groupbox1 = GroupboxOne,
    Groupbox2 = GroupboxTwo,
    Destroy = function()
        Mini:Destroy()
    end,
}

