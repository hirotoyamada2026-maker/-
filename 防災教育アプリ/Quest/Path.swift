//
//  Path.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/15.
//

import SwiftUI


struct PathQuest: Identifiable {
    let id: String
    let name: String
    let icon: String
    let isCompleted: Bool
    let isLocked: Bool
    let guideSection: GuideQuestSection?  // ← links to actual content
}

// MARK: - Updated PathSection data using GuideQuestContent

extension PathSection {
    static let naturalDisaster: [PathSection] = [
        PathSection(
            id: "earthquake",
            name: "地震",
            icon: "waveform.path",
            color: Color(red: 0.78, green: 0.67, blue: 0.95),      // Light purple (lavender)
            darkColor: Color(red: 0.58, green: 0.46, blue: 0.82),  // Slightly darker purple
            quests: GuideQuestContent.earthquake.enumerated().map { i, gqs in
                PathQuest(
                    id: gqs.id,
                    name: gqs.title,
                    icon: gqs.icon,
                    isCompleted: i < 3,    // first 3 completed for demo
                    isLocked: i > 3,
                    guideSection: gqs
                )
            }
        ),
        PathSection(
            id: "fire",
            name: "火災",
            icon: "flame.fill",
            color: Color(red: 0.95, green: 0.25, blue: 0.35),
            darkColor: Color(red: 0.72, green: 0.10, blue: 0.18),
            quests: GuideQuestContent.fire.enumerated().map { i, gqs in
                PathQuest(
                    id: gqs.id,
                    name: gqs.title,
                    icon: gqs.icon,
                    isCompleted: false,
                    isLocked: true,
                    guideSection: gqs
                )
            }
        ),
        PathSection(
            id: "flood",
            name: "水害",
            icon: "drop.triangle.fill",
            color: Color(red: 0.22, green: 0.65, blue: 0.95),
            darkColor: Color(red: 0.10, green: 0.42, blue: 0.72),
            quests: GuideQuestContent.flood.enumerated().map { i, gqs in
                PathQuest(
                    id: gqs.id,
                    name: gqs.title,
                    icon: gqs.icon,
                    isCompleted: false,
                    isLocked: true,
                    guideSection: gqs
                )
            }
        ),
        PathSection(
            id: "tsunami",
            name: "津波",
            icon: "water.waves",
            color: Color(red: 0.18, green: 0.78, blue: 0.72),
            darkColor: Color(red: 0.08, green: 0.55, blue: 0.50),
            quests: GuideQuestContent.tsunami.enumerated().map { i, gqs in
                PathQuest(
                    id: gqs.id,
                    name: gqs.title,
                    icon: gqs.icon,
                    isCompleted: false,
                    isLocked: true,
                    guideSection: gqs
                )
            }
        ),
    ]
}


struct QuestPopup: View {
    let quest: PathQuest
    let color: Color
    let darkColor: Color
    let position: CGPoint
    let onStart: () -> Void
    let onDismiss: () -> Void

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    private let popupW: CGFloat = UIScreen.main.bounds.width * 0.78
    private let popupH: CGFloat = 160

    // Keep popup on screen
    private var popupX: CGFloat {
        min(max(popupW / 2 + 16, position.x), screen.width - popupW / 2 - 16)
    }

    private var popupY: CGFloat {
        let above = position.y - 60
        if above - popupH / 2 < 120 {
            return position.y + 60 + popupH / 2
        }
        return above - popupH / 2
    }

    private var arrowPointsUp: Bool {
        let above = position.y - 60
        return above - popupH / 2 < 120
    }

    var body: some View {
        ZStack {
            // Dimmed tap-to-dismiss background
            Color.black.opacity(0.001)
                .ignoresSafeArea()
                .onTapGesture { onDismiss() }

            // Popup card
            VStack(spacing: 0) {

                VStack(spacing: 0) {
                    // Header
                    VStack(spacing: 4) {
                        Text(quest.name)
                            .font(.system(size: w * 0.042, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 5)
                            .background(
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .stroke(.white.opacity(0.4), lineWidth: 1.5)
                            )

                        if let gqs = quest.guideSection {
                            Text(gqs.subtitle)
                                .font(.system(size: w * 0.030, weight: .bold, design: .rounded))
                                .foregroundStyle(.white.opacity(0.85))
                                .multilineTextAlignment(.center)
                                .lineLimit(2)
                                .padding(.horizontal, 8)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.horizontal, 16)
                    .padding(.top, 14)
                    .padding(.bottom, 12)
                    .background(color)

                    // Start button
                    Button { onStart() } label: {
                        Text("スタート")
                            .font(.system(size: w * 0.044, weight: .black, design: .rounded))
                            .foregroundStyle(color)
                            .frame(maxWidth: .infinity)
                            .frame(height: 46)
                            .background(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .fill(.white)
                            )
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 12)
                    .background(color)
                    .clipShape(.rect(bottomLeadingRadius: 16, bottomTrailingRadius: 16))
                }
                .clipShape(
                    RoundedRectangle(
                        cornerRadius: 16,
                        style: .continuous
                    )
                )
                .shadow(color: darkColor.opacity(0.30), radius: 16, x: 0, y: 6)

            }
            .frame(width: popupW)
            .position(x: popupX, y: popupY)
        }
        .transition(.scale(scale: 0.88).combined(with: .opacity))
    }
}


struct PathSection: Identifiable {
    let id: String
    let name: String
    let icon: String
    let color: Color
    let darkColor: Color
    let quests: [PathQuest]
}

extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
