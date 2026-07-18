//
//  TraineeQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

enum TraineeSectionPhase {
    case guide
    case quiz
}

// MARK: - ガイド1ステップ分のデータ
struct TraineeGuideStepData: Identifiable {
    let id = UUID()
    let item: any TraineeGuideRepresentable
}

struct TraineeQuizStepData: Identifiable {
    let id = UUID()
    let item: any TrueFalseQuizRepresentable
}

// MARK: - クエストフロー1ステップを表す型
enum TraineeQuestStep: Identifiable {
    case guide(TraineeGuideStepData)
    case quiz(TraineeQuizStepData)

    var id: UUID {
        switch self {
        case .guide(let data): return data.id
        case .quiz(let data): return data.id
        }
    }
}

// MARK: - クエストフロー全体の進行状態
enum TraineeQuestFlowPhase {
    case intro
    case inProgress(stepIndex: Int)
    case completed(QuizResult)
}

// MARK: - TRAINEEクエストフロー全体を管理するViewModel
final class TraineeQuestFlowViewModel: ObservableObject {

    let questTitle: String
    private let steps: [TraineeQuestStep]
    private let startedAt = Date()

    @Published private(set) var phase: TraineeQuestFlowPhase = .intro
    @Published private(set) var totalCorrectCount: Int = 0
    @Published private(set) var totalQuestionCount: Int = 0

    init(questTitle: String, steps: [TraineeQuestStep]) {
        precondition(!steps.isEmpty, "TraineeQuestFlowViewModel requires at least one step")
        self.questTitle = questTitle
        self.steps = steps
    }

    var currentStep: TraineeQuestStep? {
        guard case let .inProgress(index) = phase, steps.indices.contains(index) else { return nil }
        return steps[index]
    }

    var totalStepCount: Int { steps.count }

    private var currentStepIndex: Int? {
        guard case let .inProgress(index) = phase else { return nil }
        return index
    }

    private var isLastStep: Bool {
        guard let index = currentStepIndex else { return false }
        return index == steps.count - 1
    }

    func start() {
        guard case .intro = phase else {
            assertionFailure("start() called outside .intro phase")
            return
        }
        phase = .inProgress(stepIndex: 0)
    }

    func completeCurrentGuideStep() {
        guard case .guide = currentStep else {
            assertionFailure("completeCurrentGuideStep() called while current step is not a guide")
            return
        }
        advanceToNextStep()
    }

    func completeCurrentQuizStep(correctCount: Int, totalCount: Int) {
        guard case .quiz = currentStep else {
            assertionFailure("completeCurrentQuizStep() called while current step is not a quiz")
            return
        }
        totalCorrectCount += correctCount
        totalQuestionCount += totalCount
        advanceToNextStep()
    }

    private func advanceToNextStep() {
        guard let index = currentStepIndex else { return }

        if isLastStep {
            let elapsed = Date().timeIntervalSince(startedAt)
            let result = QuizResult(
                correctCount: totalCorrectCount,
                totalCount: totalQuestionCount,
                elapsedSeconds: elapsed
            )
            phase = .completed(result)
        } else {
            phase = .inProgress(stepIndex: index + 1)
        }
    }
}

struct TraineeQuestFlowView: View {
    @StateObject private var flowViewModel: TraineeQuestFlowViewModel
    @StateObject private var quizViewModel: TraineeQuizViewModel
    private var scale: CGFloat { ScreenUI.current.scale }
    let accentColor: Color
    let onExitQuest: () -> Void

    @State private var isShowingHint: Bool = false
    @State private var isShowingExplanation: Bool = false

    init(
        questTitle: String,
        steps: [TraineeQuestStep],
        accentColor: Color = AppColor.Purple.vivid,
        onExitQuest: @escaping () -> Void
    ) {
        let flowVM = TraineeQuestFlowViewModel(questTitle: questTitle, steps: steps)
        _flowViewModel = StateObject(wrappedValue: flowVM)

        // クイズ用ViewModelは「今何問扱っているか」を都度差し替える設計にするため、
        // 空のプレースホルダーから開始し、ステップが切り替わるたびに再構築する
        _quizViewModel = StateObject(wrappedValue: TraineeQuizViewModel(items: [TraineeQuestFlowView.placeholderQuizItem]))

        self.accentColor = accentColor
        self.onExitQuest = onExitQuest
    }

    var body: some View {
        switch flowViewModel.phase {
        case .intro:
            TraineeSectionStartView(
                questLevelLabel: "TRAINEE",
                onStart: { flowViewModel.start() }
            )

        case .inProgress(let stepIndex):
            if let step = flowViewModel.currentStep {
                sessionContent(for: step, stepIndex: stepIndex)
                    .id(stepIndex)   // ステップが変わるたびにViewを強制的に作り直し、.onAppearを確実に再発火させる
            }

        case .completed:
            TraineeCompletionView(onGoHome: onExitQuest)
        }
    }

    // MARK: - セッション全体の枠組み（進捗ヘッダー＋中身＋アクションボタン＋結果オーバーレイ）

