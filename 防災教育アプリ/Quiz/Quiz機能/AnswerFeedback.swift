//
//  AnswerFeedback.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - 正解時の結果オーバーレイ（Duolingo風デザイン）

struct CorrectResultOverlay: View {
    @Environment(\.screenUI) private var screenUI

    let explanation: String
    let onNext: () -> Void
    let onShowExplanation: () -> Void

    var body: some View {
        VStack(spacing: 16 * screenUI.scale) {
            HStack {
                HStack(spacing: 10 * screenUI.scale) {
                    Image(systemName: "checkmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26 * screenUI.scale, height: 26 * screenUI.scale)
                        .foregroundColor(Color(red: 0.35, green: 0.65, blue: 0.25))

                    Text("正解!")
                        .font(.system(size: 26 * screenUI.scale, weight: .heavy))
                        .foregroundColor(Color(red: 0.25, green: 0.50, blue: 0.15))
                }

                Spacer()
            }

            Button(action: onShowExplanation) {
                Text("詳しい説明へ")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(Color(red: 0.35, green: 0.65, blue: 0.25))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14 * screenUI.scale)
                    .background(Color(red: 0.88, green: 0.95, blue: 0.72))
                    .clipShape(RoundedRectangle(cornerRadius: 16 * screenUI.scale))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16 * screenUI.scale)
                            .stroke(Color.green.opacity(0.5), lineWidth: 2 * screenUI.scale)
                    )
            }

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(Color(red: 0.45, green: 0.70, blue: 0.25))
                    .clipShape(Capsule())
            }
        }
        .padding(24 * screenUI.scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.88, green: 0.97, blue: 0.80))
        .clipShape(RoundedRectangle(cornerRadius: 28 * screenUI.scale))
    }
}

// MARK: - 不正解時の結果オーバーレイ

struct IncorrectResultOverlay: View {
    @Environment(\.screenUI) private var screenUI

    let correctChoiceFullText: String
    let onNext: () -> Void
    let onShowExplanation: () -> Void

    private let accentRed = Color(red: 0.85, green: 0.35, blue: 0.30)

    var body: some View {
        VStack(alignment: .leading, spacing: 16 * screenUI.scale) {
            HStack {
                HStack(spacing: 10 * screenUI.scale) {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26 * screenUI.scale, height: 26 * screenUI.scale)
                        .foregroundColor(accentRed)

                    Text("惜しい")
                        .font(.system(size: 24 * screenUI.scale, weight: .heavy))
                        .foregroundColor(accentRed)
                }

                Spacer()
            }

            Text(correctChoiceFullText)
                .font(.system(size: 18 * screenUI.scale, weight: .medium))
                .foregroundColor(accentRed)

            Button(action: onShowExplanation) {
                Text("詳しい説明へ")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(accentRed)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(Color(red: 0.99, green: 0.85, blue: 0.83))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16 * screenUI.scale)
                            .stroke(accentRed.opacity(0.4), lineWidth: 1.5 * screenUI.scale)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16 * screenUI.scale))
            }

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(accentRed)
                    .clipShape(Capsule())
            }
        }
        .padding(24 * screenUI.scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.99, green: 0.90, blue: 0.90))
        .clipShape(RoundedRectangle(cornerRadius: 28 * screenUI.scale))
    }
}

// MARK: - 正誤結果オーバーレイ（統合ディスパッチ）

struct AnswerResultOverlay: View {
    @ObservedObject var viewModel: AmateurQuizViewModel
    let onShowExplanation: () -> Void

    var body: some View {
        switch viewModel.phase {
        case .correct:
            CorrectResultOverlay(
                explanation: correctExplanation,
                onNext: { viewModel.advance() },
                onShowExplanation: onShowExplanation
            )

        case .incorrect:
            IncorrectResultOverlay(
                correctChoiceFullText: viewModel.currentItem.correctChoiceText,
                onNext: { viewModel.advance() },
                onShowExplanation: onShowExplanation
            )

        case .question, .complete:
            EmptyView()
        }
    }

    private var correctExplanation: String {
        viewModel.currentItem.correctExplanation
    }
}
// MARK: - 解説詳細画面（正解の帯 + キーポイント + 不正解一覧）
// MARK: - 不正解選択肢1行分の表示データ
// 色は既存のQuizChoiceSlotをそのまま再利用する（新しい色定義を増やさない）

struct MistakeChoiceRow: Identifiable {
    let id: Int              // 元の選択肢インデックス（0〜3）
    let slot: QuizChoiceSlot // 色決定に使う既存のスロット
    let text: String         // 選択肢の解説文
}

struct MistakeExplanationView: View {
    @Environment(\.screenUI) private var screenUI

    let item: any FourChoiceQuizRepresentable
    let onContinue: () -> Void

    // 正解を除いた3択を、元のインデックス順のまま並べる
    private var incorrectRows: [MistakeChoiceRow] {
        item.choices.enumerated()
            .filter { index, _ in index != item.correctIndex }
            .map { index, text in
                MistakeChoiceRow(
                    id: index,
                    slot: QuizChoiceSlot(rawValue: index) ?? .first,
                    text: item.explanationForChoice(index)
                )
            }
    }

