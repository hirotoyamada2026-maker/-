//
//  AnswerFeedback.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - 正解時の結果オーバーレイ（Duolingo風デザイン）

struct CorrectResultOverlay: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let explanation: String
    let onNext: () -> Void
    let onShowExplanation: () -> Void

    var body: some View {
        VStack(spacing: 16 * scale) {
            HStack {
                HStack(spacing: 10 * scale) {
                    Image(systemName: "checkmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26 * scale, height: 26 * scale)
                        .foregroundColor(Color(red: 0.35, green: 0.65, blue: 0.25))

                    Text("正解!")
                        .font(.system(size: 26 * scale, weight: .heavy))
                        .foregroundColor(Color(red: 0.25, green: 0.50, blue: 0.15))
                }

                Spacer()
            }

            Button(action: onShowExplanation) {
                Text("詳しい説明へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .foregroundColor(Color(red: 0.35, green: 0.65, blue: 0.25))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14 * scale)
                    .background(Color(red: 0.88, green: 0.95, blue: 0.72))
                    .clipShape(RoundedRectangle(cornerRadius: 16 * scale))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16 * scale)
                            .stroke(Color.green.opacity(0.5), lineWidth: 2 * scale)
                    )
            }

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(Color(red: 0.45, green: 0.70, blue: 0.25))
                    .clipShape(Capsule())
            }
        }
        .padding(24 * scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.88, green: 0.97, blue: 0.80))
        .clipShape(RoundedRectangle(cornerRadius: 28 * scale))
    }
}
// MARK: - 不正解時の結果オーバーレイ

struct IncorrectResultOverlay: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let correctChoiceFullText: String
    let onNext: () -> Void
    let onShowExplanation: () -> Void

    private let accentRed = Color(red: 0.85, green: 0.35, blue: 0.30)

    var body: some View {
        VStack(alignment: .leading, spacing: 16 * scale) {
            HStack {
                HStack(spacing: 10 * scale) {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 26 * scale, height: 26 * scale)
                        .foregroundColor(accentRed)

                    Text("惜しい")
                        .font(.system(size: 24 * scale, weight: .heavy))
                        .foregroundColor(accentRed)
                }

                Spacer()
            }

            Text(correctChoiceFullText)
                .font(.system(size: 18 * scale, weight: .medium))
                .foregroundColor(accentRed)

            Button(action: onShowExplanation) {
                Text("詳しい説明へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .foregroundColor(accentRed)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(Color(red: 0.99, green: 0.85, blue: 0.83))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16 * scale)
                            .stroke(accentRed.opacity(0.4), lineWidth: 1.5 * scale)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16 * scale))
            }

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(accentRed)
                    .clipShape(Capsule())
            }
        }
        .padding(24 * scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.99, green: 0.90, blue: 0.90))
        .clipShape(RoundedRectangle(cornerRadius: 28 * scale))
    }
}

// MARK: - TRAINEE正解時オーバーレイ（ゼロから新規作成）
struct TraineeCorrectOverlay: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let explanation: String
    let onNext: () -> Void

    var body: some View {
        VStack(spacing: 16 * scale) {
            HStack(spacing: 10 * scale) {
                Image(systemName: "checkmark.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 26 * scale, height: 26 * scale)
                    .foregroundColor(Color(red: 0.35, green: 0.65, blue: 0.25))

                Text("正解!")
                    .font(.system(size: 26 * scale, weight: .heavy))
                    .foregroundColor(Color(red: 0.25, green: 0.50, blue: 0.15))

                Spacer()
            }

            Text(explanation)
                .font(.system(size: 17 * scale))
                .foregroundColor(.black.opacity(0.8))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(Color(red: 0.45, green: 0.70, blue: 0.25))
                    .clipShape(Capsule())
            }
        }
        .padding(24 * scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.88, green: 0.97, blue: 0.80))
        .clipShape(RoundedRectangle(cornerRadius: 28 * scale))
    }
}

