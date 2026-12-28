# Obsidian Mini

<p align="center">
  <strong>Obsidian Mini</strong><br>
  A compact, tab-based UI framework built around the Obsidian UI library.
</p>

<p align="center">
  <a href="#english">English</a> · <a href="#简体中文">简体中文</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Language-Luau-blue" alt="Language: Luau">
  <img src="https://img.shields.io/badge/Platform-Roblox-red" alt="Platform: Roblox">
  <img src="https://img.shields.io/badge/UI-Obsidian-purple" alt="UI: Obsidian">
</p>

---

## English

Obsidian Mini is a compact UI layer built on the Obsidian UI library. It
provides an icon-based tab rail, animated groupbox switching, theme
controls, and APIs for creating tabs with one or more independently
named groupboxes.

### Preview

![Obsidian Mini preview](assets/preview.jpg)
![Obsidian Mini preview](assets/preview2.jpg)

### Features

- Compact layout with an icon-only tab rail.
- Animated content transitions when switching tabs.
- Groupboxes can be assigned to tabs; a tab can contain multiple groupboxes.
- Runtime APIs for creating, adding, and removing groupboxes.
- Built-in theme presets and custom theme color controls.
- Obsidian-based controls, including toggles, checkboxes, buttons, inputs,
  sliders, dropdowns, color pickers, key pickers, and tabboxes.
- Notification support through the Obsidian library.
- Separate core and example/call files.

### Project files

| File | Description |
| --- | --- |
| `Obsidian_Mini_Core.lua` | UI core, Mini framework, animations, theme APIs, and groupbox management. |
| `Obsidian_Mini_Call.lua` | Example script showing how to load the core and create controls, tabs, and groupboxes. |

### Installation

1. Upload `Obsidian_Mini_Core.lua` to a location that provides a raw file URL.
2. Copy the raw URL of the uploaded core file.
3. Open `Obsidian_Mini_Call.lua`.
4. Replace the `CoreURL` value at the top of the call file with your raw URL.
5. Run the call file in an environment that supports the Roblox APIs used by the project.

```lua
local CoreURL = "YOUR_RAW_CORE_URL"
local Mini = loadstring(game:HttpGet(CoreURL))()
local Library = Mini.Library
```

The call file is an example. You can remove the demo controls and add your own.

### Quick start

#### Create a tab with a groupbox

```lua
local MainGroup = Mini:CreateGroupbox("Main Settings", "settings")

local MainTab = Mini:AddTab({
    Name = "Main",
    Title = "Main Settings",
    Icon = "layout-dashboard",
    Groupbox = MainGroup,
    Tooltip = "Main controls",
})

MainGroup:AddToggle("ExampleToggle", {
    Text = "Enable feature",
    Default = false,
    Callback = function(value)
        print("Enabled:", value)
    end,
})
```

#### Add multiple groupboxes to one tab

```lua
local SettingsTab = Mini:AddTab({
    Name = "Settings",
    Title = "Settings",
    Icon = "sliders-horizontal",
})

local GeneralGroup = Mini:CreateGroupbox("General", "sliders-horizontal")
local AdvancedGroup = Mini:CreateGroupbox("Advanced", "settings")

Mini:AddGroupbox(SettingsTab, GeneralGroup)
Mini:AddGroupbox(SettingsTab, AdvancedGroup)

GeneralGroup:AddToggle("GeneralToggle", {
    Text = "General option",
    Default = true,
})

AdvancedGroup:AddSlider("AdvancedValue", {
    Text = "Advanced value",
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 0,
})
```

#### Create custom tabs and groupboxes

Callers can define tab names, icons, groupbox titles, and groupbox icons
themselves. Icon names use the Lucide icon set supported by Obsidian.

```lua
local CustomTab = Mini:AddTab({
    Name = "CustomPage",
    Icon = "layers",
    Title = "Custom Page Content",
})

local CustomGroupbox = Mini:AddGroupbox(
    CustomTab,
    "My Groupbox Title",
    "sparkles"
)

CustomGroupbox:AddLabel("This groupbox was created by the caller")
CustomGroupbox:AddButton({
    Text = "Test button",
    Func = function()
        Mini:Notify("Button clicked", 3)
    end,
})
```