    var body: some View {
        VStack(spacing: 0) {
            // 上部ナビゲーションバー
            HStack {

                Spacer()

                Text("解説")
                    .font(.system(size: 20 * screenUI.scale, weight: .bold))
                    .foregroundColor(.black.opacity(0.8))

                Spacer()

            }
            .padding(.horizontal, 20 * screenUI.scale)
            .padding(.vertical, 16 * screenUI.scale)

            VStack(spacing: 20 * screenUI.scale) {
                // 正解の選択肢を示す帯
                Text(item.correctChoiceText)
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .foregroundColor(.black)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(Color(red: 0.95, green: 0.62, blue: 0.62))
                    .clipShape(RoundedRectangle(cornerRadius: 16))

                // キーポイント枠
                VStack(alignment: .leading, spacing: 14 * screenUI.scale) {
                    Text("Keypoint")
                        .font(.system(size: 15 * screenUI.scale, weight: .bold))
                        .foregroundColor(.black.opacity(0.8))
                        .padding(.horizontal, 12 * screenUI.scale)
                        .padding(.vertical, 6 * screenUI.scale)
                        .background(Color(red: 0.98, green: 0.75, blue: 0.35))
                        .clipShape(RoundedRectangle(cornerRadius: 6 * screenUI.scale))

                    Text(item.correctExplanation)
                        .font(.system(size: 16 * screenUI.scale))
                        .foregroundColor(.black.opacity(0.85))
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Spacer()
                        .frame(height: 12 * screenUI.scale)

                    Text("間違っている選択肢")
                        .font(.system(size: 15 * screenUI.scale, weight: .bold))
                        .foregroundColor(.black.opacity(0.8))
                        .padding(.horizontal, 12 * screenUI.scale)
                        .padding(.vertical, 6 * screenUI.scale)
                        .background(Color(red: 0.98, green: 0.75, blue: 0.35))
                        .clipShape(RoundedRectangle(cornerRadius: 6 * screenUI.scale))

                    VStack(alignment: .leading, spacing: 28 * screenUI.scale) {
                        ForEach(incorrectRows) { row in
                            HStack(alignment: .center, spacing: 14 * screenUI.scale) {
                                Capsule()
                                    .fill(row.slot.color)
                                    .frame(width: 5 * screenUI.scale)

                                Text(row.text)
                                    .font(.system(size: 16 * screenUI.scale))
                                    .foregroundColor(.black.opacity(0.85))
                                    .fixedSize(horizontal: false, vertical: true)
                                    .lineLimit(3)
                                    .minimumScaleFactor(0.7)
                            }
                        }
                    }
                }
                .padding(20 * screenUI.scale)
                .frame(maxWidth: .infinity)
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 16 * screenUI.scale)
                        .stroke(Color.gray.opacity(0.25), lineWidth: 1 * screenUI.scale)
                )
            }
            .padding(.horizontal, 20 * screenUI.scale)
            .padding(.top, 8 * screenUI.scale)
            .padding(.bottom, 20 * screenUI.scale)
        

            Button(action: onContinue) {
                Text("理解した！")
                    .font(.system(size: 24 * screenUI.scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12 * screenUI.scale)
                    .background(Color(red: 0.35, green: 0.65, blue: 0.90))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20 * screenUI.scale)
            .padding(.bottom, 20 * screenUI.scale)
        }
        .background(Color.white)
    }
}

#Preview("正解オーバーレイ") {
    ScreenUIProvider {
        ZStack(alignment: .bottom) {
            Color(red: 0.98, green: 0.87, blue: 0.87)
                .ignoresSafeArea()

            CorrectResultOverlay(
                explanation: "机やテーブルの下に入ることで、落下物から頭と体を守れます。これが最優先の行動です。",
                onNext: { print("次へタップ") },
                onShowExplanation: { print("詳しい説明へタップ") }
            )
        }
    }
}

#Preview("Mistake Explanation") {
    ScreenUIProvider {
        MistakeExplanationView(
            item: AmateurFourChoiceQuizItem(
                question: "地震が発生した瞬間、まず取るべき行動はどれ?",
                choices: [
                    "机の下に入り、頭と体を守る",
                    "急いで外に飛び出す",
                    "エレベーターで避難する",
                    "窓を開けて外の様子を確認する"
                ],
                correctIndex: 0,
                hint: nil,
                explanation: "揺れている最中に外へ飛び出すと危険です。",
                choiceExplanations: [
                    0: "机やテーブルの下に入ることで、落下物から頭と体を守れます。これが最優先の行動です。",
                    1: "揺れている最中に外へ飛び出すと、看板や窓ガラスなどの落下物で怪我をする危険があります。",
                    2: "地震時はエレベーターが停止・閉じ込めのリスクがあるため絶対に使用してはいけません。",
                    3: "窓を開ける行為は落下物やガラスの飛散に巻き込まれる危険があり、優先すべき行動ではありません。"
                ]
            ),
            onContinue: { print("continue tapped") }
        )
    }
}

#Preview("不正解オーバーレイ(正解選択肢を一言表示)") {
    ScreenUIProvider {
        ZStack(alignment: .bottom) {
            Color(red: 0.98, green: 0.87, blue: 0.87)
                .ignoresSafeArea()

            IncorrectResultOverlay(
                correctChoiceFullText: "机の下に入り、頭と体を守る",
                onNext: { print("次へタップ") },
                onShowExplanation: { print("詳しい説明へタップ") }
            )
        }
    }
}
