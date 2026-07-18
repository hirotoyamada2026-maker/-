//
//  Tabbat.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/18.
//

import SwiftUI

// MARK: - StatusBarView.swift
struct StatusBarView: View {
    let level: Int
    let iconName: String
    let stamina: Int
    let lifelineCount: Int

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(spacing: 10 * scale) {
            HStack(spacing: 0 * scale) {
                LevelBadgeView(level: level, iconName: iconName)
                    .padding(.trailing, 55 * scale)
                LifelineBadgeView(count: lifelineCount)
                    .padding(.trailing, 7 * scale)
                StaminaBadgeView(stamina: stamina)
            }
        }
    }
}

// MARK: - Preview
#Preview {
    StatusBarView(
        level: 45,
        iconName: "shark",
        stamina: 100,
        lifelineCount: 5
    )
    .padding()
    .background(Color.white)
}