You can also create a groupbox object first and attach it to a tab later:

```lua
local ExtraGroupbox = Mini:CreateGroupbox(
    "Extra Groupbox Title",
    "box"
)

Mini:AddGroupbox(CustomTab, ExtraGroupbox)
ExtraGroupbox:AddLabel("Created independently, attached later")
```

`Mini:AddGroupbox(TabOrName, "Groupbox Title", "Icon Name")` creates and
attaches a groupbox. `Mini:CreateGroupbox("Title", "Icon")` only creates
the object; attach it afterwards with `Mini:AddGroupbox(...)`.

The second argument to `Mini:AddGroupbox` can be a groupbox name. The
third argument sets its icon. The name is used as the displayed groupbox
title. `Mini:CreateGroupbox` also accepts a table with `Name` or `Title`
and `Icon` or `IconName`.

### Main API

| API | Description |
| --- | --- |
| `Mini:AddTab(info)` | Creates a tab. `info` supports `Name`, `Title`, `Icon`, `Tooltip`, `Groupbox`, and `Groupboxes`. |
| `Mini:CreateGroupbox(name, iconName)` | Creates a groupbox using the Mini host. |
| `Mini:AddGroupbox(tabOrName, groupboxOrName, iconName)` | Adds an existing groupbox, or creates and adds one by name. |
| `Mini:RemoveGroupbox(tabOrName, groupbox)` | Removes a groupbox from a tab. |
| `Mini:SetActiveTab(tabOrName)` | Switches to a tab by its entry or name. |
| `Mini:SetTabTitle(tabOrName, title)` | Changes a tab's displayed title. |
| `Mini:SetVisible(visible)` | Shows or hides the Mini panel. |
| `Mini:ApplyTheme(themeName)` | Applies a built-in theme preset. |
| `Mini:SetThemeColor(colorKey, color)` | Updates a theme color. |
| `Mini:GetTheme()` | Returns the current theme data. |
| `Mini:GetThemePresets()` | Returns available theme presets. |
| `Mini:Notify(info, ...)` | Displays a notification. |
| `Mini:Destroy()` | Destroys the Mini UI and unloads its Obsidian resources. |

#### Tab configuration

```lua
Mini:AddTab({
    Name = "UniqueTabName",
    Title = "Displayed Group Title",
    Icon = "settings",
    Tooltip = "Optional tooltip",
    Groupbox = ExistingGroupbox,
    Groupboxes = {
        AnotherGroupbox,
        ThirdGroupbox,
    },
})
```

`Name` must be unique. `Groupbox` is optional. Use `Groupboxes` when you
want to attach multiple existing groupboxes at creation time.

### Built-in controls

Groupboxes use the Obsidian control API. Examples include:

```lua
Group:AddToggle("ToggleId", {
    Text = "Toggle",
    Default = false,
    Callback = function(value) end,
})

Group:AddDropdown("DropdownId", {
    Text = "Choose an option",
    Values = { "First", "Second", "Third" },
    Default = 1,
    Multi = false,
    Searchable = true,
    Callback = function(value) end,
})

Group:AddColorPicker("ColorId", {
    Default = Color3.fromRGB(125, 85, 255),
    Title = "Accent color",
    Callback = function(value) end,
})
```

Other available control methods are demonstrated in `Obsidian_Mini_Call.lua`.

#### Color picker interaction

The color picker uses a confirm-style commit: clicking swatches, sliders,
or other UI regions does not auto-close the menu or commit a final value.
The value is committed and the menu closes only when **Confirm** is
clicked. Clicking **Cancel** restores the last committed color from
before the menu was opened and closes the menu. Switching to another
view or clicking outside the panel does not auto-collapse the color menu
like a regular dropdown.

### Notes

- Keep the core file hosted at a stable raw URL if the call script loads it remotely.
- Icon names are passed to the Obsidian icon system; use icon names supported by the installed Obsidian version.
- The examples are intended as starting points. Add unique IDs to controls to avoid collisions.
- This repository contains Luau source. Test changes in the target Roblox environment.

### License

This project is based on Obsidian by deividcomsono.

The original Obsidian code is licensed under the MIT License.
Modifications and additional components are maintained by GaoLaoBa.

