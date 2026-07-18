//
//  ShelterQueest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/17.
//

import SwiftUI

// MARK: - EvacuationLifeSection.swift
enum EvacuationLifeSection: String, CaseIterable, Identifiable {
    case decisionMaking    // ① 避難生活の判断
    case utilitiesOutage   // ② 水・ガス・電気が止まった時の対処法
    case dailyIngenuity    // ③ 避難生活における工夫
    case usefulGoods       // ④ 避難生活に役立つ用品・グッズ

    var id: String { rawValue }

    var label: String {
        switch self {
        case .decisionMaking:  return "避難生活の判断"
        case .utilitiesOutage: return "ライフライン停止対処"
        case .dailyIngenuity:  return "避難生活の工夫"
        case .usefulGoods:     return "役立つ用品・グッズ"
        }
    }

    var image: String {
        switch self {
        case .decisionMaking:  return "checklist"
        case .utilitiesOutage: return "bolt.slash.fill"
        case .dailyIngenuity:  return "lightbulb.fill"
        case .usefulGoods:     return "bag.fill"
        }
    }

    var questContent: QuestContentProvidable {
        switch self {
        case .decisionMaking:  return EvacDecisionMakingSectionContent()
        case .utilitiesOutage: return EvacUtilitiesOutageSectionContent()
        case .dailyIngenuity:  return EvacDailyIngenuitySectionContent()
        case .usefulGoods:     return EvacUsefulGoodsSectionContent()
        }
    }
}

// MARK: - セクション別 QuestContentProvidable 実装
struct EvacDecisionMakingSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EvacDecisionMakingTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EvacDecisionMakingAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EvacDecisionMakingAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EvacDecisionMakingVeteranData.quizItems }
}

struct EvacUtilitiesOutageSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EvacUtilitiesOutageTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EvacUtilitiesOutageAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EvacUtilitiesOutageAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EvacUtilitiesOutageVeteranData.quizItems }
}

struct EvacDailyIngenuitySectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EvacDailyIngenuityTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EvacDailyIngenuityAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EvacDailyIngenuityAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EvacDailyIngenuityVeteranData.quizItems }
}

struct EvacUsefulGoodsSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EvacUsefulGoodsTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EvacUsefulGoodsAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EvacUsefulGoodsAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EvacUsefulGoodsVeteranData.quizItems }
}


// MARK: =========================================================
// MARK: ① 避難生活の判断
// MARK: =========================================================

