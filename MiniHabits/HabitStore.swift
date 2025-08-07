//
//  HabitStore.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import Foundation
import SwiftData
import SwiftUI

@Observable
class HabitStore {
    var modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    /// 获取所有习惯，按排序优先级排列
    func fetchHabits() -> [Habit] {
        let descriptor = FetchDescriptor<Habit>(sortBy: [SortDescriptor(\.sortOrder)])
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            print("获取习惯失败: \(error)")
            return []
        }
    }
    
    /// 添加新习惯
    func addHabit(title: String, emoji: String, microHabit: String, focusTime: Int = 3, gradientIndex: Int = 0) {
        let existingHabits = fetchHabits()
        let newSortOrder = existingHabits.count
        
        let habit = Habit(
            title: title,
            emoji: emoji, 
            microHabit: microHabit,
            focusTime: focusTime,
            gradientIndex: gradientIndex,
            sortOrder: newSortOrder
        )
        
        modelContext.insert(habit)
        try? modelContext.save()
    }
    
    /// 删除习惯
    func deleteHabit(_ habit: Habit) {
        modelContext.delete(habit)
        try? modelContext.save()
    }
    
    /// 标记习惯完成
    func completeHabit(_ habit: Habit, on date: Date = Date(), actualDuration: TimeInterval = 0) {
        let completion = HabitCompletion(
            completedAt: date,
            isCompleted: true,
            actualDuration: actualDuration
        )
        habit.completions.append(completion)
        try? modelContext.save()
    }
    
    /// 取消习惯完成
    func uncompleteHabit(_ habit: Habit, on date: Date = Date()) {
        let calendar = Calendar.current
        habit.completions.removeAll { completion in
            calendar.isDate(completion.completedAt, inSameDayAs: date)
        }
        try? modelContext.save()
    }
    
    /// 获取指定日期的完成习惯数量
    func completedCount(on date: Date) -> Int {
        let habits = fetchHabits()
        return habits.filter { $0.isCompleted(on: date) }.count
    }
}