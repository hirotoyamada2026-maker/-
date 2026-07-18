//
//  TraineeGuideLoading.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/14.
//

import SwiftUI

// MARK: - TraineeSectionLoadingMessage.swift
enum TraineeSectionLoadingMessage: CaseIterable {
    case basicsMatter
    case oneStepAtATime
    case steadyPractice
    case buildTheFoundation

    var text: String {
        switch self {
        case .basicsMatter:
            return "基礎は大事"
        case .oneStepAtATime:
            return "一歩ずつ"
        case .steadyPractice:
            return "コツコツと"
        case .buildTheFoundation:
            return "土台を固めよう"
        }
    }

    static func random() -> TraineeSectionLoadingMessage {
        allCases.randomElement() ?? .basicsMatter
    }
}

// MARK: - TraineeSectionStartView.swift
struct TraineeSectionStartView: View {
    let onStart: () -> Void
    let questLevelLabel: String

    /// LOADING演出を見せる時間。この秒数が経過すると自動的にスタートボタンへ切り替わる。
    var loadingDuration: TimeInterval = 3.8

    private let message: TraineeSectionLoadingMessage
    private var scale: CGFloat { ScreenUI.current.scale }

    @State private var isReadyToStart: Bool = false

    init(
        questLevelLabel: String = "TRAINEE",
        onStart: @escaping () -> Void,
        loadingDuration: TimeInterval = 3.8,
        message: TraineeSectionLoadingMessage = .random()
    ) {
        self.questLevelLabel = questLevelLabel
        self.onStart = onStart
        self.loadingDuration = loadingDuration
        self.message = message
    }

    var body: some View {
        VStack(spacing: 30 * scale) {
            Spacer()

            Text(questLevelLabel)
                .font(.system(size: 48 * scale, weight: .heavy))
                .foregroundColor(AppColor.Purple.vivid)
                .tracking(1.5 * scale)

            Image("weight")
                .resizable()
                .scaledToFit()
                .frame(width: 280 * scale, height: 280 * scale)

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
                backgroundColor: AppColor.Purple.vivid
            )
            .transition(.opacity.combined(with: .scale(scale: 0.9)))
        } else {
            LoadingDotsView(
                loadingText: message.text,
                activeColor: AppColor.Purple.vivid,
                inactiveColor: AppColor.Purple.vivid.opacity(0.3)
            )
            .transition(.opacity)
        }
    }
}

#Preview {
    TraineeSectionStartView(onStart: {})
}