// MARK: - TRAINEE不正解時オーバーレイ（ゼロから新規作成）
struct TraineeIncorrectOverlay: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let correctAnswerText: String   // "◯" または "✕"
    let explanation: String
    let onNext: () -> Void

    private let accentRed = Color(red: 0.85, green: 0.35, blue: 0.30)

    var body: some View {
        VStack(alignment: .leading, spacing: 16 * scale) {
            HStack(spacing: 10 * scale) {
                Image(systemName: "xmark.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 26 * scale, height: 26 * scale)
                    .foregroundColor(accentRed)

                Text("惜しい")
                    .font(.system(size: 24 * scale, weight: .heavy))
                    .foregroundColor(accentRed)

                Spacer()
            }

            Text("正解は「\(correctAnswerText)」")
                .font(.system(size: 18 * scale, weight: .medium))
                .foregroundColor(accentRed)

            Text(explanation)
                .font(.system(size: 17 * scale))
                .foregroundColor(.black.opacity(0.8))
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button(action: onNext) {
                Text("次へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(accentRed)
                    .clipShape(Capsule())
            }
        }
        .padding(24 * scale)
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.99, green: 0.90, blue: 0.90))
        .clipShape(RoundedRectangle(cornerRadius: 28 * scale))
    }
}

// MARK: - TRAINEE正誤結果オーバーレイ（統合ディスパッチ）
struct TraineeAnswerResultOverlay: View {
    @ObservedObject var viewModel: TraineeQuizViewModel
    let onContinue: () -> Void

    var body: some View {
        switch viewModel.phase {
        case .correct:
            TraineeCorrectOverlay(
                explanation: viewModel.currentItem.correctExplanation,
                onNext: onContinue
            )

        case .incorrect:
            TraineeIncorrectOverlay(
                correctAnswerText: viewModel.currentItem.correctAnswerText,
                explanation: viewModel.currentItem.correctExplanation,
                onNext: onContinue
            )

        case .question, .complete:
            EmptyView()
        }
    }
}

// MARK: - AmateurQuizQuestion: 形式を問わない正解情報へのアクセス
struct AnswerResultOverlay: View {
    @ObservedObject var viewModel: AmateurQuizViewModel
    let onShowExplanation: () -> Void

    var body: some View {
        switch viewModel.phase {
        case .correct:
            CorrectResultOverlay(
                explanation: viewModel.currentQuestion.explanation,
                onNext: { viewModel.advance() },
                onShowExplanation: onShowExplanation
            )

        case .incorrect:
            IncorrectResultOverlay(
                correctChoiceFullText: viewModel.currentQuestion.correctAnswerText,
                onNext: { viewModel.advance() },
                onShowExplanation: onShowExplanation
            )

        case .question, .complete:
            EmptyView()
        }
    }
}

struct VeteranAnswerResultOverlay: View {
    @ObservedObject var viewModel: VeteranQuizViewModel
    let onShowExplanation: () -> Void

    var body: some View {
        switch viewModel.phase {
        case .correct:
            CorrectResultOverlay(
                explanation: viewModel.currentQuestion.explanation,
                onNext: { viewModel.advance() },
                onShowExplanation: onShowExplanation
            )

        case .incorrect:
            IncorrectResultOverlay(
                correctChoiceFullText: viewModel.currentQuestion.correctAnswerSummary,
                onNext: { viewModel.advance() },
                onShowExplanation: onShowExplanation
            )

        case .question, .complete:
            EmptyView()
        }
    }
}

// MARK: - 解説詳細画面（正解の帯 + キーポイント + 不正解一覧）
struct MistakeChoiceRow: Identifiable {
    let id: Int              // 元の選択肢インデックス（0〜3）
    let slot: QuizChoiceSlot // 色決定に使う既存のスロット
    let text: String         // 選択肢の解説文
}

