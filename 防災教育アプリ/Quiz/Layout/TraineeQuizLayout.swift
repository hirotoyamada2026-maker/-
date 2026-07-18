//
//  TraineeQuizLayout.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/07.
//

import SwiftUI

protocol TrueFalseQuizControllable: ObservableObject {
    var phase: TrueFalseQuizPhase { get }
    var canSubmit: Bool { get }
    func submitAnswer()
    func advance()
}

final class TraineeQuizViewModel: ObservableObject {

    private var items: [any TrueFalseQuizRepresentable]
    private var startedAt = Date()

    @Published private(set) var currentIndex: Int = 0
    @Published var selectedAnswer: Bool? = nil
    @Published private(set) var phase: TrueFalseQuizPhase = .question
    @Published private(set) var correctCount: Int = 0
    @Published private(set) var result: QuizResult? = nil

    init(items: [any TrueFalseQuizRepresentable]) {
        precondition(!items.isEmpty, "TraineeQuizViewModel requires at least one quiz item")
        self.items = items
    }

    /// クエストフローが次のクイズステップに進む際、このViewModelを再利用しつつ設問だけ差し替える
    func reset(with items: [any TrueFalseQuizRepresentable]) {
        precondition(!items.isEmpty, "reset(with:) requires at least one quiz item")
        self.items = items
        self.startedAt = Date()
        currentIndex = 0
        selectedAnswer = nil
        phase = .question
        correctCount = 0
        result = nil
    }

    var currentItem: any TrueFalseQuizRepresentable {
        items[currentIndex]
    }

    var totalCount: Int { items.count }
    var canSubmit: Bool { selectedAnswer != nil }
    private var isLastQuestion: Bool { currentIndex == items.count - 1 }

    func selectAnswer(_ answer: Bool) {
        guard phase == .question else {
            assertionFailure("selectAnswer called outside .question phase")
            return
        }
        selectedAnswer = answer
    }

    func submitAnswer() {
        guard phase == .question, let selectedAnswer else {
            assertionFailure("submitAnswer called without a valid selection or wrong phase")
            return
        }
        let isCorrect = selectedAnswer == currentItem.correctAnswer
        if isCorrect { correctCount += 1 }
        phase = isCorrect ? .correct : .incorrect
    }

    func advance() {
        guard phase == .correct || phase == .incorrect else {
            assertionFailure("advance called outside correct/incorrect phase")
            return
        }

        if isLastQuestion {
            phase = .complete
            let elapsed = Date().timeIntervalSince(startedAt)
            result = QuizResult(correctCount: correctCount, totalCount: totalCount, elapsedSeconds: elapsed)
        } else {
            currentIndex += 1
            selectedAnswer = nil
            phase = .question
        }
    }
}

extension TraineeQuizViewModel: TrueFalseQuizControllable {}

struct TraineeProgressHeader: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let title: String
    let currentSectionIndex: Int
    let totalSections: Int
    let phase: TraineeSectionPhase
    let accentColor: Color
    let onHintTap: () -> Void
    let onDismiss: () -> Void

    private var showsHint: Bool {
        phase == .quiz
    }

    private var progressRatio: CGFloat {
        guard totalSections > 0 else { return 0 }
        let phaseFraction: CGFloat = (phase == .guide) ? 0.0 : 0.5
        return (CGFloat(currentSectionIndex) + phaseFraction) / CGFloat(totalSections)
    }

    // 進捗が完了(100%)に到達したかどうか
    private var hasReachedComplete: Bool {
        progressRatio >= 1.0
    }

    private let barHeight: CGFloat = 20

    var body: some View {
        VStack(spacing: 5 * scale) {
            HStack {
                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 36 * scale, height: 36 * scale)
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()
            }

            Spacer()
                .frame(height: 14 * scale)

            HStack {
                Text(title)
                    .font(.system(size: 32 * scale, weight: .heavy))
                    .foregroundColor(.primary)
                    .lineLimit(1)
                    .padding(.horizontal, 2 * scale)
                    .padding(.vertical, 2 * scale)
                    .background(.white)
                
                Spacer()
                
            }


            GeometryReader { geo in
                let barCenterY = (barHeight * scale) / 2

                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(.gray.opacity(0.2))
                        .frame(height: barHeight * scale)

                    Capsule()
                        .fill(AppColor.Blue.bright)
                        .frame(width: geo.size.width * progressRatio, height: barHeight * scale)

                    Image("completion")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 42 * scale, height: 42 * scale)
                        .grayscale(hasReachedComplete ? 0.0 : 1.0)
                        .opacity(hasReachedComplete ? 1.0 : 0.5)
                        .position(x: geo.size.width - 15, y: barCenterY)
                }
            }
            .frame(height: barHeight * scale)
        }
    }
}

// MARK: - TraineeQuestionCard(新デザイン: アイコン+プロンプト文言 + 問題文)
struct TraineeQuestionCard: View {
    private var scale: CGFloat { ScreenUI.current.scale }
    let question: String
    let accentColor: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 26 * scale) {
            HStack(spacing: 10 * scale) {
                Image("question")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 38 * scale, height: 38 * scale)

                Text("正しいのか、否か")
                    .font(.system(size: 29 * scale, weight: .heavy))
                    .foregroundColor(AppColor.Blue.deep)
            }

            
            Text(question)
                .font(.system(size: 20 * scale, weight: .medium))
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
                .fixedSize(horizontal: false, vertical: true)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct TraineeQuizActionButton<ViewModel: TrueFalseQuizControllable>: View {
    @ObservedObject var viewModel: ViewModel
    private var scale: CGFloat { ScreenUI.current.scale }
    let accentColor: Color

    var body: some View {
        switch viewModel.phase {
        case .question:
            Button(action: { viewModel.submitAnswer() }) {
                Text("答える")
                    .font(.system(size: 24 * scale, weight: .black))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(AppColor.Blue.vivid)
                    .clipShape(Capsule())
            }
            .disabled(!viewModel.canSubmit)
            .opacity(viewModel.canSubmit ? 1.0 : 0.5)

        case .correct, .incorrect:
            Button(action: { viewModel.advance() }) {
                Text("次へ")
                    .font(.system(size: 18 * scale, weight: .bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(Color.white.opacity(0.9))
                    .clipShape(Capsule())
            }

        case .complete:
            EmptyView()
        }
    }
}