See the [LICENSE](LICENSE) file for details.

---

## 简体中文

Obsidian Mini 是一个基于 Obsidian UI 库构建的紧凑型界面框架，提供图标选项卡、分组框切换动画、主题配置，以及创建多个选项卡和多个独立分组框的 API。

### 演示预览

![Obsidian Mini 演示预览](assets/preview.jpg)

### 功能特性

- 紧凑式界面布局，左侧为仅显示图标的选项卡栏。
- 切换选项卡时带有内容过渡动画。
- 支持为选项卡分配分组框，一个选项卡可以包含多个分组框。
- 提供运行时创建、添加和移除分组框的 API。
- 内置主题预设和自定义主题颜色控件。
- 支持 Obsidian 原生控件，包括开关、复选框、按钮、输入框、滑块、下拉菜单、颜色选择器、按键绑定和 Tabbox。
- 支持通过 Obsidian 库显示通知。
- UI 核心与调用示例分离。

### 项目文件

| 文件 | 说明 |
| --- | --- |
| `Obsidian_Mini_Core.lua` | UI 核心、Mini 框架、动画、主题 API 和分组框管理。 |
| `Obsidian_Mini_Call.lua` | 调用示例，演示如何加载核心、创建控件、选项卡和分组框。 |

### 安装

1. 将 `Obsidian_Mini_Core.lua` 上传到能够提供 Raw 文件链接的平台。
2. 复制核心文件的 Raw 地址。
3. 打开 `Obsidian_Mini_Call.lua`。
4. 将调用文件顶部的 `CoreURL` 替换为核心文件的 Raw 地址。
5. 在支持项目所使用 Roblox API 的环境中运行调用文件。

```lua
local CoreURL = "替换为核心文件的Raw地址"
local Mini = loadstring(game:HttpGet(CoreURL))()
local Library = Mini.Library
```

调用文件仅作为示例，你可以删除演示控件并添加自己的功能。

### 快速开始

#### 创建带有分组框的选项卡

```lua
local MainGroup = Mini:CreateGroupbox("主要设置", "settings")

local MainTab = Mini:AddTab({
    Name = "主要",
    Title = "主要设置",
    Icon = "layout-dashboard",
    Groupbox = MainGroup,
    Tooltip = "主要功能",
})

MainGroup:AddToggle("ExampleToggle", {
    Text = "启用功能",
    Default = false,
    Callback = function(value)
        print("功能状态:", value)
    end,
})
```

#### 在同一个选项卡中添加多个分组框

```lua
local SettingsTab = Mini:AddTab({
    Name = "设置",
    Title = "设置",
    Icon = "sliders-horizontal",
})

local GeneralGroup = Mini:CreateGroupbox("常规设置", "sliders-horizontal")
local AdvancedGroup = Mini:CreateGroupbox("高级设置", "settings")

Mini:AddGroupbox(SettingsTab, GeneralGroup)
Mini:AddGroupbox(SettingsTab, AdvancedGroup)

GeneralGroup:AddToggle("GeneralToggle", {
    Text = "常规选项",
    Default = true,
})

AdvancedGroup:AddSlider("AdvancedValue", {
    Text = "高级数值",
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 0,
})
```

#### 自定义创建选项卡与分组框

调用者可以自行定义选项卡名称、图标、分组框标题和分组框图标。图标名称使用 Obsidian 支持的 Lucide 图标名称。

```lua
local CustomTab = Mini:AddTab({
    Name = "自定义页面",
    Icon = "layers",
    Title = "自定义页面内容",
})

local CustomGroupbox = Mini:AddGroupbox(
    CustomTab,
    "我的分组框标题",
    "sparkles"
)

CustomGroupbox:AddLabel("这是由调用者创建的分组框")
CustomGroupbox:AddButton({
    Text = "测试按钮",
    Func = function()
        Mini:Notify("按钮已触发", 3)
    end,
})
```

也支持先创建分组框对象，再将其挂载到选项卡：

```lua
local ExtraGroupbox = Mini:CreateGroupbox(
    "额外分组框标题",
    "box"
)

Mini:AddGroupbox(CustomTab, ExtraGroupbox)
ExtraGroupbox:AddLabel("独立创建后再挂载")
```

