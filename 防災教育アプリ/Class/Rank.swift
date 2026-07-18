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

// MARK: - XPSource.swift
enum XPSource {
    case questClear(tier: QuestTier)
    case questPerfect(tier: QuestTier)
    case dailyMission
    case specialMission
    case monthlyMission

    var xp: Int {
        switch self {
        case .questClear(let tier):
            switch tier {
            case .trainee: return 20
            case .amateur: return 30
            case .veteran: return 70
            case .master:  return 100 // 暫定値。表に定義なし、要確定
            }
        case .questPerfect(let tier):
            switch tier {
            case .trainee: return 20  // TRAINEEは「全問正解」概念が薄いため、クリアと同額
            case .amateur: return 50
            case .veteran: return 100
            case .master:  return 150 // 暫定値。表に定義なし、要確定
            }
        case .dailyMission:    return 80
        case .specialMission:  return 150
        case .monthlyMission:  return 1000
        }
    }

    var label: String {
        switch self {
        case .questClear(let tier):   return "\(tier.label)クリア"
        case .questPerfect(let tier): return "\(tier.label)全問正解"
        case .dailyMission:    return "デイリーミッション"
        case .specialMission:  return "スペシャルミッション"
        case .monthlyMission:  return "マンスリーミッション"
        }
    }
}

// MARK: - PointStore.swift
class PointStore: ObservableObject {
    @Published var currentPoints: Int {
        didSet { UserDefaults.standard.set(currentPoints, forKey: "currentPoints") }
    }

    @Published var latestEvent: XPEvent? = nil

    init() {
        self.currentPoints = UserDefaults.standard.integer(forKey: "currentPoints")
    }

    // MARK: - Core

    func addPoints(_ amount: Int) {
        currentPoints += amount
    }

    // MARK: - Award XP via source

    func award(_ source: XPSource) {
        addPoints(source.xp)
        latestEvent = XPEvent(source: source, amount: source.xp)
    }

    func questCleared(tier: QuestTier)  { award(.questClear(tier: tier)) }
    func questPerfected(tier: QuestTier) { award(.questPerfect(tier: tier)) }
    func dailyCompleted()   { award(.dailyMission) }
    func specialCompleted() { award(.specialMission) }
    func monthlyCompleted() { award(.monthlyMission) }
}

extension PointStore {
    var totalPoints: Int { currentPoints }

    var currentLevel: Int {
        var level = 1
        while level < LevelConfig.maxLevel, currentPoints >= LevelConfig.xpFloor(for: level + 1) {
            level += 1
        }
        return level
    }

    var currentRankTier: RankTier {
        RankTier.tier(for: currentLevel)
    }

    var xpInCurrentLevel: Int {
        currentPoints - LevelConfig.xpFloor(for: currentLevel)
    }

    var xpNeededForNextLevel: Int {
        LevelConfig.xpFloor(for: currentLevel + 1) - LevelConfig.xpFloor(for: currentLevel)
    }

    var xpProgress: Double {
        guard xpNeededForNextLevel > 0 else { return 1.0 }
        return min(1.0, Double(xpInCurrentLevel) / Double(xpNeededForNextLevel))
    }

    var isMaxLevel: Bool { currentLevel >= LevelConfig.maxLevel }
}

// MARK: - XP Event
struct XPEvent: Identifiable {
    let id = UUID()
    let source: XPSource
    let amount: Int
}

// MARK: - Rank Tier
enum RankTier: String, CaseIterable {
    case recruit    = "リクルート"
    case agent      = "エージェント"
    case specialist = "スペシャリスト"
    case guardian   = "ガーディアン"
    case champion   = "チャンピオン"

    static func tier(for level: Int) -> RankTier {
        switch level {
        case 1...10:  return .recruit
        case 11...20: return .agent
        case 21...30: return .specialist
        case 31...40: return .guardian
        default:      return .champion // 41...50、および万一level>50時のフォールバック
        }
    }