struct MistakeExplanationView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let item: AmateurQuizQuestion
    let onContinue: () -> Void

    // 正解を除いた選択肢を、元のインデックス順のまま並べる
    private var incorrectRows: [MistakeChoiceRow] {
        switch item {
        case .fourChoice(let fourChoiceItem):
            return fourChoiceItem.choices.enumerated()
                .filter { index, _ in index != fourChoiceItem.correctIndex }
                .map { index, _ in
                    MistakeChoiceRow(
                        id: index,
                        slot: QuizChoiceSlot(rawValue: index) ?? .first,
                        text: fourChoiceItem.explanationForChoice(index)
                    )
                }
        case .fillInBlank(let fillInBlankItem):
            return fillInBlankItem.choices.enumerated()
                .filter { _, choice in choice != fillInBlankItem.correctAnswer }
                .map { index, choice in
                    MistakeChoiceRow(
                        id: index,
                        slot: QuizChoiceSlot(rawValue: index) ?? .first,
                        text: choice
                    )
                }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                Text("解説")
                    .font(.system(size: 20 * scale, weight: .bold))
                    .foregroundColor(.black.opacity(0.8))
                Spacer()
            }
            .padding(.horizontal, 20 * scale)
            .padding(.vertical, 16 * scale)

            ScrollView {
                VStack(spacing: 20 * scale) {
                    Text(item.correctAnswerText)
                        .font(.system(size: 18 * scale, weight: .bold))
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16 * scale)
                        .background(Color(red: 0.95, green: 0.62, blue: 0.62))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                    VStack(alignment: .leading, spacing: 14 * scale) {
                        Text("Keypoint")
                            .font(.system(size: 15 * scale, weight: .bold))
                            .foregroundColor(.black.opacity(0.8))
                            .padding(.horizontal, 12 * scale)
                            .padding(.vertical, 6 * scale)
                            .background(Color(red: 0.98, green: 0.75, blue: 0.35))
                            .clipShape(RoundedRectangle(cornerRadius: 6 * scale))

                        Text(item.explanation)
                            .font(.system(size: 16 * scale))
                            .foregroundColor(.black.opacity(0.85))
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Spacer()
                            .frame(height: 12 * scale)

                        Text("間違っている選択肢")
                            .font(.system(size: 15 * scale, weight: .bold))
                            .foregroundColor(.black.opacity(0.8))
                            .padding(.horizontal, 12 * scale)
                            .padding(.vertical, 6 * scale)
                            .background(Color(red: 0.98, green: 0.75, blue: 0.35))
                            .clipShape(RoundedRectangle(cornerRadius: 6 * scale))

                        VStack(alignment: .leading, spacing: 28 * scale) {
                            ForEach(incorrectRows) { row in
                                HStack(alignment: .center, spacing: 14 * scale) {
                                    Capsule()
                                        .fill(row.slot.color)
                                        .frame(width: 5 * scale)

                                    Text(row.text)
                                        .font(.system(size: 16 * scale))
                                        .foregroundColor(.black.opacity(0.85))
                                        .fixedSize(horizontal: false, vertical: true)
                                        .lineLimit(3)
                                        .minimumScaleFactor(0.7)
                                }
                            }
                        }
                    }
                    .padding(20 * scale)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16 * scale)
                            .stroke(Color.gray.opacity(0.25), lineWidth: 1 * scale)
                    )
                }
                .padding(.horizontal, 20 * scale)
                .padding(.top, 8 * scale)
                .padding(.bottom, 20 * scale)
            }

            Button(action: onContinue) {
                Text("理解した！")
                    .font(.system(size: 24 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12 * scale)
                    .background(Color(red: 0.35, green: 0.65, blue: 0.90))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20 * scale)
            .padding(.bottom, 20 * scale)
        }
        .background(Color.white)
    }
}

