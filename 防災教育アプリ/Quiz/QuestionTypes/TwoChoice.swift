//
//  TwoChoice.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/07.
//

import SwiftUI

enum TrueFalseQuizPhase: Equatable {
    case question
    case correct
    case incorrect
    case complete
}

// MARK: - 設問1件分のデータ

struct TraineeTrueFalseQuizItem: Identifiable {
    let id = UUID()
    let question: String
    let correctAnswer: Bool             // true = ◯, false = ×
    let hint: String?                   // ヒントボタンで表示する文言。nil ならヒント非表示
    let explanation: String             // 汎用解説（choiceExplanationsに個別指定がない場合のフォールバック）
    let choiceExplanations: [Bool: String]  // ◯/×それぞれの個別解説（正解・不正解どちらも対象）
}

// MARK: - 設問を汎用View向けに抽象化するプロトコル

protocol TrueFalseQuizRepresentable {
    var question: String { get }
    var correctAnswer: Bool { get }
    var hint: String? { get }
    var explanation: String { get }
    var choiceExplanations: [Bool: String] { get }
}

extension TraineeTrueFalseQuizItem: TrueFalseQuizRepresentable {}


// MARK: - ◯×2つの選択肢ボタンの見た目（色）を決めるスロット

enum TrueFalseChoiceSlot: CaseIterable, Identifiable {
    case correct   // ◯
    case incorrect  // ×

    var id: Self { self }

    var label: String {
        switch self {
        case .correct:  return "◯"
        case .incorrect: return "×"
        }
    }

    var answerValue: Bool {
        switch self {
        case .correct:  return true
        case .incorrect: return false
        }
    }

    var imageName: String {
        switch self {
        case .correct:  return "correct"
        case .incorrect: return "incorrect"
        }
    }

    // ◯=水色寄りの寒色、×=珊瑚寄りの暖色でモックアップの2択パステルに揃える
    var color: Color {
        switch self {
        case .correct:   return Color(red: 0.82, green: 0.96, blue: 0.58)
        case .incorrect: return Color(red: 0.90, green: 0.45, blue: 0.42)
        }
    }
}

enum TwoChoiceButtonState {
    case normal
    case selected
    case correctAnswer
    case wrongSelected
    case disabled
}

struct TwoChoiceButton: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let slot: TrueFalseChoiceSlot
    let state: TwoChoiceButtonState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(slot.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 80 * scale, height: 80 * scale)
                .opacity(state == .disabled ? 0.4 : 1.0)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(slot.color.opacity(state == .disabled ? 0.4 : 1.0))
                .clipShape(RoundedRectangle(cornerRadius: 28 * scale, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 28 * scale, style: .continuous)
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

struct TraineeTwoChoiceQuizView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    @ObservedObject var viewModel: TraineeQuizViewModel

    let sectionTitle: String
    let currentSectionIndex: Int
    let totalSections: Int
    let accentColor: Color
    let onHintTap: () -> Void
    let onDismiss: () -> Void

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 28 * scale) {
                TraineeProgressHeader(
                    title: sectionTitle,
                    currentSectionIndex: currentSectionIndex,
                    totalSections: totalSections,
                    phase: .quiz,
                    accentColor: accentColor,
                    onHintTap: onHintTap,
                    onDismiss: onDismiss
                )
                .padding(.bottom, 15 * scale)
                
                TraineeQuestionCard(
                    question: viewModel.currentItem.question,
                    accentColor: accentColor
                )
                .padding(.bottom, 40 * scale)

                HStack(spacing: 16 * scale) {
                    ForEach(TrueFalseChoiceSlot.allCases) { slot in
                        TwoChoiceButton(
                            slot: slot,
                            state: buttonState(for: slot),
                            action: {
                                viewModel.selectAnswer(slot.answerValue)
                            }
                        )
                    }
                }

                TraineeQuizActionButton(
                    viewModel: viewModel,
                    accentColor: accentColor
                )

                Spacer()
            }
            .padding(.horizontal, 24 * scale)
            .padding(.vertical, 10 * scale)

            TraineeAnswerResultOverlay(
                viewModel: viewModel,
                onContinue: {
                    viewModel.advance()
                }
            )
            .ignoresSafeArea(edges: .bottom)
        }
    }

    private func buttonState(for slot: TrueFalseChoiceSlot) -> TwoChoiceButtonState {
        let isSelected = viewModel.selectedAnswer == slot.answerValue

        switch viewModel.phase {
        case .question:
            return isSelected ? .selected : .normal
        case .correct:
            return isSelected ? .correctAnswer : .disabled
        case .incorrect:
            return isSelected ? .wrongSelected : .disabled
        case .complete:
            return .disabled
        }
    }
}

