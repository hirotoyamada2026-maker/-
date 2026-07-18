//
//  IntroClass.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/15.
//

import SwiftUI

// MARK: - ViewModel(進行状態の管理)
final class IntroViewModel: ObservableObject {
    @Published private(set) var currentIndex: Int = 0

    let slides: [IntroSlide]
    var onComplete: () -> Void
    var onClose: () -> Void

    init(slides: [IntroSlide], onComplete: @escaping () -> Void, onClose: @escaping () -> Void) {
        self.slides = slides
        self.onComplete = onComplete
        self.onClose = onClose
    }

    var currentSlide: IntroSlide {
        slides[currentIndex]
    }

    var progress: CGFloat {
        CGFloat(currentIndex + 1) / CGFloat(slides.count)
    }

    var isFinalSlide: Bool {
        currentIndex == slides.count - 1
    }

    var actionButtonTitle: String {
        isFinalSlide ? "始める" : "次へ"
    }

    func advance() {
        if isFinalSlide {
            onComplete()
        } else {
            currentIndex += 1
        }
    }

    func close() {
        onClose()
    }
}

struct IntroActionButton: View {
    let title: String
    let action: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 28 * scale, weight: .heavy))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 58 * scale)
                .background(AppColor.Blue.bright)
                .clipShape(RoundedRectangle(cornerRadius: 16 * scale))
        }
        .padding(.horizontal, 20 * scale)
        .padding(.bottom, 24 * scale)
    }
}

struct IntroProgressHeader: View {
    let title: String
    let progress: CGFloat // 0.0〜1.0
    let onClose: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(spacing: 16 * scale) {
            // 閉じるボタン + タイトル
            HStack {
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 14 * scale, weight: .bold))
                        .foregroundColor(.secondary)
                        .frame(width: 32 * scale, height: 32 * scale)
                        .background(Color(.systemGray5))
                        .clipShape(Circle())
                }
                Spacer()
            }
            .overlay(
                Text(title)
                    .font(.system(size: 25 * scale, weight: .bold))
            )

            // プログレスバー
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(.systemGray5))
                    Capsule()
                        .fill(AppColor.Lime.vivid)
                        .frame(width: geo.size.width * min(max(progress, 0), 1))
                }
            }
            .frame(height: 24 * scale)
        }
        .padding(.horizontal, 20 * scale)
        .padding(.top, 12 * scale)
    }
}

// MARK: - スライド種別(順序とロジック制御用)
enum IntroSlideType: Int, CaseIterable, Codable {
    case definition
    case pastEvents
    case important
}

// MARK: - スライドが持つべきデータの共通インターフェース
protocol IntroSlideContent {
    var slideType: IntroSlideType { get }
    var badgeIcon: String { get }        // バッジ内の絵文字 or SF Symbol名
    var badgeTitle: String { get }       // 例:「地震とは何？」
    var bodyText: String { get }         // 本文
    var illustrationName: String { get } // イラストのアセット名
}

// MARK: - 実データ構造体
struct IntroSlide: IntroSlideContent, Identifiable {
    let id = UUID()
    let slideType: IntroSlideType
    let badgeIcon: String
    let badgeTitle: String
    let bodyText: String
    let illustrationName: String

    /// pastEventsスライドのときのみ使用。他のslideTypeでは常にnil。
    let pastEventsGroups: [PastEventsRegionGroup]?

    init(
        slideType: IntroSlideType,
        badgeIcon: String,
        badgeTitle: String,
        bodyText: String,
        illustrationName: String,
        pastEventsGroups: [PastEventsRegionGroup]? = nil
    ) {
        self.slideType = slideType
        self.badgeIcon = badgeIcon
        self.badgeTitle = badgeTitle
        self.bodyText = bodyText
        self.illustrationName = illustrationName
        self.pastEventsGroups = pastEventsGroups
    }
}
