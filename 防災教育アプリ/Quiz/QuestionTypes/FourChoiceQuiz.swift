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
    let hint: String?                  // ヒントボタンで表示する文言。nil ならヒント非表示
    let explanation: String            // 汎用解説（choiceExplanationsに個別指定がない場合のフォールバック）
    let choiceExplanations: [Int: String]  // 選択肢インデックスごとの個別解説（正解・不正解どちらも対象）
}

// MARK: - 設問を汎用View向けに抽象化するプロトコル

protocol FourChoiceQuizRepresentable {
    var question: String { get }
    var choices: [String] { get }
    var correctIndex: Int { get }
    var hint: String? { get }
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
    @Environment(\.screenUI) private var screenUI
    let text: String
    let slot: QuizChoiceSlot
    let state: FourChoiceButtonState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.system(size: 17 * screenUI.scale, weight: .semibold))
                .foregroundColor(.black.opacity(state == .disabled ? 0.4 : 1.0))
                .frame(maxWidth: .infinity, minHeight: 32 * screenUI.scale)
                .padding(.vertical, 18 * screenUI.scale)
                .background(slot.color.opacity(state == .disabled ? 0.4 : 1.0))
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(borderColor, lineWidth: borderWidth * screenUI.scale)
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

// MARK: - メイン画面：AMATEUR 4択クイズ（全クエスト共通レイアウト）


struct AmateurFourChoiceQuizView: View {

    @StateObject private var viewModel: AmateurQuizViewModel
    @Environment(\.screenUI) private var screenUI
    private let accentColor: Color
    @State private var isShowingHint: Bool = false
    @State private var isShowingExplanation: Bool = false

    init(
        items: [any FourChoiceQuizRepresentable],
        accentColor: Color = Color(red: 0.96, green: 0.42, blue: 0.42),
        onComplete: @escaping (QuizResult) -> Void
    ) {
        _viewModel = StateObject(wrappedValue: AmateurQuizViewModel(items: items, onComplete: onComplete))
        self.accentColor = accentColor
    }

