//
//  VeteranQuizFlow.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/11.
//

import SwiftUI

struct VeteranQuizSessionView: View {
    @ObservedObject var viewModel: VeteranQuizViewModel
    private var scale: CGFloat { ScreenUI.current.scale }
    let accentColor: Color
    @State private var isShowingExplanation: Bool = false

    var body: some View {
        quizContent
    }

    private var quizContent: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 30 * scale) {
                Spacer()
                    .frame(height: 5 * scale)
                
                VeteranQuizProgressHeader(
                    totalCount: viewModel.totalCount,
                    correctCount: viewModel.correctCount,
                    hintAvailable: false,
                    currentIndex: viewModel.currentIndex,
                    hasUsedHint: false,
                    accentColor: accentColor,
                    onHintTap: {},
                    onDismiss: {
                        // 現時点では仮実装。確認ダイアログは後日実装予定。
                    }
                )
                
                Spacer()
                    .frame(height: 2 * scale)

                questionContent
                    .frame(height: 500 * scale)


                QuizActionButton(viewModel: viewModel)
            }
            .padding(.horizontal, 24 * scale)
            .padding(.vertical, 10 * scale)

            VeteranAnswerResultOverlay(
                viewModel: viewModel,
                onShowExplanation: {
                    isShowingExplanation = true
                }
            )
            .ignoresSafeArea(edges: .bottom)
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.phase)
        .sheet(isPresented: $isShowingExplanation) {
            VeteranMistakeExplanationView(
                item: viewModel.currentQuestion,
                onContinue: {
                    isShowingExplanation = false
                }
            )
        }// MistakeExplanationView の VETERAN版はまだ未実装（元実装の共有待ち）
        // .sheet(isPresented: $isShowingExplanation) { VeteranMistakeExplanationView(...) }
    }

    @ViewBuilder
    private var questionContent: some View {
        switch viewModel.currentQuestion {
        case .ordering(let item):
            OrderingQuestionContent(
                item: item,
                currentIndex: viewModel.currentIndex,
                totalCount: viewModel.totalCount,
                phase: viewModel.phase,
                orderedItemIDs: viewModel.orderedItemIDs,
                accentColor: accentColor,
                scale: scale,
                onReorder: { viewModel.reorderItems(to: $0) }
            )
        case .multipleChoice(let item):
            MultipleChoiceQuestionContent(
                item: item,
                currentIndex: viewModel.currentIndex,
                totalCount: viewModel.totalCount,
                phase: viewModel.phase,
                selectedIndices: viewModel.selectedChoiceIndices,
                accentColor: accentColor,
                scale: scale,
                onToggleChoice: { viewModel.toggleChoice($0) }
            )
        }
    }
}

enum VeteranQuizFlowStage: Equatable {
    case start
    case inProgress
    case result
}

struct VeteranQuizFlowView: View {
    let items: [VeteranQuizQuestion]
    let accentColor: Color
    let onExit: () -> Void

    @StateObject private var viewModel: VeteranQuizViewModel
    @State private var stage: VeteranQuizFlowStage = .start

    init(
        items: [VeteranQuizQuestion],
        accentColor: Color = AppColor.Orange.bright,
        onExit: @escaping () -> Void
    ) {
        precondition(items.count == 5, "VETERANクエストは5問固定です（渡された数: \(items.count)）")
        self.items = items
        self.accentColor = accentColor
        self.onExit = onExit
        _viewModel = StateObject(wrappedValue: VeteranQuizViewModel(items: items))
    }