enum EvacDecisionMakingTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "マイ・タイムラインと避難の意思決定",
            keypointText: "浸水深50cmが大きな目安で、これを超えると歩行困難や水圧でドアが開かなくなるリスクがあります。",
            supportingPoints: [
                "ステージ1〜3で標準シナリオから複合リスクへと避難計画を深める",
                "警戒レベル3で高齢者等は避難開始、レベル4で全員避難、レベル5で直ちに命を守る行動",
                "水平避難が危険な場合は頑丈な建物の上層階への「垂直避難」を選択する"
            ]
        ),
        TraineeGuideItem(
            title: "在宅避難の判断基準",
            keypointText: "建物に大きな損傷がなく、最低3日分(推奨1週間分)の備蓄があることが在宅避難の条件です。",
            supportingPoints: [
                "建物に大きな損傷・傾きがなく、浸水リスクが解消していることが条件",
                "メリットはプライバシー確保、精神的安定、感染症リスクの低減",
                "断水時は排水管の破損を確認するまでトイレを流さない(下階への漏水防止)"
            ]
        ),
        TraineeGuideItem(
            title: "避難所・車中泊避難の選択肢",
            keypointText: "避難所は家屋倒壊等の恐れがある場合に選択し、車中泊はプライバシーの一方で健康リスクに注意します。",
            supportingPoints: [
                "要配慮者向けに「福祉避難所」が設置される場合がある",
                "車中泊はエコノミークラス症候群や一酸化炭素中毒のリスクに注意する",
                "車中泊ではフラットな寝床の確保、こまめな水分補給と運動が対策になる"
            ]
        ),
        TraineeGuideItem(
            title: "被災後の建物確認とライフライン対応",
            keypointText: "自治体の「応急危険度判定」で建物の安全性を確認し、家を離れる際は必ずブレーカーを落とします。",
            supportingPoints: [
                "応急危険度判定は緑＝調査済／黄＝要注意／赤＝危険で示される",
                "ガス臭がしたら窓を開けて換気し、異常なければマイコンメーターで復帰操作する",
                "水道の復旧は遅れる傾向にあるため、1人1日3L×7日分(計21L)の備蓄を推奨"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "浸水深50cmを超えると、歩行が困難になったり水圧でドアが開かなくなるリスクがある",
            correctAnswer: true,
            hint: "水圧の影響を考えましょう",
            explanation: "浸水深50cmが大きな目安で、これを超えると歩行困難・水圧でドアが開かなくなるリスクがあります。",
            choiceExplanations: [
                true: "その通りです。50cmを超えると水平避難自体が危険になるため、垂直避難への切り替えが必要です。",
                false: "実際には50cmという具体的な水深がリスクの目安として示されています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "在宅避難は、建物に大きな損傷があっても備蓄さえあれば選択してよい",
            correctAnswer: false,
            hint: "建物の安全性も条件のひとつです",
            explanation: "在宅避難は建物に大きな損傷・傾きがなく、浸水リスクが解消していることが条件です。備蓄だけでは不十分です。",
            choiceExplanations: [
                true: "建物に大きな損傷がある場合、在宅避難は危険を伴います。",
                false: "その通りです。建物の安全性と備蓄の両方が条件として必要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "断水時は、排水管の破損が確認できるまでトイレを流さない方がよい",
            correctAnswer: true,
            hint: "下階への影響を考えましょう",
            explanation: "断水時は排水管の破損を確認するまでトイレを流さないことが、下階への漏水防止のために重要です。",
            choiceExplanations: [
                true: "その通りです。排水管が破損していると、下階への漏水を招く危険があります。",
                false: "確認せずに流すと、下階への漏水などの二次被害を招く可能性があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "自治体の応急危険度判定で「黄」の判定が出た建物は、危険なため立ち入り禁止である",
            correctAnswer: false,
            hint: "「黄」と「赤」の違いを考えましょう",
            explanation: "応急危険度判定は緑＝調査済／黄＝要注意／赤＝危険で示されます。「黄」は要注意であり、「赤」の危険とは異なります。",
            choiceExplanations: [
                true: "「黄」は要注意を示す判定であり、「赤」の危険とは区別されます。",
                false: "その通りです。「黄」は要注意を意味し、「赤」が危険を示す判定です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EvacDecisionMakingAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "evac-decision-slide-1",
            cards: [
                AmateurRecapCard(id: "evac-decision-card-1", kind: .corePrinciple, text: "浸水深50cmを超えたら水平避難ではなく垂直避難を選択する"),
                AmateurRecapCard(id: "evac-decision-card-2", kind: .cautionReminder, text: "在宅避難は建物の安全性と最低3日分の備蓄の両方が条件"),
                AmateurRecapCard(id: "evac-decision-card-3", kind: .thinkingPoint, text: "もし今、自宅に大きな損傷がなく備蓄も十分にあったら、避難所と在宅避難のどちらを選ぶ？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: マイ・タイムラインと避難の意思決定
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "警戒レベル4で取るべき行動として正しいものは？",
            choices: ["高齢者等のみ避難開始", "危険な場所の全員が避難", "直ちに命を守る行動", "特に行動は不要"],
            correctIndex: 1,
            hint: "レベル3との違いを考えよう",
            explanation: "警戒レベル4では危険な場所の全員が避難します。",
            choiceExplanations: [
                0: "高齢者等の避難開始はレベル3の段階です。",
                1: "レベル4は危険な場所から全員が避難する目安です。",
                2: "直ちに命を守る行動はレベル5の段階です。",
                3: "レベル4では避難という具体的な行動が必要です。"
            ]
        )),

        // トピック2: 在宅避難の判断基準(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "在宅避難のメリットとして正しいものは？",
            choices: ["プライバシー確保", "水道がすぐ復旧する", "備蓄が不要になる", "建物の点検が不要になる"],
            correctIndex: 0,
            hint: "避難所と比較して考えよう",
            explanation: "在宅避難のメリットにはプライバシー確保、精神的安定、感染症リスクの低減があります。",
            choiceExplanations: [
                0: "プライバシー確保は在宅避難の代表的なメリットです。",
                1: "水道の復旧時期は在宅避難かどうかとは関係ありません。",
                2: "在宅避難でも十分な備蓄は必要です。",
                3: "在宅避難でも建物の安全確認は必要です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("在宅避難には、最低3日分、推奨"), .blank, .text("週間分の備蓄が必要。")],
            correctAnswer: "1",
            choices: ["1", "2", "3", "4"],
            explanation: "在宅避難には最低3日分(推奨1週間分)の水・食料・簡易トイレの備蓄が必要です。",
            hintText: "「最低」と「推奨」の差を考えよう"
        )),

        // トピック3: 避難所・車中泊避難の選択肢
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "車中泊で注意すべき健康リスクは？",
            choices: ["エコノミークラス症候群", "花粉症", "熱中症のみ", "特にリスクはない"],
            correctIndex: 0,
            hint: "同じ姿勢が続くことによるリスクです",
            explanation: "車中泊はエコノミークラス症候群や一酸化炭素中毒のリスクに注意が必要です。",
            choiceExplanations: [
                0: "同じ姿勢が続くことでエコノミークラス症候群のリスクが高まります。",
                1: "車中泊特有のリスクとしては挙げられていません。",
                2: "熱中症だけでなく、他のリスクにも注意が必要です。",
                3: "車中泊には特有の健康リスクがあり、注意が必要です。"
            ]
        )),

        // トピック4: 被災後の建物確認とライフライン対応
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("家を離れる際は、通電火災防止のため必ず"), .blank, .text("を落とす。")],
            correctAnswer: "ブレーカー",
            choices: ["ブレーカー", "水道の元栓", "テレビ", "電球"],
            explanation: "家を離れる際は通電火災防止のため必ずブレーカーを落とします。",
            hintText: "電気を止めるための設備です"
        ))
    ]
}

enum EvacDecisionMakingVeteranData {

    private static let stayJudgmentSteps: [OrderableItem] = [
        OrderableItem(text: "建物に大きな損傷・傾きがないか確認する"),
        OrderableItem(text: "浸水リスクが解消しているか確認する"),
        OrderableItem(text: "最低3日分の備蓄があるか確認する"),
        OrderableItem(text: "条件を満たせば在宅避難を選択する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: マイ・タイムラインと避難の意思決定
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "マイ・タイムラインと避難の意思決定について正しいものをすべて選んでください",
            choices: ["浸水深50cmが大きな目安", "レベル3は高齢者等が避難開始", "レベル5はまだ余裕がある段階", "水平避難が危険なら垂直避難を選ぶ"],
            correctIndices: [0, 1, 3],
            explanation: "浸水深50cmの目安、レベル3の対応、垂直避難への切り替えが正しい理解です。レベル5はすでに命を守る行動が必要な切迫した段階です。",
            hintText: "「レベル5の切迫度」に注意しよう"
        )),

        // トピック2: 在宅避難の判断基準
        .ordering(VeteranOrderingQuizItem(
            promptText: "在宅避難が可能かどうかを判断する正しい手順を並べてください",
            items: stayJudgmentSteps,
            correctOrder: stayJudgmentSteps.map(\.id),
            explanation: "建物の損傷確認、浸水リスクの確認、備蓄の確認を順に行い、すべて満たせば在宅避難を選択するという流れが基本です。",
            hintText: "「建物→浸水→備蓄→判断」の流れです"
        )),

