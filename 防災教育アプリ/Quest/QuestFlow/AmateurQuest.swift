//
//  AmateurQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - AmateurQuestPhase.swift
enum AmateurQuestPhase {
    case start
    case recap
    case quizStart
    case quiz
    case quizFinish
    case end
}

struct AmateurQuestFlowView: View {
    let questTitle: String
    let questLevelLabel: String
    let recapSlides: [RecapSlide]
    let quizItems: [AmateurQuizQuestion]
    let accentColor: Color
    let onDetailedGuideTap: () -> Void
    let onExit: () -> Void

    @State private var phase: AmateurQuestPhase = .start
    @State private var recapSlideIndex: Int = 0

    init(
        questTitle: String,
        questLevelLabel: String = "AMATEUR",
        recapSlides: [RecapSlide],
        quizItems: [AmateurQuizQuestion],
        accentColor: Color = Color(red: 0.96, green: 0.42, blue: 0.42),
        onDetailedGuideTap: @escaping () -> Void,
        onExit: @escaping () -> Void
    ) {
        precondition(!recapSlides.isEmpty, "おさらいスライドは最低1枚必要です")
        self.questTitle = questTitle
        self.questLevelLabel = questLevelLabel
        self.recapSlides = recapSlides
        self.quizItems = quizItems
        self.accentColor = accentColor
        self.onDetailedGuideTap = onDetailedGuideTap
        self.onExit = onExit
    }

    var body: some View {
        Group {
            switch phase {
            case .start:
                GuideSectionStartView(
                    questLevelLabel: questLevelLabel,
                    onStart: { phase = .recap }
                )

            case .recap:
                RecapSlideView(
                    slide: recapSlides[recapSlideIndex],
                    onClose: onExit,
                    onDetailedGuideTap: onDetailedGuideTap,
                    onContinue: advanceRecap
                )

            case .quizStart, .quiz, .quizFinish:
                AmateurQuizFlowView(
                    questTitle: questTitle,
                    questIconName: "quiz",
                    items: quizItems,
                    accentColor: accentColor,
                    onExit: { phase = .end }
                )

            case .end:
                Color.clear
                    .onAppear { onExit() }
            }
        }
        .animation(.easeInOut(duration: 0.3), value: phase)
    }

    /// 最終スライドを通過したら .quizStart へ、そうでなければ次のスライドへ進む。
    private func advanceRecap() {
        if recapSlideIndex < recapSlides.count - 1 {
            recapSlideIndex += 1
        } else {
            phase = .quizStart
        }
    }
}

// MARK: - AmateurQuestFlowView+Preview.swift

#Preview {
    AmateurQuestFlowView(
        questTitle: "地震編",
        recapSlides: AmateurQuestFlowPreviewData.recapSlides,
        quizItems: AmateurQuestFlowPreviewData.quizItems,
        onDetailedGuideTap: { print("詳細ガイドを開く") },
        onExit: { print("クエストを終了") }
    )
}

// MARK: - AmateurQuestFlowPreviewData.swift

private enum AmateurQuestFlowPreviewData {
    
    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "slide-1",
            cards: [
                AmateurRecapCard(
                    id: "card-1",
                    kind: .corePrinciple,
                    text: "揺れを感じたら、まず自分の身を守ることを最優先する"
                ),
                AmateurRecapCard(
                    id: "card-2",
                    kind: .cautionReminder,
                    text: "大丈夫だろうと思ってしまいがちだが、揺れたらまず行動する"
                ),
                AmateurRecapCard(
                    id: "card-3",
                    kind: .thinkingPoint,
                    text: "もし今、電車の中で大きな揺れが来たらどう行動する？"
                )
            ]
        )
    ]
    
    // MARK: - AmateurQuestFlowPreviewData.swift (quizItems部分を修正)
    static let quizItems: [AmateurQuizQuestion] = [
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "大きな地震が起きた直後、まず取るべき行動は？",
            choices: ["外に飛び出す", "机の下に隠れる", "エレベーターに乗る", "窓を開ける"],
            correctIndex: 1,
            hint: "頭上からの落下物から、体をどう守るかを考えよう",
            explanation: "落下物から身を守るため、まず丈夫な机の下などに隠れることが最優先です",
            choiceExplanations: [
                0: "外に飛び出すと、看板や瓦などの落下物に当たる危険があります。まずは身を守ることが先です。",
                1: "落下物から身を守るため、丈夫な机の下などに隠れることが最優先です。",
                2: "揺れている最中はエレベーターが停止する危険があるため、使用は避けるべきです。",
                3: "窓を開ける行動は揺れの最中には危険が伴い、優先すべき行動ではありません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [
                .text("揺れがおさまったら、火の"),
                .blank,
                .text("を確認する。")
            ],
            correctAnswer: "始末",
            choices: ["始末", "元栓", "点検", "確認"],
            explanation: "二次災害の火災を防ぐため、揺れがおさまったら火の始末を行います",
            hintText: "「火」に関する行動を思い出そう"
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
                .text("家具の転倒防止には、"),
                .blank,
                .text("金具で壁に固定するのが有効。")
            ],
            correctAnswer: "L字",
            choices: ["L字", "T字", "コの字", "十字"],
            explanation: "L字金具などで家具を壁や天井に固定することが転倒防止に有効です",
            hintText: "アルファベットの形をした金具を思い出そう"
        )),
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "非常持ち出し袋に入れておくべきでないものは？",
            choices: ["懐中電灯", "モバイルバッテリー", "割れやすいガラス製品", "常備薬"],
            correctIndex: 2,
            hint: "避難中に持ち運ぶことを考えて、何が邪魔になるか考えよう",
            explanation: "持ち出し袋は素早く持って避難するためのものなので、割れやすい物は避けます",
            choiceExplanations: [
                0: "懐中電灯は停電時の必需品なので持ち出し袋に入れておくべきです。",
                1: "モバイルバッテリーは連絡手段の維持に欠かせないため適切な持ち物です。",
                2: "割れやすいガラス製品は避難時に破損・怪我のリスクがあるため持ち出し袋には向きません。",
                3: "常備薬は健康維持のために必要な持ち物です。"
            ]
        ))
    ]
}
