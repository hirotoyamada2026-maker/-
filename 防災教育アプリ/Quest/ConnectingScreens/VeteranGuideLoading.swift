//
//  VeteranGuideLoading.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/13.
//

import SwiftUI

// MARK: - VeteranStartMessage.swift
enum VeteranStartMessage: CaseIterable {
    case almostThere
    case oneStepAway
    case youveGotThis
    case levelUpAwaits

    var text: String {
        switch self {
        case .almostThere:
            return "あと一歩"
        case .oneStepAway:
            return "あともう少し"
        case .youveGotThis:
            return "実力を見せつけろ"
        case .levelUpAwaits:
            return "最高峰は目の前"
        }
    }

    static func random() -> VeteranStartMessage {
        allCases.randomElement() ?? .almostThere
    }
}

struct VeteranQuestStartView: View {
    let questLevelLabel: String
    let onStart: () -> Void

    /// ローディング演出を見せる時間。この秒数が経過すると自動的にスタートボタンへ切り替わる。
    var loadingDuration: TimeInterval = 3.8

    private let message: VeteranStartMessage
    private var scale: CGFloat { ScreenUI.current.scale }

    @State private var isReadyToStart: Bool = false

    init(
        questLevelLabel: String = "VETERAN",
        onStart: @escaping () -> Void,
        loadingDuration: TimeInterval = 3.8,
        message: VeteranStartMessage = .random()
    ) {
        self.questLevelLabel = questLevelLabel
        self.onStart = onStart
        self.loadingDuration = loadingDuration
        self.message = message
    }

    var body: some View {
        VStack(spacing: 32 * scale) {
            Spacer()

            Text(questLevelLabel)
                .font(.system(size: 48 * scale, weight: .heavy))
                .foregroundColor(AppColor.Orange.bright)

            // MARK: - VeteranQuestStartView.swift (差分)

            Image("monk")
                .resizable()
                .scaledToFit()
                .frame(width: 320 * scale, height: 290 * scale)

            Spacer()
                .frame(height: 10)
            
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
                backgroundColor: AppColor.Orange.bright
            )
            .transition(.opacity.combined(with: .scale(scale: 0.9)))
        } else {
            LoadingDotsView(
                loadingText: message.text,
                activeColor: AppColor.Orange.bright,
                inactiveColor: AppColor.Orange.bright.opacity(0.3)
            )
            .transition(.opacity)
        }
    }
}


#Preview {
    VeteranQuestStartView(onStart: {})
}
