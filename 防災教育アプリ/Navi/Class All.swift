//
//  Enum All.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/30.
//

import SwiftUI


protocol PrimaryScrollDisplayable: Identifiable {
    var name: String { get }
    var color: Color { get }
    var descriptionText: String { get }
    var systemImage: String { get }
    var year: Int { get }
}

enum DisasterType: String, CaseIterable, Identifiable {
    case earthquake
    case tsunami
    case typhoon
    case volcano
    case landslide

    var id: String { rawValue }

    var name: String {
        switch self {
        case .earthquake: return "地震"
        case .tsunami:    return "津波"
        case .typhoon:    return "台風"
        case .volcano:    return "火山噴火"
        case .landslide:  return "土砂災害"
        }
    }

    var systemImage: String {
        switch self {
        case .earthquake: return "waveform.path"
        case .tsunami:    return "water.waves"
        case .typhoon:    return "wind"
        case .volcano:    return "mountain.2.fill"
        case .landslide:  return "arrow.down.to.line"
        }
    }

    var color: Color {
        switch self {
        case .earthquake: return Color(red: 0.60, green: 0.20, blue: 0.20)
        case .tsunami:    return Color(red: 0.20, green: 0.40, blue: 0.75)
        case .typhoon:    return Color(red: 0.25, green: 0.55, blue: 0.65)
        case .volcano:    return Color(red: 0.70, green: 0.25, blue: 0.25)
        case .landslide:  return Color(red: 0.50, green: 0.40, blue: 0.25)
        }
    }

    var basicDescription: String {
        switch self {
        case .earthquake:
            return "地面が突然激しく揺れる自然現象。プレートのずれが原因で発生し、建物倒壊・火災・津波を引き起こすことがある。日本は世界有数の地震大国。"
        case .tsunami:
            return "海底地震などにより発生する巨大な波。沿岸に近づくにつれ波高が増し、数十メートルに達することもある。到達まで時間が短く、迅速な避難が命を救う。"
        case .typhoon:
            return "熱帯低気圧が発達した強力な嵐。暴風・大雨・高潮をもたらす。毎年夏から秋にかけて日本に接近・上陸し、広範囲に被害を与える。"
        case .volcano:
            return "マグマ・火山灰・火砕流が地表に噴出する現象。火砕流は時速100km以上で流下し、極めて危険。日本には110以上の活火山が存在する。"
        case .landslide:
            return "大雨や地震をきっかけに、山の斜面の土砂が一気に崩れ落ちる現象。発生が急激で逃げる時間が少ない。梅雨・台風シーズンに特に注意が必要。"
        }
    }

    var warningSign: String {
        switch self {
        case .earthquake: return "突然の強い揺れ・緊急地震速報"
        case .tsunami:    return "海岸の水が急に引く・地震の後"
        case .typhoon:    return "気圧の低下・強風・大雨の接近"
        case .volcano:    return "噴煙・地鳴り・硫黄の臭い"
        case .landslide:  return "山鳴り・濁った水・亀裂の発生"
        }
    }

    var immediateAction: String {
        switch self {
        case .earthquake: return "頭を守り、丈夫な机の下に隠れる"
        case .tsunami:    return "すぐに高台へ逃げる。車は使わない"
        case .typhoon:    return "頑丈な建物の中に留まる"
        case .volcano:    return "風上へ、火砕流から遠ざかる"
        case .landslide:  return "斜面から離れ、高い場所へ移動"
        }
    }
}

protocol DisasterDisplayable: Identifiable {
    var id: String { get }
    var name: String { get }
    var systemImage: String { get }
    var color: Color { get }
    var basicDescription: String { get }
    var warningSign: String { get }
    var immediateAction: String { get }
}

extension DisasterType: DisasterDisplayable {}





