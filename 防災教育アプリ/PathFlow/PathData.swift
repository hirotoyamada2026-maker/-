//
//  PathData.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/17.
//

import SwiftUI

// MARK: - テーマ別 QuestMapView（7テーマ分）
struct EarthquakeQuestMapView: View {
    var onStartQuest: (EarthquakeSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<EarthquakeSection>(onStartQuest: onStartQuest)
    }
}

struct FireQuestMapView: View {
    var onStartQuest: (FireSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<FireSection>(onStartQuest: onStartQuest)
    }
}

struct FloodQuestMapView: View {
    var onStartQuest: (FloodSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<FloodSection>(onStartQuest: onStartQuest)
    }
}

struct TsunamiQuestMapView: View {
    var onStartQuest: (TsunamiSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<TsunamiSection>(onStartQuest: onStartQuest)
    }
}

struct PreparednessQuestMapView: View {
    var onStartQuest: (PreparednessSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<PreparednessSection>(onStartQuest: onStartQuest)
    }
}

struct FirstAidRescueQuestMapView: View {
    var onStartQuest: (FirstAidRescueSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<FirstAidRescueSection>(onStartQuest: onStartQuest)
    }
}

struct EvacuationLifeQuestMapView: View {
    var onStartQuest: (EvacuationLifeSection, QuestLevelKind) -> Void = { _, _ in }

    var body: some View {
        QuestMapScrollContainer<EvacuationLifeSection>(onStartQuest: onStartQuest)
    }
}

#Preview("応急手当編 - 全レベルマップ") {
    ScrollView {
        FirstAidRescueQuestMapView()
            .padding(.vertical, 24)
    }
}
