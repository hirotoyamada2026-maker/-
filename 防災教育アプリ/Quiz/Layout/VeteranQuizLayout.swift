//
//  Veteran Quiz Layout.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/10.
//

import SwiftUI

// MARK: - VETERAN クイズ ViewModel（順序並べ替え + 複数選択、時間制限あり）

enum VeteranQuizQuestion: Identifiable {
    case ordering(VeteranOrderingQuizItem)
    case multipleChoice(VeteranMultipleChoiceQuizItem)

    var id: UUID {
        switch self {
        case .ordering(let item): return item.id
        case .multipleChoice(let item): return item.id
        }
    }

    var explanation: String {
        switch self {
        case .ordering(let item): return item.explanation
        case .multipleChoice(let item): return item.explanation
        }
    }

    var hintText: String {
        switch self {
        case .ordering(let item): return item.hintText
        case .multipleChoice(let item): return item.hintText
        }
    }

    /// 並べ替え問題は40秒、複数選択問題は20秒。
    var timeLimitSeconds: Int {
        switch self {
        case .ordering: return 40
        case .multipleChoice: return 20
        }
    }
    var correctAnswerSummary: String {
        switch self {
        case .ordering(let item):
            return item.correctOrder
                .compactMap { id in item.items.first(where: { $0.id == id })?.text }
                .joined(separator: " → ")
        case .multipleChoice(let item):
            return item.correctChoiceTexts.joined(separator: "、")
        }
    }
}

final class VeteranQuizViewModel: ObservableObject {

    private let items: [VeteranQuizQuestion]
    private let startedAt = Date()

    @Published private(set) var currentIndex: Int = 0
    @Published var orderedItemIDs: [UUID] = []
    @Published var selectedChoiceIndices: Set<Int> = []
    @Published private(set) var phase: FourChoiceQuizPhase = .question
    @Published private(set) var correctCount: Int = 0
    @Published private(set) var result: QuizResult? = nil

    let referenceMaterialLocked = true

    init(items: [VeteranQuizQuestion]) {
        precondition(!items.isEmpty, "VeteranQuizViewModel requires at least one quiz item")
        self.items = items
        setUpCurrentQuestionState()
    }

    var currentQuestion: VeteranQuizQuestion {
        items[currentIndex]
    }

    var currentOrderingItem: (any OrderingQuizRepresentable)? {
        guard case .ordering(let item) = currentQuestion else { return nil }
        return item
    }

    var currentMultipleChoiceItem: (any MultipleChoiceQuizRepresentable)? {
        guard case .multipleChoice(let item) = currentQuestion else { return nil }
        return item
    }

    var totalCount: Int { items.count }

    var canSubmit: Bool {
        switch currentQuestion {
        case .ordering(let item):
            return orderedItemIDs.count == item.correctOrder.count
        case .multipleChoice:
            return !selectedChoiceIndices.isEmpty
        }
    }

    private var isLastQuestion: Bool { currentIndex == items.count - 1 }

    // MARK: - 並べ替え操作(ドラッグ&ドロップ)

    func reorderItems(to newOrder: [UUID]) {
        guard phase == .question else { return }
        orderedItemIDs = newOrder
    }

    // MARK: - 複数選択操作

    func toggleChoice(_ index: Int) {
        guard phase == .question else {
            assertionFailure("toggleChoice called outside .question phase")
            return
        }
        if selectedChoiceIndices.contains(index) {
            selectedChoiceIndices.remove(index)
        } else {
            selectedChoiceIndices.insert(index)
        }
    }

    // MARK: - 採点・進行

    func submitAnswer() {
        guard phase == .question else {
            assertionFailure("submitAnswer called outside .question phase")
            return
        }

        let isCorrect: Bool
        switch currentQuestion {
        case .ordering(let item):
            isCorrect = item.isCorrect(orderedItemIDs)
        case .multipleChoice(let item):
            isCorrect = item.isCorrect(selectedChoiceIndices)
        }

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
            phase = .question
            setUpCurrentQuestionState()
        }
    }

    // MARK: - 出題準備

    private func setUpCurrentQuestionState() {
        selectedChoiceIndices = []

        switch currentQuestion {
        case .ordering(let item):
            orderedItemIDs = item.shuffledInitialOrder
        case .multipleChoice:
            orderedItemIDs = []
        }
    }
}

extension VeteranQuizViewModel: QuizAnswerControllable {}

struct VeteranQuizProgressHeader: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let totalCount: Int
    let correctCount: Int
    let hintAvailable: Bool
    let currentIndex: Int
    let hasUsedHint: Bool
    let accentColor: Color
    let onHintTap: () -> Void
    let onDismiss: () -> Void

    // ターゲットのマイルストーン位置。4問目の少し手前(3.5問目相当)を狙った意図的な調整値。
    private var targetPosition: CGFloat {
        guard totalCount > 0 else { return 0 }
        return CGFloat(3.5) / CGFloat(totalCount)
    }

    private var progressRatio: CGFloat {
        guard totalCount > 0 else { return 0 }
        return CGFloat(correctCount) / CGFloat(totalCount)
    }

    // ターゲットのマイルストーンに到達したかどうか
    private var hasReachedTarget: Bool {
        progressRatio >= targetPosition
    }

    // 満点(全問正解)に到達したかどうか
    private var hasReachedPerfection: Bool {
        totalCount > 0 && correctCount == totalCount
    }

    // 進捗バーの塗り色。満点時のみゴールド、それ以外はクエストごとのaccentColor
    private var progressFillColor: Color {
        hasReachedPerfection
            ? Color(red: 1.00, green: 0.80, blue: 0.00)
            : accentColor
    }

    private let barHeight: CGFloat = 18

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
                
                QuestionIndexBadge(currentIndex: currentIndex, totalCount: totalCount)
            }
            
            Spacer()
                .frame(height: 7 * scale)
            
            GeometryReader { geo in
                let barCenterY = (barHeight * scale) / 2

                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(.gray.opacity(0.2))
                        .frame(height: barHeight * scale)

                    Capsule()
                        .fill(progressFillColor)
                        .frame(width: geo.size.width * progressRatio, height: barHeight * scale)

                    Image("target")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 38 * scale, height: 38 * scale)
                        .grayscale(hasReachedTarget ? 0.0 : 1.0)
                        .opacity(hasReachedTarget ? 1.0 : 0.6)
                        .position(x: geo.size.width * targetPosition - 4, y: barCenterY + 2)

                    Image("star")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 45 * scale, height: 45 * scale)
                        .grayscale(hasReachedPerfection ? 0.0 : 1.0)
                        .opacity(hasReachedPerfection ? 1.0 : 0.6)
                        .position(x: geo.size.width - 4, y: barCenterY)
                }
            }
            .frame(height: 30 * scale)
        }
    }
}
