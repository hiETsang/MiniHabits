//
//  AddHabitView.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftData
import SwiftUI

struct AddHabitView: View {
    let habitStore: HabitStore
    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var selectedEmoji = "🎯"
    @State private var microHabit = ""
    @State private var focusTime: Double = 3
    @State private var selectedTemplate: HabitTemplate?

    private let emojiOptions = ["🏃‍♂️", "📚", "🧘‍♂️", "💪", "✍️", "🎯", "🌱", "💡", "🎨", "🍎"]

    var body: some View {
        NavigationView {
            Form {
                // 预设模板
                Section("快速模板") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: Spacing.md) {
                            ForEach(HabitTemplate.allCases) { template in
                                TemplateCard(
                                    template: template,
                                    isSelected: selectedTemplate == template
                                ) {
                                    selectTemplate(template)
                                }
                            }
                        }
                        .padding(.horizontal, Spacing.xs)
                    }
                }

                // 习惯信息
                Section("习惯信息") {
                    HStack {
                        Text("习惯标题")
                        TextField("如：跑步、阅读", text: $title)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("图标")
                        Spacer()
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: Spacing.sm) {
                                ForEach(emojiOptions, id: \.self) { emoji in
                                    Button(emoji) {
                                        selectedEmoji = emoji
                                    }
                                    .font(.system(size: 24))
                                    .frame(width: 40, height: 40)
                                    .background(
                                        Circle()
                                            .fill(selectedEmoji == emoji ? Color.primaryOrange.opacity(0.2) : Color.clear)
                                    )
                                }
                            }
                            .padding(.horizontal, Spacing.xs)
                        }
                    }

                    HStack {
                        Text("微习惯")
                        TextField("如：跑步100米", text: $microHabit)
                            .multilineTextAlignment(.trailing)
                    }
                }

                // 时间设置
                Section("专注时间") {
                    HStack {
                        Text("启动时间")
                        Spacer()
                        Text("\(Int(focusTime))分钟")
                            .foregroundColor(.secondary)
                    }

                    Slider(value: $focusTime, in: 1 ... 30, step: 1)
                        .accentColor(.primaryOrange)
                }

                // 操作按钮
                Section {
                    Button("创建习惯") {
                        createHabit()
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(!isFormValid)
                }
            }
            .navigationTitle("新建习惯")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("取消") {
                        dismiss()
                    }
                }
            }
        }
    }

    // MARK: - Helper Properties

    private var isFormValid: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
            !microHabit.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    // MARK: - Helper Methods

    private func selectTemplate(_ template: HabitTemplate) {
        selectedTemplate = template
        title = template.title
        selectedEmoji = template.emoji
        microHabit = template.microHabit
        focusTime = Double(template.focusTime)
    }

    private func createHabit() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedMicroHabit = microHabit.trimmingCharacters(in: .whitespacesAndNewlines)

        let gradientIndex = Int.random(in: 0 ..< CardGradient.all.count)

        habitStore.addHabit(
            title: trimmedTitle,
            emoji: selectedEmoji,
            microHabit: trimmedMicroHabit,
            focusTime: Int(focusTime),
            gradientIndex: gradientIndex
        )

        dismiss()
    }
}

// MARK: - Habit Template

enum HabitTemplate: String, CaseIterable, Identifiable {
    case running
    case reading
    case meditation
    case writing

    var id: String { rawValue }

    var title: String {
        switch self {
        case .running: return "运动"
        case .reading: return "阅读"
        case .meditation: return "冥想"
        case .writing: return "学习"
        }
    }

    var emoji: String {
        switch self {
        case .running: return "🏃‍♂️"
        case .reading: return "📚"
        case .meditation: return "🧘‍♂️"
        case .writing: return "✍️"
        }
    }

    var microHabit: String {
        switch self {
        case .running: return "跑步100米"
        case .reading: return "读1页书"
        case .meditation: return "深呼吸3次"
        case .writing: return "写20个字"
        }
    }

    var focusTime: Int {
        switch self {
        case .running: return 5
        case .reading: return 3
        case .meditation: return 2
        case .writing: return 3
        }
    }
}

// MARK: - Template Card

struct TemplateCard: View {
    let template: HabitTemplate
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        VStack(spacing: Spacing.sm) {
            Text(template.emoji)
                .font(.system(size: 32))

            Text(template.title)
                .font(.rounded(14, .medium))
                .foregroundColor(isSelected ? .white : .primary)
        }
        .frame(width: 80, height: 80)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isSelected ? Color.primaryOrange : Color.cardBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(isSelected ? Color.primaryOrange : Color.clear, lineWidth: 2)
        )
        .shadow(color: .black.opacity(0.04), radius: 4, x: 0, y: 2)
        .onTapGesture {
            onTap()
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Habit.self, configurations: config)
    let habitStore = HabitStore(modelContext: container.mainContext)

    return AddHabitView(habitStore: habitStore)
        .modelContainer(container)
}