struct TwoChoiceQuestionContent: View {
    let item: any TrueFalseQuizRepresentable
    let phase: TrueFalseQuizPhase
    let selectedAnswer: Bool?
    let accentColor: Color
    let scale: CGFloat
    let onSelectAnswer: (Bool) -> Void

    var body: some View {
        VStack(spacing: 30 * scale) {
            TraineeQuestionCard(
                question: item.question,
                accentColor: accentColor
            )
            
            Spacer()
                .frame(height: 30 * scale)
            
            HStack(spacing: 16 * scale) {
                ForEach(TrueFalseChoiceSlot.allCases) { slot in
                    TwoChoiceButton(
                        slot: slot,
                        state: buttonState(for: slot),
                        action: { onSelectAnswer(slot.answerValue) }
                    )
                }
            }

            Spacer()
                .frame(height: 20 * scale)
        }
    }

    private func buttonState(for slot: TrueFalseChoiceSlot) -> TwoChoiceButtonState {
        let isSelected = selectedAnswer == slot.answerValue

        switch phase {
        case .question:
            return isSelected ? .selected : .normal
        case .correct:
            return isSelected ? .correctAnswer : .disabled
        case .incorrect:
            return isSelected ? .wrongSelected : .disabled
        case .complete:
            return .disabled
        }
    }
}

private let previewTraineeQuizItems: [TraineeTrueFalseQuizItem] = [
    TraineeTrueFalseQuizItem(
        question: "地震の揺れを感じたら、まず机の下に入り頭と体を守るべきである。",
        correctAnswer: true,
        hint: "「移動」より「保護」が優先です",
        explanation: "揺れている最中に動き回るのは落下物による怪我のリスクが高いため、丈夫な机の下で頭と体を守ることが最優先です。",
        choiceExplanations: [
            true: "正解です。机の下に入ることで、落下物から頭と体を守れます。",
            false: "揺れの最中に外へ飛び出すのは危険です。まずは机の下などで身を守りましょう。"
        ]
    ),
    TraineeTrueFalseQuizItem(
        question: "津波警報が出たら、荷物をまとめてから避難を開始するべきである。",
        correctAnswer: false,
        hint: "津波は数分で到達することがあります",
        explanation: "津波の到達は非常に早いため、荷物をまとめる時間すら惜しみ、即座に高台や避難場所へ向かう必要があります。",
        choiceExplanations: [
            true: "荷物をまとめる時間が命取りになります。即座の避難が最優先です。",
            false: "正解です。荷物は後回しにして、すぐに高台へ避難しましょう。"
        ]
    ),
    TraineeTrueFalseQuizItem(
        question: "地震の揺れがおさまった直後は、まず出口を確保することが大切である。",
        correctAnswer: true,
        hint: nil,
        explanation: "出口が変形や落下物でふさがれると閉じ込められる危険があるため、揺れがおさまったらまず出口を確保しましょう。",
        choiceExplanations: [
            true: "正解です。出口を確保することで、閉じ込めを防ぐことができます。",
            false: "出口の確保を後回しにすると、ドアの変形などで閉じ込められる危険があります。"
        ]
    ),
    TraineeTrueFalseQuizItem(
        question: "地震後にガス臭がする場合、換気扇のスイッチを入れて換気するのが正しい対応である。",
        correctAnswer: false,
        hint: "「スイッチ」や「火」を使う操作はNGです",
        explanation: "換気扇のスイッチ操作は電気火花を発生させる可能性があり、ガスへの引火につながる危険があります。窓を開けて換気しましょう。",
        choiceExplanations: [
            true: "換気扇のスイッチ操作は火花を発生させ、ガスに引火する危険があります。",
            false: "正解です。スイッチ類は使わず、窓を開けて換気し元栓を閉めましょう。"
        ]
    ),
    TraineeTrueFalseQuizItem(
        question: "避難中に余震が来た場合、ブロック塀の近くにいる方が安全である。",
        correctAnswer: false,
        hint: nil,
        explanation: "ブロック塀は倒壊の危険があるため、余震時はブロック塀や自動販売機、電柱などから離れる必要があります。",
        choiceExplanations: [
            true: "ブロック塀は倒壊の危険が高く、近くにいるのは危険です。",
            false: "正解です。ブロック塀からは離れて避難を続けましょう。"
        ]
    )
]

#Preview {
    TraineeTwoChoiceQuizView(
        viewModel: TraineeQuizViewModel(items: previewTraineeQuizItems),
        sectionTitle: "地震の基礎知識",
        currentSectionIndex: 2,
        totalSections: 6,
        accentColor: .purple,
        onHintTap: {
            print("ヒントタップ")
        },
        onDismiss: {
            print("閉じるタップ")
        }
    )
}