        // トピック3: 避難所・車中泊避難の選択肢
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "避難所・車中泊避難の選択肢について正しいものをすべて選んでください",
            choices: ["避難所は家屋倒壊の恐れがある場合に選ぶ", "福祉避難所は要配慮者向けに設置される", "車中泊にリスクはない", "車中泊はフラットな寝床の確保が対策になる"],
            correctIndices: [0, 1, 3],
            explanation: "避難所を選ぶ状況、福祉避難所の存在、車中泊での対策が正しい理解です。車中泊にはエコノミークラス症候群等のリスクがあります。",
            hintText: "「車中泊のリスク」を思い出そう"
        )),

        // トピック4: 被災後の建物確認とライフライン対応
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "被災後の建物確認とライフライン対応について正しいものをすべて選んでください",
            choices: ["応急危険度判定で建物の安全性を確認する", "家を離れる際はブレーカーを落とす", "ガス臭がしたら火をつけて確認する", "水は1人1日3Lを目安に備蓄する"],
            correctIndices: [0, 1, 3],
            explanation: "応急危険度判定の活用、ブレーカーを落とすこと、水の備蓄量が正しい対応です。ガス臭がした場合は火気厳禁で窓を開けて換気します。",
            hintText: "「ガス臭時に火を使う」ことの危険性に注意しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "応急危険度判定の色分けについて正しいものをすべて選んでください",
            choices: ["緑は調査済みを示す", "黄は要注意を示す", "赤は危険を示す", "色分けは特に意味を持たない"],
            correctIndices: [0, 1, 2],
            explanation: "緑(調査済)、黄(要注意)、赤(危険)という色分けが応急危険度判定の正しい意味です。",
            hintText: "「3色それぞれの意味」を整理しよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ② 水・ガス・電気が止まった時の対処法
// MARK: =========================================================

enum EvacUtilitiesOutageTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "停電時の対応",
            keypointText: "家を離れる際はブレーカーを落として家電のプラグも抜き、簡易ランタンなどで明かりを確保します。",
            supportingPoints: [
                "簡易ランタンは懐中電灯に白いポリ袋をふんわり被せる、または水入りペットボトルを上に置いて作る",
                "モバイルバッテリー・ポータブル電源・ソーラーチャージャーでスマホを充電する",
                "冷蔵庫はドア開閉を最小限にすれば2〜3時間は冷気を保持できる"
            ]
        ),
        TraineeGuideItem(
            title: "断水時の対応",
            keypointText: "給水拠点からの運搬にはポリタンクやキャリーカートを使い、排水管の無事を確認するまで水を流しません。",
            supportingPoints: [
                "ポリタンクがなければ段ボール＋ポリ袋＋粘着テープで代用できる",
                "簡易トイレは便器にポリ袋を二重に被せ、新聞紙・猫砂・凝固剤を入れて使用する",
                "食器にラップを敷いて使えば洗い物を減らせる"
            ]
        ),
        TraineeGuideItem(
            title: "ガス停止時の対応",
            keypointText: "カセットコンロと予備ボンベを確保し、耐熱ポリ袋で湯せん調理する「パッククッキング」が効率的です。",
            supportingPoints: [
                "予備ボンベは1人1週間で約6本が目安",
                "ガス臭い時は火気厳禁で窓を開けガス会社へ連絡する",
                "震度5相当以上で遮断された場合、異常がなければマイコンメーターの復帰ボタンを長押しする(約3分待機)"
            ]
        ),
        TraineeGuideItem(
            title: "防寒対策",
            keypointText: "新聞紙を体に巻くことで空気の層ができ、断熱材代わりになります。",
            supportingPoints: [
                "新聞紙を上着の中に詰めると断熱材代わりになる",
                "靴下の上に新聞紙を巻き、ポリ袋を被せてもう一枚靴下を履くと保温効果が高まる",
                "アルミブランケットを併用するとさらに体温を維持しやすい"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "冷蔵庫は、停電中もドアの開閉を最小限にすれば数時間は冷気を保持できる",
            correctAnswer: true,
            hint: "開閉の回数が影響します",
            explanation: "冷蔵庫はドア開閉を最小限にすれば2〜3時間は冷気を保持できます。",
            choiceExplanations: [
                true: "その通りです。開閉を減らすことで冷気を長く保つことができます。",
                false: "実際には開閉を最小限にすれば、数時間は冷気を保持できるとされています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "断水時は、排水管の無事が確認できていなくても、すぐにトイレを流してよい",
            correctAnswer: false,
            hint: "下階への影響を考えましょう",
            explanation: "排水管の無事を確認するまで安易に水を流さないことが、逆流や階下漏水の防止につながります。",
            choiceExplanations: [
                true: "確認前に流すと、逆流や階下への漏水につながる危険があります。",
                false: "その通りです。排水管の無事を確認してから水を流すことが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "ガス臭がする場合は、まず換気扇を回して匂いを消すべきである",
            correctAnswer: false,
            hint: "電気系統の火花に注意しましょう",
            explanation: "ガス臭い時は火気厳禁で窓を開けガス会社へ連絡します。換気扇のスイッチ操作は火花により引火の危険があります。",
            choiceExplanations: [
                true: "換気扇のスイッチ操作は火花が発生し、ガスに引火する危険があります。",
                false: "その通りです。窓を開けて換気し、換気扇のスイッチなどは操作しません。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "新聞紙を体に巻くことは、防寒対策として有効である",
            correctAnswer: true,
            hint: "空気の層がポイントです",
            explanation: "新聞紙を上着の中に詰めたり体に巻いたりすることで空気の層ができ、断熱材代わりになります。",
            choiceExplanations: [
                true: "その通りです。新聞紙による空気の層が断熱効果を生み出します。",
                false: "実際には、新聞紙を使った防寒対策が有効とされています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EvacUtilitiesOutageAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "evac-utility-slide-1",
            cards: [
                AmateurRecapCard(id: "evac-utility-card-1", kind: .corePrinciple, text: "懐中電灯にポリ袋を被せる、または水入りペットボトルを載せると簡易ランタンになる"),
                AmateurRecapCard(id: "evac-utility-card-2", kind: .cautionReminder, text: "ガス臭がしたら換気扇は使わず、窓を開けて換気しガス会社へ連絡する"),
                AmateurRecapCard(id: "evac-utility-card-3", kind: .thinkingPoint, text: "もし今、停電・断水・ガス停止が同時に起きたら、まず何を優先する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 停電時の対応
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "簡易ランタンの作り方として正しいものは？",
            choices: ["懐中電灯に白いポリ袋を被せる", "懐中電灯を水に沈める", "懐中電灯を分解する", "懐中電灯を布で完全に覆う"],
            correctIndex: 0,
            hint: "光を柔らかく広げる方法です",
            explanation: "簡易ランタンは懐中電灯に白いポリ袋をふんわり被せる、または水入りペットボトルを上に置いて作ります。",
            choiceExplanations: [
                0: "白いポリ袋をふんわり被せることで、光が周囲に柔らかく広がります。",
                1: "水に沈めると懐中電灯が故障する危険があります。",
                2: "分解すると使えなくなる危険があります。",
                3: "完全に覆うと光が遮られてしまいます。"
            ]
        )),

        // トピック2: 断水時の対応(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "簡易トイレを自作する際、便器に被せるものは？",
            choices: ["ポリ袋を二重に", "タオルを一枚", "新聞紙のみ", "何も被せない"],
            correctIndex: 0,
            hint: "漏れを防ぐため二重にします",
            explanation: "簡易トイレは便器にポリ袋を二重に被せ、新聞紙・猫砂・凝固剤を入れて使用します。",
            choiceExplanations: [
                0: "ポリ袋を二重にすることで漏れを防ぎ、衛生的に使用できます。",
                1: "タオル一枚では衛生的な処理ができません。",
                2: "新聞紙のみでは袋としての機能を果たせません。",
                3: "何も被せないと便器を清潔に保てません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("給水拠点からの水の運搬には、"), .blank, .text("やキャリーカートが便利。")],
            correctAnswer: "ポリタンク",
            choices: ["ポリタンク", "ガラス瓶", "紙コップ", "バケツの穴あき"],
            explanation: "給水拠点からの運搬にはポリタンクやキャリーカート、なければ段ボール＋ポリ袋＋粘着テープで代用します。",
            hintText: "水を安全に運べる丈夫な容器です"
        )),

        // トピック3: ガス停止時の対応
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "耐熱ポリ袋で湯せん調理する方法の名称は？",
            choices: ["パッククッキング", "スチーム調理", "直火調理", "冷凍調理"],
            correctIndex: 0,
            hint: "「パック」という言葉が入っています",
            explanation: "耐熱ポリ袋で湯せん調理する「パッククッキング」は鍋の水を汚さず効率的な調理法です。",
            choiceExplanations: [
                0: "耐熱ポリ袋を使った湯せん調理法をパッククッキングと呼びます。",
                1: "この調理法の正式名称ではありません。",
                2: "耐熱ポリ袋を使う調理法とは異なります。",
                3: "耐熱ポリ袋を使う調理法とは異なります。"
            ]
        )),

        // トピック4: 防寒対策
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("靴下の上に新聞紙を巻き、"), .blank, .text("を被せてもう一枚靴下を履くと保温効果が高まる。")],
            correctAnswer: "ポリ袋",
            choices: ["ポリ袋", "アルミホイル", "ラップのみ", "タオル"],
            explanation: "靴下の上に新聞紙を巻き、ポリ袋を被せてもう一枚靴下を履くと保温効果が高まります。",
            hintText: "空気を通しにくい素材の袋です"
        ))
    ]
}

