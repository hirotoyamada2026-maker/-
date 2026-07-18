//
//  SwiftUIView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/17.
//

import SwiftUI

// MARK: - QuestSectionBadge.swift（title要件を追加）
protocol QuestSectionBadge: RawRepresentable, CaseIterable where RawValue == String {
    var label: String { get }
    var badgeIconName: String { get }
    var questContent: QuestContentProvidable { get }
}

// MARK: - ① 地震編
extension EarthquakeSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .evacuation:    return "evacuationND"
        case .homeSafety:    return "houseND"
        case .outdoorSafety: return "outdoorsND"
        case .rescueAid:     return "medicalND"
        }
    }
}

// MARK: - ② 火災編
extension FireSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .evacuation:     return "evacuationND"
        case .extinguisher:   return "fire-extinguisherND"
        case .cookingOilFire: return "cookingfireND"
        case .electricalFire: return "short-circuitND"
        }
    }
}

// MARK: - ③ 水害編
extension FloodSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .homeResponse:     return "houseND"
        case .warningLevel:     return "alarmND"
        case .streetEvacuation: return "neighborhoodND"
        case .carEvacuation:    return "carND"
        }
    }
}

// MARK: - ④ 津波編
extension TsunamiSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .dailyPreparedness: return "preparationND"
        case .warningLevel:      return "alarmND"
        case .outdoorCarEvac:    return "neighborhoodND"
        case .aftermath:         return "aftermathND"
        }
    }
}

// MARK: - ⑤ 事前防災編
extension PreparednessSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .evacuationBag:  return "backpackND"
        case .dailyStockpile: return "canned-foodND"
        case .homeSafety:     return "houseND"
        case .information:    return "contactND"
        }
    }
}

// MARK: - ⑥ 応急手当・救助編
extension FirstAidRescueSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .cpr:           return "cprND"
        case .woundsAndCare: return "bandageND"
        case .entrapment:    return "vestND"
        case .carrying:      return "stretcherND"
        }
    }
}

// MARK: - ⑦ 避難生活編
extension EvacuationLifeSection: QuestSectionBadge {
    var badgeIconName: String {
        switch self {
        case .decisionMaking:  return "decisionND"
        case .utilitiesOutage: return "flashlightND"
        case .dailyIngenuity:  return "boxND"
        case .usefulGoods:     return "essentialsND"
        }
    }
}

