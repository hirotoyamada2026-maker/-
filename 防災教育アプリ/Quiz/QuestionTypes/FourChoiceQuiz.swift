//
//  AmateurFourChoiceQuiz.swift
//  防災教育アプリ
//
//  4択クイズ (amateur version) のデータモデル
//

import SwiftUI

// MARK: - 設問1件分のデータ

struct AmateurFourChoiceQuizItem: Identifiable {
    let id = UUID()
    let question: String
    let choices: [String]              // 必ず4つ
    let correctIndex: Int              // choices の正解インデックス（0〜3）
    let hint: String                  // ヒントボタンで表示する文言。nil ならヒント非表示
    let explanation: String            // 汎用解説（choiceExplanationsに個別指定がない場合のフォールバック）
    let choiceExplanations: [Int: String]  // 選択肢インデックスごとの個別解説（正解・不正解どちらも対象）
}

// MARK: - 設問を汎用View向けに抽象化するプロトコル
protocol FourChoiceQuizRepresentable {
    var question: String { get }
    var choices: [String] { get }
    var correctIndex: Int { get }
    var hint: String { get }
    var explanation: String { get }
    var choiceExplanations: [Int: String] { get }
    
}


extension AmateurFourChoiceQuizItem: FourChoiceQuizRepresentable {}


extension FourChoiceQuizRepresentable {
    func explanationForChoice(_ index: Int) -> String {
        choiceExplanations[index] ?? explanation
    }
    /// IncorrectResultOverlayの「正解の選択肢を一言表示する」用途で使う。
    var correctChoiceText: String {
        guard choices.indices.contains(correctIndex) else { return "" }
        return choices[correctIndex]
    }

    /// 正解の選択肢に対応する解説（choiceExplanationsからcorrectIndexを引くショートカット）
    var correctExplanation: String {
        explanationForChoice(correctIndex)
    }
}
// MARK: - 4つの選択肢ボタンの見た目（色）を決めるスロット

enum QuizChoiceSlot: Int, CaseIterable, Identifiable {
    case first = 0
    case second = 1
    case third = 2
    case fourth = 3

    var id: Int { rawValue }

    // モックアップに合わせたパステルカラー（ピンク・オレンジ・ラベンダー・ライム）
    var color: Color {
        switch self {
        case .first:  return Color(red: 0.95, green: 0.62, blue: 0.62)
        case .second: return Color(red: 0.98, green: 0.82, blue: 0.55)
        case .third:  return Color(red: 0.80, green: 0.83, blue: 0.97)
        case .fourth: return Color(red: 0.82, green: 0.96, blue: 0.58)
        }
    }
}

// MARK: - クイズ1問の進行状態

enum FourChoiceQuizPhase {
    case question
    case correct
    case incorrect
    case complete
}

struct FourChoiceButton: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let text: String
    let slot: QuizChoiceSlot
    let state: FourChoiceButtonState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.system(size: 18 * scale, weight: .semibold))
                .foregroundColor(.black.opacity(state == .disabled ? 0.4 : 1.0))
                .frame(maxWidth: .infinity, minHeight: 32 * scale)
                .padding(.vertical, 15 * scale)
                .background(slot.color.opacity(state == .disabled ? 0.4 : 1.0))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(borderColor, lineWidth: borderWidth * scale)
                )
        }
        .disabled(state == .disabled || state == .correctAnswer || state == .wrongSelected)
    }

    private var borderColor: Color {
        switch state {
        case .selected: return .blue
        case .correctAnswer: return .green
        case .wrongSelected: return .red
        default: return .clear
        }
    }

    private var borderWidth: CGFloat {
        state == .normal || state == .disabled ? 0 : 3
    }
}

// MARK: - 4択問題コンテンツ
struct FourChoiceQuestionContent: View {
    let item: any FourChoiceQuizRepresentable
    let currentIndex: Int
    let totalCount: Int
    let phase: FourChoiceQuizPhase
    let selectedIndex: Int?
    let accentColor: Color
    let scale: CGFloat
    let onSelectChoice: (Int) -> Void

    var body: some View {
        VStack(spacing: 30 * scale) {
            QuestionCard(
                question: item.question,
                questionText: "適切な選択肢を選べ",
                currentIndex: currentIndex,
                totalCount: totalCount,
                accentColor: accentColor,
                height: 150
            )

            VStack(spacing: 12 * scale) {
                ForEach(Array(item.choices.enumerated()), id: \.offset) { index, choice in
                    FourChoiceButton(
                        text: choice,
                        slot: QuizChoiceSlot(rawValue: index) ?? .first,
                        state: choiceState(for: index),
                        action: { onSelectChoice(index) }
                    )
                }
            }
            
            Spacer()
                .frame(height: 20 * scale)
        }
    }

    private func choiceState(for index: Int) -> FourChoiceButtonState {
        switch phase {
        case .question:
            return selectedIndex == index ? .selected : .normal
        case .correct, .incorrect:
            if index == item.correctIndex {
                return .correctAnswer
            } else if index == selectedIndex {
                return .wrongSelected
            } else {
                return .disabled
            }
        case .complete:
            return .disabled
        }
    }
}

// MARK: - 穴埋め問題コンテンツ（仮実装）
private struct BlankQuestionContentPlaceholder: View {
    let scale: CGFloat

    var body: some View {
        VStack(spacing: 12 * scale) {
            Image(systemName: "hammer.fill")
                .font(.system(size: 32 * scale))
                .foregroundStyle(.secondary)
            Text("穴埋め問題UIは未実装です")
                .font(.system(size: 15 * scale, weight: .medium))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40 * scale)
    }
}

// MARK: - 設問カード
struct QuestionCard: View {
    let question: String
    let questionText: String
    let currentIndex: Int
    let totalCount: Int
    let accentColor: Color
    let height: CGFloat
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(alignment: .leading, spacing: 16 * scale) {
            HStack(spacing: 10 * scale) {
                Image("question")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 38 * scale, height: 38 * scale)

                Text(questionText)
                    .font(.system(size: 25 * scale, weight: .bold))
                    .foregroundColor(AppColor.Blue.deep)
            }

            Spacer()
                .frame(height: 1 * scale)
            
            Text(question)
                .font(.system(size: 20 * scale, weight: .medium))
                .foregroundColor(.black)
                .lineLimit(2)
                .minimumScaleFactor(0.7)
                .lineSpacing(6 * scale)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Spacer()
                .frame(height: 1 * scale)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(minHeight: 150 * scale)
    }
}

