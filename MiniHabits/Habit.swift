//
//  Habit.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import Foundation
import SwiftData

enum HabitStatus: String, CaseIterable, Codable {
    case notStarted = "notStarted"
    case inProgress = "inProgress" 
    case completed = "completed"
}

@Model
final class Habit {
    /// 习惯标题（大目标）
    var title: String
    /// Emoji图标
    var emoji: String
    /// 微习惯描述（小行动）
    var microHabit: String
    /// 启动时间（分钟）
    var focusTime: Int
    /// 创建时间
    var createdAt: Date
    /// 渐变色索引（用于卡片背景）
    var gradientIndex: Int
    /// 排序优先级
    var sortOrder: Int
    
    /// 关联的打卡记录
    @Relationship(deleteRule: .cascade) var completions: [HabitCompletion] = []
    
    init(title: String, emoji: String, microHabit: String, focusTime: Int = 3, gradientIndex: Int = 0, sortOrder: Int = 0) {
        self.title = title
        self.emoji = emoji
        self.microHabit = microHabit
        self.focusTime = focusTime
        self.createdAt = Date()
        self.gradientIndex = gradientIndex
        self.sortOrder = sortOrder
    }
    
    /// 获取指定日期的状态
    func status(for date: Date) -> HabitStatus {
        let calendar = Calendar.current
        let completion = completions.first { completion in
            calendar.isDate(completion.completedAt, inSameDayAs: date)
        }
        
        if let completion = completion {
            return completion.isCompleted ? .completed : .inProgress
        }
        return .notStarted
    }
    
    /// 检查是否在指定日期完成
    func isCompleted(on date: Date) -> Bool {
        return status(for: date) == .completed
    }
}

@Model
final class HabitCompletion {
    /// 完成时间
    var completedAt: Date
    /// 是否真正完成
    var isCompleted: Bool
    /// 实际专注时长（秒）
    var actualDuration: TimeInterval
    
    init(completedAt: Date = Date(), isCompleted: Bool = true, actualDuration: TimeInterval = 0) {
        self.completedAt = completedAt
        self.isCompleted = isCompleted
        self.actualDuration = actualDuration
    }
}
