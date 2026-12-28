local CoreURL = "https://raw.githubusercontent.com/gZE66/ObsidianUi-Mini/refs/heads/main/ObsidianUi%20Mini.lua"
local Mini = loadstring(game:HttpGet(CoreURL))()
local Library = Mini.Library
local GroupboxOne = Mini.Groupbox1
local GroupboxTwo = Mini.Groupbox2

Library:Notify({
    Title = "Obsidian Mini",
    Description = "整合演示版已加载：五个选项卡、超过四项自动滚动，切换按钮控制面板滑入和滑出。",
    Time = 4,
    Icon = "check-circle",
})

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

local CustomTab = Mini:AddTab({
    Name = "自定义分组示例",
    Icon = "layers",
    Title = "自定义分组框",
})

local CustomGroupbox = Mini:AddGroupbox(
    CustomTab,
    "自定义分组框标题",
    "sparkles"
)

CustomGroupbox:AddLabel("这个分组框由调用者自行创建")
CustomGroupbox:AddButton({
    Text = "自定义分组按钮",
    Func = function()
        Mini:Notify("自定义分组框按钮已触发", 3)
    end,
})

local AnotherCustomGroupbox = Mini:CreateGroupbox(
    "独立创建的分组框",
    "box"
)

Mini:AddGroupbox(CustomTab, AnotherCustomGroupbox)
AnotherCustomGroupbox:AddLabel("也可以先创建，再添加到指定选项卡")

local function CreateDemoGroupbox(Name, Icon)
    local Box = Mini.Tab:AddGroupbox({
        Side = 1,
        Name = Name,
        IconName = Icon,
        Visible = true,
        Collapsed = false,
        DisableCollapsing = false,
        PopOut = false,
    })
    Box.BoxHolder.Parent = Mini.Host
    Box:SetVisible(false)
    return Box
end

local GroupboxThree = CreateDemoGroupbox("分组框标题3", "package")
local GroupboxFour = CreateDemoGroupbox("分组框标题4", "settings")
local GroupboxFive = CreateDemoGroupbox("分组框标题5", "activity")
local GroupboxSix = CreateDemoGroupbox("界面主题与外观", "palette")

GroupboxThree:AddLabel("这是第三个选项卡的演示内容")
GroupboxThree:AddToggle("DemoThreeToggle", {
    Text = "第三页示例开关",
    Default = false,
    Callback = function(Value)
        print("DemoThreeToggle:", Value)
    end,
})

GroupboxFour:AddLabel("这是第四个选项卡的演示内容")
GroupboxFour:AddButton({
    Text = "第四页示例按钮",
    Func = function()
        Mini:Notify("第四页按钮已触发", 3)
    end,
})

GroupboxFive:AddLabel("这是第五个选项卡的演示内容")
GroupboxFive:AddSlider("DemoFiveSlider", {
    Text = "第五页示例滑块",
    Default = 35,
    Min = 0,
    Max = 100,
    Rounding = 0,
})

GroupboxSix:AddLabel("预设主题")
GroupboxSix:AddDropdown("MiniThemePreset", {
    Text = "选择预设主题",
    Values = { "Obsidian Purple", "Midnight Blue", "Emerald", "Rose", "Amber", "Light" },
    Default = "Obsidian Purple",
    Multi = false,
    Searchable = false,
    Callback = function(Value)
        Mini:ApplyTheme(Value)
    end,
})

GroupboxSix:AddDivider()
GroupboxSix:AddLabel("自定义主题颜色")
GroupboxSix:AddLabel("强调色"):AddColorPicker("MiniThemeAccent", {
    Default = Library.Scheme.AccentColor,
    Title = "强调色",
    Callback = function(Value)
        Mini:SetThemeColor("AccentColor", Value)
    end,
})
GroupboxSix:AddLabel("背景颜色"):AddColorPicker("MiniThemeBackground", {
    Default = Library.Scheme.BackgroundColor,
    Title = "背景颜色",
    Callback = function(Value)
        Mini:SetThemeColor("BackgroundColor", Value)
    end,
})
GroupboxSix:AddLabel("主面板颜色"):AddColorPicker("MiniThemeMain", {
    Default = Library.Scheme.MainColor,
    Title = "主面板颜色",
    Callback = function(Value)
        Mini:SetThemeColor("MainColor", Value)
    end,
})
GroupboxSix:AddLabel("边框颜色"):AddColorPicker("MiniThemeOutline", {
    Default = Library.Scheme.OutlineColor,
    Title = "边框颜色",
    Callback = function(Value)
        Mini:SetThemeColor("OutlineColor", Value)
    end,
})
GroupboxSix:AddLabel("文字颜色"):AddColorPicker("MiniThemeFont", {
    Default = Library.Scheme.FontColor,
    Title = "文字颜色",
    Callback = function(Value)
        Mini:SetThemeColor("FontColor", Value)
    end,
})
GroupboxSix:AddLabel("警告颜色"):AddColorPicker("MiniThemeRed", {
    Default = Library.Scheme.RedColor,
    Title = "警告颜色",
    Callback = function(Value)
        Mini:SetThemeColor("RedColor", Value)
    end,
})
GroupboxSix:AddLabel("危险操作颜色"):AddColorPicker("MiniThemeDestructive", {
    Default = Library.Scheme.DestructiveColor,
    Title = "危险操作颜色",
    Callback = function(Value)
        Mini:SetThemeColor("DestructiveColor", Value)
    end,
})
GroupboxSix:AddLabel("深色元素颜色"):AddColorPicker("MiniThemeDark", {
    Default = Library.Scheme.DarkColor,
    Title = "深色元素颜色",
    Callback = function(Value)
        Mini:SetThemeColor("DarkColor", Value)
    end,
})
GroupboxSix:AddLabel("浅色元素颜色"):AddColorPicker("MiniThemeWhite", {
    Default = Library.Scheme.WhiteColor,
    Title = "浅色元素颜色",
    Callback = function(Value)
        Mini:SetThemeColor("WhiteColor", Value)
    end,
})
GroupboxSix:AddDivider()
GroupboxSix:AddButton({
    Text = "恢复 Obsidian Purple",
    Func = function()
        Mini:ApplyTheme("Obsidian Purple")
    end,
})
Mini:AddTab({
    Name = "基础功能",
    Title = "基础功能分组",
    Icon = "layout-dashboard",
    Groupbox = GroupboxOne,
    Tooltip = "显示第一个分组框",
})

