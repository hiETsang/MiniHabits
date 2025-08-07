//
//  SettingsView.swift
//  MiniHabits
//
//  Created by 轻舟 on 2025/8/7.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("userName") private var userName = ""
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true
    @State private var showingAbout = false
    @State private var showingPrivacyPolicy = false
    @State private var showingTermsOfService = false

    var body: some View {
        NavigationView {
            Form {
                // 基础设置
                Section("基础设置") {
                    HStack {
                        Label("昵称", systemImage: "person.circle")
                        TextField("输入你的昵称", text: $userName)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Label("通知提醒", systemImage: "bell")
                        Spacer()
                        Toggle("", isOn: $notificationsEnabled)
                    }
                }

                // 通用功能
                Section("通用") {
                    Button(action: { showingAbout = true }) {
                        HStack {
                            Label("关于", systemImage: "info.circle")
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)

                    Button(action: openAppStore) {
                        HStack {
                            Label("给我们评分", systemImage: "star")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)

                    Button(action: shareApp) {
                        HStack {
                            Label("分享应用", systemImage: "square.and.arrow.up")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)

                    Button(action: contactUs) {
                        HStack {
                            Label("联系我们", systemImage: "envelope")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)
                }

                // 法律条款
                Section("法律条款") {
                    Button(action: { showingPrivacyPolicy = true }) {
                        HStack {
                            Label("隐私协议", systemImage: "hand.raised")
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)

                    Button(action: { showingTermsOfService = true }) {
                        HStack {
                            Label("服务条款", systemImage: "doc.text")
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)
                }

                // 版本信息
                Section {
                    HStack {
                        Text("版本")
                        Spacer()
                        Text(appVersion)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("设置")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showingAbout) {
            AboutView()
        }
        .sheet(isPresented: $showingPrivacyPolicy) {
            WebView(url: "https://example.com/privacy", title: "隐私协议")
        }
        .sheet(isPresented: $showingTermsOfService) {
            WebView(url: "https://example.com/terms", title: "服务条款")
        }
    }

    // MARK: - Helper Properties

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    // MARK: - Helper Methods

    private func openAppStore() {
        // TODO: 替换为实际的App Store链接
        if let url = URL(string: "https://apps.apple.com/app/id123456789") {
            UIApplication.shared.open(url)
        }
    }

    private func shareApp() {
        let activityController = UIActivityViewController(
            activityItems: ["推荐一款超棒的微习惯应用：MiniHabits"],
            applicationActivities: nil
        )

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first
        {
            window.rootViewController?.present(activityController, animated: true)
        }
    }

    private func contactUs() {
        if let url = URL(string: "mailto:support@minihabits.app?subject=MiniHabits反馈") {
            UIApplication.shared.open(url)
        }
    }
}

// MARK: - About View

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack(spacing: Spacing.xl) {
                Spacer()

                // 应用图标
                RoundedRectangle(cornerRadius: 20)
                    .fill(LinearGradient(
                        colors: [Color.primaryOrange, Color.primaryLight],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 100, height: 100)
                    .overlay(
                        Text("🎯")
                            .font(.system(size: 50))
                    )

                VStack(spacing: Spacing.md) {
                    Text("MiniHabits")
                        .font(.rounded(28, .bold))
                        .foregroundColor(.primary)

                    Text("基于《微习惯》理论的极简习惯养成应用")
                        .font(.rounded(16, .regular))
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, Spacing.xl)
                }

                VStack(spacing: Spacing.lg) {
                    Text("版本 \(appVersion)")
                        .font(.rounded(14, .medium))
                        .foregroundColor(.secondary)

                    Text("© 2025 MiniHabits Team")
                        .font(.rounded(12, .regular))
                        .foregroundColor(.secondary)
                }

                Spacer()

                Button("完成") {
                    dismiss()
                }
                .buttonStyle(PrimaryButtonStyle())
                .padding(.horizontal, Spacing.xl)
            }
            .navigationTitle("关于")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
        }
    }

    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
}

// MARK: - Web View (简单的网页视图)

struct WebView: View {
    let url: String
    let title: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack {
                Text("网页内容")
                    .font(.rounded(16, .regular))
                    .foregroundColor(.secondary)
                Text(url)
                    .font(.rounded(14, .regular))
                    .foregroundColor(.secondary)
                Spacer()
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("完成") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
