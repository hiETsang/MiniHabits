# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述
MiniHabits 是一款基于《微习惯》理论的极简习惯养成 iOS 应用，使用 SwiftUI + SwiftData 架构构建。

## 构建和开发命令
- **构建项目**: 在 Xcode 中打开 `MiniHabits.xcodeproj` 并使用 Cmd+B 构建
- **运行应用**: 在 Xcode 中使用 Cmd+R 运行，或在模拟器中运行
- **清理构建**: 在 Xcode 中使用 Shift+Cmd+K 清理构建文件夹

## 核心架构

### 项目结构
```
MiniHabits/
├── App/
│   └── MiniHabitsApp.swift          # 应用入口，ModelContainer 配置
├── Models/
│   ├── Habit.swift                  # 核心数据模型，包含 Habit 和 HabitCompletion
│   └── HabitStore.swift            # 数据访问层，CRUD 操作管理
├── Views/
│   ├── ContentView.swift           # 主 TabView 容器
│   ├── Home/
│   │   ├── HomeView.swift          # 首页，习惯管理
│   │   └── AddHabitView.swift      # 新建/编辑习惯表单
│   ├── Statistics/
│   │   └── StatisticsView.swift    # 统计页面，数据可视化
│   ├── Settings/
│   │   └── SettingsView.swift      # 设置页面，用户偏好
│   └── Focus/
│       └── FocusTimerView.swift    # 专注倒计时界面
├── Components/
│   ├── DesignSystem.swift          # 统一设计系统（颜色、字体、间距）
│   └── Components.swift            # 可重用 UI 组件库
└── Assets.xcassets/                # 应用资源文件
```

### 架构特点
- **清晰分层**: 按功能模块组织文件，便于维护和扩展
- **MVVM 模式**: 使用 SwiftUI 数据绑定和 ObservableObject 状态管理
- **组件化设计**: 统一的设计系统和可重用组件
- **SwiftData 集成**: 现代化的数据持久化解决方案

## 关键设计原则
- **微习惯理论**: 每个用户最多创建 4 个习惯，专注小目标完成
- **专注倒计时**: 核心功能是通过倒计时帮助用户启动习惯行动
- **视觉化反馈**: 使用渐变卡片、状态指示器和进度环提供即时反馈
- **极简界面**: 减少认知负担，专注核心功能体验

## 数据模型关系
- `Habit` 一对多关联 `HabitCompletion`
- 通过日期查询每日完成状态和统计数据
- 使用 `sortOrder` 管理习惯显示顺序
- `gradientIndex` 决定卡片的渐变背景色

## 开发约定
- 使用中文注释和用户界面文字
- 遵循 SwiftUI 最佳实践和苹果设计规范
- 优先使用系统圆体字体保持一致性
- 采用卡片化设计语言和 16px 圆角标准

## 产品需求文档：
@docs/MiniHabits 产品需求文档（PRD）.md

## 开发规范文档：
@docs/MiniHabits 开发文档.md

## 设计规范文档:
@docs/MiniHabits iOS 设计规范.md