`Mini:AddGroupbox(TabOrName, "分组框标题", "图标名称")` 会创建并挂载分组框；`Mini:CreateGroupbox("标题", "图标")` 只负责创建对象，之后通过 `Mini:AddGroupbox(...)` 挂载。

`Mini:AddGroupbox` 的第二个参数可以直接传入分组框名称，第三个参数用于设置图标。分组框名称就是界面中显示的标题。`Mini:CreateGroupbox` 也支持传入包含 `Name` 或 `Title`，以及 `Icon` 或 `IconName` 的配置表。

### 主要 API

| API | 说明 |
| --- | --- |
| `Mini:AddTab(info)` | 创建选项卡。`info` 支持 `Name`、`Title`、`Icon`、`Tooltip`、`Groupbox` 和 `Groupboxes`。 |
| `Mini:CreateGroupbox(name, iconName)` | 在 Mini 容器中创建分组框。 |
| `Mini:AddGroupbox(tabOrName, groupboxOrName, iconName)` | 添加已有分组框，也可以通过名称创建并添加分组框。 |
| `Mini:RemoveGroupbox(tabOrName, groupbox)` | 从选项卡中移除分组框。 |
| `Mini:SetActiveTab(tabOrName)` | 通过选项卡对象或名称切换选项卡。 |
| `Mini:SetTabTitle(tabOrName, title)` | 修改选项卡显示标题。 |
| `Mini:SetVisible(visible)` | 显示或隐藏 Mini 面板。 |
| `Mini:ApplyTheme(themeName)` | 应用内置主题预设。 |
| `Mini:SetThemeColor(colorKey, color)` | 修改主题颜色。 |
| `Mini:GetTheme()` | 获取当前主题数据。 |
| `Mini:GetThemePresets()` | 获取可用主题预设。 |
| `Mini:Notify(info, ...)` | 显示通知。 |
| `Mini:Destroy()` | 销毁 Mini UI 并卸载 Obsidian 资源。 |

#### 选项卡配置

```lua
Mini:AddTab({
    Name = "唯一选项卡名称",
    Title = "显示的分组标题",
    Icon = "settings",
    Tooltip = "可选提示文字",
    Groupbox = ExistingGroupbox,
    Groupboxes = {
        AnotherGroupbox,
        ThirdGroupbox,
    },
})
```

`Name` 必须唯一。`Groupbox` 为可选项。如果需要在创建选项卡时一次性附加多个已有分组框，可以使用 `Groupboxes`。

### 内置控件

分组框使用 Obsidian 控件 API，例如：

```lua
Group:AddToggle("ToggleId", {
    Text = "开关",
    Default = false,
    Callback = function(value) end,
})

Group:AddDropdown("DropdownId", {
    Text = "选择一个选项",
    Values = { "选项一", "选项二", "选项三" },
    Default = 1,
    Multi = false,
    Searchable = true,
    Callback = function(value) end,
})

Group:AddColorPicker("ColorId", {
    Default = Color3.fromRGB(125, 85, 255),
    Title = "强调色",
    Callback = function(value) end,
})
```

其他控件的调用方式可以参考 `Obsidian_Mini_Call.lua`。

#### 颜色选择器交互

颜色选择器采用确认式提交：点击色板、滑条或其他 UI 区域不会自动关闭菜单，也不会提前提交最终值。点击“确认”才会提交并关闭；点击“取消”会恢复打开菜单前已提交的颜色并关闭。切换到其他界面或点击面板外部区域不会把颜色菜单当作普通下拉框自动收起。

### 注意事项

- 如果调用脚本通过网络加载核心文件，请确保核心文件的 Raw 地址长期有效。
- 图标名称会传递给 Obsidian 图标系统，请使用当前 Obsidian 版本支持的图标名称。
- 示例代码仅用于演示。请为控件设置不同的 ID，避免发生 ID 冲突。
- 本项目使用 Luau 编写，修改后请在目标 Roblox 环境中测试。

### 许可证

本项目基于 deividcomsono 的 Obsidian 项目。

原 Obsidian 代码采用 MIT 许可证授权。
本项目的修改与新增组件由 GaoLaoBa 维护。

详见 [LICENSE](LICENSE) 文件。