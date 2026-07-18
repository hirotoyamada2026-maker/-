//
//  BlankSheet.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/08.
//

import SwiftUI

enum SentenceToken: Equatable {
    case text(String)
    case blank
}

// MARK: - Fill-in-the-Blank Representable
protocol FillInBlankQuizRepresentable {
    var id: UUID { get }
    var sentenceTokens: [SentenceToken] { get }
    var correctAnswer: String { get }
    var choices: [String] { get }
    var explanation: String { get }
    var hintText: String { get }
}

extension FillInBlankQuizRepresentable {
    var choiceCount: Int { choices.count }

    func isCorrect(_ answer: String) -> Bool {
        answer == correctAnswer
    }
}

// MARK: - Fill-in-the-Blank Quiz Item
struct AmateurFillInBlankQuizItem: FillInBlankQuizRepresentable, Identifiable {
    let id: UUID
    let sentenceTokens: [SentenceToken]
    let correctAnswer: String
    let choices: [String]
    let explanation: String
    let hintText: String

    init(
        id: UUID = UUID(),
        sentenceTokens: [SentenceToken],
        correctAnswer: String,
        choices: [String],
        explanation: String,
        hintText: String
    ) {
        self.id = id
        self.sentenceTokens = sentenceTokens
        self.correctAnswer = correctAnswer
        self.choices = choices
        self.explanation = explanation
        self.hintText = hintText
    }
}

// MARK: - Blank Fill Question Card
struct BlankFillQuestionCard: View {
    let tokens: [SentenceToken]
    let filledWord: String?
    let accentColor: Color
    private var scale: CGFloat { ScreenUI.current.scale }

    private let cardHeight: CGFloat = 160

    var body: some View {
        VStack(alignment: .leading, spacing: 10 * scale) {
            HStack(spacing: 10 * scale) {
                Image("question")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 38 * scale, height: 38 * scale)

                Text("空欄を埋めてください")
                    .font(.system(size: 26 * scale, weight: .bold))
                    .foregroundColor(AppColor.Blue.deep)
            }
            
            Spacer()
                .frame(height: 8 * scale)
            
            sentenceText
                .font(.system(size: 22 * scale, weight: .medium))
                .foregroundColor(.black)
                .lineSpacing(6 * scale)
                .multilineTextAlignment(.leading)
                .lineLimit(6)
                .minimumScaleFactor(0.7)
                .frame(maxWidth: .infinity, alignment: .topLeading)
                .frame(height: cardHeight * scale, alignment: .top)
        }
    }

    private var sentenceText: Text {
        tokens.reduce(Text("")) { partial, token in
            switch token {
            case .text(let string):
                return partial + Text(string)
            case .blank:
                return partial + blankText
            }
        }
    }

    private var blankText: Text {
        if let word = filledWord {
            return Text(word)
                .fontWeight(.bold)
                .underline()
                .foregroundColor(accentColor)
        } else {
            return Text("__________")
                .foregroundColor(accentColor.opacity(0.5))
        }
    }
}


// MARK: - Choice Chip Button
enum ChoiceChipButtonState {
    case normal
    case selected
    case correctAnswer
    case wrongSelected
    case disabled
}

struct ChoiceChipButton: View {
    let text: String
    let state: ChoiceChipButtonState
    let action: () -> Void
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(.system(size: 17 * scale, weight: .bold))
                .foregroundColor(.black)
                .padding(.horizontal, 22 * scale)
                .padding(.vertical, 14 * scale)
                .background(
                    RoundedRectangle(cornerRadius: 26 * scale, style: .continuous)
                        .fill(backgroundColor)
                )
        }
        .disabled(state == .disabled)
    }

    private var backgroundColor: Color {
        switch state {
        case .normal:      return Color(white: 0.93)
        case .selected:    return Color(white: 0.85)
        case .correctAnswer: return Color.green.opacity(0.3)
        case .wrongSelected:  return Color.red.opacity(0.3)
        case .disabled:    return Color(white: 0.93).opacity(0.6)
        }
    }
}

struct ChoiceChipRow: View {
    let choices: [String]
    let stateProvider: (String) -> ChoiceChipButtonState
    let onSelect: (String) -> Void
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        FlowLayout(spacing: 12 * scale) {
            ForEach(choices, id: \.self) { choice in
                ChoiceChipButton(
                    text: choice,
                    state: stateProvider(choice),
                    action: { onSelect(choice) }
                )
            }
        }
        .padding(20 * scale)
        .frame(maxWidth: .infinity, minHeight: 100 * scale)
        .background(
            RoundedRectangle(cornerRadius: 20 * scale, style: .continuous)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20 * scale, style: .continuous)
                .stroke(Color.gray.opacity(0.25), lineWidth: 1.5 * scale)
        )
    }
}

