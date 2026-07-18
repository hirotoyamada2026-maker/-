//
//  QuizConfrom.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - どのクイズ形式のViewModelも満たすべき契約
protocol QuizAnswerControllable: ObservableObject {
    var phase: FourChoiceQuizPhase { get }
    var canSubmit: Bool { get }
    func submitAnswer()
    func advance()
}

// MARK: - AMATEUR クイズ ViewModel（4択 + 穴埋め 両対応）

final class AmateurQuizViewModel: ObservableObject {

    private let items: [AmateurQuizQuestion]
    private let startedAt = Date()

    @Published private(set) var currentIndex: Int = 0
    @Published var selectedIndex: Int? = nil
    @Published var blankState: BlankState = .empty
    @Published private(set) var phase: FourChoiceQuizPhase = .question
    @Published private(set) var hasUsedHint: Bool = false
    @Published private(set) var correctCount: Int = 0
    @Published private(set) var result: QuizResult? = nil

    init(items: [AmateurQuizQuestion]) {
        precondition(!items.isEmpty, "AmateurQuizViewModel requires at least one quiz item")
        self.items = items
    }

    var currentQuestion: AmateurQuizQuestion {
        items[currentIndex]
    }

    /// 4択画面向けの安全なアクセサ。現在の問題が4択でなければnilを返す（クラッシュしない）。
    var currentFourChoiceItem: (any FourChoiceQuizRepresentable)? {
        guard case .fourChoice(let item) = currentQuestion else { return nil }
        return item
    }

    /// 穴埋め画面向けの安全なアクセサ。現在の問題が穴埋めでなければnilを返す（クラッシュしない）。
    var currentBlankItem: (any FillInBlankQuizRepresentable)? {
        guard case .fillInBlank(let item) = currentQuestion else { return nil }
        return item
    }

    var totalCount: Int { items.count }

    var canSubmit: Bool {
        switch currentQuestion {
        case .fourChoice:
            return selectedIndex != nil
        case .fillInBlank:
            return blankState.isFilled
        }
    }

    private var isLastQuestion: Bool { currentIndex == items.count - 1 }

    func selectChoice(_ index: Int) {
        guard phase == .question else {
            assertionFailure("selectChoice called outside .question phase")
            return
        }
        selectedIndex = index
    }

    func selectBlankChoice(_ choice: String) {
        guard phase == .question else {
            assertionFailure("selectBlankChoice called outside .question phase")
            return
        }
        blankState = .filled(choice)
    }

    func submitAnswer() {
        guard phase == .question else {
            assertionFailure("submitAnswer called outside .question phase")
            return
        }

        let isCorrect: Bool
        switch currentQuestion {
        case .fourChoice(let item):
            guard let selectedIndex else {
                assertionFailure("submitAnswer called without a selected choice")
                return
            }
            isCorrect = selectedIndex == item.correctIndex
        case .fillInBlank(let item):
            guard let filledWord = blankState.filledWord else {
                assertionFailure("submitAnswer called without a filled blank")
                return
            }
            isCorrect = item.isCorrect(filledWord)
        }

        if isCorrect { correctCount += 1 }
        phase = isCorrect ? .correct : .incorrect
    }

    func useHint() {
        hasUsedHint = true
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
            selectedIndex = nil
            blankState = .empty
            hasUsedHint = false
            phase = .question
        }
    }
}

extension AmateurQuizViewModel: QuizAnswerControllable {}
// MARK: - 選択肢ボタンの見た目状態
enum FourChoiceButtonState {
    case normal
    case selected
    case correctAnswer
    case wrongSelected
    case disabled
}

// MARK: - Blank Fill State
enum BlankState: Equatable {
    case empty
    case filled(String)

    var isFilled: Bool {
        if case .filled = self { return true }
        return false
    }

    var filledWord: String? {
        if case .filled(let word) = self { return word }
        return nil
    }
}

struct QuestionIndexBadge: View {
    let currentIndex: Int
    let totalCount: Int
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        Text("\(currentIndex + 1)/\(totalCount)")
            .font(.system(size: 25 * scale, weight: .heavy))
            .foregroundColor(.white)
            .padding(.horizontal, 12 * scale)
            .padding(.vertical, 6 * scale)
            .background(AppColor.Blue.bright)
            .clipShape(RoundedRectangle(cornerRadius: 10 * scale, style: .continuous))
    }
}

