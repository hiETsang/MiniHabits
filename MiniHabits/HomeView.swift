//
//  HomeView.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftData
import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var habitStore: HabitStore
    @State private var selectedDate = Date()
    @State private var showingAddHabit = false
    @State private var showingFocusTimer = false
    @State private var selectedHabit: Habit?
    @State private var showingHabitMenu = false

    // 获取当前周的日期数组
    private var weekDates: [Date] {
        let calendar = Calendar.current
        let startOfWeek = calendar.dateInterval(of: .weekOfYear, for: selectedDate)?.start ?? selectedDate
        return (0 ..< 7).compactMap { dayOffset in
            calendar.date(byAdding: .day, value: dayOffset, to: startOfWeek)
        }
    }

    // 获取当前日期显示文本
    private var currentDateText: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "M月 dd日 YYYY"
        return formatter.string(from: selectedDate)
    }

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: Spacing.xl) {
                    // 顶部导航栏
                    HStack {
                        Text("MiniHabits")
                            .navTitleStyle()

                        Spacer()

                        Text(currentDateText)
                            .hintStyle()
                    }
                    .pagePadding()

                    // 周视图导航
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: Spacing.sm) {
                            ForEach(weekDates, id: \.self) { date in
                                WeekDayPill(
                                    date: date,
                                    isSelected: Calendar.current.isDate(date, inSameDayAs: selectedDate)
                                ) {
                                    selectedDate = date
                                }
                            }
                        }
                        .padding(.horizontal, Spacing.lg)
                    }

                    // 习惯卡片网格
                    LazyVGrid(columns: [
                        GridItem(.flexible(), spacing: Spacing.lg),
                        GridItem(.flexible(), spacing: Spacing.lg),
                    ], spacing: Spacing.lg) {
                        // 现有习惯卡片
                        ForEach(habitStore.fetchHabits()) { habit in
                            HabitCard(
                                habit: habit,
                                selectedDate: selectedDate,
                                onTap: {
                                    selectedHabit = habit
                                    showingFocusTimer = true
                                },
                                onLongPress: {
                                    selectedHabit = habit
                                    showingHabitMenu = true
                                }
                            )
                        }

                        // 添加习惯卡片（最多4个习惯）
                        if habitStore.fetchHabits().count < 4 {
                            AddHabitCard {
                                showingAddHabit = true
                            }
                        }
                    }
                    .pagePadding()
                }
                .padding(.bottom, Spacing.xl)
            }
            .background(Color.background)
            .navigationBarHidden(true)
        }
        .sheet(isPresented: $showingAddHabit) {
            AddHabitView(habitStore: habitStore)
        }
        .fullScreenCover(isPresented: $showingFocusTimer) {
            if let habit = selectedHabit {
                FocusTimerView(habit: habit, habitStore: habitStore) {
                    showingFocusTimer = false
                }
            }
        }
        .confirmationDialog("习惯操作", isPresented: $showingHabitMenu) {
            if let habit = selectedHabit {
                Button("标记完成") {
                    habitStore.completeHabit(habit, on: selectedDate)
                }

                Button("编辑习惯") {
                    // TODO: 实现编辑功能
                }

                Button("删除习惯", role: .destructive) {
                    habitStore.deleteHabit(habit)
                }

                Button("取消", role: .cancel) {}
            }
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Habit.self, configurations: config)
    let habitStore = HabitStore(modelContext: container.mainContext)

    // 添加示例数据
    let sampleHabit = Habit(
        title: "跑步",
        emoji: "🏃‍♂️",
        microHabit: "跑步100米",
        focusTime: 3,
        gradientIndex: 0,
        sortOrder: 0
    )
    container.mainContext.insert(sampleHabit)

    return HomeView()
        .environmentObject(habitStore)
        .modelContainer(container)
}
