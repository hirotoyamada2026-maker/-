//
//  IntroClass.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - EarthquakeIntroSlides.swift
enum EarthquakeIntroData {
    static let slides: [IntroSlide] = [
        IntroSlide(
            slideType: .definition,
            badgeIcon: "earthquake",
            badgeTitle: "地震とは何？",
            bodyText: "地震は、地下の岩盤が急激にずれ動くことで起こる自然現象。いつ、どこで発生するか予測できません。",
            illustrationName: "IntroEq"
        ),
        IntroSlide(
            slideType: .pastEvents,
            badgeIcon: "",
            badgeTitle: "",
            bodyText: "",
            illustrationName: "",
            pastEventsGroups: [
                PastEventsRegionGroup(
                    iconName: "japan",
                    regionTitle: "日本の地震",
                    accentColor: .red,
                    events: [
                        HistoricalEvent(
                            year: "2011",
                            title: "東日本大震災",
                            content: "三陸沖を震源とするマグニチュード9.0の巨大地震。巨大な津波により、死者・行方不明者は合わせて2万2千人を超えた。"
                        ),
                        HistoricalEvent(
                            year: "2024",
                            title: "能登半島地震",
                            content: "石川県能登地方を震源とする最大震度7、マグニチュード7.6の地震。家屋倒壊や津波、火災など広範囲に被害が及んだ。"
                        )
                    ]
                ),
                PastEventsRegionGroup(
                    iconName: "earth",
                    regionTitle: "世界の地震",
                    accentColor: .green,
                    events: [
                        HistoricalEvent(
                            year: "2004",
                            title: "スマトラ島沖地震",
                            content: "インドネシア沖で発生したマグニチュード9.0の巨大地震。インド洋沿岸を襲った大津波により、死者・行方不明者は約23万人にのぼった。"
                        )
                    ]
                )
            ]
        ),
        IntroSlide(
            slideType: .important,
            badgeIcon: "important",
            badgeTitle: "身の安全を最優先",
            bodyText: "揺れている最中は、低く姿勢を落とし、丈夫な机の下などに隠れて頭を守ることが最優先です。",
            illustrationName: "safety"
        )
    ]
}