enum EvacUtilitiesOutageVeteranData {

    private static let toiletSteps: [OrderableItem] = [
        OrderableItem(text: "便器にポリ袋を二重に被せる"),
        OrderableItem(text: "新聞紙を敷く"),
        OrderableItem(text: "猫砂や凝固剤を入れる"),
        OrderableItem(text: "使用後は袋の口をしっかり縛る")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 停電時の対応
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "停電時の対応として正しいものをすべて選んでください",
            choices: ["家を離れる際は家電のプラグも抜く", "冷蔵庫のドアは頻繁に開閉してよい", "モバイルバッテリーで充電する", "ポリ袋で簡易ランタンを作れる"],
            correctIndices: [0, 2, 3],
            explanation: "プラグを抜くこと、モバイルバッテリーでの充電、簡易ランタンの作成が正しい対応です。冷蔵庫のドア開閉は最小限にすべきです。",
            hintText: "「冷気を保持する」工夫を意識しよう"
        )),

        // トピック2: 断水時の対応
        .ordering(VeteranOrderingQuizItem(
            promptText: "簡易トイレを自作する正しい手順を並べてください",
            items: toiletSteps,
            correctOrder: toiletSteps.map(\.id),
            explanation: "ポリ袋を二重に被せ、新聞紙を敷き、猫砂や凝固剤を入れ、使用後は口をしっかり縛るという順序が衛生的な自作トイレの基本です。",
            hintText: "「被せる→敷く→入れる→縛る」の流れです"
        )),

        // トピック3: ガス停止時の対応
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "ガス停止時の対応について正しいものをすべて選んでください",
            choices: ["カセットコンロと予備ボンベを確保する", "パッククッキングは鍋の水を汚さない", "震度5相当以上で遮断されたら即座に業者を呼ぶ", "異常がなければ復帰ボタンを長押しする"],
            correctIndices: [0, 1, 3],
            explanation: "カセットコンロの確保、パッククッキングの利点、復帰ボタンの操作が正しい対応です。震度5相当以上での遮断は、異常がなければ自分で復帰操作が可能です。",
            hintText: "「自分で対応できる場合」があることに注意しよう"
        )),

        // トピック4: 防寒対策
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "防寒対策として正しいものをすべて選んでください",
            choices: ["新聞紙を上着の中に詰める", "靴下の上に新聞紙を巻く", "アルミブランケットは効果がない", "ポリ袋で靴下を覆う"],
            correctIndices: [0, 1, 3],
            explanation: "新聞紙を詰めること、靴下への新聞紙巻き、ポリ袋での保温が正しい対策です。アルミブランケットは併用することで体温維持効果を高められます。",
            hintText: "「アルミブランケットの効果」を思い出そう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "断水時の水の運搬と生活の工夫について正しいものをすべて選んでください",
            choices: ["ポリタンクやキャリーカートを使う", "段ボールとポリ袋で代用できる", "食器にラップを敷いて洗い物を減らす", "排水管の状態は気にしなくてよい"],
            correctIndices: [0, 1, 2],
            explanation: "ポリタンクやキャリーカートの活用、段ボールでの代用、ラップによる洗い物削減が正しい工夫です。排水管の状態は逆流防止のため必ず確認が必要です。",
            hintText: "「排水管の確認」の重要性を思い出そう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ③ 避難生活における工夫
