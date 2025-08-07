MiniHabits iOS 设计规范（SwiftUI）

1. 设计理念
1.1 核心原则
* 极简主义：减少视觉噪音，专注核心功能
* 亲和力：通过圆润的设计语言降低用户压力
* 清晰层级：通过留白和对比建立信息层次
* 情感化：温暖的色彩和友好的交互反馈
1.2 设计风格
* 现代卡片化设计：统一的卡片容器系统
* 充足留白：营造呼吸感和轻松氛围
* 柔和渐变：微妙的色彩过渡增加层次感
* 圆润友好：所有元素采用圆角处理

1. 颜色系统
基础色板


swift
import SwiftUI

extension Color {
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

// 习惯卡片渐变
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
}
2. 字体规范
字体样式


swift
extension Font {
    // 使用系统圆体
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
}

// ViewModifier 方式
struct CardTitleStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.rounded(17, .medium))
            .foregroundColor(.primary)
    }
}

struct MicroHabitStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.rounded(20, .semibold))
            .foregroundColor(.primary)
    }
}

struct HintStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.rounded(13, .regular))
            .foregroundColor(.secondary)
    }
}
3. 间距与布局
间距系统


swift
enum Spacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 12
    static let lg: CGFloat = 16
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 24
}

// 预设 Padding
extension View {
    func cardPadding() -> some View {
        self.padding(Spacing.lg)
    }
    
    func pagePadding() -> some View {
        self.padding(.horizontal, Spacing.lg)
    }
}
4. 组件样式
卡片组件


swift
struct CardView<Content: View>: View {
    let content: Content
    var gradient: LinearGradient? = nil
    
    init(@ViewBuilder content: () -> Content) {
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

// 习惯卡片专用
struct HabitCard: View {
    let emoji: String
    let title: String
    let target: String
    let status: HabitStatus
    let gradient: LinearGradient
    
    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: Spacing.sm) {
                HStack {
                    Text(emoji)
                        .font(.system(size: 24))
                    
                    Spacer()
                    
                    StatusIndicator(status: status)
                }
                
                Spacer()
                
                Text(title)
                    .modifier(MicroHabitStyle())
                
                Text(target)
                    .modifier(HintStyle())
            }
            .cardPadding()
        }
        .aspectRatio(1, contentMode: .fit)
    }
}
按钮样式


swift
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
    }
}

// 使用方式
Button("开始") { }
    .buttonStyle(PrimaryButtonStyle())
状态指示器


swift
enum HabitStatus {
    case notStarted
    case inProgress
    case completed
}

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
