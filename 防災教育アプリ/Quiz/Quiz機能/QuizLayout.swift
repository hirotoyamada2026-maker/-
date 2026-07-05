//
//  QuizConfrom.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - クイズ1周分の結果（親Flowへの通知用）

struct QuizResult {
    let correctCount: Int
    let totalCount: Int
}

// MARK: - どのクイズ形式のViewModelも満たすべき契約

protocol QuizAnswerControllable: ObservableObject {
    var phase: FourChoiceQuizPhase { get }
    var canSubmit: Bool { get }
    func submitAnswer()
    func advance()
}

// MARK: - AMATEUR 4択クイズ ViewModel

final class AmateurQuizViewModel: ObservableObject {

    private let items: [any FourChoiceQuizRepresentable]
    private let onComplete: (QuizResult) -> Void

    @Published private(set) var currentIndex: Int = 0
    @Published var selectedIndex: Int? = nil
    @Published private(set) var phase: FourChoiceQuizPhase = .question
    @Published private(set) var hasUsedHint: Bool = false
    @Published private(set) var correctCount: Int = 0

    init(items: [any FourChoiceQuizRepresentable], onComplete: @escaping (QuizResult) -> Void) {
        precondition(!items.isEmpty, "AmateurQuizViewModel requires at least one quiz item")
        self.items = items
        self.onComplete = onComplete
    }

    var currentItem: any FourChoiceQuizRepresentable {
        items[currentIndex]
    }

    var totalCount: Int { items.count }

    // QuizAnswerControllable適合のために追加
    var canSubmit: Bool { selectedIndex != nil }

    private var isLastQuestion: Bool { currentIndex == items.count - 1 }

    func selectChoice(_ index: Int) {
        guard phase == .question else {
            assertionFailure("selectChoice called outside .question phase")
            return
        }
        selectedIndex = index
    }

    func submitAnswer() {
        guard phase == .question, let selectedIndex else {
            assertionFailure("submitAnswer called without a valid selection or wrong phase")
            return
        }
        let isCorrect = selectedIndex == currentItem.correctIndex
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
            onComplete(QuizResult(correctCount: correctCount, totalCount: totalCount))
        } else {
            currentIndex += 1
            selectedIndex = nil
            hasUsedHint = false
            phase = .question
        }
    }
}

extension AmateurQuizViewModel: QuizAnswerControllable {}

// MARK: - 進捗ヘッダー（プログレスバー + ターゲット/スターマイルストーン + 問題番号 + ヒント）


struct QuizProgressHeader: View {
    @Environment(\.screenUI) private var screenUI

    let totalCount: Int
    let correctCount: Int
    let hintAvailable: Bool
    let hasUsedHint: Bool
    let accentColor: Color
    let onHintTap: () -> Void
    let onDismiss: () -> Void

    private var targetPosition: CGFloat {
        guard totalCount > 0 else { return 0 }
        return CGFloat(3.5) / CGFloat(totalCount)
    }
    
    private var perfectPostition: CGFloat {
        guard totalCount > 0 else { return 0 }
        return CGFloat(totalCount) / CGFloat(totalCount)
    }
    
    private var progressRatio: CGFloat {
        guard totalCount > 0 else { return 0 }
        return CGFloat(correctCount) / CGFloat(totalCount)
    }
    
    // ターゲットのマイルストーンにまだ到達していないかどうか
    private var hasReachedTarget: Bool {
        progressRatio >= targetPosition
    }
    
    // ターゲットのマイルストーンにまだ到達していないかどうか
    private var hasReachedPerfection: Bool {
        progressRatio >= perfectPostition
    }
    
    // 進捗バーの塗り色。満点時のみゴールド、それ以外はクエストごとのaccentColor
    private var progressFillColor: Color {
        hasReachedPerfection
            ? Color(red: 1.00, green: 0.80, blue: 0.00)
            : accentColor
    }
    
    var body: some View {
        VStack(spacing: 20 * screenUI.scale) {
            // 上段: ✕ボタン + ヒントボタン
            HStack {
                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 36 * screenUI.scale, height: 36 * screenUI.scale)
                        .foregroundColor(.gray.opacity(0.6))
                }

                Spacer()

                if hintAvailable {
                    Button(action: onHintTap) {
                        Text("ヒント")
                            .font(.system(size: 22 * screenUI.scale, weight: .bold))
                            .foregroundColor(.black)
                            .padding(.horizontal, 15 * screenUI.scale)
                            .padding(.vertical, 8 * screenUI.scale)
                            .background(accentColor.opacity(0.35))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .disabled(hasUsedHint)
                    .opacity(hasUsedHint ? 0.4 : 1.0)
                }
            }

            // 下段: 進捗バー本体
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(.gray.opacity(0.2))
                        .frame(height: 18 * screenUI.scale)

                    Capsule()
                        .fill(progressFillColor)
                        .frame(width: geo.size.width * progressRatio, height: 18 * screenUI.scale)

                    Image("target")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 38 * screenUI.scale, height: 38 * screenUI.scale)
                        .grayscale(hasReachedTarget ? 0.0 : 1.0)
                        .opacity(hasReachedTarget ? 1.0 : 0.6)
                        .position(x: geo.size.width * targetPosition, y: (10 * screenUI.scale) / 2 + 5 * screenUI.scale)

