//
//  QuestClass.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - QuestTier.swift
enum QuestTier: String, CaseIterable, Identifiable {
    case trainee
    case amateur
    case veteran
    case master

    var id: String { rawValue }

    /// 画面表示用ラベル(既存の各FlowViewの questLevelLabel と対応)
    var label: String {
        switch self {
        case .trainee: return "TRAINEE"
        case .amateur: return "AMATEUR"
        case .veteran: return "VETERAN"
        case .master:  return "MASTER"
        }
    }

    /// クエスト完了時のXP倍率(×1.0 〜 ×3.0)
    var xpMultiplier: Double {
        switch self {
        case .trainee: return 1.0
        case .amateur: return 1.5
        case .veteran: return 2.0
        case .master:  return 3.0
        }
    }

    /// ティアごとのアクセントカラー
    /// (各FlowViewのデフォルト accentColor 引数と対応させる)
    var accentColor: Color {
        switch self {
        case .trainee: return AppColor.Purple.vivid
        case .amateur: return Color(red: 0.96, green: 0.42, blue: 0.42)
        case .veteran: return AppColor.Orange.bright
        case .master:  return Color(red: 0.10, green: 0.10, blue: 0.12)
        }
    }

    /// ガイドへのアクセス可否(TRAINEE/AMATEURは全アクセス、VETERANはクイズ開始時にロック、MASTERはガイド無し)
    var allowsGuideAccess: Bool {
        switch self {
        case .trainee, .amateur: return true
        case .veteran, .master:  return false
        }
    }

    /// 制限時間の有無(MASTERのみ、個々のシナリオノードにタイマーが設定される)
    var hasTimeLimit: Bool {
        switch self {
        case .trainee, .amateur, .veteran: return false
        case .master: return true
        }
    }
}

// MARK: - QuestContentProvidable.swift
protocol QuestContentProvidable {
    // MARK: Trainee
    var traineeSteps: [TraineeQuestStep] { get }

    // MARK: Amateur
    var amateurRecapSlides: [RecapSlide] { get }
    var amateurQuizItems: [AmateurQuizQuestion] { get }

    // MARK: Veteran
    var veteranQuizItems: [VeteranQuizQuestion] { get }
}

