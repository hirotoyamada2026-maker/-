//
//  Loading Animation.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/10.
//

import SwiftUI

// MARK: - 汎用ローディングドットアニメーション

struct LoadingDotsView: View {
    var loadingText: String? = nil
    var dotCount: Int = 5
    var dotSize: CGFloat = 25
    var spacing: CGFloat = 20
    var activeColor: Color = .white
    var inactiveColor: Color = Color.gray.opacity(0.8)
    var textFont: Font = .system(size: 42, weight: .black)
    var stepInterval: TimeInterval = 0.35
    var animationDuration: TimeInterval = 0.95

    private var scale: CGFloat { ScreenUI.current.scale }

    @State private var activeDotCount: Int = 0
    @State private var isAnimationRunning: Bool = false

    var body: some View {
        VStack(spacing: 20 * scale) {
            if let loadingText {
                Text(loadingText)
                    .font(textFont)
                    .foregroundColor(activeColor)
            }

            HStack(spacing: spacing * scale) {
                ForEach(0..<dotCount, id: \.self) { index in
                    Circle()
                        .fill(index < activeDotCount ? activeColor : inactiveColor)
                        .frame(width: dotSize * scale, height: dotSize * scale)
                        .scaleEffect(index < activeDotCount ? 1.0 : 0.85)
                }
            }
        }
        .onAppear { startAnimation() }
        .onDisappear { isAnimationRunning = false }
    }

    private func startAnimation() {
        guard !isAnimationRunning else { return }
        isAnimationRunning = true
        scheduleNextStep()
    }

    private func scheduleNextStep() {
        guard isAnimationRunning else { return }

        DispatchQueue.main.asyncAfter(deadline: .now() + stepInterval) {
            guard isAnimationRunning else { return }
            withAnimation(.easeInOut(duration: animationDuration)) {
                activeDotCount = activeDotCount == dotCount ? 0 : activeDotCount + 1
            }
            scheduleNextStep()
        }
    }
}

#Preview("ローディングドット + テキスト") {
    LoadingDotsView(
        loadingText: "LOADING",
        activeColor: .orange,
        inactiveColor: .gray.opacity(0.3)
    )
    .padding()
    .background(Color.white)
}
