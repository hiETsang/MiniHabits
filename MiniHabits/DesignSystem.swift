//
//  DesignSystem.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftUI

// MARK: - Color Extensions
extension Color {
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 08) & 0xFF) / 255,
            blue: Double((hex >> 00) & 0xFF) / 255,
            opacity: alpha
        )
    }
    
    // MARK: - Brand Colors
    static let primaryOrange = Color(hex: 0xFF6B35)
    static let primaryLight = Color(hex: 0xFF8F65)
    
    // MARK: - Semantic Colors
    static let success = Color.green
    static let warning = Color.orange
    static let destructive = Color.red
    
    // MARK: - Backgrounds
    static let background = Color(UIColor.systemGroupedBackground)
    static let cardBackground = Color(UIColor.systemBackground)
    static let secondaryBackground = Color(UIColor.secondarySystemBackground)
}

// MARK: - Habit Card Gradients
struct CardGradient {
    static let mint = LinearGradient(
        colors: [Color(hex: 0xA8E6CF), Color(hex: 0x7FD5B5)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let peach = LinearGradient(
        colors: [Color(hex: 0xFFD3B6), Color(hex: 0xFFAAA5)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let lavender = LinearGradient(
        colors: [Color(hex: 0xE0BBE4), Color(hex: 0xD6A3DC)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let sky = LinearGradient(
        colors: [Color(hex: 0xA8DADC), Color(hex: 0x8FC4E0)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let sunset = LinearGradient(
        colors: [Color(hex: 0xFFB5A7), Color(hex: 0xFCD5CE)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let ocean = LinearGradient(
        colors: [Color(hex: 0x89CFF0), Color(hex: 0x0FA3B1)],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    /// 所有渐变色数组，用于随机选择
    static let all = [mint, peach, lavender, sky, sunset, ocean]
    
    /// 根据索引获取渐变色
    static func gradient(at index: Int) -> LinearGradient {
        return all[index % all.count]
    }
}

// MARK: - Font System
extension Font {
    /// 使用系统圆体
    static func rounded(_ size: CGFloat, _ weight: Weight = .regular) -> Font {
        return .system(size: size, weight: weight, design: .rounded)
    }
    
    // 预设样式
    static let navTitle = Font.rounded(17, .semibold)
    static let cardTitle = Font.rounded(17, .medium)
    static let microHabit = Font.rounded(20, .semibold)
    static let targetHint = Font.rounded(13, .regular)
    static let bodyText = Font.rounded(15, .regular)
    static let caption = Font.rounded(12, .regular)
    static let timerText = Font.rounded(48, .bold)
}

// MARK: - Text Style ViewModifiers
struct NavTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.navTitle)
            .foregroundColor(.primary)
    }
}

struct CardTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.cardTitle)
            .foregroundColor(.primary)
    }
}

struct MicroHabitStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.microHabit)
            .foregroundColor(.primary)
    }
}

struct HintStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.targetHint)
            .foregroundColor(.secondary)
    }
}

struct TimerTextStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.timerText)
            .foregroundColor(.primary)
            .monospacedDigit()
    }
}

// MARK: - Spacing System
enum Spacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
    static let xxxl: CGFloat = 32
}

// MARK: - View Extensions
extension View {
    func cardPadding() -> some View {
        self.padding(Spacing.lg)
    }
    
    func pagePadding() -> some View {
        self.padding(.horizontal, Spacing.lg)
    }
    
    func navTitleStyle() -> some View {
        self.modifier(NavTitleStyle())
    }
    
    func cardTitleStyle() -> some View {
        self.modifier(CardTitleStyle())
    }
    
    func microHabitStyle() -> some View {
        self.modifier(MicroHabitStyle())
    }
    
    func hintStyle() -> some View {
        self.modifier(HintStyle())
    }
    
    func timerTextStyle() -> some View {
        self.modifier(TimerTextStyle())
    }
}