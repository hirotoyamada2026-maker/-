//
//  AmateurGuideLoading.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/13.
//

import SwiftUI

// MARK: - GuideSectionLoadingMessage.swift

enum GuideSectionLoadingMessage: CaseIterable {
    case practiceMakesPerfect
    case oneStepAtATime
    case aimHigher
    case towardGrowth

    var text: String {
        switch self {
        case .practiceMakesPerfect:
            return "コツコツと"
        case .oneStepAtATime:
            return "一歩ずつ"
        case .aimHigher:
            return "高みを目指せ"
        case .towardGrowth:
            return "更なる成長へ"
        }
    }

    static func random() -> GuideSectionLoadingMessage {
        allCases.randomElement() ?? .practiceMakesPerfect
    }
}

// MARK: - GuideSectionStartView.swift
struct GuideSectionStartView: View {
    let onStart: () -> Void
    let questLevelLabel: String

    /// LOADING演出を見せる時間。この秒数が経過すると自動的にスタートボタンへ切り替わる。
    var loadingDuration: TimeInterval = 3.8

    private let message: GuideSectionLoadingMessage
    private var scale: CGFloat { ScreenUI.current.scale }

    @State private var isReadyToStart: Bool = false

    init(
        questLevelLabel: String = "AMATEUR",
        onStart: @escaping () -> Void,
        loadingDuration: TimeInterval = 3.8,
        message: GuideSectionLoadingMessage = .random()
    ) {
        self.questLevelLabel = questLevelLabel
        self.onStart = onStart
        self.loadingDuration = loadingDuration
        self.message = message
    }

    var body: some View {
        VStack(spacing: 20 * scale) {
            Spacer()

            Text(questLevelLabel)
                .font(.system(size: 48 * scale, weight: .heavy))
                .foregroundColor(AppColor.Green.vivid)
                .tracking(1.5 * scale)
            
            Image("map")
                .resizable()
                .scaledToFit()
                .frame(width: 420 * scale, height: 320 * scale)
            

            Spacer()
                .frame(height: 20 * scale)
            
            bottomContent
                .frame(height: 90 * scale)
                .animation(.easeInOut(duration: 0.3), value: isReadyToStart)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + loadingDuration) {
                isReadyToStart = true
            }
        }
    }

    @ViewBuilder
    private var bottomContent: some View {
        if isReadyToStart {
            QuizStartButton(
                title: "スタート",
                action: onStart,
                backgroundColor: AppColor.Green.vivid
            )
                .transition(.opacity.combined(with: .scale(scale: 0.9)))
        } else {
            LoadingDotsView(
                loadingText: message.text,
                activeColor: AppColor.Green.vivid,
                inactiveColor: AppColor.Green.vivid.opacity(0.3)
            )
            .transition(.opacity)
        }
    }
}

#Preview {
    GuideSectionStartView(onStart: {})
}
