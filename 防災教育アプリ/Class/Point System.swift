//
//  Point System.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/01.
//

import SwiftUI

// MARK: - XP Source Enum

enum XPSource {
    case questCompleted
    case dailyMission
    case specialMission
    case monthlyMission

    var xp: Int {
        switch self {
        case .questCompleted:  return 30
        case .dailyMission:    return 80
        case .specialMission:  return 150
        case .monthlyMission:  return 1000
        }
    }

    var label: String {
        switch self {
        case .questCompleted:  return "クエスト完了"
        case .dailyMission:    return "デイリーミッション"
        case .specialMission:  return "スペシャルミッション"
        case .monthlyMission:  return "マンスリーミッション"
        }
    }
}

// MARK: - Point Store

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

    func processQuizScore(_ score: Int) {
        if score >= 1500 { addPoints(2) }
    }

    // MARK: - Award XP via source

    func award(_ source: XPSource) {
        addPoints(source.xp)
        latestEvent = XPEvent(source: source, amount: source.xp)
    }

    func questCompleted()   { award(.questCompleted) }
    func dailyCompleted()   { award(.dailyMission) }
    func specialCompleted() { award(.specialMission) }
    func monthlyCompleted() { award(.monthlyMission) }
}


extension PointStore {
    var totalPoints: Int { currentPoints }

    var currentLevel: Int {
        var level = 1
        while level < 200, currentPoints >= LevelConfig.xpFloor(for: level + 1) {
            level += 1
        }
        return level
    }

    var currentRankTier: RankTier {
        RankTier.tier(for: currentLevel)
    }

    // keep legacy var so existing call sites don't break
    var currentRank: RankTier { currentRankTier }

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
}

// MARK: - XP Event

struct XPEvent: Identifiable {
    let id = UUID()
    let source: XPSource
    let amount: Int
}

// MARK: - XP Toast

struct XPToastView: View {
    let event: XPEvent
    @State private var visible = true

    var body: some View {
        if visible {
            HStack(spacing: 6) {
                Image(systemName: "star.fill").foregroundStyle(.yellow)
                Text("+\(event.amount) XP")
                    .font(.system(size: 14, weight: .black, design: .rounded))
                Text("(\(event.source.label))")
                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .shadow(color: .black.opacity(0.12), radius: 8, x: 0, y: 4)
            )
            .transition(.move(edge: .top).combined(with: .opacity))
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.4) {
                    withAnimation(.easeOut(duration: 0.35)) { visible = false }
                }
            }
        }
    }
}

// MARK: - Toast Modifier

struct XPToastModifier: ViewModifier {
    @ObservedObject var store: PointStore
    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let event = store.latestEvent {
                    XPToastView(event: event)
                        .padding(.top, 56)
                        .id(event.id)
                }
            }
            .animation(.spring(response: 0.4, dampingFraction: 0.75), value: store.latestEvent?.id)
    }
}

extension View {
    func xpToast(store: PointStore) -> some View {
        modifier(XPToastModifier(store: store))
    }
}



