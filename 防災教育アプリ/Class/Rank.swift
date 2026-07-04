//
//  RAnk.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/01.
//

import SwiftUI


struct MonthlyQuestCard: View {
    private let screen = UIScreen.main.bounds

    // demo data
    private let completedMissions: Int = 30
    private let totalMissions: Int = 40
    private let month: Int = Calendar.current.component(.month, from: Date())
    private let colors: [Color] = [.blue, .purple, .orange, .red, .green, .cyan]

    private var progress: Double { Double(completedMissions) / Double(totalMissions) }
    private var bgColor: Color {
        colors[month % colors.count]
    }

    var body: some View {
        // header row
        
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                SectionHeader(title: "スペシャルクエスト", color: .mint)

                
                
                Spacer()
                
                Text("進行中")
                    .font(.system(size: screen.width * 0.028, weight: .bold))
                    .foregroundStyle(.black)
                   
                    .padding(.vertical, 4)
                    .background(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .fill(.white.opacity(0.25))
                    )
            }
            
            Spacer()
                .frame(height: screen.height * 0.018)
            
            VStack(alignment: .leading, spacing: 12) {

                // mission progress card
                VStack(alignment: .leading, spacing: 8) {
                    Text("今月のミッション達成数")
                        .font(.system(size: screen.width * 0.034, weight: .semibold, design: .rounded))
                        .foregroundStyle(.white.opacity(0.9))

                    VStack(alignment: .leading, spacing: 4) {
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(.white.opacity(0.2))
                                    .frame(height: 14)

                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(.white.opacity(0.85))
                                    .frame(width: geo.size.width * progress, height: 14)
                            }
                        }
                        .frame(height: 14)

                        Text("\(completedMissions) / \(totalMissions)")
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                            .foregroundStyle(.white.opacity(0.8))
                    }
                }
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(.white.opacity(0.15))
                )
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(bgColor.opacity(0.75))
            )
            .shadow(color: bgColor.opacity(0.3), radius: 8, x: 0, y: 3)
        }
        
    }
}

// MARK: - Rank Tier

enum RankTier: String {
    case minarai     = "見習い"
    case trainer     = "トレーナー"
    case challenger  = "チャレンジャー"
    case specialist  = "スペシャリスト"
    case master      = "マスター"
    case king        = "王者"
    case kishin      = "岐神"

    static func tier(for level: Int) -> RankTier {
        switch level {
        case 1...5:   return .minarai
        case 6...10:  return .trainer
        case 11...20: return .challenger
        case 21...30: return .specialist
        case 31...40: return .master
        case 41...50: return .king
        default:      return .kishin
        }
    }

    var color: Color {
        switch self {
        case .minarai:    return Color(red: 0.60, green: 0.60, blue: 0.60) // gray
        case .trainer:    return Color(red: 0.18, green: 0.72, blue: 0.42) // green
        case .challenger: return Color(red: 0.20, green: 0.55, blue: 0.95) // blue
        case .specialist: return Color(red: 0.58, green: 0.38, blue: 0.92) // purple
        case .master:     return Color(red: 0.98, green: 0.55, blue: 0.22) // orange
        case .king:       return Color(red: 0.95, green: 0.20, blue: 0.32) // red
        case .kishin:     return Color(red: 0.95, green: 0.78, blue: 0.10) // gold
        }
    }

    var iconName: String {
        switch self {
        case .minarai:    return "leaf.fill"
        case .trainer:    return "figure.run"
        case .challenger: return "bolt.fill"
        case .specialist: return "star.fill"
        case .master:     return "crown.fill"
        case .king:       return "flame.fill"
        case .kishin:     return "sparkles"
        }
    }
}

// MARK: - Level Config

struct LevelConfig {
    /// XP required to reach this level from zero
    static func xpFloor(for level: Int) -> Int {
        guard level > 1 else { return 0 }
        return (level - 1) * 500
    }

    /// XP span of a single level (flat 500 per level)
    static let xpPerLevel = 500
}

// MARK: - PointStore level/rank helpers (replace existing extension)



// MARK: - XP Level Bar (updated)

struct XPLevelBar: View {
    @ObservedObject var store: PointStore

    private let barH: CGFloat = 12

    var body: some View {
        let tier = store.currentRankTier
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                Image(systemName: tier.iconName)
                    .foregroundStyle(tier.color)
                    .font(.system(size: 13, weight: .black))
                Text("Lv.\(store.currentLevel)  \(tier.rawValue)")
                    .font(.system(size: 13, weight: .black, design: .rounded))
                    .foregroundStyle(tier.color)
                Spacer()
                Text("\(store.xpInCurrentLevel) / \(store.xpNeededForNextLevel) XP")
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundStyle(.secondary)
            }

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: barH / 2)
                        .fill(Color(.systemGray5))
                        .frame(height: barH)

                    RoundedRectangle(cornerRadius: barH / 2)
                        .fill(
                            LinearGradient(
                                colors: [tier.color, tier.color.opacity(0.6)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: geo.size.width * store.xpProgress, height: barH)
                        .animation(.spring(response: 0.55, dampingFraction: 0.78), value: store.xpProgress)
                }
            }
            .frame(height: barH)
        }
    }
}



