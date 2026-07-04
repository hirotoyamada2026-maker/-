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
}

// MARK: - BousaiTabBar (asset-based icons)

struct BousaiTabBar: View {
    @Binding var selectedTab: AppTab
    private let screen = UIScreen.main.bounds

    var body: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases) { tab in
                Button {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedTab = tab
                    }
                } label: {
                    tabIcon(tab)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.top, 10)
        .padding(.bottom, screen.height * 0.02)
        .background(
            Rectangle()
                .fill(Color(red: 0.99, green: 0.97, blue: 0.93))
                .ignoresSafeArea(edges: .bottom)
                .overlay(
                    Rectangle()
                        .fill(Color(red: 0.88, green: 0.84, blue: 0.76).opacity(0.8))
                        .frame(height: 1.5),
                    alignment: .top
                )
        )
    }

    @ViewBuilder
    private func tabIcon(_ tab: AppTab) -> some View {
        let isSelected = selectedTab == tab

        Image(tab.assetName)
            .resizable()
            .scaledToFit()
            .frame(width: screen.width * 0.115, height: screen.width * 0.115)
            .opacity(isSelected ? 1.0 : 0.35)
            .scaleEffect(isSelected ? 1.12 : 1.0)
            .offset(y: isSelected ? -3 : 0)
            .animation(.spring(response: 0.3, dampingFraction: 0.65), value: isSelected)
    }
}

// MARK: - AppTab asset name

extension AppTab {
    var assetName: String {
        switch self {
        case .home:    return "nest"
        case .mission: return "mission"
        case .ranking: return "ranking"
        case .profile: return "profile"
        }
    }
}