// MARK: =========================================================

enum EvacDailyIngenuityTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "トイレ対策の備蓄と安全確認",
            keypointText: "携帯トイレは1人1日5回×7日分(計35回分)を目安に備蓄し、逆流の恐れがある時は水のうを使います。",
            supportingPoints: [
                "必須セットは携帯トイレ、トイレットペーパー、強力防臭袋、ビニール手袋、ウェットティッシュ",
                "流す前に「取付ます」で水が道路側へ流れるか確認する(戸建)、マンションは管理組合に確認",
                "大雨で逆流の恐れがある時は「水のう」を排水口や便器に置いて逆流を防ぐ"
            ]
        ),
        TraineeGuideItem(
            title: "睡眠と住環境の改善",
            keypointText: "床にブルーシート→段ボール→キャンプマットの順に重ねると断熱・クッション性が確保できます。",
            supportingPoints: [
                "段ボールベッドは冷気遮断とプライバシー確保の両方に有効",
                "ポリ袋に空気を入れれば簡易クッション・枕になる",
                "車中泊は座席の段差をタオルや衣類でフラットにし血行不良を防ぐ"
            ]
        ),
        TraineeGuideItem(
            title: "明かりと電源の確保",
            keypointText: "懐中電灯にポリ袋を被せると簡易ランタンになり、スマホは低電力モードで節電します。",
            supportingPoints: [
                "単三電池しかない場合、紙を巻いて太さを補い単一・単二の代用が可能",
                "スマホは低電力モード・画面輝度を下げて節電する"
            ]
        ),
        TraineeGuideItem(
            title: "防寒・身の安全と道具の代用",
            keypointText: "新聞紙やポリ袋で防寒し、瓦礫の上を歩く際は靴にポリ袋と板を巻いて足を保護します。",
            supportingPoints: [
                "瓦礫の上を歩く際は靴にポリ袋と板を巻いて釘等から足を保護する",
                "経口補水液は水1L＋砂糖大さじ4＋塩小さじ0.5で自作できる",
                "ペットボトルや牛乳パックを切って皿・スプーンに代用できる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "トイレを流す前に、戸建てでは「取付ます」で水が道路側へ流れるか確認するとよい",
            correctAnswer: true,
            hint: "排水の逆流を確認する方法です",
            explanation: "流す前に「取付ます」で水が道路側へ流れるか確認することが、戸建ての場合の安全確認です。",
            choiceExplanations: [
                true: "その通りです。取付ますでの確認により、逆流のリスクを事前に把握できます。",
                false: "実際には、取付ますでの確認が推奨される安全確認の方法です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "床に敷く順番は、段ボール→ブルーシート→キャンプマットの順がよい",
            correctAnswer: false,
            hint: "防水性のあるものを一番下にします",
            explanation: "床にブルーシート→段ボール→キャンプマット・寝袋の順に重ねることで断熱・クッション性を確保します。",
            choiceExplanations: [
                true: "段ボールを一番下にすると水分を吸収してしまう可能性があります。",
                false: "その通りです。防水性のあるブルーシートを一番下に敷くのが正しい順番です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "単三電池しかない場合、紙を巻くことで単一・単二電池の代用として使える工夫がある",
            correctAnswer: true,
            hint: "電池の太さを補う工夫です",
            explanation: "単三電池しかない場合、紙を巻いて太さを補い1円玉などで長さを補えば単一・単二の代用が可能です。",
            choiceExplanations: [
                true: "その通りです。紙を巻いて太さを補うことで代用が可能になります。",
                false: "実際には、紙を巻くことで単三電池を単一・単二の代用として使う工夫があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "経口補水液は、水と砂糖と塩を使って自作することができる",
            correctAnswer: true,
            hint: "身近な調味料で作れます",
            explanation: "経口補水液は水1L＋砂糖大さじ4＋塩小さじ0.5で自作可能です。",
            choiceExplanations: [
                true: "その通りです。水・砂糖・塩の組み合わせで経口補水液を自作できます。",
                false: "実際には、身近な材料で経口補水液を自作する方法が紹介されています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EvacDailyIngenuityAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "evac-daily-slide-1",
            cards: [
                AmateurRecapCard(id: "evac-daily-card-1", kind: .corePrinciple, text: "携帯トイレは1人1日5回×7日分(計35回分)を目安に備蓄する"),
                AmateurRecapCard(id: "evac-daily-card-2", kind: .cautionReminder, text: "大雨で逆流の恐れがある時は「水のう」を排水口や便器に置いて逆流を防ぐ"),
                AmateurRecapCard(id: "evac-daily-card-3", kind: .thinkingPoint, text: "もし今、避難生活が長引いたら、睡眠環境をどう改善する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: トイレ対策の備蓄と安全確認
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "携帯トイレの必須セットに含まれないものは？",
            choices: ["強力防臭袋", "ビニール手袋", "ウェットティッシュ", "アイスクリーム"],
            correctIndex: 3,
            hint: "食品は必須セットには含まれません",
            explanation: "必須セットは携帯トイレ、トイレットペーパー、強力防臭袋(BOSなど)、ビニール手袋、ウェットティッシュです。",
            choiceExplanations: [
                0: "強力防臭袋は携帯トイレの必須セットに含まれます。",
                1: "ビニール手袋は携帯トイレの必須セットに含まれます。",
                2: "ウェットティッシュは携帯トイレの必須セットに含まれます。",
                3: "アイスクリームはトイレ対策の必須セットには含まれません。"
            ]
        )),

        // トピック2: 睡眠と住環境の改善(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "段ボールベッドの効果として正しいものは？",
            choices: ["冷気遮断とプライバシー確保", "音を大きくする", "重さを増やす", "特に効果はない"],
            correctIndex: 0,
            hint: "床からの冷気を防ぐ効果があります",
            explanation: "段ボールベッドは冷気遮断とプライバシー確保の両方に有効です。",
            choiceExplanations: [
                0: "段ボールベッドは冷気を遮断し、周囲からの視線も遮ることができます。",
                1: "音を大きくする効果はありません。",
                2: "重さを増やすことは段ボールベッドの目的ではありません。",
                3: "実際には冷気遮断とプライバシー確保という具体的な効果があります。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("ポリ袋に空気を入れれば、簡易"), .blank, .text("や枕になる。")],
            correctAnswer: "クッション",
            choices: ["クッション", "テント", "食器", "傘"],
            explanation: "ポリ袋に空気を入れれば簡易クッション・枕になります。",
            hintText: "座ったり寄りかかったりする際に使うものです"
        )),

        // トピック3: 明かりと電源の確保
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "スマートフォンの電池を節約する方法として正しいものは？",
            choices: ["常に高輝度で使う", "低電力モードにする", "アプリを常に起動しておく", "画面を常に点灯させる"],
            correctIndex: 1,
            hint: "省電力の設定を思い出そう",
            explanation: "スマホは低電力モード・画面輝度を下げて節電します。",
            choiceExplanations: [
                0: "高輝度は電力消費が大きくなります。",
                1: "低電力モードにすることで電池の消耗を抑えられます。",
                2: "アプリを起動したままだと電力消費が増えます。",
                3: "画面を常に点灯させると電力消費が増えます。"
            ]
        )),

        // トピック4: 防寒・身の安全と道具の代用
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("瓦礫の上を歩く際は、靴に"), .blank, .text("と板を巻いて釘等から足を保護する。")],
            correctAnswer: "ポリ袋",
            choices: ["ポリ袋", "紙皿", "輪ゴム", "ストロー"],
            explanation: "瓦礫の上を歩く際は靴にポリ袋と板を巻いて釘等から足を保護します。",
            hintText: "水や汚れを防ぐ袋状のものです"
        ))
    ]
}

