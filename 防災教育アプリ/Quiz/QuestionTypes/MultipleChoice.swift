//
//  MultipleChoice.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/10.
//

import SwiftUI

// MARK: - 複数選択問題 Representable
protocol MultipleChoiceQuizRepresentable {
    var id: UUID { get }
    var question: String { get }
    var choices: [String] { get }
    var correctIndices: Set<Int> { get }   // 正解となる選択肢インデックスの集合（複数可）
    var explanation: String { get }
    var hintText: String { get }
}

extension MultipleChoiceQuizRepresentable {
    /// 選択した集合が正解の集合と完全一致するかで判定する。
    /// 部分点は設けず、過不足なく選べて初めて正解とする。
    func isCorrect(_ selectedIndices: Set<Int>) -> Bool {
        selectedIndices == correctIndices
    }

    var correctChoiceTexts: [String] {
        correctIndices.sorted().compactMap { choices.indices.contains($0) ? choices[$0] : nil }
    }
}

// MARK: - VETERAN 複数選択問題 Item
struct VeteranMultipleChoiceQuizItem: MultipleChoiceQuizRepresentable, Identifiable {
    let id: UUID
    let question: String
    let choices: [String]
    let correctIndices: Set<Int>
    let explanation: String
    let hintText: String

    init(
        id: UUID = UUID(),
        question: String,
        choices: [String],
        correctIndices: Set<Int>,
        explanation: String,
        hintText: String
    ) {
        self.id = id
        self.question = question
        self.choices = choices
        self.correctIndices = correctIndices
        self.explanation = explanation
        self.hintText = hintText
    }
}

enum MultipleChoiceButtonState {
    case normal
    case selected
    case correctSelected     // 採点後：選んでいて、かつ正解だった
    case incorrectSelected   // 採点後：選んでいたが、不正解だった
    case missedCorrect       // 採点後：選ばなかったが、本来正解だった
    case disabled            // 採点後：選ばなかった・正解でもない
}

struct MultipleChoiceButton: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let text: String
    let slot: QuizChoiceSlot
    let state: MultipleChoiceButtonState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 14 * scale) {
                checkmarkIcon
                Text(text)
                    .font(.system(size: 18 * scale, weight: .semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                    .foregroundColor(.black.opacity(state == .disabled ? 0.4 : 1.0))
                Spacer()
            }
            .padding(.horizontal, 18 * scale)
            .frame(maxWidth: .infinity, minHeight: 45 * scale)
            .padding(.vertical, 10 * scale)
            .background(slot.color.opacity(state == .disabled ? 0.4 : 1.0))
            .clipShape(RoundedRectangle(cornerRadius: 15 * scale, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 15 * scale, style: .continuous)
                    .stroke(borderColor, lineWidth: borderWidth * scale)
            )
        }
        .disabled(state == .correctSelected || state == .incorrectSelected || state == .missedCorrect || state == .disabled)
    }

    private var checkmarkIcon: some View {
        Image(systemName: isChecked ? "checkmark.square.fill" : "square")
            .font(.system(size: 20 * scale, weight: .semibold))
            .foregroundColor(isChecked ? .blue : .black.opacity(0.3))
    }

    private var isChecked: Bool {
        state == .selected || state == .correctSelected || state == .incorrectSelected
    }

    private var borderColor: Color {
        switch state {
        case .selected:          return .blue
        case .correctSelected:   return .green
        case .incorrectSelected: return .red
        case .missedCorrect:     return .green
        default:                 return .clear
        }
    }

    private var borderWidth: CGFloat {
        state == .normal || state == .disabled ? 0 : 3
    }
}

// MARK: - 複数選択問題コンテンツ
struct MultipleChoiceQuestionContent: View {
    let item: any MultipleChoiceQuizRepresentable
    let currentIndex: Int
    let totalCount: Int
    let phase: FourChoiceQuizPhase
    let selectedIndices: Set<Int>
    let accentColor: Color
    let scale: CGFloat
    let onToggleChoice: (Int) -> Void

    var body: some View {
        VStack(spacing: 50 * scale) {
            QuestionCard(
                question: item.question,
                questionText: "複数の選択肢を選べ",
                currentIndex: currentIndex,
                totalCount: totalCount,
                accentColor: accentColor,
                height: 170
            )

            VStack(spacing: 12 * scale) {
                ForEach(Array(item.choices.enumerated()), id: \.offset) { index, choice in
                    MultipleChoiceButton(
                        text: choice,
                        slot: QuizChoiceSlot(rawValue: index % 4) ?? .first,
                        state: choiceState(for: index),
                        action: { onToggleChoice(index) }
                    )
                }
            }
            
            Spacer()
                .frame(height: 5 * scale)
            
        }
    }

    private func choiceState(for index: Int) -> MultipleChoiceButtonState {
        switch phase {
        case .question:
            return selectedIndices.contains(index) ? .selected : .normal
        case .correct, .incorrect:
            let isCorrectChoice = item.correctIndices.contains(index)
            let wasSelected = selectedIndices.contains(index)
            if wasSelected && isCorrectChoice { return .correctSelected }
            if wasSelected && !isCorrectChoice { return .incorrectSelected }
            if !wasSelected && isCorrectChoice { return .missedCorrect }
            return .disabled
        case .complete:
            return .disabled
        }
    }
}

// MARK: - Preview用データ（複数選択）
private let previewMultipleChoiceItem = VeteranMultipleChoiceQuizItem(
    question: "地震発生後、家庭内で確認すべき危険箇所として正しいものをすべて選んでください",
    choices: ["ガス栓", "本棚などの転倒物", "冷蔵庫の中身", "スマートフォンの充電残量"],
    correctIndices: [0, 1],
    explanation: "ガス栓は火災防止のため、転倒しやすい家具は二次被害防止のため、揺れの直後に確認すべき代表的な危険箇所です。",
    hintText: "「火」と「倒れるもの」に関係する項目を考えよう"
)

#Preview("複数選択問題（セッション風）") {
    VeteranSessionPreviewWrapper(
        items: [.multipleChoice(previewMultipleChoiceItem)],
        accentColor: Color(red: 0.96, green: 0.42, blue: 0.42)
    )
}