struct VeteranMistakeExplanationView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let item: VeteranQuizQuestion
    let onContinue: () -> Void

    /// .orderingには離散的な「間違った選択肢」が存在しないため空配列を返し、
    /// セクション自体を表示しない。.multipleChoiceは正解以外の選択肢を列挙する。
    private var incorrectRows: [MistakeChoiceRow] {
        switch item {
        case .ordering:
            return []
        case .multipleChoice(let multipleChoiceItem):
            return multipleChoiceItem.choices.enumerated()
                .filter { index, _ in !multipleChoiceItem.correctIndices.contains(index) }
                .map { index, choice in
                    MistakeChoiceRow(
                        id: index,
                        slot: QuizChoiceSlot(rawValue: index % 4) ?? .first,
                        text: choice
                    )
                }
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                Text("解説")
                    .font(.system(size: 20 * scale, weight: .bold))
                    .foregroundColor(.black.opacity(0.8))
                Spacer()
            }
            .padding(.horizontal, 20 * scale)
            .padding(.vertical, 16 * scale)

            ScrollView {
                VStack(spacing: 20 * scale) {
                    Text(item.correctAnswerSummary)
                        .font(.system(size: 18 * scale, weight: .bold))
                        .foregroundColor(.black)
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16 * scale)
                        .background(Color(red: 0.95, green: 0.62, blue: 0.62))
                        .clipShape(RoundedRectangle(cornerRadius: 16))

                    VStack(alignment: .leading, spacing: 14 * scale) {
                        Text("Keypoint")
                            .font(.system(size: 15 * scale, weight: .bold))
                            .foregroundColor(.black.opacity(0.8))
                            .padding(.horizontal, 12 * scale)
                            .padding(.vertical, 6 * scale)
                            .background(Color(red: 0.98, green: 0.75, blue: 0.35))
                            .clipShape(RoundedRectangle(cornerRadius: 6 * scale))

                        Text(item.explanation)
                            .font(.system(size: 16 * scale))
                            .foregroundColor(.black.opacity(0.85))
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        if !incorrectRows.isEmpty {
                            Spacer()
                                .frame(height: 12 * scale)

                            Text("間違っている選択肢")
                                .font(.system(size: 15 * scale, weight: .bold))
                                .foregroundColor(.black.opacity(0.8))
                                .padding(.horizontal, 12 * scale)
                                .padding(.vertical, 6 * scale)
                                .background(Color(red: 0.98, green: 0.75, blue: 0.35))
                                .clipShape(RoundedRectangle(cornerRadius: 6 * scale))

                            VStack(alignment: .leading, spacing: 28 * scale) {
                                ForEach(incorrectRows) { row in
                                    HStack(alignment: .center, spacing: 14 * scale) {
                                        Capsule()
                                            .fill(row.slot.color)
                                            .frame(width: 5 * scale)

                                        Text(row.text)
                                            .font(.system(size: 16 * scale))
                                            .foregroundColor(.black.opacity(0.85))
                                            .fixedSize(horizontal: false, vertical: true)
                                            .lineLimit(3)
                                            .minimumScaleFactor(0.7)
                                    }
                                }
                            }
                        }
                    }
                    .padding(20 * scale)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16 * scale)
                            .stroke(Color.gray.opacity(0.25), lineWidth: 1 * scale)
                    )
                }
                .padding(.horizontal, 20 * scale)
                .padding(.top, 8 * scale)
                .padding(.bottom, 20 * scale)
            }

            Button(action: onContinue) {
                Text("理解した！")
                    .font(.system(size: 24 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12 * scale)
                    .background(Color(red: 0.35, green: 0.65, blue: 0.90))
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20 * scale)
            .padding(.bottom, 20 * scale)
        }
        .background(Color.white)
    }
}

// MARK: - TrueFalseQuizRepresentable拡張に追加
extension TrueFalseQuizRepresentable {

    func explanationForAnswer(_ answer: Bool) -> String {
        choiceExplanations[answer] ?? explanation
    }

    var correctExplanation: String {
        explanationForAnswer(correctAnswer)
    }

    /// 正解が◯か✕かを短いテキストで表す（AMATEURのcorrectChoiceTextに相当）
    var correctAnswerText: String {
        correctAnswer ? "◯" : "✕"
    }
}

// MARK: - AmateurQuizAnswer.swift
enum AmateurQuizAnswer {
    case choice(index: Int)
    case text(String)
}

// 上2角だけ丸めるためのヘルパー
private struct RoundedCorner: Shape {
    var radius: CGFloat
    var corners: UIRectCorner

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