enum AmateurQuizQuestion: Identifiable {
    case fourChoice(AmateurFourChoiceQuizItem)
    case fillInBlank(AmateurFillInBlankQuizItem)

    var id: UUID {
        switch self {
        case .fourChoice(let item): return item.id
        case .fillInBlank(let item): return item.id
        }
    }

    /// Assumes `AmateurFourChoiceQuizItem` already exposes `hintText`
    /// (used by `HintBubbleView`). Adjust the property name here if it differs.
    var hintText: String {
        switch self {
        case .fourChoice(let item): return item.hint
        case .fillInBlank(let item): return item.hintText
        }
    }

    
    var explanation: String {
        switch self {
        case .fourChoice(let item): return item.correctExplanation
        case .fillInBlank(let item): return item.explanation
        }
    }
    /// 形式の違いを見せないためのゲートウェイ。
    var correctAnswerText: String {
        switch self {
        case .fourChoice(let item):
            return item.correctChoiceText
        case .fillInBlank(let item):
            return item.correctAnswer
        }
    }
}

struct QuizProgressHeader: View {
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
            }
            
            Spacer()
                .frame(height: 14 * scale)
            
            HStack {
                QuestionIndexBadge(currentIndex: currentIndex, totalCount: totalCount)

                Spacer()

                if hintAvailable {
                    Button(action: onHintTap) {
                        HStack(spacing: 6 * scale) {
                           
                            Text("ヒント")
                                .font(.system(size: 23 * scale, weight: .black))
                                .foregroundColor(.white)

                        }
                        .foregroundColor(.black.opacity(0.8))
                        .padding(.horizontal, 16 * scale)
                        .padding(.vertical, 8 * scale)
                        .background(AppColor.Orange.vivid)
                        .clipShape(RoundedRectangle(cornerRadius: 10 * scale, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10 * scale, style: .continuous)
                                .stroke(AppColor.Orange.vivid, lineWidth: 1.5 * scale)
                        )
                        
                    }
                    .disabled(hasUsedHint)
                    .opacity(hasUsedHint ? 0.4 : 1.0)
                }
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
// MARK: - ヒント表示ビュー（マスコット + 吹き出し風ヒントカード）
struct HintBubbleView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let item: AmateurQuizQuestion
    let onAcknowledge: () -> Void
    let accentColor: Color

    var body: some View {
        HStack(alignment: .center, spacing: 16 * scale) {
            Image("handsupdog")
                .resizable()
                .scaledToFit()
                .frame(width: 150 * scale, height: 180 * scale)

            VStack(alignment: .leading, spacing: 24 * scale) {
                Text(item.hintText)
                    .font(.system(size: 17 * scale, weight: .medium))
                    .foregroundColor(.black.opacity(0.85))
                    .lineLimit(3)
                    .minimumScaleFactor(0.5)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Button(action: onAcknowledge) {
                    Text("了解！")
                        .font(.system(size: 20 * scale, weight: .bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8 * scale)
                        .background(Color(red: 0.45, green: 0.75, blue: 0.95))
                        .clipShape(Capsule())
                }
            }
        }
        .padding(.trailing, 24 * scale)
        .padding(.leading, 8 * scale)
        .padding(.vertical, 24 * scale)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 32 * scale))
        .overlay(
            RoundedRectangle(cornerRadius: 32 * scale)
                .stroke(.gray.opacity(0.2), lineWidth: 3 * scale)
        )
    }
}

// MARK: - 汎用アクションボタン（4択・穴埋め・並び替え、どのViewModelでも使える）
struct QuizActionButton<ViewModel: QuizAnswerControllable>: View {
    @ObservedObject var viewModel: ViewModel
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        switch viewModel.phase {
        case .question:
            Button(action: { viewModel.submitAnswer() }) {
                Text("答える")
                    .font(.system(size: 18 * scale, weight: .black))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(AppColor.Blue.bright)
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

extension AmateurQuizQuestion {
    func isCorrect(_ submittedText: String) -> Bool {
        submittedText == correctAnswerText
    }
}
