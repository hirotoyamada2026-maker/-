//
//  QuizResultView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/02/14.
//
import SwiftUI

// MARK: - TRAINEE完了画面

struct TraineeCompletionView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let onGoHome: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            Image("treadmilldog")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 330 * scale)

            Spacer()
                .frame(height: 40 * scale)
            
            Text("TRAINING")
                .font(.system(size: 54 * scale, weight: .heavy))
                .foregroundColor(Color(red: 0.98, green: 0.7, blue: 0.30))

            Text("COMPLETE")
                .font(.system(size: 54 * scale, weight: .heavy))
                .foregroundColor(Color(red: 0.98, green: 0.7, blue: 0.30))

            Spacer()

            Button(action: onGoHome) {
                Text("ホーム画面へ")
                    .font(.system(size: 20 * scale, weight: .black))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(Color(red: 0.35, green: 0.65, blue: 0.90))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20 * scale)
            .padding(.bottom, 20 * scale)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}

// MARK: - 完了画面の結果種別

enum QuizCompletionOutcome {
    case success
    case failure

    var mascotImageName: String {
        switch self {
        case .success: return "bicyclekick"
        case .failure: return "sad1"
        }
    }

    var titleText: String {
        switch self {
        case .success: return "COMPLETE"
        case .failure: return "FAILED"
        }
    }

    var titleColor: Color {
        switch self {
        case .success: return Color(red: 0.98, green: 0.76, blue: 0.30)
        case .failure: return Color(red: 0.90, green: 0.35, blue: 0.35)
        }
    }
}

// MARK: - QuizResult(時間計測・表示用の計算プロパティを追加)

struct QuizResult {
    let correctCount: Int
    let totalCount: Int
    let elapsedSeconds: TimeInterval

    private var accuracyRatio: Double {
        guard totalCount > 0 else { return 0 }
        return Double(correctCount) / Double(totalCount)
    }

    var outcome: QuizCompletionOutcome {
        accuracyRatio >= 0.7 ? .success : .failure
    }

    var accuracyText: String {
        "\(Int(accuracyRatio * 100))%"
    }

    var timeText: String {
        let totalSeconds = Int(elapsedSeconds)
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%d:%02d", minutes, seconds)
    }

    var xpText: String {
        "+\(correctCount * 10)"
    }
}

// MARK: - 完了画面の統計カード1枚分のデータ

struct CompletionStatItem: Identifiable {
    let id = UUID()
    let iconName: String       // "target" / "clock" / "lightning"
    let label: String          // "正確性" / "時間" / "XP"
    let value: String          // "100%" / "1:39" / "+30"
    let backgroundColor: Color
}

// MARK: - 統計カード1枚分の見た目

struct CompletionStatCard: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let item: CompletionStatItem

    var body: some View {
        VStack(spacing: 10 * scale) {
            Image(item.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 56 * scale, height: 56 * scale)

            Text(item.label)
                .font(.system(size: 24 * scale, weight: .black))
                .foregroundColor(.black.opacity(0.8))

            Text(item.value)
                .font(.system(size: 22 * scale, weight: .heavy))
                .foregroundColor(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10 * scale)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: 10 * scale))
        }
        .padding(12 * scale)
        .frame(maxWidth: .infinity)
        .background(item.backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: 16 * scale))
    }
}

// MARK: - AMATEUR以上の完了画面
struct QuizCompletionView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let outcome: QuizCompletionOutcome
    let accuracyText: String   // 例: "100%"
    let timeText: String       // 例: "1:39"
    let xpText: String         // 例: "+30"
    let onGoHome: () -> Void

    private var statItems: [CompletionStatItem] {
        [
            CompletionStatItem(
                iconName: "target",
                label: "正確性",
                value: accuracyText,
                backgroundColor: Color(red: 0.80, green: 0.95, blue: 0.92)
            ),
            CompletionStatItem(
                iconName: "clock",
                label: "時間",
                value: timeText,
                backgroundColor: Color(red: 0.85, green: 0.96, blue: 0.72)
            ),
            CompletionStatItem(
                iconName: "lightning",
                label: "XP",
                value: xpText,
                backgroundColor: Color(red: 0.99, green: 0.93, blue: 0.75)
            )
        ]
    }

    var body: some View {
        VStack(spacing: 16 * scale) {
            Spacer()

            Image(outcome.mascotImageName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 260 * scale)
                .padding(.bottom, 3 * scale)

            Text(outcome.titleText)
                .font(.system(size: 54 * scale, weight: .heavy))
                .foregroundColor(outcome.titleColor)

            HStack(spacing: 12 * scale) {
                ForEach(statItems) { item in
                    CompletionStatCard(item: item)
                }
            }
            .padding(.horizontal, 20 * scale)

            Spacer()

            Button(action: onGoHome) {
                Text("ホーム画面へ")
                    .font(.system(size: 20 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(Color(red: 0.45, green: 0.75, blue: 0.95))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20 * scale)
            .padding(.bottom, 20 * scale)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.white)
    }
}


#Preview("TRAINEE完了画面") {
    TraineeCompletionView(onGoHome: { print("ホーム画面へタップ") })
}
#Preview("QuizCompletionView - 成功") {
    QuizCompletionView(
        outcome: .success,
        accuracyText: "100%",
        timeText: "1:39",
        xpText: "+30",
        onGoHome: { print("ホーム画面へタップ") }
    )
}

#Preview("QuizCompletionView - 失敗") {
    QuizCompletionView(
        outcome: .failure,
        accuracyText: "40%",
        timeText: "1:39",
        xpText: "+30",
        onGoHome: { print("ホーム画面へタップ") }
    )
}
