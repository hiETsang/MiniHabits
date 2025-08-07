# MiniHabits 项目结构说明

## 📁 文件夹组织

### App/
应用程序入口点
- `MiniHabitsApp.swift` - 应用主入口，包含 SwiftData ModelContainer 配置

### Models/
数据层文件
- `Habit.swift` - 核心数据模型：Habit 和 HabitCompletion
- `HabitStore.swift` - 数据访问层，提供 CRUD 操作

### Views/
用户界面层，按功能模块分组
- `ContentView.swift` - 主 TabView 容器
- **Home/** - 首页相关视图
  - `HomeView.swift` - 习惯管理主页面
  - `AddHabitView.swift` - 新建/编辑习惯表单
- **Statistics/** - 统计页面
  - `StatisticsView.swift` - 数据可视化和进度展示
- **Settings/** - 设置页面
  - `SettingsView.swift` - 用户设置和应用信息
- **Focus/** - 专注功能
  - `FocusTimerView.swift` - 专注倒计时界面

### Components/
可重用组件和设计系统
- `DesignSystem.swift` - 统一的颜色、字体、间距定义
- `Components.swift` - 可重用的 UI 组件（卡片、按钮、指示器等）

### Assets.xcassets/
应用资源文件
- 应用图标、颜色资源等

## 🎯 设计原则

1. **模块化**: 按功能将视图分组到独立文件夹
2. **可重用性**: 组件和设计系统统一管理
3. **清晰职责**: 每个文件夹都有明确的职责范围
4. **易于维护**: 结构清晰，便于后续功能扩展

## 🔧 开发指南

- 新增习惯管理功能 → `Views/Home/`
- 新增统计功能 → `Views/Statistics/`
- 新增设置功能 → `Views/Settings/`
- 新增可重用组件 → `Components/`
- 数据模型修改 → `Models/`