    var body: some View {
        ZStack(alignment: .bottom)  {
            VStack(spacing: 30 * screenUI.scale) {
                // AmateurFourChoiceQuizView 内、QuizProgressHeaderの呼び出し部分
                QuizProgressHeader(
                    totalCount: viewModel.totalCount,
                    correctCount: viewModel.correctCount,
                    hintAvailable: viewModel.currentItem.hint != nil,
                    hasUsedHint: viewModel.hasUsedHint,
                    accentColor: accentColor,
                    onHintTap: {
                        viewModel.useHint()
                        isShowingHint = true
                    },
                    onDismiss: {
                        // 現時点では仮実装。確認ダイアログは後日実装予定。
                    }
                )

                QuestionCard(
                    question: viewModel.currentItem.question,
                    currentIndex: viewModel.currentIndex,
                    totalCount: viewModel.totalCount,
                    accentColor: accentColor
                )

                VStack(spacing: 12 * screenUI.scale) {
                    ForEach(Array(viewModel.currentItem.choices.enumerated()), id: \.offset) { index, choice in
                        FourChoiceButton(
                            text: choice,
                            slot: QuizChoiceSlot(rawValue: index) ?? .first,
                            state: choiceState(for: index),
                            action: { viewModel.selectChoice(index) }
                        )
                    }
                }

                QuizActionButton(viewModel: viewModel, accentColor: accentColor)
            }
            .padding(.horizontal, 24 * screenUI.scale)
            .padding(.vertical, 20 * screenUI.scale)
            .background(accentColor.opacity(0.05))
            AnswerResultOverlay(
                viewModel: viewModel,
                onShowExplanation: {
                    isShowingExplanation = true
                }
            )
            
            // ヒントバブル：画面中央に表示
            if isShowingHint, let hint = viewModel.currentItem.hint {
                Color.black.opacity(0.25)
                    .ignoresSafeArea()
                    .onTapGesture { isShowingHint = false }

                HintBubbleView(
                    hintText: hint,
                    onAcknowledge: { isShowingHint = false },
                    accentColor: accentColor
                )
                .padding(.horizontal, 14 * screenUI.scale)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.phase)
        .sheet(isPresented: $isShowingExplanation) {
            MistakeExplanationView(
                item: viewModel.currentItem,
                onContinue: {
                    isShowingExplanation = false
                }
            )
        }
    }

    private func choiceState(for index: Int) -> FourChoiceButtonState {
        switch viewModel.phase {
        case .question:
            return viewModel.selectedIndex == index ? .selected : .normal
        case .correct, .incorrect:
            if index == viewModel.currentItem.correctIndex {
                return .correctAnswer
            } else if index == viewModel.selectedIndex {
                return .wrongSelected
            } else {
                return .disabled
            }
        case .complete:
            return .disabled
        }
    }
}

// MARK: - Preview用モックデータ（地震クエスト想定）

private let previewQuizItems: [AmateurFourChoiceQuizItem] = [
    AmateurFourChoiceQuizItem(
        question: "地震が発生した瞬間、まず取るべき行動はどれ?",
        choices: [
            "机の下に入り、頭と体を守る",
            "急いで外に飛び出す",
            "エレベーターで避難する",
            "窓を開けて外の様子を確認する"
        ],
        correctIndex: 0,
        hint: "揺れている最中は「移動」より「保護」を優先しよう",
        explanation: "揺れている最中に外へ飛び出すと、看板や窓ガラスの落下物で怪我をする危険があります。まずは丈夫な机の下などで体を守りましょう。",
        choiceExplanations: [
            0: "机やテーブルの下に入ることで、落下物から頭と体を守れます。これが最優先の行動です。",
            1: "揺れている最中に外へ飛び出すと、看板や窓ガラスなどの落下物で怪我をする危険があります。",
            2: "地震時はエレベーターが停止・閉じ込めのリスクがあるため絶対に使用してはいけません。",
            3: "窓を開ける行為は落下物やガラスの飛散に巻き込まれる危険があり、優先すべき行動ではありません。"
        ]
    ),
    AmateurFourChoiceQuizItem(
        question: "由比ヶ浜にいるときに強い地震を感じた。次に取るべき行動は?",
        choices: [
            "荷物をまとめてから移動する",
            "高台や避難ビルへすぐに向かう",
            "波の様子を見てから判断する",
            "その場で座って様子を見る"
        ],
        correctIndex: 1,
        hint: "海岸にいる時は「時間との勝負」になる場所です",
        explanation: "海岸付近では津波の到達が早いため、揺れがおさまったらすぐに高台や指定避難場所へ向かう必要があります。",
        choiceExplanations: [
            0: "荷物をまとめる時間が命取りになります。津波は数分で到達することがあるため、即座の避難が最優先です。",
            1: "海岸付近では津波の到達が早いため、揺れがおさまったらすぐに高台や指定避難場所へ向かう必要があります。",
            2: "波の様子を見てから判断するのでは避難が手遅れになります。「見てから逃げる」のではなく即座に避難してください。",
            3: "その場に留まることは、津波の到達時間を考えると非常に危険な判断です。"
        ]
    ),
    AmateurFourChoiceQuizItem(
        question: "自宅で地震に遭遇し、揺れがおさまった直後にすべきことは?",
        choices: [
            "すぐに火を消しに行く",
            "出口を確保し、火の元を確認する",
            "テレビでニュースを見続ける",
            "近所の様子を写真に撮る"
        ],
        correctIndex: 1,
        hint: nil,
        explanation: "揺れの最中に火を消しに行くのは危険です。おさまった後にまず出口を確保し、その後で火の元を確認しましょう。",
        choiceExplanations: [
            0: "揺れている最中や直後すぐに火に近づくのは、転倒物や火傷のリスクがあり危険です。",
            1: "出口を確保することで閉じ込めを防ぎ、その後落ち着いて火の元を確認することで二次災害を防げます。",
            2: "情報収集より先に、身の安全と避難経路の確保を優先すべきです。",
            3: "この段階で写真撮影を優先する行動は、身の安全確保よりも後回しにすべきです。"
        ]
    ),
    AmateurFourChoiceQuizItem(
        question: "地震後、ガス臭がする場合の正しい対応は?",
        choices: [
            "換気扇のスイッチを入れる",
            "窓を開けて換気し、ガスの元栓を閉める",
            "電気をつけて確認する",
            "ライターで確認する"
        ],
        correctIndex: 1,
        hint: "「スイッチ」や「火」を使う操作はNGです",
        explanation: "換気扇や照明のスイッチ操作、火気の使用は引火の危険があります。窓を開けて換気し、元栓を閉めるのが安全です。",
        choiceExplanations: [
            0: "換気扇のスイッチ操作は電気火花を発生させる可能性があり、ガスに引火する危険があります。",
            1: "窓を開けて換気し、ガスの元栓を閉めることで、引火の危険を避けながら安全にガス漏れへ対処できます。",
            2: "照明のスイッチ操作も電気火花のリスクがあるため、ガス臭がする状況では絶対に行ってはいけません。",
            3: "ライターなどの火気の使用は、ガスへの引火につながる非常に危険な行為です。"
        ]
    ),
    AmateurFourChoiceQuizItem(
        question: "避難場所への移動中、余震が来た場合の行動として正しいのは?",
        choices: [
            "全力で走って避難場所を目指す",
            "ブロック塀や自動販売機から離れる",
            "電柱の近くで様子を見る",
            "橋の上で立ち止まる"
        ],
        correctIndex: 1,
        hint: nil,
        explanation: "ブロック塀や自動販売機、電柱などは倒壊・転倒の危険があるため、余震時はそれらから離れることが重要です。",
        choiceExplanations: [
            0: "全力で走ることは転倒や周囲の状況を見落とすリスクを高め、かえって危険です。",
            1: "ブロック塀や自動販売機は倒壊・転倒の危険があるため、余震時はそれらから離れることが重要です。",
            2: "電柱も倒壊や電線の切断による感電のリスクがあるため、近づくべきではありません。",
            3: "橋の上は落下物や構造物の損傷リスクがあり、立ち止まるべき場所ではありません。"
        ]
    )
]

#Preview("４択問題（ヒントあり）") {
    ScreenUIProvider {
        AmateurFourChoiceQuizView(
            items: previewQuizItems,
            accentColor: Color(red: 0.96, green: 0.42, blue: 0.42),
            onComplete: { result in
                print("Quiz finished: \(result.correctCount)/\(result.totalCount)")
            }
        )
    }
}
