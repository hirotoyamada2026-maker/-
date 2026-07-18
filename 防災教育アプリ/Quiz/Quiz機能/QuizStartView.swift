//
//  QuizStartView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/05.
//

import SwiftUI

// MARK: - AMATEUR スタート画面（ローディング演出 → スタートボタン表示）

struct AmateurQuizStartView: View {
    let onStart: () -> Void
    private var scale: CGFloat { ScreenUI.current.scale }

    /// LOADING演出を見せる時間。この秒数が経過すると自動的にスタートボタンへ切り替わる。
    var loadingDuration: TimeInterval = 3.8

    @State private var isReadyToStart: Bool = false

    var body: some View {
        VStack(spacing: 28 * scale) {
            Spacer()

            Image("quiz")
                .resizable()
                .scaledToFit()
                .frame(width: 310 * scale, height: 340 * scale)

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
                loadingText: "準備はオッケー？",
                activeColor: AppColor.Green.vivid,
                inactiveColor: AppColor.Green.vivid.opacity(0.3)
            )
            .transition(.opacity)
        }
    }
}

struct VeteranQuizStartView: View {
    let onStart: () -> Void
    private var scale: CGFloat { ScreenUI.current.scale }

    /// LOADING演出を見せる時間。この秒数が経過すると自動的にスタートボタンへ切り替わる。
    var loadingDuration: TimeInterval = 3.8

    @State private var isReadyToStart: Bool = false

    var body: some View {
        VStack(spacing: 28 * scale) {
            Spacer()

            Image("quiz")
                .resizable()
                .scaledToFit()
                .frame(width: 310 * scale, height: 340 * scale)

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
                backgroundColor: AppColor.Orange.vivid
            )
                .transition(.opacity.combined(with: .scale(scale: 0.9)))
        } else {
            LoadingDotsView(
                loadingText: "準備はオッケー？",
                activeColor: AppColor.Orange.vivid,
                inactiveColor: AppColor.Orange.vivid.opacity(0.3)
            )
            .transition(.opacity)
        }
    }
}

// MARK: - スタートボタン（紫〜青のカプセル型、汎用部品として独立）

struct QuizStartButton: View {
    let title: String
    let action: () -> Void
    var backgroundColor: Color

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 28 * scale, weight: .heavy))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 22 * scale)
                .background(backgroundColor)
                .clipShape(Capsule())
                .shadow(color: backgroundColor.opacity(0.35), radius: 10 * scale, y: 6 * scale)
        }
        .padding(.horizontal, 24 * scale)
    }
}