enum EvacDailyIngenuityVeteranData {

    private static let bedSteps: [OrderableItem] = [
        OrderableItem(text: "床にブルーシートを敷く"),
        OrderableItem(text: "その上に段ボールを敷く"),
        OrderableItem(text: "キャンプマット・寝袋を重ねる"),
        OrderableItem(text: "ポリ袋の空気枕を追加する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: トイレ対策の備蓄と安全確認
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "トイレ対策の備蓄と安全確認について正しいものをすべて選んでください",
            choices: ["携帯トイレは1人1日5回分を目安にする", "マンションは管理組合に確認する", "逆流の恐れがあれば水のうを使う", "戸建てでは確認せず流してよい"],
            correctIndices: [0, 1, 2],
            explanation: "携帯トイレの目安、マンションでの確認方法、水のうの活用が正しい対応です。戸建てでも取付ますでの確認が必要です。",
            hintText: "「戸建てでも確認が必要」なことに注意しよう"
        )),

        // トピック2: 睡眠と住環境の改善
        .ordering(VeteranOrderingQuizItem(
            promptText: "床の寝床を整える正しい順序を並べてください",
            items: bedSteps,
            correctOrder: bedSteps.map(\.id),
            explanation: "ブルーシート、段ボール、キャンプマット・寝袋、ポリ袋の空気枕の順に重ねることで断熱・クッション性を確保できます。",
            hintText: "「防水→断熱→クッション→仕上げ」の流れです"
        )),

        // トピック3: 明かりと電源の確保
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "明かりと電源の確保について正しいものをすべて選んでください",
            choices: ["懐中電灯にポリ袋を被せると簡易ランタンになる", "単三電池は単一・単二の代用ができない", "スマホは低電力モードで節電する", "紙を巻いて電池の太さを補う工夫がある"],
            correctIndices: [0, 2, 3],
            explanation: "簡易ランタンの作り方、スマホの節電、電池の代用工夫が正しい理解です。単三電池は紙を巻くことで単一・単二の代用が可能です。",
            hintText: "「電池の代用方法」を思い出そう"
        )),

        // トピック4: 防寒・身の安全と道具の代用
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "防寒・身の安全と道具の代用について正しいものをすべて選んでください",
            choices: ["瓦礫の上ではポリ袋と板で足を保護する", "経口補水液は水・砂糖・塩で自作できる", "ペットボトルは皿やスプーンに代用できない", "新聞紙やポリ袋の重ね着で防寒する"],
            correctIndices: [0, 1, 3],
            explanation: "足の保護、経口補水液の自作、重ね着による防寒が正しい工夫です。ペットボトルや牛乳パックは切って皿・スプーンに代用できます。",
            hintText: "「ペットボトルの活用法」を思い出そう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "睡眠と住環境の改善について正しいものをすべて選んでください",
            choices: ["段ボールベッドはプライバシー確保に有効", "車中泊は座席の段差をそのままにする", "ポリ袋に空気を入れて枕を作れる", "床への敷物は特に工夫しなくてよい"],
            correctIndices: [0, 2],
            explanation: "段ボールベッドの効果、ポリ袋の枕への活用が正しい理解です。車中泊では座席の段差をタオルや衣類でフラットにし、床にも重ねて敷く工夫が必要です。",
            hintText: "「フラットにする工夫」の重要性に注目しよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ④ 避難生活に役立つ用品・グッズ
