//
//  StatisticsView.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftData
import SwiftUI

struct StatisticsView: View {
    @EnvironmentObject private var habitStore: HabitStore

    // 获取本周日期数组
    private var weekDates: [Date] {
        let calendar = Calendar.current
        let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: Date())?.start ?? Date()
        return (0 ..< 7).compactMap { dayOffset in
            calendar.date(byAdding: .day, value: dayOffset, to: startOfWeek)
        }
    }

    // 获取最近6周的日期数组（42天）
    private var recentDates: [Date] {
        let calendar = Calendar.current
        let today = Date()
        return (0 ..< 42).compactMap { dayOffset in
            calendar.date(byAdding: .day, value: -dayOffset, to: today)
        }.reversed()
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: Spacing.xl) {
                    // 周统计卡片
                    WeeklyStatsCard(weekDates: weekDates, habitStore: habitStore)

                    // 习惯详情列表
                    HabitDetailsList(habits: habitStore.fetchHabits(), recentDates: recentDates)
                }
                .pagePadding()
                .padding(.bottom, Spacing.xl)
            }
            .background(Color.background)
            .navigationTitle("统计")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

// MARK: - 周统计卡片

struct WeeklyStatsCard: View {
    let weekDates: [Date]
    let habitStore: HabitStore

    private var maxCount: Int {
        let counts = weekDates.map { habitStore.completedCount(on: $0) }
        return max(counts.max() ?? 0, 1) // 至少为1，避免除零
    }

    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: Spacing.lg) {
                Text("本周统计")
                    .cardTitleStyle()

                HStack(alignment: .bottom, spacing: Spacing.sm) {
                    ForEach(weekDates, id: \.self) { date in
                        VStack(spacing: Spacing.xs) {
                            // 柱状图
                            let count = habitStore.completedCount(on: date)
                            let height: CGFloat = count == 0 ? 4 : CGFloat(count) / CGFloat(maxCount) * 60

                            RoundedRectangle(cornerRadius: 2)
                                .fill(count > 0 ? Color.primaryOrange : Color.gray.opacity(0.2))
                                .frame(width: 24, height: height)
                                .animation(.easeInOut(duration: 0.3), value: count)

                            // 星期标签
                            Text(dayText(for: date))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .frame(height: 80)
            }
            .cardPadding()
        }
    }

    private func dayText(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "E"
        return formatter.string(from: date)
    }
}

// MARK: - 习惯详情列表

struct HabitDetailsList: View {
    let habits: [Habit]
    let recentDates: [Date]

    var body: some View {
        VStack(spacing: Spacing.lg) {
            ForEach(habits) { habit in
                HabitDetailRow(habit: habit, recentDates: recentDates)
            }
        }
    }
}

// MARK: - 习惯详情行

struct HabitDetailRow: View {
    let habit: Habit
    let recentDates: [Date]

    private let gridColumns = Array(repeating: GridItem(.flexible(), spacing: 2), count: 7)

    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: Spacing.md) {
                // 习惯信息
                HStack {
                    Text(habit.emoji)
                        .font(.system(size: 20))

                    Text(habit.microHabit)
                        .cardTitleStyle()

                    Spacer()
                }

                // GitHub风格热力图
                LazyVGrid(columns: gridColumns, spacing: 2) {
                    ForEach(recentDates.chunked(into: 7), id: \.first) { week in
                        ForEach(week, id: \.self) { date in
                            HeatMapCell(
                                isCompleted: habit.isCompleted(on: date),
                                gradientIndex: habit.gradientIndex
                            )
                        }
                    }
                }
            }
            .cardPadding()
        }
    }
}

// MARK: - 热力图单元格

struct HeatMapCell: View {
    let isCompleted: Bool
    let gradientIndex: Int

    var body: some View {
        RoundedRectangle(cornerRadius: 2)
            .fill(cellColor)
            .frame(width: 12, height: 12)
    }

    private var cellColor: Color {
        if isCompleted {
            return Color.primaryOrange.opacity(0.8)
        } else {
            return Color.gray.opacity(0.2)
        }
    }
}

// MARK: - Array Extension for Chunking

extension Array {
    func chunked(into size: Int) -> [[Element]] {
        return stride(from: 0, to: count, by: size).map {
            Array(self[$0 ..< Swift.min($0 + size, count)])
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Habit.self, configurations: config)
    let habitStore = HabitStore(modelContext: container.mainContext)

    // 添加示例数据
    let habit1 = Habit(title: "跑步", emoji: "🏃‍♂️", microHabit: "跑步100米", gradientIndex: 0)
    let habit2 = Habit(title: "阅读", emoji: "📚", microHabit: "读1页书", gradientIndex: 1)
    container.mainContext.insert(habit1)
    container.mainContext.insert(habit2)

    // 添加一些完成记录
    habitStore.completeHabit(habit1, on: Date())
    habitStore.completeHabit(habit2, on: Calendar.current.date(byAdding: .day, value: -1, to: Date()) ?? Date())

    return StatisticsView()
        .environmentObject(habitStore)
        .modelContainer(container)
}
