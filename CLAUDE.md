# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述
MiniHabits 是一款基于《微习惯》理论的极简习惯养成 iOS 应用，使用 SwiftUI + SwiftData 架构构建。

## 构建和开发命令
- **构建项目**: 在 Xcode 中打开 `MiniHabits.xcodeproj` 并使用 Cmd+B 构建
- **运行应用**: 在 Xcode 中使用 Cmd+R 运行，或在模拟器中运行
- **清理构建**: 在 Xcode 中使用 Shift+Cmd+K 清理构建文件夹

## 核心架构

### 数据层
- **Habit.swift**: 核心数据模型，包含 `Habit` 和 `HabitCompletion` 两个 SwiftData 模型
- **HabitStore.swift**: 数据访问层，使用 `@Observable` 管理习惯数据的 CRUD 操作
- **SwiftData**: 数据持久化框架，配置在 `MiniHabitsApp.swift` 的 `ModelContainer` 中

### 设计系统
- **DesignSystem.swift**: 统一的设计系统，包含颜色、字体、间距定义和 ViewModifier 扩展
- **Components.swift**: 可重用的 UI 组件库，如 `HabitCard`、`StatusIndicator`、按钮样式等
- **CardGradient**: 预定义的渐变色方案，用于习惯卡片背景

### UI 结构
- **三标签架构**: 首页（习惯管理）、统计页面、设置页面
- **MVVM 模式**: 使用 SwiftUI 的数据绑定和 `@Observable` 状态管理
- **响应式设计**: 支持不同屏幕尺寸的自适应布局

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

产品需求文档：
@/Users/x/XFiles/ios/MiniHabits/docs/MiniHabits 产品需求文档（PRD）.md

开发规范文档：
@/Users/x/XFiles/ios/MiniHabits/docs/MiniHabits 开发文档.md

设计规范文档:
@/Users/x/XFiles/ios/MiniHabits/docs/MiniHabits iOS 设计规范.md