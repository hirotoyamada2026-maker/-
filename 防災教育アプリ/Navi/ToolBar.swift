//
//  ToolBar.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/02.
//

import SwiftUI

// MARK: - AppTab

enum AppTab: String, CaseIterable, Identifiable {
    case home
    case mission
    case ranking
    case profile

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .home:    return Color(red: 0.98, green: 0.55, blue: 0.22)
        case .mission: return Color(red: 0.98, green: 0.55, blue: 0.22)
        case .ranking: return Color(red: 0.58, green: 0.38, blue: 0.92)
        case .profile: return Color(red: 0.58, green: 0.38, blue: 0.92)
        }
    }
    var iconName: String {
        switch self {
        case .home:    return "Home"
        case .mission: return "mission"
        case .ranking: return "ranking-badge"
        case .profile: return "panda"
        }
    }
}

// MARK: - BousaiTabBar (asset-based icons)
struct CustomTabBar: View {
    @Binding var selectedTab: AppTab
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        HStack {
            ForEach(AppTab.allCases) { tab in
                Spacer()
                tabButton(for: tab)
                Spacer()
            }
        }
        .padding(.top, 10 * scale)
        .padding(.bottom, 4 * scale)
        .background(
            Color(.systemBackground)
                .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: -2)
                .ignoresSafeArea(edges: .bottom)
        )
    }

    private func tabButton(for tab: AppTab) -> some View {
        Button(action: { selectedTab = tab }) {
            Image(tab.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 44 * scale, height: 44 * scale)
                .opacity(selectedTab == tab ? 1.0 : 0.45)
                .scaleEffect(selectedTab == tab ? 1.0 : 0.92)
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: selectedTab)
    }
}

// MARK: - MainTabView.swift
struct MainTabView: View {
    @State private var selectedTab: AppTab = .home

    var body: some View {
        VStack(spacing: 0) {
            Group {
                switch selectedTab {
                case .home:
                    HomeScreenView()
                case .mission:
                    Text("Mission画面(未実装)")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                case .ranking:
                    Text("Ranking画面(未実装)")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                case .profile:
                    Text("Profile画面(未実装)")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .frame(maxHeight: .infinity)

            CustomTabBar(selectedTab: $selectedTab)
        }
    }
}

// MARK: - Preview
#Preview {
    MainTabView()
        .environmentObject(PointStore())
        .environmentObject(StaminaStore())
}