    var color: Color {
        switch self {
        case .recruit:    return Color(red: 0.00, green: 0.75, blue: 0.85) // cyan
        case .agent:      return Color(red: 0.06, green: 0.62, blue: 0.42) // emerald green
        case .specialist: return Color(red: 0.20, green: 0.55, blue: 0.95) // blue bright
        case .guardian:   return Color(red: 0.45, green: 0.20, blue: 0.75) // royal purple
        case .champion:   return Color(red: 0.95, green: 0.78, blue: 0.10) // champion gold
        }
    }

    var iconName: String {
        switch self {
        case .recruit:    return "leaf.fill"
        case .agent:      return "bolt.fill"
        case .specialist: return "star.fill"
        case .guardian:   return "shield.fill"
        case .champion:   return "crown.fill"
        }
    }
}

// MARK: - Level Config
struct LevelConfig {

    static let maxLevel = 50

    private struct Tier {
        let range: ClosedRange<Int>
        let base: Int
        let step: Int
    }

    // 表の「必要XP(レベル毎)」をそのままbase/stepに変換
    private static let tiers: [Tier] = [
        Tier(range: 1...10,  base: 21,  step: 2),
        Tier(range: 11...20, base: 43,  step: 6),
        Tier(range: 21...30, base: 96,  step: 12),
        Tier(range: 31...40, base: 192, step: 24),
        Tier(range: 41...50, base: 288, step: 36)
    ]

    /// レベルLからL+1へ上がるために必要なXP(単体コスト)
    static func xpToNextLevel(from level: Int) -> Int {
        guard level >= 1, level < maxLevel else { return 0 }
        guard let tier = tiers.first(where: { $0.range.contains(level) }) else { return 0 }
        let indexInTier = level - tier.range.lowerBound // 0-indexed(そのティア内で何段目か)
        return tier.base + tier.step * indexInTier
    }

    /// そのレベルに到達するために必要な累計XP(Lv1 = 0起点)
    /// Lv50到達時にちょうど10,000xpになる
    static func xpFloor(for level: Int) -> Int {
        guard level > 1 else { return 0 }
        let cappedLevel = min(level, maxLevel)
        var total = 0
        for l in 1..<cappedLevel {
            total += xpToNextLevel(from: l)
        }
        return total
    }
}

// MARK: - LevelBadgeView
struct LevelBadgeView: View {
    let level: Int
    let iconName: String
    private var scale: CGFloat { ScreenUI.current.scale }

    private var tier: RankTier { RankTier.tier(for: level) }

    var body: some View {
        HStack(spacing: 10 * scale) {
            ZStack {
                Circle()
                    .fill(tier.color.opacity(0.55))

                Image(iconName)
                    .resizable()
                    .scaledToFit()
                    .padding(4 * scale)
            }
            .frame(width: 44 * scale, height: 44 * scale)
            .clipShape(Circle())

            Text("lv. \(level)")
                .font(.system(size: 24 * scale, weight: .black, design: .rounded))
                .foregroundColor(.black)
                .padding(.trailing, 16 * scale)
        }
        .padding(.leading, 4 * scale)
        .padding(.vertical, 4 * scale)
        .background(
            RoundedRectangle(cornerRadius: 15 * scale)
                .fill(tier.color.opacity(0.35))
        )
        .fixedSize()
    }
}

// MARK: - Preview
#Preview {
    VStack(spacing: 12) {
        LevelBadgeView(level: 8, iconName: "shark")   // リクルート・cyan
        LevelBadgeView(level: 15, iconName: "shark")  // エージェント・emerald
        LevelBadgeView(level: 25, iconName: "shark")  // スペシャリスト・blue bright
        LevelBadgeView(level: 35, iconName: "shark")  // ガーディアン・royal purple
        LevelBadgeView(level: 45, iconName: "shark")  // チャンピオン・gold
    }
    .padding()
    .background(Color.white)
}