// MARK: =========================================================

enum EvacUsefulGoodsTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "ライフライン対応の「三種の神器」",
            keypointText: "水・トイレ・電源が避難生活の「三種の神器」で、それぞれ具体的な量や道具の目安があります。",
            supportingPoints: [
                "水は1人1日3L×最低7日分(計21L)、運搬にはポリタンクやキャリーカートが便利",
                "トイレは携帯トイレ・凝固剤・処理袋を1人1日5回×7日分用意する",
                "電源はポータブル電源・ソーラーパネル、情報収集用に手回し・電池式ラジオを備える"
            ]
        ),
        TraineeGuideItem(
            title: "食事と調理を支えるグッズ",
            keypointText: "カセットコンロと予備ボンベ、アウトドア用クッカーなどが避難生活の食事を支えます。",
            supportingPoints: [
                "予備ボンベは1人1週間で約6本目安",
                "アウトドア用クッカー(メスティン等)は軽量で少ない燃料で調理可能",
                "ラップ・アルミホイル・キッチンばさみで洗い物や下ごしらえの手間を削減できる",
                "耐熱ポリ袋での「パッククッキング」で鍋の水を汚さず複数調理できる"
            ]
        ),
        TraineeGuideItem(
            title: "睡眠・住環境を整えるグッズ",
            keypointText: "寝袋とキャンプマットの組み合わせが理想で、簡易ベッド(コット)は高齢者にも適します。",
            supportingPoints: [
                "簡易ベッド(コット)は冷気やホコリを避けられ高齢者にも適する",
                "自立式テントや段ボールパーテーションでプライバシーを確保する",
                "ヘッドライト・LEDランタンで夜間の移動や不安を軽減する"
            ]
        ),
        TraineeGuideItem(
            title: "100円ショップで揃う衛生グッズ",
            keypointText: "ウェットティッシュや簡易トイレなど、100円ショップでも避難生活に役立つ衛生グッズが揃います。",
            supportingPoints: [
                "簡易トイレ・消臭袋・蓋付きバケツ・ペットシーツでトイレ対策ができる",
                "マスク・ビニール手袋・アルコール除菌ジェルで感染症予防ができる",
                "生理用品・おりものシート・レジ袋(簡易おむつ代用)など女性・乳幼児向け用品も忘れずに"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "避難生活の「三種の神器」とは、水・トイレ・電源のことである",
            correctAnswer: true,
            hint: "ライフラインに直結する3つです",
            explanation: "水・トイレ・電源がライフライン対応の「三種の神器」とされています。",
            choiceExplanations: [
                true: "その通りです。水・トイレ・電源の3つが避難生活に不可欠な要素です。",
                false: "実際には、水・トイレ・電源の3つが「三種の神器」として紹介されています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "アウトドア用クッカー(メスティン等)は、少ない燃料で調理できる利点がある",
            correctAnswer: true,
            hint: "軽量であることも特徴です",
            explanation: "アウトドア用クッカー(メスティン等)は軽量で少ない燃料で調理可能という利点があります。",
            choiceExplanations: [
                true: "その通りです。軽量かつ少ない燃料で調理できる点が避難生活に適しています。",
                false: "実際には、少ない燃料で調理できる利点があるとされています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "簡易ベッド(コット)は、高齢者には不向きとされている",
            correctAnswer: false,
            hint: "冷気やホコリを避けられる点を考えましょう",
            explanation: "簡易ベッド(コット)は冷気やホコリを避けられ、高齢者にも適するとされています。",
            choiceExplanations: [
                true: "実際には、高齢者にも適した用品として紹介されています。",
                false: "その通りです。冷気やホコリを避けられる点で高齢者にも適しています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "女性・乳幼児向けの用品は、100円ショップでは揃えることができない",
            correctAnswer: false,
            hint: "身近な店舗でも入手可能なものがあります",
            explanation: "生理用品・おりものシート・レジ袋(簡易おむつ代用)など女性・乳幼児向け用品も100円ショップで揃えることができます。",
            choiceExplanations: [
                true: "実際には、100円ショップでも女性・乳幼児向け用品を揃えることができます。",
                false: "その通りです。身近な店舗でも必要な用品を準備することができます。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EvacUsefulGoodsAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "evac-goods-slide-1",
            cards: [
                AmateurRecapCard(id: "evac-goods-card-1", kind: .corePrinciple, text: "避難生活の「三種の神器」は水・トイレ・電源"),
                AmateurRecapCard(id: "evac-goods-card-2", kind: .cautionReminder, text: "水は1人1日3L×最低7日分(計21L)を目安に備える"),
                AmateurRecapCard(id: "evac-goods-card-3", kind: .thinkingPoint, text: "もし今、100円ショップで避難グッズを買い足すなら、何を選ぶ？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: ライフライン対応の「三種の神器」
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "避難生活の「三種の神器」に含まれないものは？",
            choices: ["水", "トイレ", "電源", "娯楽"],
            correctIndex: 3,
            hint: "生活の維持に直結するものを考えよう",
            explanation: "「三種の神器」は水・トイレ・電源であり、娯楽は含まれません。",
            choiceExplanations: [
                0: "水は三種の神器のひとつです。",
                1: "トイレは三種の神器のひとつです。",
                2: "電源は三種の神器のひとつです。",
                3: "娯楽は三種の神器には含まれません。"
            ]
        )),

        // トピック2: 食事と調理を支えるグッズ(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "カセットコンロの予備ボンベの目安は？",
            choices: ["1人1週間で約6本", "1人1週間で約1本", "1人1週間で約20本", "予備は不要"],
            correctIndex: 0,
            hint: "4人家族で約24本という数字から逆算しよう",
            explanation: "カセットコンロと予備ボンベは1人1週間で約6本目安を確保します。",
            choiceExplanations: [
                0: "1人1週間で約6本が正しい目安です。",
                1: "実際の目安より少ない本数です。",
                2: "実際の目安より多い本数です。",
                3: "調理に必要なため予備の確保が重要です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("耐熱ポリ袋での「"), .blank, .text("」は鍋の水を汚さず複数調理できる。")],
            correctAnswer: "パッククッキング",
            choices: ["パッククッキング", "オーブン調理", "直火焼き", "蒸し焼き"],
            explanation: "耐熱ポリ袋での「パッククッキング」は鍋の水を汚さず効率的に複数調理ができます。",
            hintText: "袋に入れて湯せんする調理法です"
        )),

        // トピック3: 睡眠・住環境を整えるグッズ
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "プライバシーを確保するために使えるグッズは？",
            choices: ["自立式テント", "懐中電灯のみ", "カセットコンロ", "ポリタンク"],
            correctIndex: 0,
            hint: "周囲との仕切りを作る道具です",
            explanation: "自立式テントや段ボールパーテーションでプライバシーを確保できます。",
            choiceExplanations: [
                0: "自立式テントは周囲と仕切りを作り、プライバシーを確保できます。",
                1: "懐中電灯はプライバシー確保のための道具ではありません。",
                2: "カセットコンロはプライバシー確保のための道具ではありません。",
                3: "ポリタンクはプライバシー確保のための道具ではありません。"
            ]
        )),

        // トピック4: 100円ショップで揃う衛生グッズ
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("レジ袋は、簡易"), .blank, .text("の代用として乳幼児向けに活用できる。")],
            correctAnswer: "おむつ",
            choices: ["おむつ", "帽子", "靴", "手袋"],
            explanation: "レジ袋は簡易おむつ代用として、女性・乳幼児向け用品の一つに挙げられています。",
            hintText: "乳幼児の排泄に関わる用品です"
        ))
    ]
}