Mini:AddTab({
    Name = "更多设置与高级选项",
    GroupboxTitle = "高级设置分组",
    Icon = "sliders-horizontal",
    Groupbox = GroupboxTwo,
    Tooltip = "显示第二个分组框",
})

Mini:AddTab({
    Name = "物品与背包管理",
    Icon = "package",
    Groupbox = GroupboxThree,
})

Mini:AddTab({
    Name = "界面与系统设置",
    Icon = "settings",
    Groupbox = GroupboxFour,
})

Mini:AddTab({
    Name = "性能与高级功能",
    Icon = "activity",
    Groupbox = GroupboxFive,
})

Mini:AddTab({
    Name = "UI配置",
    Title = "界面主题与外观",
    Icon = "palette",
    Groupbox = GroupboxSix,
    Tooltip = "调整预设主题和自定义颜色",
})

task.defer(function()
    if not MiniDestroyed then
        RefreshMiniRailSize()
        if MiniActiveTab then
            UpdateMiniSelectionIndicator(MiniActiveTab, false)
        end
    end
end)

Mini.Groupbox3 = GroupboxThree
Mini.Groupbox4 = GroupboxFour
Mini.Groupbox5 = GroupboxFive
Mini.Groupbox6 = GroupboxSix

getgenv().ObsidianMiniExample = {
    Mini = Mini,
    Library = Library,
    Groupbox1 = GroupboxOne,
    Groupbox2 = GroupboxTwo,
    Groupbox3 = GroupboxThree,
    Groupbox4 = GroupboxFour,
    Groupbox5 = GroupboxFive,
    Groupbox6 = GroupboxSix,
    Tabs = Mini.Tabs,
    SetActiveTab = function(Name)
        return Mini:SetActiveTab(Name)
    end,
    Destroy = function()
        Mini:Destroy()
    end,
}

local GroupboxFourExtra = CreateDemoGroupbox("常规设置", "sliders-horizontal")
local GroupboxFourAdvanced = CreateDemoGroupbox("高级设置", "settings")

GroupboxFourExtra:AddLabel("这是同一选项卡中的第一个附加分组框")
GroupboxFourExtra:AddToggle("GeneralSettingsToggle", {
    Text = "常规设置示例",
    Default = true,
})

GroupboxFourAdvanced:AddLabel("这是同一选项卡中的第二个附加分组框")
GroupboxFourAdvanced:AddSlider("AdvancedSettingsSlider", {
    Text = "高级设置示例",
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 0,
})

Mini:AddGroupbox("界面与系统设置", GroupboxFourExtra)
Mini:AddGroupbox("界面与系统设置", GroupboxFourAdvanced)

local UserGroupbox = Mini:AddGroupbox("界面与系统设置", "我的自定义分组框", "folder-cog")
UserGroupbox:AddLabel("这是通过公开 API 创建的自定义分组框")
UserGroupbox:AddToggle("UserCreatedGroupToggle", {
    Text = "自定义功能开关",
    Default = false,
})

local UserAdvancedGroupbox = Mini:CreateGroupbox({
    Title = "自定义高级选项",
    Icon = "wand-sparkles",
})
Mini:AddGroupbox("界面与系统设置", UserAdvancedGroupbox)
UserAdvancedGroupbox:AddSlider("UserCreatedGroupSlider", {
    Text = "自定义数值",
    Default = 35,
    Min = 0,
    Max = 100,
    Rounding = 0,
})

return Mini
