//
//  FocusTimerView.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftData
import SwiftUI

struct FocusTimerView: View {
    let habit: Habit
    let habitStore: HabitStore
    let onDismiss: () -> Void

    @State private var timeRemaining: TimeInterval
    @State private var isRunning = false
    @State private var showingCompletion = false
    @State private var showingCancelConfirmation = false
    @State private var timer: Timer?

    init(habit: Habit, habitStore: HabitStore, onDismiss: @escaping () -> Void) {
        self.habit = habit
        self.habitStore = habitStore
        self.onDismiss = onDismiss
        _timeRemaining = State(initialValue: TimeInterval(habit.focusTime * 60))
    }

    private var progress: Double {
        let totalTime = TimeInterval(habit.focusTime * 60)
        return 1.0 - (timeRemaining / totalTime)
    }

    private var timeText: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    var body: some View {
        ZStack {
            // 背景渐变
            LinearGradient(
                colors: [Color.background, Color.secondaryBackground],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: Spacing.xxxl) {
                // 顶部信息
                VStack(spacing: Spacing.lg) {
                    Text(habit.emoji)
                        .font(.system(size: 48))

                    Text(habit.microHabit)
                        .font(.rounded(24, .semibold))
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.center)

                    Text("只需要做一点点就算成功")
                        .hintStyle()
                        .multilineTextAlignment(.center)
                }
                .padding(.top, Spacing.xxxl)

                Spacer()

                // 倒计时环
                ZStack {
                    ProgressRing(progress: progress, lineWidth: 12)
                        .frame(width: 250, height: 250)

                    VStack(spacing: Spacing.sm) {
                        Text(timeText)
                            .timerTextStyle()

                        Text(isRunning ? "专注中..." : "准备开始")
                            .font(.rounded(16, .medium))
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                // 底部按钮
                VStack(spacing: Spacing.lg) {
                    if !isRunning && timeRemaining == TimeInterval(habit.focusTime * 60) {
                        Button("开始专注") {
                            startTimer()
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    } else if isRunning {
                        Button("暂停") {
                            pauseTimer()
                        }
                        .buttonStyle(SecondaryButtonStyle())
                    } else {
                        HStack(spacing: Spacing.lg) {
                            Button("继续") {
                                startTimer()
                            }
                            .buttonStyle(PrimaryButtonStyle())

                            Button("完成") {
                                completeHabit()
                            }
                            .buttonStyle(SecondaryButtonStyle())
                        }
                    }

                    Button("取消") {
                        showingCancelConfirmation = true
                    }
                    .font(.rounded(16, .medium))
                    .foregroundColor(.secondary)
                }
                .padding(.horizontal, Spacing.xl)
                .padding(.bottom, Spacing.xxxl)
            }
        }
        .onAppear {
            // 自动开始倒计时
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                startTimer()
            }
        }
        .onDisappear {
            timer?.invalidate()
        }
        .confirmationDialog("确定要取消吗？", isPresented: $showingCancelConfirmation) {
            Button("确定取消", role: .destructive) {
                timer?.invalidate()
                onDismiss()
            }
            Button("继续专注", role: .cancel) {}
        } message: {
            Text("取消后将不会记录本次专注")
        }
        .fullScreenCover(isPresented: $showingCompletion) {
            CompletionView(habit: habit) {
                onDismiss()
            }
        }
    }

    // MARK: - Timer Methods

    private func startTimer() {
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            if timeRemaining > 0 {
                timeRemaining -= 1
            } else {
                // 倒计时结束
                timer?.invalidate()
                isRunning = false
                completeHabit()
            }
        }
    }

    private func pauseTimer() {
        isRunning = false
        timer?.invalidate()
    }

    private func completeHabit() {
        timer?.invalidate()

        let actualDuration = TimeInterval(habit.focusTime * 60) - timeRemaining
        habitStore.completeHabit(habit, actualDuration: actualDuration)

        showingCompletion = true
    }
}

// MARK: - Completion View

struct CompletionView: View {
    let habit: Habit
    let onDismiss: () -> Void

    @State private var showingCelebration = false

    var body: some View {
        ZStack {
            // 背景渐变
            LinearGradient(
                colors: [Color.success.opacity(0.1), Color.background],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: Spacing.xxxl) {
                Spacer()

                // 庆祝动画
                VStack(spacing: Spacing.xl) {
                    ZStack {
                        Circle()
                            .fill(Color.success.opacity(0.2))
                            .frame(width: 120, height: 120)
                            .scaleEffect(showingCelebration ? 1.2 : 1.0)
                            .opacity(showingCelebration ? 0.5 : 1.0)
                            .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: showingCelebration)

                        Image(systemName: "checkmark")
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(.success)
                    }

                    VStack(spacing: Spacing.md) {
                        Text("太棒了！")
                            .font(.rounded(32, .bold))
                            .foregroundColor(.primary)

                        Text("你完成了今天的\(habit.microHabit)")
                            .font(.rounded(18, .medium))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)

                        Text("每一小步都是进步 🎉")
                            .font(.rounded(16, .regular))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                }

                Spacer()

                // 操作按钮
                VStack(spacing: Spacing.lg) {
                    Button("继续做更多") {
                        // TODO: 重置倒计时，继续专注
                        onDismiss()
                    }
                    .buttonStyle(PrimaryButtonStyle())

                    Button("完成") {
                        onDismiss()
                    }
                    .font(.rounded(17, .medium))
                    .foregroundColor(.secondary)
                }
                .padding(.horizontal, Spacing.xl)
                .padding(.bottom, Spacing.xxxl)
            }
        }
        .onAppear {
            showingCelebration = true
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Habit.self, configurations: config)
    let habitStore = HabitStore(modelContext: container.mainContext)

    let sampleHabit = Habit(
        title: "跑步",
        emoji: "🏃‍♂️",
        microHabit: "跑步100米",
        focusTime: 3
    )

    return FocusTimerView(habit: sampleHabit, habitStore: habitStore) {
        // onDismiss
    }
    .modelContainer(container)
}
