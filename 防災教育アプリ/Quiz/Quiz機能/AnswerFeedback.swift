//
//  AnswerFeedback.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - 正解時の結果オーバーレイ
// 不正解版(IncorrectResultOverlayなど)とは意図的に別structにしている。
// 色・文言・将来の演出(正解時だけ紙吹雪を出す等)がそれぞれ独立して変更できるようにするため。

struct CorrectResultOverlay: View {
    @Environment(\.screenUI) private var screenUI

    let explanation: String
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 20 * screenUI.scale) {
            Text("正解")
                .font(.system(size: 34 * screenUI.scale, weight: .heavy))
                .foregroundColor(Color(red: 0.16, green: 0.35, blue: 0.10))

            Text(explanation)
                .font(.system(size: 17 * screenUI.scale))
                .foregroundColor(.black.opacity(0.75))
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 25 * screenUI.scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 10 * screenUI.scale)
                    .background(Color(red: 0.45, green: 0.70, blue: 0.25))
                    .clipShape(Capsule())
            }
        }
        .padding(28 * screenUI.scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.92, green: 0.98, blue: 0.89))
        .clipShape(
            RoundedRectangle(cornerRadius: 28 * screenUI.scale)
        )
    }
}

// MARK: - 不正解時の結果オーバーレイ

struct IncorrectResultOverlay: View {
    @Environment(\.screenUI) private var screenUI

    let selectedChoiceText: String     // 「なぜ○○はダメなのか」の○○部分
    let selectedChoiceExplanation: String
    let correctChoiceText: String      // 「なぜ○○は正解なのか」の○○部分
    let correctChoiceExplanation: String
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 20 * screenUI.scale) {
            Text("不正解")
                .font(.system(size: 34 * screenUI.scale, weight: .heavy))
                .foregroundColor(Color(red: 0.45, green: 0.10, blue: 0.10))

            VStack(alignment: .leading, spacing: 6 * screenUI.scale) {
                Text("なぜ\(selectedChoiceText)はダメなのか")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(.black)

                Text(selectedChoiceExplanation)
                    .font(.system(size: 16 * screenUI.scale))
                    .foregroundColor(.black.opacity(0.75))
                    .padding(.leading, 16 * screenUI.scale)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            VStack(alignment: .leading, spacing: 6 * screenUI.scale) {
                Text("なぜ\(correctChoiceText)は正解なのか")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(.black)

                Text(correctChoiceExplanation)
                    .font(.system(size: 16 * screenUI.scale))
                    .foregroundColor(.black.opacity(0.75))
                    .padding(.leading, 16 * screenUI.scale)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 20 * screenUI.scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(Color(red: 0.90, green: 0.35, blue: 0.35))
                    .clipShape(Capsule())
            }
        }
        .padding(28 * screenUI.scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.99, green: 0.90, blue: 0.90))
        .clipShape(
            RoundedRectangle(cornerRadius: 28 * screenUI.scale)
        )
    }
}

// MARK: - 正誤結果オーバーレイ（統合ディスパッチ）

struct AnswerResultOverlay: View {
    @ObservedObject var viewModel: AmateurQuizViewModel

    var body: some View {
        switch viewModel.phase {
        case .correct:
            CorrectResultOverlay(
                explanation: correctExplanation,
                onNext: { viewModel.advance() }
            )

        case .incorrect:
            IncorrectResultOverlay(
                selectedChoiceText: selectedChoiceNumber,
                selectedChoiceExplanation: selectedExplanation,
                correctChoiceText: correctChoiceNumber,
                correctChoiceExplanation: correctExplanation,
                onNext: { viewModel.advance() }
            )

        case .question, .complete:
            EmptyView()
        }
    }

    // MARK: - データ組み立て（このOverlayだけの責務）

    private var correctExplanation: String {
        viewModel.currentItem.explanationForChoice(viewModel.currentItem.correctIndex)
    }

    private var selectedExplanation: String {
        guard let selectedIndex = viewModel.selectedIndex else { return "" }
        return viewModel.currentItem.explanationForChoice(selectedIndex)
    }

    private var correctChoiceNumber: String {
        "\(viewModel.currentItem.correctIndex + 1)"
    }

    private var selectedChoiceNumber: String {
        guard let selectedIndex = viewModel.selectedIndex else { return "" }
        return "\(selectedIndex + 1)"
    }
}

#Preview("正解オーバーレイ") {
    ScreenUIProvider {
        ZStack(alignment: .bottom) {
            

            CorrectResultOverlay(
                explanation: "机やテーブルの下に入ることで、落下物から頭と体を守れます。これが最優先の行動です。",
                onNext: { print("次へタップ") }
            )
        }
    }
}

#Preview("不正解オーバーレイ") {
    ScreenUIProvider {
        ZStack(alignment: .bottom) {

            IncorrectResultOverlay(
                selectedChoiceText: "2",
                selectedChoiceExplanation: "揺れている最中に外へ飛び出すと、看板や窓ガラスなどの落下物で怪我をする危険があります。",
                correctChoiceText: "1",
                correctChoiceExplanation: "机やテーブルの下に入ることで、落下物から頭と体を守れます。これが最優先の行動です。",
                onNext: { print("次へタップ") }
            )
        }
    }
}