                    Image("star")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 48 * screenUI.scale, height: 48 * screenUI.scale)
                        .grayscale(hasReachedPerfection ? 0.0 : 1.0)
                        .opacity(hasReachedPerfection ? 1.0 : 0.6)
                        .position(x: geo.size.width - 3 * screenUI.scale, y: (10 * screenUI.scale) / 2 + 3 * screenUI.scale)
                }
            }
            .frame(height: 30 * screenUI.scale)
        }
    }
}

// MARK: - 設問カード

struct QuestionCard: View {
    @Environment(\.screenUI) private var screenUI

    let question: String
    let currentIndex: Int   // 0-indexed
    let totalCount: Int
    let accentColor: Color

    var body: some View {
        ZStack(alignment: .topLeading) {
            // 問題文本体の枠
            Text(question)
                .font(.system(size: 19 * screenUI.scale, weight: .medium))
                .multilineTextAlignment(.center)
                .foregroundColor(.black)
                .frame(maxWidth: .infinity, minHeight: 150 * screenUI.scale)
                .padding(20 * screenUI.scale)
                .padding(.top, 10 * screenUI.scale) // バッジの高さ分、上に少し余白を足す
                .background(Color.white)
                .overlay(
                    RoundedRectangle(cornerRadius: 4 * screenUI.scale)
                        .stroke(Color.black.opacity(0.75), lineWidth: 1.5 * screenUI.scale)
                )

            // 問題番号バッジ（枠の左上に食い込む形で重ねる）
            Text("\(currentIndex + 1)/\(totalCount)")
                .font(.system(size: 22 * screenUI.scale, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 13 * screenUI.scale)
                .padding(.vertical, 8 * screenUI.scale)
                .background(accentColor)
                .offset(x: 12 * screenUI.scale, y: -12 * screenUI.scale)
        }
    }
}

// MARK: - 選択肢ボタンの見た目状態

enum FourChoiceButtonState {
    case normal
    case selected
    case correctAnswer
    case wrongSelected
    case disabled
}

// MARK: - ヒント表示ビュー（マスコット + 吹き出し風ヒントカード）


struct HintBubbleView: View {
    @Environment(\.screenUI) private var screenUI

    let hintText: String
    let onAcknowledge: () -> Void
    let accentColor: Color

    var body: some View {
        HStack(alignment: .center, spacing: 16 * screenUI.scale) {
            Image("master")
                .resizable()
                .scaledToFit()
                .frame(width: 150 * screenUI.scale, height: 150 * screenUI.scale)

            VStack(alignment: .leading, spacing: 24 * screenUI.scale) {
                Text(hintText)
                    .font(.system(size: 17 * screenUI.scale, weight: .medium))
                    .foregroundColor(.black.opacity(0.85))
                    .lineLimit(3)
                    .minimumScaleFactor(0.5)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Button(action: onAcknowledge) {
                    Text("了解！")
                        .font(.system(size: 20 * screenUI.scale, weight: .bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8 * screenUI.scale)
                        .background(Color(red: 0.45, green: 0.75, blue: 0.95))
                        .clipShape(Capsule())
                }
            }
        }
        .padding(.trailing, 24 * screenUI.scale)
        .padding(.vertical, 24 * screenUI.scale)
        .frame(maxWidth: .infinity)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 32 * screenUI.scale))
        .overlay(
            RoundedRectangle(cornerRadius: 32 * screenUI.scale)
                .stroke(.gray.opacity(0.2), lineWidth: 3 * screenUI.scale)
        )
    }
}

// MARK: - 汎用アクションボタン（4択・穴埋め・並び替え、どのViewModelでも使える）

struct QuizActionButton<ViewModel: QuizAnswerControllable>: View {
    @ObservedObject var viewModel: ViewModel
    @Environment(\.screenUI) private var screenUI
    let accentColor: Color

    var body: some View {
        switch viewModel.phase {
        case .question:
            Button(action: { viewModel.submitAnswer() }) {
                Text("答える")
                    .font(.system(size: 18 * screenUI.scale, weight: .black))
                    .foregroundStyle(.black)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(accentColor.opacity(0.9))
                    .clipShape(Capsule())
            }
            .disabled(!viewModel.canSubmit)
            .opacity(viewModel.canSubmit ? 1.0 : 0.5)

        case .correct, .incorrect:
            Button(action: { viewModel.advance() }) {
                Text("次へ")
                    .font(.system(size: 18 * screenUI.scale, weight: .bold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * screenUI.scale)
                    .background(Color.white.opacity(0.9))
                    .clipShape(Capsule())
            }

        case .complete:
            EmptyView()
        }
    }
}

#Preview("ヒントバブル") {
    ScreenUIProvider {
        ZStack {

            VStack {
                // 背景に既存の進捗ヘッダーとQuestionCardの雰囲気を再現(疑似的な文脈)
                QuizProgressHeader(
                    totalCount: 5,
                    correctCount: 3,
                    hintAvailable: true,
                    hasUsedHint: false,
                    accentColor: Color(red: 0.96, green: 0.42, blue: 0.42),
                    onHintTap: {},
                    onDismiss: {}
                )

                HintBubbleView(
                    hintText: "揺れている最中は「移動」より「保護」を優先しよう",
                    onAcknowledge: { print("了解タップ") },
                    accentColor: Color(red: 0.96, green: 0.42, blue: 0.42)
                )

                Spacer()
            }
            .padding(24)
        }
    }
}