// MARK: - Flow Layout (chip wrapping, left-aligned like the mock)

struct FlowLayout: Layout {
    var spacing: CGFloat = 12

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        var rowWidth: CGFloat = 0
        var totalHeight: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if rowWidth + size.width > width, rowWidth > 0 {
                totalHeight += rowHeight + spacing
                rowWidth = 0
                rowHeight = 0
            }
            rowWidth += size.width + (rowWidth > 0 ? spacing : 0)
            rowHeight = max(rowHeight, size.height)
        }
        totalHeight += rowHeight
        return CGSize(width: width, height: totalHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX, x > bounds.minX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            subview.place(at: CGPoint(x: x, y: y), anchor: .topLeading, proposal: .unspecified)
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

// MARK: - 穴埋め問題コンテンツ
struct BlankQuestionContent: View {
    let item: any FillInBlankQuizRepresentable
    let filledWord: String?
    let phase: FourChoiceQuizPhase
    let accentColor: Color
    let scale: CGFloat
    let onSelectChoice: (String) -> Void

    var body: some View {
        VStack(spacing: 30 * scale) {
            BlankFillQuestionCard(
                tokens: item.sentenceTokens,
                filledWord: filledWord,
                accentColor: accentColor
            )

            VStack(spacing: 15 * scale) {
                HStack(spacing: 10 * scale) {
                    Image("book")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 38 * scale, height: 38 * scale)

                    Text("選択肢")
                        .font(.system(size: 26 * scale, weight: .bold))
                        .foregroundColor(AppColor.Green.deep)

                    Spacer()
                }

                ChoiceChipRow(
                    choices: item.choices,
                    stateProvider: chipState(for:),
                    onSelect: onSelectChoice
                )
            }
            
            Spacer()
                .frame(height: 20 * scale)
        }
    }

    private func chipState(for choice: String) -> ChoiceChipButtonState {
        switch phase {
        case .question:
            return filledWord == choice ? .selected : .normal
        case .correct, .incorrect:
            if choice == item.correctAnswer {
                return .correctAnswer
            } else if choice == filledWord {
                return .wrongSelected
            } else {
                return .disabled
            }
        case .complete:
            return .disabled
        }
    }
}

private let previewBlankQuizItems: [AmateurQuizQuestion] = [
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
    .fillInBlank(AmateurFillInBlankQuizItem(
        sentenceTokens: [
            .text("津波警報が発表されたら、荷物をまとめる時間を惜しんですぐに"),
            .blank,
            .text("へ避難する。")
        ],
        correctAnswer: "高台",
        choices: ["高台", "海岸", "自宅", "体育館"],
        explanation: "津波は数分で到達することがあるため、荷物をまとめる時間さえも惜しんで高台や指定避難場所へすぐに向かう必要があります。",
        hintText: "海から離れて、標高が高い場所を考えよう"
    )),
    .fillInBlank(AmateurFillInBlankQuizItem(
        sentenceTokens: [
            .text("地震後にガス臭がした場合、スイッチ類には触れず"),
            .blank,
            .text("を開けて換気する。")
        ],
        correctAnswer: "窓",
        choices: ["窓", "換気扇", "配電盤", "ライター"],
        explanation: "換気扇や照明のスイッチ操作は電気火花でガスに引火する危険があるため、窓を開けて自然換気するのが安全です。",
        hintText: "電気を使わない換気の方法を考えよう"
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
    ))
]

#Preview("穴埋め問題コンテンツ単体") {
    BlankQuestionContent(
        item: AmateurFillInBlankQuizItem(
            sentenceTokens: [
                .text("震度5弱以上の揺れを感じたら、家庭内の"),
                .blank,
                .text("を閉める。")
            ],
            correctAnswer: "ガス栓",
            choices: ["ガス栓", "配電盤", "換気口", "非常口"],
            explanation: "強い揺れの後はガス漏れによる火災のリスクが高まるため、揺れがおさまったらガス栓を閉めます。",
            hintText: "「火」に関係する設備を思い出してみよう"
        ),
        filledWord: nil,
        phase: .question,
        accentColor: Color(red: 0.96, green: 0.42, blue: 0.42),
        scale: 1.0,
        onSelectChoice: { print("選択: \($0)") }
    )
    .padding()
}