    var body: some View {
        Group {
            switch stage {
            case .start:
                VeteranQuizStartView(
                    onStart: { stage = .inProgress }
                )

            case .inProgress:
                VeteranQuizSessionView(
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

// MARK: - Preview用モックデータ（VeteranQuizFlowView 通しフロー確認用）

private let previewVeteranOrderingSteps1: [OrderableItem] = [
    OrderableItem(text: "机の下に入り、頭と体を守る"),
    OrderableItem(text: "揺れがおさまるのを待つ"),
    OrderableItem(text: "火の元とガス栓を確認する"),
    OrderableItem(text: "扉や窓を開けて避難経路を確保する")
]

private let previewVeteranOrderingSteps2: [OrderableItem] = [
    OrderableItem(text: "津波警報の発表を確認する"),
    OrderableItem(text: "荷物をまとめずにすぐ移動を始める"),
    OrderableItem(text: "高台や指定避難場所へ向かう"),
    OrderableItem(text: "正式な解除情報が出るまで戻らない")
]

private let previewVeteranOrderingSteps3: [OrderableItem] = [
    OrderableItem(text: "ブロック塀や自動販売機から離れる"),
    OrderableItem(text: "頭上の落下物に注意しながら移動する"),
    OrderableItem(text: "指定避難場所の位置を再確認する"),
    OrderableItem(text: "周囲の安全を確認して避難を続ける")
]

private let previewVeteranFlowItems: [VeteranQuizQuestion] = [
    .ordering(VeteranOrderingQuizItem(
        promptText: "地震発生直後にとるべき行動を正しい順に並べてください",
        items: previewVeteranOrderingSteps1,
        correctOrder: previewVeteranOrderingSteps1.map(\.id),
        explanation: "揺れの最中は保護、おさまってから安全確認、その後避難経路の確保という順序が基本です。",
        hintText: "「守る→確認する→逃げる」の流れを意識しよう"
    )),
    .multipleChoice(VeteranMultipleChoiceQuizItem(
        question: "地震発生後、家庭内で確認すべき危険箇所として正しいものをすべて選んでください",
        choices: ["ガス栓", "本棚などの転倒物", "冷蔵庫の中身", "スマートフォンの充電残量"],
        correctIndices: [0, 1],
        explanation: "ガス栓は火災防止のため、転倒しやすい家具は二次被害防止のため、揺れの直後に確認すべき代表的な危険箇所です。",
        hintText: "「火」と「倒れるもの」に関係する項目を考えよう"
    )),
    .ordering(VeteranOrderingQuizItem(
        promptText: "由比ヶ浜で津波警報が発表された際の避難行動を正しい順に並べてください",
        items: previewVeteranOrderingSteps2,
        correctOrder: previewVeteranOrderingSteps2.map(\.id),
        explanation: "津波は到達が早いため、荷物をまとめる時間さえ惜しんで高台へ向かい、解除情報が出るまで戻らないことが重要です。",
        hintText: "「確認する→すぐ動く→戻らない」の流れを意識しよう"
    )),
    .multipleChoice(VeteranMultipleChoiceQuizItem(
        question: "地震後にガス臭がする場合、行ってはいけない行動として正しいものをすべて選んでください",
        choices: ["窓を開けて換気する", "換気扇のスイッチを入れる", "ガスの元栓を閉める", "ライターで確認する"],
        correctIndices: [1, 3],
        explanation: "換気扇のスイッチ操作やライターの使用は、電気火花や火気によってガスに引火する危険があるため避けるべき行動です。",
        hintText: "「スイッチ」や「火」を使う操作を思い出そう"
    )),
    .ordering(VeteranOrderingQuizItem(
        promptText: "避難場所への移動中に余震が来た場合の行動を正しい順に並べてください",
        items: previewVeteranOrderingSteps3,
        correctOrder: previewVeteranOrderingSteps3.map(\.id),
        explanation: "倒壊・落下の危険がある場所からまず離れ、周囲の安全を確認しながら避難場所への移動を続けることが基本です。",
        hintText: "「離れる→注意する→確認する→進む」の流れを意識しよう"
    ))
]

#Preview("VETERANクイズフロー（並べ替え3問+複数選択2問・全5問）") {
    VeteranQuizFlowView(
        items: previewVeteranFlowItems,
        accentColor: Color(red: 0.96, green: 0.42, blue: 0.42),
        onExit: {
            print("ホームへ戻る")
        }
    )
}