    @ViewBuilder
    private func sessionContent(for step: TraineeQuestStep, stepIndex: Int) -> some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 30 * scale) {
                TraineeProgressHeader(
                    title: flowViewModel.questTitle,
                    currentSectionIndex: stepIndex,
                    totalSections: flowViewModel.totalStepCount,
                    phase: headerPhase(for: step),
                    accentColor: accentColor,
                    onHintTap: {
                        isShowingHint = true
                    },
                    onDismiss: onExitQuest
                )

                stepContent(for: step)

                actionButton(for: step)
            }
            .padding(.horizontal, 24 * scale)
            .padding(.vertical, 20 * scale)

            if case .quiz = step {
                TraineeAnswerResultOverlay(
                    viewModel: quizViewModel,
                    onContinue: { advanceQuizStep() }
                )
                .ignoresSafeArea(edges: .bottom)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: quizViewModel.phase)
        .animation(.spring(response: 0.35, dampingFraction: 0.8), value: isShowingHint)
        .onAppear { syncQuizViewModel(with: step) }
    }

    // MARK: - GuideContent / TwoChoiceQuestionContentの出し分け

    @ViewBuilder
    private func stepContent(for step: TraineeQuestStep) -> some View {
        switch step {
        case .guide(let guideData):
            GuideContent(
                item: guideData.item,
                accentColor: accentColor,
                scale: scale
            )

        case .quiz:
            TwoChoiceQuestionContent(
                item: quizViewModel.currentItem,
                phase: quizViewModel.phase,
                selectedAnswer: quizViewModel.selectedAnswer,
                accentColor: accentColor,
                scale: scale,
                onSelectAnswer: { quizViewModel.selectAnswer($0) }
            )
        }
    }

    // MARK: - 下部アクションボタン（ガイド:「理解した！！」／クイズ:「答える/次へ」）

    @ViewBuilder
    private func actionButton(for step: TraineeQuestStep) -> some View {
        switch step {
        case .guide:
            Button(action: { flowViewModel.completeCurrentGuideStep() }) {
                Text("理解した！！")
                    .font(.system(size: 24 * scale, weight: .heavy))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(AppColor.Blue.bright)
                    .clipShape(Capsule())
            }

        case .quiz:
            TraineeQuizActionButton(viewModel: quizViewModel, accentColor: accentColor)
        }
    }

    // MARK: - ヘルパー

    private func headerPhase(for step: TraineeQuestStep) -> TraineeSectionPhase {
        switch step {
        case .guide: return .guide
        case .quiz: return .quiz
        }
    }

    /// クイズステップに入るたびに、そのステップ専用のデータへTraineeQuizViewModelをリセットする
    private func syncQuizViewModel(with step: TraineeQuestStep) {
        guard case .quiz(let quizData) = step else { return }
        quizViewModel.reset(with: [quizData.item])
    }

    private func advanceQuizStep() {
        quizViewModel.advance()
        guard let result = quizViewModel.result else { return }
        flowViewModel.completeCurrentQuizStep(correctCount: result.correctCount, totalCount: result.totalCount)
    }

    private static let placeholderQuizItem = TraineeTrueFalseQuizItem(
        question: "",
        correctAnswer: true,
        hint: nil,
        explanation: "",
        choiceExplanations: [:]
    )
}
// MARK: - Preview用モックデータ
private let previewGuideItems: [TraineeGuideItem] = [
    TraineeGuideItem(
        title: "地震の基礎知識",
        keypointText: "地震が起きたら、まず机の下に入り頭と体を守ることが最優先です。",
        supportingPoints: [
            "揺れが収まるまで動かないようにしましょう。",
            "外に飛び出すのは大変危険です。",
            "エレベーターは絶対に使用しないでください。"
        ]
    ),
    TraineeGuideItem(
        title: "揺れが収まった後の行動",
        keypointText: "揺れが収まったら、まず火の元を確認し、出口を確保しましょう。",
        supportingPoints: [
            "ガス臭がする場合は窓を開けて換気しましょう。",
            "スイッチや電気機器の操作は避けましょう。"
        ]
    )
]

private let previewQuizItems: [TraineeTrueFalseQuizItem] = [
    TraineeTrueFalseQuizItem(
        question: "地震が起きたら、まず外に飛び出すべきである",
        correctAnswer: false,
        hint: "「移動」より先にすべきことがあります",
        explanation: "外に飛び出すと落下物で怪我をする危険があります。まず身を守ることが先です。",
        choiceExplanations: [
            true: "外に飛び出すのは危険です。看板や窓ガラスなどの落下物に巻き込まれる恐れがあります。",
            false: "その通りです。外に飛び出すのではなく、机の下などで頭と体を守ることが最優先の行動です。"
        ]
    ),
    TraineeTrueFalseQuizItem(
        question: "揺れが収まったら、火の元を確認するべきである",
        correctAnswer: true,
        hint: "揺れている最中と収まった後で、取るべき行動は変わります",
        explanation: "火災を防ぐため、揺れが収まったら速やかに火の元を確認しましょう。",
        choiceExplanations: [
            true: "その通りです。揺れが収まったら、火災を防ぐために速やかに火の元を確認しましょう。",
            false: "火の元を確認しないままにすると、ガス漏れなどによる火災のリスクが残ってしまいます。"
        ]
    )
]

// MARK: - Preview用のステップ配列(ガイド→クイズ→ガイド→クイズ)

private let previewSteps: [TraineeQuestStep] = [
    .guide(TraineeGuideStepData(item: previewGuideItems[0])),
    .quiz(TraineeQuizStepData(item: previewQuizItems[0])),
    .guide(TraineeGuideStepData(item: previewGuideItems[1])),
    .quiz(TraineeQuizStepData(item: previewQuizItems[1]))
]

// MARK: - Preview

#Preview("TraineeQuestFlowView - フルフロー") {
    TraineeQuestFlowView(
        questTitle: "SECTION",
        steps: previewSteps,
        onExitQuest: { print("クエスト終了") }
    )
}
