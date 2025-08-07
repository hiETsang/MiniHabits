//
//  Components.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftUI

// MARK: - Status Indicator
struct StatusIndicator: View {
    let status: HabitStatus
    
    var body: some View {
        Circle()
            .fill(backgroundColor)
            .frame(width: 24, height: 24)
            .overlay(
                Group {
                    if status == .completed {
                        Image(systemName: "checkmark")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.white)
                    }
                }
            )
    }
    
    private var backgroundColor: Color {
        switch status {
        case .notStarted:
            return .clear
        case .inProgress:
            return .primaryOrange
        case .completed:
            return .success
        }
    }
}

// MARK: - Card View
struct CardView<Content: View>: View {
    let content: Content
    var gradient: LinearGradient?
    
    init(gradient: LinearGradient? = nil, @ViewBuilder content: () -> Content) {
        self.gradient = gradient
        self.content = content()
    }
    
    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(
                Group {
                    if let gradient = gradient {
                        gradient
                    } else {
                        Color.cardBackground
                    }
                }
            )
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.04), radius: 8, x: 0, y: 2)
    }
}

// MARK: - Habit Card
struct HabitCard: View {
    let habit: Habit
    let selectedDate: Date
    let onTap: () -> Void
    let onLongPress: () -> Void
    
    private var status: HabitStatus {
        habit.status(for: selectedDate)
    }
    
    var body: some View {
        CardView(gradient: CardGradient.gradient(at: habit.gradientIndex)) {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                HStack {
                    Text(habit.emoji)
                        .font(.system(size: 24))
                    
                    Spacer()
                    
                    StatusIndicator(status: status)
                }
                
                Spacer()
                
                Text(habit.microHabit)
                    .microHabitStyle()
                
                Text("目标：\(habit.focusTime)分钟")
                    .hintStyle()
            }
            .cardPadding()
        }
        .aspectRatio(1, contentMode: .fit)
        .onTapGesture {
            onTap()
        }
        .onLongPressGesture {
            onLongPress()
        }
    }
}

// MARK: - Add Habit Card
struct AddHabitCard: View {
    let onTap: () -> Void
    
    var body: some View {
        CardView {
            VStack(spacing: Spacing.md) {
                Image(systemName: "plus")
                    .font(.system(size: 32, weight: .light))
                    .foregroundColor(.primaryOrange)
                
                Text("添加习惯")
                    .cardTitleStyle()
                    .foregroundColor(.primaryOrange)
            }
            .cardPadding()
        }
        .aspectRatio(1, contentMode: .fit)
        .onTapGesture {
            onTap()
        }
    }
}

// MARK: - Button Styles
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.rounded(17, .medium))
            .foregroundColor(.white)
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .background(Color.primaryOrange)
            .cornerRadius(12)
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.rounded(17, .medium))
            .foregroundColor(.primaryOrange)
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.primaryOrange, lineWidth: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

struct DestructiveButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.rounded(17, .medium))
            .foregroundColor(.destructive)
            .frame(height: 50)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.destructive, lineWidth: 2)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
            .animation(.easeInOut(duration: 0.2), value: configuration.isPressed)
    }
}

// MARK: - Progress Ring
struct ProgressRing: View {
    let progress: Double
    let lineWidth: CGFloat
    
    private let gradient = LinearGradient(
        colors: [Color.primaryOrange, Color.primaryLight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    var body: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(Color.gray.opacity(0.2), lineWidth: lineWidth)
            
            // Progress ring
            Circle()
                .trim(from: 0, to: progress)
                .stroke(gradient, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.3), value: progress)
        }
    }
}

// MARK: - Week Day Pill
struct WeekDayPill: View {
    let date: Date
    let isSelected: Bool
    let onTap: () -> Void
    
    private var dayText: String {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "zh_CN")
        formatter.dateFormat = "E"
        return formatter.string(from: date)
    }
    
    private var dayNumber: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: date)
    }
    
    var body: some View {
        VStack(spacing: 4) {
            Text(dayText)
                .font(.caption)
                .foregroundColor(isSelected ? .white : .secondary)
            
            Text(dayNumber)
                .font(.rounded(16, .medium))
                .foregroundColor(isSelected ? .white : .primary)
        }
        .frame(width: 44, height: 60)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected ? Color.primaryOrange : Color.clear)
        )
        .onTapGesture {
            onTap()
        }
    }
}