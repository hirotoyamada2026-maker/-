//
//  IntroFlow.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/15.
//

import SwiftUI

// MARK: - データ構造体(3種類で統一)
struct IntroDescriptionData {
    let illustrationName: String
    let badgeIcon: String
    let badgeTitle: String
    let content: String
}

struct IntroPastEventsData {
    let groups: [PastEventsRegionGroup]
}

struct IntroPriorityData {
    let badgeTitle: String
    let illustrationName: String
    let content: String
}

// MARK: - スライド中身の種別
enum IntroSlideData{
    case description(IntroDescriptionData)
    case pastEvents(IntroPastEventsData)
    case priority(IntroPriorityData)
}

// MARK: - IntroFlowPhase
enum IntroFlowPhase {
    case inProgress
    case finish
}

// MARK: - ViewModel
final class IntroSessionViewModel: ObservableObject {
    @Published private(set) var phase: IntroFlowPhase = .inProgress
    @Published private(set) var currentIndex: Int = 0

    let slides: [IntroSlide]
    let finishIllustrationName: String
    var onFinish: () -> Void
    var onClose: () -> Void

    init(
        slides: [IntroSlide],
        finishIllustrationName: String,
        onFinish: @escaping () -> Void,
        onClose: @escaping () -> Void
    ) {
        self.slides = slides
        self.finishIllustrationName = finishIllustrationName
        self.onFinish = onFinish
        self.onClose = onClose
    }

    var currentSlide: IntroSlide { slides[currentIndex] }
    var progress: CGFloat { CGFloat(currentIndex + 1) / CGFloat(slides.count) }
    var isFinalSlide: Bool { currentIndex == slides.count - 1 }
    var actionButtonTitle: String { isFinalSlide ? "始める" : "次へ" }

    func advance() {
        if isFinalSlide {
            phase = .finish
        } else {
            currentIndex += 1
        }
    }

    func close() {
        onClose()
    }

    func finish() {
        onFinish()
    }
}

// MARK: - SessionView
struct IntroSessionView: View {
    @ObservedObject var viewModel: IntroSessionViewModel
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        Group {
            switch viewModel.phase {
            case .inProgress:
                sessionContent

            case .finish:
                IntroFinishView(
                    illustrationName: viewModel.finishIllustrationName,
                    onFinish: viewModel.finish
                )
            }
        }
        .animation(.easeInOut(duration: 0.25), value: viewModel.phase)
    }

    private var sessionContent: some View {
        VStack(spacing: 0) {
            IntroProgressHeader(
                title: "INTRODUCTION",
                progress: viewModel.progress,
                onClose: viewModel.close
            )

            ScrollView {
                slideContent
            }

            IntroActionButton(title: viewModel.actionButtonTitle) {
                viewModel.advance()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: viewModel.currentIndex)
    }

    @ViewBuilder
    private var slideContent: some View {
        switch viewModel.currentSlide.slideType {
        case .definition:
            IntroDescriptionContent(
                illustrationName: viewModel.currentSlide.illustrationName,
                badgeIcon: viewModel.currentSlide.badgeIcon,
                badgeTitle: viewModel.currentSlide.badgeTitle,
                content: viewModel.currentSlide.bodyText
            )
        case .pastEvents:
            IntroPastEventsContent(groups: viewModel.currentSlide.pastEventsGroups ?? [])
        case .important:
            IntroPriorityContentView(
                data: IntroPriorityContent(
                    badgeTitle: viewModel.currentSlide.badgeTitle,
                    illustrationName: viewModel.currentSlide.illustrationName,
                    content: viewModel.currentSlide.bodyText
                )
            )
        }
    }
}


// MARK: - サンプルデータ(全スライド分)
private let previewSlides: [IntroSlide] = [
    IntroSlide(
        slideType: .definition,
        badgeIcon: "earthquake",
        badgeTitle: "地震とは何？",
        bodyText: "地震は地下の岩盤が急激にずれ動くことで発生する自然現象です。",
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
                        content: "三陸沖を震源とするマグニチュード9.0の巨大地震。巨大な津波が沿岸部を襲い、甚大な被害をもたらした。"
                    ),
                    HistoricalEvent(
                        year: "2024",
                        title: "能登半島地震",
                        content: "石川県能登地方を震源とする最大震度7の地震。家屋倒壊や火災、道路の寸断など広範囲に被害が及んだ。"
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
                        content: "インドネシア沖で発生したマグニチュード9.1の地震。インド洋沿岸各国を襲った大津波により多数の犠牲者が出た。"
                    )
                ]
            )
        ]
    ),
    IntroSlide(
        slideType: .important,
        badgeIcon: "important",
        badgeTitle: "身の安全を最優先",
        bodyText: "揺れている最中は、頭を守りながら丈夫な物に身を隠すことが最優先です。",
        illustrationName: "safety"
    )
]

// MARK: - EarthquakeIntroSlides+Preview.swift
enum EarthquakeIntroPreviewData {
    static let slides: [IntroSlide] = [
        IntroSlide(
            slideType: .definition,
            badgeIcon: "earthquake",
            badgeTitle: "地震とは何？",
            bodyText: "地震は地下の岩盤が急激にずれ動くことで発生する自然現象です。",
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
                            content: "三陸沖を震源とするマグニチュード9.0の巨大地震。巨大な津波が沿岸部を襲い、甚大な被害をもたらした。"
                        ),
                        HistoricalEvent(
                            year: "2024",
                            title: "能登半島地震",
                            content: "石川県能登地方を震源とする最大震度7の地震。家屋倒壊や火災、道路の寸断など広範囲に被害が及んだ。"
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
                            content: "インドネシア沖で発生したマグニチュード9.1の地震。インド洋沿岸各国を襲った大津波により多数の犠牲者が出た。"
                        )
                    ]
                )
            ]
        ),
        IntroSlide(
            slideType: .important,
            badgeIcon: "important",
            badgeTitle: "身の安全を最優先",
            bodyText: "揺れている最中は、頭を守りながら丈夫な机の下などに身を隠すことが最優先です。",
            illustrationName: "safety"
        )
    ]
}

// MARK: - IntroSessionView+Preview.swift
#Preview("Earthquake Intro") {
    IntroSessionView(
        viewModel: IntroSessionViewModel(
            slides: EarthquakeIntroPreviewData.slides,
            finishIllustrationName: "earthquake",
            onFinish: { print("ホーム画面へ") },
            onClose: { print("イントロを閉じる") }
        )
    )
}
