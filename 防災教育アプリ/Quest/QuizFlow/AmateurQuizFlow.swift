//
//  AmateurQuizFlow.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/10.
//

import SwiftUI

struct AmateurQuizSessionView: View {

    @ObservedObject var viewModel: AmateurQuizViewModel
    private var scale: CGFloat { ScreenUI.current.scale }
    let accentColor: Color
    @State private var isShowingHint: Bool = false
    @State private var isShowingExplanation: Bool = false

    var body: some View {
        quizContent
    }

    private var quizContent: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 30 * scale) {
                QuizProgressHeader(
                    totalCount: viewModel.totalCount,
                    correctCount: viewModel.correctCount,
                    hintAvailable: true,
                    currentIndex: viewModel.currentIndex,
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

                questionContent
                    .frame(height: 520 * scale)

                QuizActionButton(viewModel: viewModel)
            }
            .padding(.horizontal, 24 * scale)
            .padding(.vertical, 20 * scale)

            AnswerResultOverlay(
                viewModel: viewModel,
                onShowExplanation: {
                    isShowingExplanation = true
                }
            )
            .ignoresSafeArea(edges: .bottom)

            if isShowingHint {
               Color.black.opacity(0.25)
                   .ignoresSafeArea()
                   .onTapGesture { isShowingHint = false }

                HintBubbleView(
                    item: viewModel.currentQuestion,
                    onAcknowledge: { isShowingHint = false },
                    accentColor: accentColor
                )
               .padding(.horizontal, 14 * scale)
               .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
               .transition(.scale.combined(with: .opacity))
           }
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.phase)
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: isShowingHint)
        .sheet(isPresented: $isShowingExplanation) {
            MistakeExplanationView(
                item: viewModel.currentQuestion,
                onContinue: {
                    isShowingExplanation = false
                }
            )
        }
    }

    @ViewBuilder
    private var questionContent: some View {
        switch viewModel.currentQuestion {
        case .fourChoice(let item):
            FourChoiceQuestionContent(
                item: item,
                currentIndex: viewModel.currentIndex,
                totalCount: viewModel.totalCount,
                phase: viewModel.phase,
                selectedIndex: viewModel.selectedIndex,
                accentColor: accentColor,
                scale: scale,
                onSelectChoice: { viewModel.selectChoice($0) }
            )
        case .fillInBlank(let item):
            BlankQuestionContent(
                item: item,
                filledWord: viewModel.blankState.filledWord,
                phase: viewModel.phase,
                accentColor: accentColor,
                scale: scale,
                onSelectChoice: { viewModel.selectBlankChoice($0) }
            )
        }
    }
}

enum AmateurQuizFlowStage: Equatable {
    case start
    case inProgress
    case result
}

struct AmateurQuizFlowView: View {
    let questTitle: String
    let questIconName: String
    let items: [AmateurQuizQuestion]
    let accentColor: Color
    let onExit: () -> Void

    @StateObject private var viewModel: AmateurQuizViewModel
    @State private var stage: AmateurQuizFlowStage = .start

    init(
        questTitle: String,
        questIconName: String,
        items: [AmateurQuizQuestion],
        accentColor: Color = Color(red: 0.96, green: 0.42, blue: 0.42),
        onExit: @escaping () -> Void
    ) {
        precondition(items.count == 5, "AMATEURクエストは5問固定です（渡された数: \(items.count)）")
        self.questTitle = questTitle
        self.questIconName = questIconName
        self.items = items
        self.accentColor = accentColor
        self.onExit = onExit
        _viewModel = StateObject(wrappedValue: AmateurQuizViewModel(items: items))
    }

    var body: some View {
        Group {
            switch stage {
            case .start:
                AmateurQuizStartView(
                    onStart: { stage = .inProgress }
                )

            case .inProgress:
                AmateurQuizSessionView(
                    viewModel: viewModel,
                    accentColor: accentColor
                )

            case .result:
                if let result = viewModel.result {
                    QuizCompletionView(
                        outcome: result.outcome,
                        accuracyText: result.accuracyText,
                        timeText: result.timeText,
                        xpText: result.xpText,
                        onGoHome: onExit
                    )
                }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: stage)
        .onChange(of: viewModel.phase) { _, newPhase in
            if newPhase == .complete {
                stage = .result
            }
        }
    }
}

// MARK: - Preview用モックデータ（AmateurQuizFlowView 通しフロー確認用）

private let previewAmateurFlowItems: [AmateurQuizQuestion] = [
    .fourChoice(AmateurFourChoiceQuizItem(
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
    )),
    .fillInBlank(AmateurFillInBlankQuizItem(
        sentenceTokens: [
            .text("震度5弱以上の揺れを感じたら、家庭内の"),
            .blank,
            .text("を閉める。")
        ],
        correctAnswer: "ガス栓",
        choices: ["ガス栓", "配電盤", "換気口", "非常口"],
        explanation: "強い揺れの後はガス漏れによる火災のリスクが高まるため、揺れがおさまったらガス栓を閉めることが基本的な行動です。",
        hintText: "「火」に関係する設備を思い出してみよう"
    )),
    .fourChoice(AmateurFourChoiceQuizItem(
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
    )),
    .fillInBlank(AmateurFillInBlankQuizItem(
        sentenceTokens: [
            .text("避難中に余震が来たときは、倒壊の危険がある"),
            .blank,
            .text("から離れて行動する。")
        ],
        correctAnswer: "ブロック塀",
        choices: ["ブロック塀", "避難場所", "横断歩道", "信号機"],
        explanation: "ブロック塀や自動販売機などは倒壊・転倒の危険があるため、余震時はそれらから離れて避難行動を続けることが重要です。",
        hintText: "地震で倒れやすい「塀」を思い出そう"
    )),
    .fourChoice(AmateurFourChoiceQuizItem(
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
    ))
]

#Preview("AMATEURクイズフロー（4択3問+穴埋め2問・全5問）") {
    AmateurQuizFlowView(
        questTitle: "地震",
        questIconName: "earthquake_icon",
        items: previewAmateurFlowItems,
        accentColor: Color(red: 0.96, green: 0.42, blue: 0.42),
        onExit: {
            print("ホームへ戻る")
        }
    )
}
