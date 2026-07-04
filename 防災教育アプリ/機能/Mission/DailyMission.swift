//
//  TrophyRank.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/31.
//

import SwiftUI


// MARK: - DailyMission

struct DailyMission: Identifiable, Codable {
    let id: String
    let title: String
    let relatedQuizIDs: [String]
    let requiredScore: Int
    let requiredCount: Int
}

enum DailyMissions {

    /// All missions are now a single flat pool — no more bronze/silver/gold tiers.
    /// Reward is a flat +20 XP on completion (see missionXPReward below).
    static let all: [DailyMission] = [
        DailyMission(id: "m_01", title: "「自宅内の地震」クイズに挑戦する",
                     relatedQuizIDs: ["earthquakeHome"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_02", title: "「外出先の地震」クイズに挑戦する",
                     relatedQuizIDs: ["earthquakeOutdoors"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_03", title: "「救助・医療（地震）」クイズに挑戦する",
                     relatedQuizIDs: ["earthquakeMedical"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_04", title: "「消火器」クイズに挑戦する",
                     relatedQuizIDs: ["fireExtinguisher"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_05", title: "「屋内消火栓」クイズに挑戦する",
                     relatedQuizIDs: ["fireIndoorHydrant"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_06", title: "「油火災」クイズに挑戦する",
                     relatedQuizIDs: ["fireOilFire"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_07", title: "「電気火災」クイズに挑戦する",
                     relatedQuizIDs: ["fireElectricalFire"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_08", title: "「火災避難」クイズに挑戦する",
                     relatedQuizIDs: ["fireEvacuation"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_09", title: "「水害：自宅対処」クイズに挑戦する",
                     relatedQuizIDs: ["floodHomeResponse"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_10", title: "「水害：路上避難」クイズに挑戦する",
                     relatedQuizIDs: ["floodStreetEvacuation"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_11", title: "「水害：車での避難」クイズに挑戦する",
                     relatedQuizIDs: ["floodCarEvacuation"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_12", title: "「水害：警戒レベル」クイズに挑戦する",
                     relatedQuizIDs: ["floodWarningLevels"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_13", title: "「津波：沿岸避難」クイズに挑戦する",
                     relatedQuizIDs: ["tsunamiCoastalEvacuation"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_14", title: "「津波：警報・情報」クイズに挑戦する",
                     relatedQuizIDs: ["tsunamiWarningsAndInfo"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_15", title: "「非常用持ち出しチェックリスト」クイズに挑戦する",
                     relatedQuizIDs: ["emergencyBagChecklist"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_16", title: "「日常備蓄・ローリングストック」クイズに挑戦する",
                     relatedQuizIDs: ["dailyStockpileQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_17", title: "「自宅の備え・家具固定」クイズに挑戦する",
                     relatedQuizIDs: ["homeSafetyPreparation"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_18", title: "「情報収集・連絡手段」クイズに挑戦する",
                     relatedQuizIDs: ["infoAndCommunicationQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_19", title: "「心肺蘇生法（CPR）」クイズに挑戦する",
                     relatedQuizIDs: ["firstAidCPRQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_20", title: "「けが・出血・打撲」クイズに挑戦する",
                     relatedQuizIDs: ["firstAidInjuryQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_21", title: "「挟まれ・閉じ込め・搬送」クイズに挑戦する",
                     relatedQuizIDs: ["firstAidRescueQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_22", title: "「避難生活の判断」クイズに挑戦する",
                     relatedQuizIDs: ["shelterDecisionQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_23", title: "「ライフライン停止への対処」クイズに挑戦する",
                     relatedQuizIDs: ["utilitiesOutageQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_24", title: "「避難生活の工夫・用品」クイズに挑戦する",
                     relatedQuizIDs: ["shelterLifeTipsQuiz", "shelterSuppliesQuiz"], requiredScore: 0, requiredCount: 1),
        DailyMission(id: "m_25", title: "「自宅内の地震」クイズで1000点を取る",
                     relatedQuizIDs: ["earthquakeHome"], requiredScore: 1000, requiredCount: 1),
        DailyMission(id: "m_26", title: "「外出先の地震」クイズで1000点を取る",
                     relatedQuizIDs: ["earthquakeOutdoors"], requiredScore: 1000, requiredCount: 1),
        DailyMission(id: "m_27", title: "「救助・医療（地震）」クイズで1000点を取る",
                     relatedQuizIDs: ["earthquakeMedical"], requiredScore: 1000, requiredCount: 1),
        DailyMission(id: "m_28", title: "「消火器」クイズで1000点を取る",
                     relatedQuizIDs: ["fireExtinguisher"], requiredScore: 1000, requiredCount: 1),
        DailyMission(id: "m_29", title: "「屋内消火栓」クイズで1000点を取る",
                     relatedQuizIDs: ["fireIndoorHydrant"], requiredScore: 1000, requiredCount: 1),
        DailyMission(id: "m_30", title: "「油火災」クイズで1000点を取る",
                     relatedQuizIDs: ["fireOilFire"], requiredScore: 1000, requiredCount: 1),
    ]
}

// MARK: - MissionItem

struct MissionItem: Identifiable {
    let id = UUID()
    let mission: DailyMission
    let name: String
    let icon: String
    var current: Int
    let total: Int
    var isCompleted: Bool { current >= total }
}

// MARK: - Reward

/// Flat XP reward for completing any mission, daily or special.
let missionXPReward = 20

// MARK: - SeededRNG (unchanged)

struct SeededRNG: RandomNumberGenerator {
    private var state: UInt64
    init(seed: UInt64) { state = seed == 0 ? 1 : seed }
    mutating func next() -> UInt64 {
        state ^= state << 13
        state ^= state >> 7
        state ^= state << 17
        return state
    }
}

// MARK: - Icon helper (unchanged)

func iconForQuizID(_ id: String) -> String {
    switch true {
    case id.hasPrefix("earthquake"): return "waveform.path"
    case id.hasPrefix("fire"):       return "flame.fill"
    case id.hasPrefix("flood"):      return "cloud.rain.fill"
    case id.hasPrefix("tsunami"):    return "water.waves"
    case id.hasPrefix("firstAid"):   return "cross.case.fill"
    case id.hasPrefix("shelter"),
         id.hasPrefix("utilities"):  return "house.fill"
    default:                         return "checklist"
    }
}

func labelForQuizID(_ qid: String) -> String {
    switch qid {
    case "earthquakeHome":           return "自宅内の地震"
    case "earthquakeOutdoors":       return "外出先の地震"
    case "earthquakeMedical":        return "救助・医療"
    case "fireExtinguisher":         return "消火器"
    case "fireIndoorHydrant":        return "屋内消火栓"
    case "fireOilFire":              return "油火災"
    case "fireElectricalFire":       return "電気火災"
    case "fireEvacuation":           return "火災避難"
    case "floodHomeResponse":        return "水害：自宅対処"
    case "floodStreetEvacuation":    return "水害：路上避難"
    case "floodCarEvacuation":       return "水害：車での避難"
    case "floodWarningLevels":       return "水害：警戒レベル"
    case "tsunamiCoastalEvacuation": return "津波：沿岸避難"
    case "tsunamiWarningsAndInfo":   return "津波：警報・情報"
    case "emergencyBagChecklist":    return "非常用持ち出し"
    case "dailyStockpileQuiz":       return "日常備蓄"
    case "homeSafetyPreparation":    return "自宅の備え"
    case "infoAndCommunicationQuiz": return "情報収集・連絡"
    case "firstAidCPRQuiz":          return "心肺蘇生法"
    case "firstAidInjuryQuiz":       return "けが・出血"
    case "firstAidRescueQuiz":       return "挟まれ・搬送"
    case "shelterDecisionQuiz":      return "避難判断"
    case "utilitiesOutageQuiz":      return "ライフライン"
    case "shelterLifeTipsQuiz":      return "避難の工夫"
    case "shelterSuppliesQuiz":      return "役立つ用品"
    default:                         return qid
    }
}

// MARK: - Today's missions (seeded)

func makeTodaysMissions() -> [MissionItem] {
    let today = Calendar.current.startOfDay(for: Date())
    var rng = SeededRNG(seed: UInt64(today.timeIntervalSince1970))

    let picks = Array(DailyMissions.all.shuffled(using: &rng).prefix(3))

    return picks.map { mission in
        MissionItem(
            mission: mission,
            name: mission.title,
            icon: iconForQuizID(mission.relatedQuizIDs.first ?? ""),
            current: 0,
            total: mission.requiredCount
        )
    }
}

func makeSpecialMissions() -> [MissionItem] {
    let today = Calendar.current.startOfDay(for: Date())
    // Offset seed so today's special picks differ from the daily picks above.
    var rng = SeededRNG(seed: UInt64(today.timeIntervalSince1970) &+ 999_331)

    let picks = Array(DailyMissions.all.shuffled(using: &rng).prefix(3))

    return picks.map { mission in
        MissionItem(
            mission: mission,
            name: mission.title,
            icon: iconForQuizID(mission.relatedQuizIDs.first ?? ""),
            current: 0,
            total: mission.requiredCount
        )
    }
}