enum EvacUsefulGoodsVeteranData {

    private static let threeEssentialsSteps: [OrderableItem] = [
        OrderableItem(text: "水を1人1日3L×7日分準備する"),
        OrderableItem(text: "携帯トイレを1人1日5回×7日分準備する"),
        OrderableItem(text: "ポータブル電源やラジオを準備する"),
        OrderableItem(text: "運搬用のポリタンクやキャリーカートを準備する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: ライフライン対応の「三種の神器」
        .ordering(VeteranOrderingQuizItem(
            promptText: "避難生活の「三種の神器」を整える正しい準備順序を並べてください",
            items: threeEssentialsSteps,
            correctOrder: threeEssentialsSteps.map(\.id),
            explanation: "水、トイレ、電源の順に必要量を準備し、最後に運搬用の道具を整えるという流れで考えると準備が整理しやすくなります。",
            hintText: "「水→トイレ→電源→運搬」の流れです"
        )),

        // トピック2: 食事と調理を支えるグッズ
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "食事と調理を支えるグッズについて正しいものをすべて選んでください",
            choices: ["カセットコンロと予備ボンベを備える", "アウトドア用クッカーは重く不便", "ラップやアルミホイルで洗い物を減らせる", "パッククッキングは鍋の水を汚さない"],
            correctIndices: [0, 2, 3],
            explanation: "カセットコンロの備え、ラップ等の活用、パッククッキングの利点が正しい理解です。アウトドア用クッカーは軽量で少ない燃料で調理できる利点があります。",
            hintText: "「クッカーの軽量性」を思い出そう"
        )),

        // トピック3: 睡眠・住環境を整えるグッズ
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "睡眠・住環境を整えるグッズについて正しいものをすべて選んでください",
            choices: ["寝袋とキャンプマットの組み合わせが理想", "簡易ベッドは高齢者に不向き", "段ボールパーテーションでプライバシーを確保できる", "ヘッドライトで夜間の不安を軽減できる"],
            correctIndices: [0, 2, 3],
            explanation: "寝袋とマットの組み合わせ、段ボールパーテーション、ヘッドライトの活用が正しい理解です。簡易ベッド(コット)は高齢者にも適した用品です。",
            hintText: "「簡易ベッドの対象者」を思い出そう"
        )),

        // トピック4: 100円ショップで揃う衛生グッズ
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "100円ショップで揃う衛生グッズについて正しいものをすべて選んでください",
            choices: ["ウェットティッシュで清潔を保てる", "簡易トイレや消臭袋がある", "感染症予防のグッズは揃わない", "女性・乳幼児向け用品も揃えられる"],
            correctIndices: [0, 1, 3],
            explanation: "ウェットティッシュ、簡易トイレ・消臭袋、女性・乳幼児向け用品の入手が正しい理解です。マスクやビニール手袋、除菌ジェルなど感染症予防グッズも100円ショップで揃います。",
            hintText: "「感染症予防グッズの入手可否」に注意しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "ライフライン対応の「三種の神器」の内容として正しいものをすべて選んでください",
            choices: ["水は1人1日3L×最低7日分", "トイレは1人1日5回×7日分", "電源にはポータブル電源やソーラーパネルが含まれる", "情報収集用のラジオは不要"],
            correctIndices: [0, 1, 2],
            explanation: "水・トイレの目安量、電源関連の道具が正しい内容です。情報収集用に手回し・電池式ラジオも備えるべき道具のひとつです。",
            hintText: "「情報収集手段」の重要性を思い出そう"
        ))
    ]
}
