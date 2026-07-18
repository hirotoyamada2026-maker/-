//
//  FloodQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - FloodSection.swift
enum FloodSection: String, CaseIterable, Identifiable {
    case homeResponse      // ① 水害の自宅対処
    case warningLevel      // ② 水害の警戒レベル
    case streetEvacuation  // ③ 路上での避難行動
    case carEvacuation     // ④ 車内の避難行動

    var id: String { rawValue }

    var label: String {
        switch self {
        case .homeResponse:     return "自宅の対処"
        case .warningLevel:     return "警戒レベル"
        case .streetEvacuation: return "路上での避難"
        case .carEvacuation:    return "車内の避難"
        }
    }

    var image: String {
        switch self {
        case .homeResponse:     return "house.fill"
        case .warningLevel:     return "exclamationmark.triangle.fill"
        case .streetEvacuation: return "figure.walk"
        case .carEvacuation:    return "car.fill"
        }
    }

    var questContent: QuestContentProvidable {
        switch self {
        case .homeResponse:     return FloodHomeResponseSectionContent()
        case .warningLevel:     return FloodWarningLevelSectionContent()
        case .streetEvacuation: return FloodStreetEvacuationSectionContent()
        case .carEvacuation:    return FloodCarEvacuationSectionContent()
        }
    }
}

// MARK: - セクション別 QuestContentProvidable 実装
struct FloodHomeResponseSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FloodHomeResponseTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FloodHomeResponseAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FloodHomeResponseAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FloodHomeResponseVeteranData.quizItems }
}

struct FloodWarningLevelSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FloodWarningLevelTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FloodWarningLevelAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FloodWarningLevelAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FloodWarningLevelVeteranData.quizItems }
}

struct FloodStreetEvacuationSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FloodStreetEvacuationTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FloodStreetEvacuationAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FloodStreetEvacuationAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FloodStreetEvacuationVeteranData.quizItems }
}

struct FloodCarEvacuationSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FloodCarEvacuationTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FloodCarEvacuationAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FloodCarEvacuationAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FloodCarEvacuationVeteranData.quizItems }
}



enum FloodHomeResponseTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "マイ・タイムラインと日頃の備え",
            keypointText: "ハザードマップで浸水想定区域を確認し、避難場所・経路を晴れた日に実際に歩いて把握しておきます。",
            supportingPoints: [
                "「浸水想定区域」「家屋倒壊等氾濫想定区域」の該当と浸水深を確認する",
                "完成した計画は家族で共有し、冷蔵庫など目につく場所に掲示する",
                "側溝・雨どい・雨水ますを定期清掃し、豪雨予報時はカーステップやプランターを移動する"
            ]
        ),
        TraineeGuideItem(
            title: "非常用持ち出し袋と備蓄",
            keypointText: "飲料水は1人1日3リットルで最低3日分、非常用トイレは1人1日5回分を目安に準備します。",
            supportingPoints: [
                "靴は長靴NG、底の厚いひも付き運動靴を選ぶ",
                "貴重品・重要書類・家電はあらかじめ2階など高い場所へ移す",
                "火災保険の「水災補償」の内容もあわせて確認する"
            ]
        ),
        TraineeGuideItem(
            title: "浸水直前・発生時の家庭内対応",
            keypointText: "水のうでトイレや浴室の排水口をふさぎ下水の逆流を防ぎ、浸水が迫ったらブレーカーを落としガスの元栓を閉めます。",
            supportingPoints: [
                "ゴミ袋を二重にした「水のう」でトイレ・浴室・洗濯機の排水口をふさぐ",
                "水のう＋段ボール＋ブルーシートで玄関に簡易防水壁を設置する",
                "貴重品・家電を2階などへ垂直移動する",
                "感電・火災防止のためブレーカーを落とし、ガスの元栓を閉める"
            ]
        ),
        TraineeGuideItem(
            title: "被災後の片付けと公的支援",
            keypointText: "片付け前に被害箇所を写真で記録し、罹災証明書をもとに公的支援制度を申請します。",
            supportingPoints: [
                "外観・内観・被害箇所を写真で記録する(罹災証明書・保険請求に必要)",
                "床や壁を洗い流し、逆性石けんや塩素系漂白剤で消毒・乾燥させる",
                "浸水した車は外見が無事でもエンジンをかけない(電気系統ショートの火災リスク)"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "避難場所・経路は、地図上で確認するだけで十分である",
            correctAnswer: false,
            hint: "実際の行動につながる確認方法があります",
            explanation: "避難場所・経路は複数決め、晴れた日に実際に歩いて危険箇所を把握しておくことが推奨されています。",
            choiceExplanations: [
                true: "地図上の確認だけでは、実際の危険箇所に気づけないことがあります。",
                false: "その通りです。晴れた日に実際に歩くことで危険箇所を具体的に把握できます。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "非常用持ち出し袋の靴は、長靴を選ぶのがよい",
            correctAnswer: false,
            hint: "浸水時の歩きやすさを考えましょう",
            explanation: "靴は長靴NGとされており、底の厚いひも付き運動靴を選ぶことが推奨されています。",
            choiceExplanations: [
                true: "長靴は浸水すると水が入り歩行困難になるため推奨されません。",
                false: "その通りです。底の厚いひも付き運動靴の方が水害時の歩行に適しています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "浸水が迫ったら、感電・火災防止のためブレーカーを落としガスの元栓を閉める",
            correctAnswer: true,
            hint: "電気とガスの両方に対処します",
            explanation: "浸水が迫ったら感電・火災防止のためブレーカーを落とし、ガスの元栓を閉めることが基本です。",
            choiceExplanations: [
                true: "その通りです。ブレーカーとガスの元栓、両方への対処が必要です。",
                false: "ブレーカーやガスの処置を怠ると、感電や火災のリスクが残ります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "浸水した車は、外見に問題がなければすぐにエンジンをかけてよい",
            correctAnswer: false,
            hint: "見えない部分に危険が潜んでいます",
            explanation: "浸水した車は外見が無事でもエンジンをかけてはいけません。電気系統がショートし火災につながるリスクがあります。",
            choiceExplanations: [
                true: "外見が無事でも内部の電気系統が損傷している可能性があり危険です。",
                false: "その通りです。電気系統ショートによる火災リスクがあるため、エンジンはかけません。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FloodHomeResponseAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "flood-home-slide-1",
            cards: [
                AmateurRecapCard(id: "flood-home-card-1", kind: .corePrinciple, text: "避難場所・経路は晴れた日に実際に歩いて危険箇所を把握しておく"),
                AmateurRecapCard(id: "flood-home-card-2", kind: .cautionReminder, text: "浸水が迫ったらブレーカーを落とし、ガスの元栓を閉める"),
                AmateurRecapCard(id: "flood-home-card-3", kind: .thinkingPoint, text: "もし今、豪雨の中で浸水が迫ってきたら、自宅で最初に何をする？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: マイ・タイムラインと日頃の備え
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "マイ・タイムライン作成で確認すべきものとして正しいものは？",
            choices: ["浸水想定区域", "商業地域の指定", "地価公示価格", "町内会の役員名簿"],
            correctIndex: 0,
            hint: "水害リスクに直結する区域です",
            explanation: "ハザードマップで「浸水想定区域」「家屋倒壊等氾濫想定区域」の該当と浸水深を確認します。",
            choiceExplanations: [
                0: "浸水想定区域はハザードマップで確認すべき代表的な項目です。",
                1: "水害リスクの確認とは直接関係のない情報です。",
                2: "水害リスクの確認とは直接関係のない情報です。",
                3: "水害リスクの確認とは直接関係のない情報です。"
            ]
        )),

        // トピック2: 非常用持ち出し袋と備蓄
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "飲料水の備蓄目安として正しいものは？",
            choices: ["1人1日1リットルを1日分", "1人1日3リットルを最低3日分", "1人1日3リットルを1日分のみ", "1家族全体で1日3リットル"],
            correctIndex: 1,
            hint: "「1人あたり」の量に注目しよう",
            explanation: "飲料水は1人1日3リットル、最低3日分(できれば1週間分)を備蓄します。",
            choiceExplanations: [
                0: "量・日数ともに実際の目安より少なくなっています。",
                1: "1人1日3リットルを最低3日分が正しい備蓄目安です。",
                2: "最低3日分の備蓄が推奨されています。",
                3: "「1人あたり」の量として設定されています。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("貴重品・重要書類・家電は、あらかじめ"), .blank, .text("階など高い場所へ移しておく。")],
            correctAnswer: "2",
            choices: ["2", "1", "3", "4"],
            explanation: "貴重品・重要書類・家電はあらかじめ2階など高い場所へ移しておくことが推奨されています。",
            hintText: "浸水しやすい階より上の階を考えよう"
        )),

        // トピック3: 浸水直前・発生時の家庭内対応
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "下水の逆流を防ぐために排水口をふさぐ道具は？",
            choices: ["水のう", "土のう", "新聞紙", "ラップ"],
            correctIndex: 0,
            hint: "ゴミ袋を二重にして水を入れて作るものです",
            explanation: "ゴミ袋を二重にして水を入れた「水のう」でトイレ・浴室・洗濯機の排水口をふさぎ、下水の逆流を防止します。",
            choiceExplanations: [
                0: "水のうが排水口をふさぐための道具として紹介されています。",
                1: "土のうは主に玄関などの防水壁作りに使われます。",
                2: "新聞紙では排水口をふさぐ効果は不十分です。",
                3: "ラップでは排水口をふさぐ効果は不十分です。"
            ]
        )),

        // トピック4: 被災後の片付けと公的支援
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("片付け前には外観・内観・被害箇所を"), .blank, .text("で記録しておく。")],
            correctAnswer: "写真",
            choices: ["写真", "口頭説明", "記憶", "近隣の証言"],
            explanation: "片付け前に外観・内観・被害箇所を写真で記録することが、罹災証明書・保険請求に必要です。",
            hintText: "証拠として最も確実な記録方法です"
        ))
    ]
}

enum FloodHomeResponseVeteranData {

    private static let indoorSteps: [OrderableItem] = [
        OrderableItem(text: "水のうで排水口をふさぐ"),
        OrderableItem(text: "玄関に簡易防水壁を設置する"),
        OrderableItem(text: "貴重品・家電を2階などへ移動する"),
        OrderableItem(text: "ブレーカーを落としガスの元栓を閉める")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: マイ・タイムラインと日頃の備え
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "マイ・タイムラインと日頃の備えとして正しいものをすべて選んでください",
            choices: ["避難場所・経路を複数決める", "計画は自分だけが把握していればよい", "側溝や雨どいを定期清掃する", "豪雨予報時にカーステップを移動する"],
            correctIndices: [0, 2, 3],
            explanation: "避難場所・経路を複数決めること、側溝の清掃、豪雨予報時のカーステップ移動が正しい対応です。計画は家族全員で共有すべきです。",
            hintText: "「家族で共有する」ことの重要性に注意しよう"
        )),

        // トピック2: 非常用持ち出し袋と備蓄(2問)
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "非常用持ち出し袋と備蓄について正しいものをすべて選んでください",
            choices: ["非常用トイレは1人1日5回分が目安", "靴は長靴を選ぶ", "水災補償の内容を確認する", "貴重品は高い場所へ移す"],
            correctIndices: [0, 2, 3],
            explanation: "非常用トイレの目安、水災補償の確認、貴重品の高所移動が正しい対応です。靴は長靴ではなく運動靴を選ぶべきです。",
            hintText: "「歩行の妨げになる靴」を除外しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "非常用持ち出し袋に入れるべきものとして正しいものをすべて選んでください",
            choices: ["飲料水(1人1日3リットル分)", "底の厚いひも付き運動靴", "重要書類のコピー", "割れ物のガラス製品"],
            correctIndices: [0, 1, 2],
            explanation: "飲料水、底の厚い運動靴、重要書類のコピーは持ち出し袋に適した準備です。割れやすいガラス製品は避けるべきです。",
            hintText: "「壊れやすいもの」は避けよう"
        )),

        // トピック3: 浸水直前・発生時の家庭内対応
        .ordering(VeteranOrderingQuizItem(
            promptText: "浸水直前・発生時の家庭内対応を正しい順に並べてください",
            items: indoorSteps,
            correctOrder: indoorSteps.map(\.id),
            explanation: "排水口をふさぎ、玄関に防水壁を設置し、貴重品を移動させた上で、最後にブレーカーとガスの処置を行うという順序が基本です。",
            hintText: "「ふさぐ→防ぐ→移す→止める」の流れです"
        )),

        // トピック4: 被災後の片付けと公的支援
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "被災後の片付けと公的支援について正しいものをすべて選んでください",
            choices: ["片付け前に写真で記録する", "塩素系漂白剤で消毒する", "浸水した車はすぐエンジンをかけて確認する", "罹災証明書をもとに支援制度を申請する"],
            correctIndices: [0, 1, 3],
            explanation: "写真での記録、塩素系漂白剤での消毒、罹災証明書をもとにした支援申請が正しい対応です。浸水した車のエンジンをかけるのは火災リスクがあり危険です。",
            hintText: "「電気系統のリスク」に注意しよう"
        ))
    ]
}



enum FloodWarningLevelTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "警戒レベル別の行動",
            keypointText: "レベル3で避難に時間を要する人は避難開始、レベル4で危険な場所から全員避難、レベル5で命を守る最善の行動をとります。",
            supportingPoints: [
                "レベル1(早期注意情報)は災害への心構えと最新気象情報の確認",
                "レベル2(注意報)は避難場所・経路の再確認と非常用持ち出し袋の準備",
                "レベル4(危険警報・避難指示)は明るいうちに避難完了が理想",
                "レベル5(特別警報)はすでに災害発生・切迫している状態"
            ]
        ),
        TraineeGuideItem(
            title: "2026年5月からの変更点",
            keypointText: "情報名にレベル数字が付与され、レベル4相当として「危険警報」が新設されました。",
            supportingPoints: [
                "例：「大雨警報」→「レベル3大雨警報」",
                "「危険警報」は避難指示発令の目安になる",
                "明日までに警報基準を超える時間帯を3時間単位で提供し、早めの避難計画行動を後押しする"
            ]
        ),
        TraineeGuideItem(
            title: "キキクル(危険度分布)の活用",
            keypointText: "気象庁サイトで1kmメッシュごとの危険度を10分更新でリアルタイム確認できます。",
            supportingPoints: [
                "紫(災害切迫)＝レベル4〜5相当、赤(警報級)＝レベル3〜4相当、黄(注意報級)＝レベル2相当",
                "スマホの緊急速報メールをオンにしておく",
                "自治体の防災メール・LINE公式アカウントにも登録しておく"
            ]
        ),
        TraineeGuideItem(
            title: "自宅に留まれる3条件と避難の考え方",
            keypointText: "3条件をすべて満たせば「垂直避難」も可能ですが、必ず警戒レベル4までに全員避難を完了させる必要があります。",
            supportingPoints: [
                "「家屋倒壊等氾濫想定区域」に入っていないこと",
                "浸水深より居室(2階など)が高いこと",
                "水・食料・薬などの備えが十分にあること",
                "避難所以外に親戚・知人宅やホテルも選択肢になる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "警戒レベル4(危険警報・避難指示)では、危険な場所から全員が避難する",
            correctAnswer: true,
            hint: "レベル3との違いを意識しましょう",
            explanation: "レベル4(危険警報・避難指示)は危険な場所から全員避難する段階で、明るいうちに完了することが理想です。",
            choiceExplanations: [
                true: "その通りです。レベル4は全員避難の目安として位置づけられています。",
                false: "レベル4では避難に時間を要する人だけでなく、全員が避難する必要があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "2026年5月からの変更で、情報名からレベルの数字表示はなくなった",
            correctAnswer: false,
            hint: "むしろ数字が加わりました",
            explanation: "2026年5月からの変更で、情報名にレベル数字が付与されるようになりました(例：「レベル3大雨警報」)。",
            choiceExplanations: [
                true: "実際にはレベル数字が新たに付与されるようになりました。",
                false: "その通りです。情報名にレベル数字が付与されるようになりました。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "キキクルの紫色は、レベル4〜5相当の危険度を示す",
            correctAnswer: true,
            hint: "最も危険度が高い色です",
            explanation: "キキクルの紫(災害切迫)はレベル4〜5相当を示します。",
            choiceExplanations: [
                true: "その通りです。紫は災害切迫を示す最も危険度の高い色です。",
                false: "紫はレベル4〜5相当という高い危険度を示す色です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "自宅に留まる3条件を満たせば、警戒レベルに関係なくいつでも自宅に留まってよい",
            correctAnswer: false,
            hint: "条件を満たしても期限があります",
            explanation: "3条件をすべて満たせば垂直避難も可能ですが、必ず警戒レベル4までに全員避難を完了させる必要があります。",
            choiceExplanations: [
                true: "条件を満たしていても、レベル4までに避難を完了させる必要があります。",
                false: "その通りです。3条件を満たしても、レベル4までの避難完了が原則です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FloodWarningLevelAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "flood-level-slide-1",
            cards: [
                AmateurRecapCard(id: "flood-level-card-1", kind: .corePrinciple, text: "警戒レベル4は危険な場所から全員が避難する目安。明るいうちの完了が理想"),
                AmateurRecapCard(id: "flood-level-card-2", kind: .cautionReminder, text: "自宅に留まれる3条件を満たしても、レベル4までに避難を完了させる"),
                AmateurRecapCard(id: "flood-level-card-3", kind: .thinkingPoint, text: "もし今、住んでいる地域にレベル4が発表されたらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 警戒レベル別の行動
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "警戒レベル3で避難を開始すべき人は？",
            choices: ["全住民", "高齢者・乳幼児連れ・妊婦など避難に時間を要する人", "健康な成人のみ", "誰も避難しなくてよい"],
            correctIndex: 1,
            hint: "避難に時間がかかる人が対象です",
            explanation: "レベル3(警報)では高齢者・乳幼児連れ・妊婦など避難に時間を要する人は避難を開始します。",
            choiceExplanations: [
                0: "全員避難の目安はレベル4です。",
                1: "避難に時間がかかる人がレベル3の段階で避難を開始します。",
                2: "健康な成人はレベル3ではまだ避難準備の段階です。",
                3: "レベル3の段階でも避難開始の対象者がいます。"
            ]
        )),

        // トピック2: 2026年5月からの変更点(2問)
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("2026年5月から、レベル4相当として「"), .blank, .text("」が新設された。")],
            correctAnswer: "危険警報",
            choices: ["危険警報", "緊急警報", "避難警報", "特別注意報"],
            explanation: "レベル4相当として「危険警報」が新設され、避難指示発令の目安になりました。",
            hintText: "「危険」という言葉が入る名称です"
        )),
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "2026年5月からの変更で提供されるようになった情報は？",
            choices: ["明日までに警報基準を超える時間帯", "1週間先の天気予報", "過去の災害統計", "近隣住民の避難状況"],
            correctIndex: 0,
            hint: "早めの避難計画行動を後押しする情報です",
            explanation: "明日までに警報基準を超える時間帯を3時間単位で提供し、早めの避難計画行動を後押しします。",
            choiceExplanations: [
                0: "3時間単位で提供されるようになった新しい情報です。",
                1: "この変更で追加された情報ではありません。",
                2: "この変更で追加された情報ではありません。",
                3: "この変更で追加された情報ではありません。"
            ]
        )),

        // トピック3: キキクルの活用
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "キキクルで赤(警報級)が示すレベルは？",
            choices: ["レベル1〜2相当", "レベル2相当", "レベル3〜4相当", "レベル4〜5相当"],
            correctIndex: 2,
            hint: "紫と黄の間の色です",
            explanation: "赤(警報級)はレベル3〜4相当を示します。",
            choiceExplanations: [
                0: "この色が示すレベルとは異なります。",
                1: "黄(注意報級)がレベル2相当を示します。",
                2: "赤(警報級)はレベル3〜4相当を示す色です。",
                3: "紫(災害切迫)がレベル4〜5相当を示します。"
            ]
        )),

        // トピック4: 自宅に留まれる3条件
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "自宅に留まれる条件として正しくないものは？",
            choices: ["家屋倒壊等氾濫想定区域に入っていない", "浸水深より居室が高い", "水・食料・薬の備えが十分", "近隣に避難した人がいない"],
            correctIndex: 3,
            hint: "近隣の避難状況は3条件に含まれません",
            explanation: "3条件は「区域に入っていない」「居室が浸水深より高い」「備えが十分」であり、近隣の避難状況は条件に含まれません。",
            choiceExplanations: [
                0: "3条件のひとつとして正しい内容です。",
                1: "3条件のひとつとして正しい内容です。",
                2: "3条件のひとつとして正しい内容です。",
                3: "近隣の避難状況は自宅に留まれる条件には含まれません。"
            ]
        ))
    ]
}

enum FloodWarningLevelVeteranData {

    private static let stayConditionSteps: [OrderableItem] = [
        OrderableItem(text: "家屋倒壊等氾濫想定区域に入っていないか確認する"),
        OrderableItem(text: "浸水深より居室が高いか確認する"),
        OrderableItem(text: "水・食料・薬の備えが十分か確認する"),
        OrderableItem(text: "3条件をすべて満たせば垂直避難を検討する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 警戒レベル別の行動
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "警戒レベルとその行動の組み合わせとして正しいものをすべて選んでください",
            choices: ["レベル1は心構えと情報確認", "レベル2は持ち出し袋の準備", "レベル4は全員避難", "レベル5はまだ余裕がある段階"],
            correctIndices: [0, 1, 2],
            explanation: "レベル1は心構えと情報確認、レベル2は持ち出し袋の準備、レベル4は全員避難が正しい対応です。レベル5はすでに災害が発生・切迫している段階です。",
            hintText: "「レベル5は切迫している」ことに注意しよう"
        )),

        // トピック2: 2026年5月からの変更点
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "2026年5月からの変更点として正しいものをすべて選んでください",
            choices: ["情報名にレベル数字が付与される", "レベル4相当の「危険警報」が新設された", "警報基準を超える時間帯が3時間単位で提供される", "レベルの数字表示は廃止された"],
            correctIndices: [0, 1, 2],
            explanation: "レベル数字の付与、危険警報の新設、時間帯情報の3時間単位提供が正しい変更点です。レベル数字表示が廃止された事実はありません。",
            hintText: "「数字表示は増えた」ことに注意しよう"
        )),

        // トピック3: キキクルの活用(2問)
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "キキクル(危険度分布)について正しいものをすべて選んでください",
            choices: ["1kmメッシュごとの危険度を確認できる", "10分更新でリアルタイム確認できる", "紫はレベル4〜5相当を示す", "更新は1日1回のみ"],
            correctIndices: [0, 1, 2],
            explanation: "1kmメッシュごとの危険度、10分更新のリアルタイム性、紫の意味が正しい理解です。更新は10分ごとで、1日1回ではありません。",
            hintText: "「リアルタイム性」がキキクルの特徴です"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "キキクルの色と警戒レベルの対応として正しいものをすべて選んでください",
            choices: ["紫＝レベル4〜5相当", "赤＝レベル3〜4相当", "黄＝レベル2相当", "黄＝レベル4相当"],
            correctIndices: [0, 1, 2],
            explanation: "紫はレベル4〜5相当、赤はレベル3〜4相当、黄はレベル2相当を示します。黄がレベル4相当というのは誤りです。",
            hintText: "「黄」は最も軽度な危険度を示す色です"
        )),

        // トピック4: 自宅に留まれる3条件
        .ordering(VeteranOrderingQuizItem(
            promptText: "自宅に留まれるかどうかを判断する正しい手順を並べてください",
            items: stayConditionSteps,
            correctOrder: stayConditionSteps.map(\.id),
            explanation: "家屋倒壊等氾濫想定区域、居室の高さ、備えの十分さを順に確認し、すべて満たせば垂直避難を検討する、という順序が基本です。",
            hintText: "「区域を見る→高さを見る→備えを見る→判断する」の流れです"
        ))
    ]
}




enum FloodStreetEvacuationTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "避難の判断と心理的バイアス",
            keypointText: "「自分だけは大丈夫」という正常性バイアスに注意し、警戒レベル4「避難指示」が出た段階で必ず避難を開始します。",
            supportingPoints: [
                "正常性バイアスは、危険を過小評価してしまう心理傾向のこと",
                "原則は水平避難(安全な場所への移動)",
                "夜間や浸水開始後は垂直避難を選択する"
            ]
        ),
        TraineeGuideItem(
            title: "夜間避難の3つの鉄則",
            keypointText: "単独行動を避けて必ず2人以上で行動し、水路・狭い道・アンダーパスには近づきません。",
            supportingPoints: [
                "水路や狭い道は境目が見えず転落の危険がある",
                "アンダーパスは冠水しやすく大変危険",
                "車での移動は控える(エンジン停止・閉じ込めのリスクが高い)"
            ]
        ),
        TraineeGuideItem(
            title: "夜間避難の装備",
            keypointText: "両手が空くLEDヘッドライトやネックライトを使用し、ろうそくは火災の危険があるため使いません。",
            supportingPoints: [
                "長靴は水が入り歩行困難になるため、紐付きの底の厚い運動靴を着用する",
                "長袖・長ズボンで肌の露出を抑える",
                "ヘルメットや帽子で頭部を保護する"
            ]
        ),
        TraineeGuideItem(
            title: "足元の安全確認",
            keypointText: "濁った水でマンホールの蓋が外れていても見えないため、傘や杖で地面を突きながら進みます。",
            supportingPoints: [
                "道路冠水で水路と道路の境目が見えなくなる",
                "狭い道や崖沿いは避けて移動する"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "「自分だけは大丈夫」と考えることは、危険を正しく評価できている状態である",
            correctAnswer: false,
            hint: "この心理傾向には名前がついています",
            explanation: "「自分だけは大丈夫」という考え方は正常性バイアスと呼ばれ、危険を過小評価してしまう心理傾向であるため注意が必要です。",
            choiceExplanations: [
                true: "これは正常性バイアスと呼ばれ、危険を正しく評価できていない状態です。",
                false: "その通りです。正常性バイアスに注意し、警戒レベル4で必ず避難を開始することが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "夜間の避難では、単独で素早く行動する方が安全である",
            correctAnswer: false,
            hint: "視界が悪い状況を考えましょう",
            explanation: "夜間避難の鉄則として、単独行動を避け必ず2人以上で行動することが重要です。",
            choiceExplanations: [
                true: "単独行動は視界不良の中で危険が大きくなります。",
                false: "その通りです。2人以上で行動することが夜間避難の基本です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "夜間避難の明かりには、ろうそくを使用するのがよい",
            correctAnswer: false,
            hint: "火を使うことのリスクを考えましょう",
            explanation: "ろうそくは火災の危険があり不可とされ、両手が空くLEDヘッドライトやネックライトの使用が推奨されています。",
            choiceExplanations: [
                true: "ろうそくは火災の危険があるため、避難時の明かりとしては不適切です。",
                false: "その通りです。LEDヘッドライトやネックライトなど、火を使わない明かりを使用します。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "濁った水の中を歩く際は、傘や杖で地面を突きながら進むとよい",
            correctAnswer: true,
            hint: "見えない危険を確認する方法です",
            explanation: "濁った水でマンホールの蓋が外れていても見えないため、傘や杖で地面を突きながら進むことが推奨されています。",
            choiceExplanations: [
                true: "その通りです。傘や杖で地面を確認しながら進むことで転落を防げます。",
                false: "確認せずに歩くと、見えない段差やマンホールへの転落の危険があります。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FloodStreetEvacuationAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "flood-street-slide-1",
            cards: [
                AmateurRecapCard(id: "flood-street-card-1", kind: .corePrinciple, text: "「自分だけは大丈夫」という正常性バイアスに注意し、レベル4で必ず避難を開始する"),
                AmateurRecapCard(id: "flood-street-card-2", kind: .cautionReminder, text: "夜間避難は単独行動を避け、必ず2人以上で行動する"),
                AmateurRecapCard(id: "flood-street-card-3", kind: .thinkingPoint, text: "もし今、夜間に避難指示が出たら、まず何を確認して家を出る？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 避難の判断と心理的バイアス
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "夜間や浸水開始後に選ぶべき避難方法は？",
            choices: ["水平避難", "垂直避難", "避難しない", "自転車での避難"],
            correctIndex: 1,
            hint: "上の階へ移動する方法です",
            explanation: "原則は水平避難(安全な場所への移動)ですが、夜間や浸水開始後は垂直避難を選択します。",
            choiceExplanations: [
                0: "水平避難は原則ですが、夜間や浸水開始後は危険が増します。",
                1: "夜間や浸水開始後は、建物内の高い場所へ移動する垂直避難が安全です。",
                2: "避難しないという選択肢は推奨されていません。",
                3: "自転車での移動は冠水した道路では危険です。"
            ]
        )),

        // トピック2: 夜間避難の3つの鉄則(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "夜間避難で近づいてはいけない場所は？",
            choices: ["広い公園", "水路や狭い道", "コンビニの駐車場", "住宅の玄関前"],
            correctIndex: 1,
            hint: "境目が見えなくなる場所です",
            explanation: "水路・狭い道・アンダーパスには近づかないようにします。境目が見えず転落の危険があるためです。",
            choiceExplanations: [
                0: "広い公園は水路のような転落の危険がある場所ではありません。",
                1: "水路や狭い道は境目が見えなくなり転落の危険があります。",
                2: "駐車場自体は避けるべき場所として挙げられていません。",
                3: "玄関前自体は避けるべき場所として挙げられていません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("夜間避難では、車での移動は"), .blank, .text("(エンジン停止・閉じ込めのリスクが高い)。")],
            correctAnswer: "控える",
            choices: ["控える", "推奨する", "必須とする", "急いで行う"],
            explanation: "夜間避難では車での移動は控えます。エンジン停止や閉じ込めのリスクが高いためです。",
            hintText: "リスクが高いためどうするべきかを考えよう"
        )),

        // トピック3: 夜間避難の装備
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "夜間避難の装備として適切な明かりは？",
            choices: ["ろうそく", "LEDヘッドライトやネックライト", "花火", "マッチ"],
            correctIndex: 1,
            hint: "両手が空く明かりを選びます",
            explanation: "両手が空くLEDヘッドライトやネックライトを使用します。ろうそくは火災の危険があり不可です。",
            choiceExplanations: [
                0: "ろうそくは火災の危険があり避難時の明かりとして不適切です。",
                1: "両手が空くLEDヘッドライトやネックライトが推奨されています。",
                2: "花火は避難時の明かりとして想定されていません。",
                3: "マッチも火を使うため危険です。"
            ]
        )),

        // トピック4: 足元の安全確認
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("道路冠水では水路と道路の境目が見えなくなるため、"), .blank, .text("や崖沿いは避ける。")],
            correctAnswer: "狭い道",
            choices: ["狭い道", "広い道", "商店街", "公園"],
            explanation: "道路冠水で水路と道路の境目が見えなくなるため、狭い道や崖沿いは避けて移動します。",
            hintText: "境目が分かりにくい道の種類を考えよう"
        ))
    ]
}

enum FloodStreetEvacuationVeteranData {

    private static let nightEvacSteps: [OrderableItem] = [
        OrderableItem(text: "2人以上で行動する仲間を確認する"),
        OrderableItem(text: "LEDヘッドライトなど両手が空く明かりを準備する"),
        OrderableItem(text: "傘や杖を持ち地面を確認しながら進む"),
        OrderableItem(text: "水路・狭い道・アンダーパスを避けて移動する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 避難の判断と心理的バイアス
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "避難の判断について正しいものをすべて選んでください",
            choices: ["正常性バイアスに注意する", "レベル4が出た段階で必ず避難する", "原則は水平避難", "危険を感じても様子を見てから動く"],
            correctIndices: [0, 1, 2],
            explanation: "正常性バイアスへの注意、レベル4での避難開始、原則としての水平避難が正しい理解です。危険を感じたら様子見をせず行動すべきです。",
            hintText: "「様子を見る」ことのリスクに注意しよう"
        )),

        // トピック2: 夜間避難の3つの鉄則
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "夜間避難の鉄則として正しいものをすべて選んでください",
            choices: ["2人以上で行動する", "水路や狭い道に近づかない", "車で素早く移動する", "アンダーパスを避ける"],
            correctIndices: [0, 1, 3],
            explanation: "2人以上での行動、水路・狭い道・アンダーパスを避けることが正しい鉄則です。車での移動はエンジン停止や閉じ込めのリスクが高く控えるべきです。",
            hintText: "「車移動のリスク」に注意しよう"
        )),

        // トピック3: 夜間避難の装備
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "夜間避難の装備として正しいものをすべて選んでください",
            choices: ["両手が空く明かりを使う", "長靴を履く", "長袖・長ズボンで肌を守る", "ヘルメットや帽子で頭部を保護する"],
            correctIndices: [0, 2, 3],
            explanation: "両手が空く明かり、長袖・長ズボン、ヘルメットや帽子による頭部保護が正しい装備です。長靴は水が入り歩行困難になるため避けるべきです。",
            hintText: "「歩行の妨げになる装備」を除外しよう"
        )),

        // トピック4: 足元の安全確認
        .ordering(VeteranOrderingQuizItem(
            promptText: "夜間に安全に避難するための準備・行動を正しい順に並べてください",
            items: nightEvacSteps,
            correctOrder: nightEvacSteps.map(\.id),
            explanation: "仲間の確認、明かりの準備、地面を確認しながらの移動、危険な場所を避けるルート選びという順序が安全な夜間避難の基本です。",
            hintText: "「仲間→準備→確認しながら進む→避ける」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "足元の安全確認について正しいものをすべて選んでください",
            choices: ["傘や杖で地面を突きながら進む", "マンホールの蓋の状態は気にしなくてよい", "狭い道や崖沿いを避ける", "濁った水の中は見た目通り安全と判断できる"],
            correctIndices: [0, 2],
            explanation: "傘や杖での地面確認、狭い道や崖沿いを避けることが正しい対応です。濁った水ではマンホールの状態が見えないため、油断は禁物です。",
            hintText: "「見えない危険」があることに注意しよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ④ 車内の避難行動
// MARK: =========================================================

enum FloodCarEvacuationTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "車での避難可否の判断",
            keypointText: "原則、水害時の避難に車の使用は控えます。浸水深に応じて危険度が急激に高まります。",
            supportingPoints: [
                "浸水深10〜30cmはブレーキ性能低下、速やかに高台へ移動する",
                "浸水深30〜50cmはエンジン停止・走行不能のおそれがあり、直ちに車を放棄し脱出する",
                "浸水深50cm以上は車が浮き、水圧でドアやパワーウィンドウが開かなくなる極めて危険な状態"
            ]
        ),
        TraineeGuideItem(
            title: "車内からの脱出手順",
            keypointText: "シートベルトを外し、電気系統が生きているうちにパワーウィンドウを開けて脱出します。",
            supportingPoints: [
                "シートベルトがロックされている場合は脱出用ハンマーで切断する",
                "パワーウィンドウが開かない場合はサイドガラスの四隅をハンマーで割る",
                "フロントガラスは合わせガラスで割れないため注意する",
                "ハンマーも窓も使えない場合は、水位差が縮まった瞬間に足でドアを蹴り開ける"
            ]
        ),
        TraineeGuideItem(
            title: "脱出用ハンマーの備えと注意点",
            keypointText: "脱出用ハンマーはシートベルトがロックされても手が届く位置に固定しておきます。",
            supportingPoints: [
                "車種によりサイドガラスも「合わせガラス」で割れないことがあるため事前確認が必要",
                "ヘッドレストや傘、スマホなどの代用品は、水の抵抗もあり窓を割るのは極めて困難"
            ]
        ),
        TraineeGuideItem(
            title: "被災後の車両の扱い",
            keypointText: "浸水した車は水が引いた後も絶対にエンジンをかけません。電気系統ショートによる火災リスクがあります。",
            supportingPoints: [
                "ガソリン車はバッテリーのマイナス端子を外し、ロードサービスや販売店に連絡する",
                "HV・EVは高電圧バッテリー搭載のため、むやみに触らず専門家に相談する",
                "車を置いて避難する場合、キーは付けたままドアはロックせずに離れる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "浸水深が30〜50cmになったら、直ちに車を放棄して脱出するべきである",
            correctAnswer: true,
            hint: "この水深ではエンジンが停止するおそれがあります",
            explanation: "浸水深30〜50cmではエンジン停止・走行不能のおそれがあるため、直ちに車を放棄し脱出することが必要です。",
            choiceExplanations: [
                true: "その通りです。この水深ではエンジン停止のリスクが高く、速やかな脱出が必要です。",
                false: "この水深で車内に留まると、走行不能になり危険な状態が続く恐れがあります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "車内から脱出する際、まずフロントガラスを割ることを試みるとよい",
            correctAnswer: false,
            hint: "ガラスの構造の違いを思い出しましょう",
            explanation: "フロントガラスは合わせガラスで割れないため、割るならサイドガラスの四隅を狙う必要があります。",
            choiceExplanations: [
                true: "フロントガラスは合わせガラスのため、ハンマーで割ることは困難です。",
                false: "その通りです。サイドガラスの四隅を狙うのが正しい脱出方法です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "脱出用ハンマーの代わりに、傘やスマートフォンを使って窓を割ることは容易である",
            correctAnswer: false,
            hint: "水の中で作業することを想像しましょう",
            explanation: "ヘッドレストや傘、スマホなどの代用品は、水の抵抗もあり窓を割るのは極めて困難です。専用のハンマーを備えておくことが重要です。",
            choiceExplanations: [
                true: "代用品では水の抵抗もあり、窓を割ることは極めて困難です。",
                false: "その通りです。専用の脱出用ハンマーを事前に備えておくことが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "車を置いて避難する場合、ドアをロックしてから離れるべきである",
            correctAnswer: false,
            hint: "緊急車両の通行を妨げないための配慮です",
            explanation: "車を置いて避難する場合、キーは付けたままドアはロックせずに離れます。緊急車両の通行の妨げにならないようにするためです。",
            choiceExplanations: [
                true: "ドアをロックすると、緊急車両が車両を移動させられなくなる恐れがあります。",
                false: "その通りです。キーを付けたままロックせずに離れることで、緊急車両の通行を妨げません。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FloodCarEvacuationAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "flood-car-slide-1",
            cards: [
                AmateurRecapCard(id: "flood-car-card-1", kind: .corePrinciple, text: "水害時の避難に車の使用は原則控える。浸水深30〜50cmで直ちに車を放棄する"),
                AmateurRecapCard(id: "flood-car-card-2", kind: .cautionReminder, text: "窓を割るならフロントガラスではなくサイドガラスの四隅を狙う"),
                AmateurRecapCard(id: "flood-car-card-3", kind: .thinkingPoint, text: "もし今、運転中に道路が急に冠水し始めたらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 車での避難可否の判断
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "浸水深50cm以上になったときの車の状態として正しいものは？",
            choices: ["通常通り走行できる", "ブレーキ性能がやや落ちる程度", "車が浮きドアが開かなくなる極めて危険な状態", "エンジンだけが停止する"],
            correctIndex: 2,
            hint: "水圧の影響を考えよう",
            explanation: "浸水深50cm以上では車が浮き、水圧でドアやパワーウィンドウが開かなくなる極めて危険な状態になります。",
            choiceExplanations: [
                0: "この水深ではすでに走行は非常に危険な状態です。",
                1: "ブレーキ性能低下は10〜30cmの段階の症状です。",
                2: "50cm以上では車が浮き、ドアが開かなくなる極めて危険な状態になります。",
                3: "エンジン停止だけでなく、車体そのものが浮く危険な状態です。"
            ]
        )),

        // トピック2: 車内からの脱出手順(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "車内から脱出する際、最初に確認すべきことは？",
            choices: ["シートベルトが外せるか", "カーナビの設定", "エアコンの温度", "音楽の音量"],
            correctIndex: 0,
            hint: "体を自由にすることが先です",
            explanation: "まずシートベルトを外し、ロック時は脱出用ハンマーで切断します。その後、電気系統が生きているうちにパワーウィンドウを開けて脱出します。",
            choiceExplanations: [
                0: "シートベルトを外すことが脱出の最初のステップです。",
                1: "脱出とは関係のない操作です。",
                2: "脱出とは関係のない操作です。",
                3: "脱出とは関係のない操作です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("窓もドアも開かない場合は、内外の"), .blank, .text("が縮まった瞬間にドアを蹴り開ける。")],
            correctAnswer: "水位差",
            choices: ["水位差", "気温差", "速度差", "明るさ"],
            explanation: "ハンマーも窓も使えない場合は車内に水が入るのを待ち、内外の水位差が縮まった瞬間に足でドアを蹴り開けます。",
            hintText: "車内と車外の水の高さの違いを考えよう"
        )),

        // トピック3: 脱出用ハンマーの備えと注意点
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "脱出用ハンマーの正しい備え方は？",
            choices: ["トランクの奥にしまっておく", "シートベルトロック時にも手が届く位置に固定する", "グローブボックスに鍵をかけて保管する", "自宅に保管しておく"],
            correctIndex: 1,
            hint: "緊急時にすぐ手が届くことが重要です",
            explanation: "脱出用ハンマーはシートベルトがロックされても手が届く位置に固定しておく必要があります。",
            choiceExplanations: [
                0: "トランクの奥では緊急時にすぐ取り出せません。",
                1: "シートベルトロック時でも手が届く位置に固定することが重要です。",
                2: "鍵をかけると緊急時にすぐ使えません。",
                3: "車に乗っているときに使える場所に備える必要があります。"
            ]
        )),

        // トピック4: 被災後の車両の扱い
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("浸水した車は水が引いた後も絶対に"), .blank, .text("をかけない。")],
            correctAnswer: "エンジン",
            choices: ["エンジン", "ワイパー", "ライト", "クラクション"],
            explanation: "浸水した車は水が引いた後も絶対にエンジンをかけません。電気系統ショートによる火災リスクがあるためです。",
            hintText: "動かすために必要な操作です"
        ))
    ]
}

enum FloodCarEvacuationVeteranData {

    private static let escapeSteps: [OrderableItem] = [
        OrderableItem(text: "シートベルトを外す(ロック時はハンマーで切断)"),
        OrderableItem(text: "パワーウィンドウを開けて脱出を試みる"),
        OrderableItem(text: "開かなければサイドガラスの四隅を割る"),
        OrderableItem(text: "水位差が縮まった瞬間にドアを蹴り開ける")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 車での避難可否の判断
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "浸水深と車の状態の組み合わせとして正しいものをすべて選んでください",
            choices: ["10〜30cmはブレーキ性能が低下する", "30〜50cmはエンジン停止のおそれがある", "50cm以上は通常通り走行できる", "水害時の避難に車の使用は原則控える"],
            correctIndices: [0, 1, 3],
            explanation: "10〜30cmでのブレーキ性能低下、30〜50cmでのエンジン停止のおそれ、車の使用を原則控えることが正しい理解です。50cm以上は車が浮く極めて危険な状態です。",
            hintText: "「50cm以上」の危険性に注意しよう"
        )),

        // トピック2: 車内からの脱出手順
        .ordering(VeteranOrderingQuizItem(
            promptText: "車内に閉じ込められた際の正しい脱出手順を並べてください",
            items: escapeSteps,
            correctOrder: escapeSteps.map(\.id),
            explanation: "シートベルトを外し、パワーウィンドウを試み、開かなければサイドガラスを割り、それでも脱出できなければ水位差が縮まるのを待ってドアを蹴り開けるという順序です。",
            hintText: "「外す→試す→割る→蹴る」の流れです"
        )),

        // トピック3: 脱出用ハンマーの備えと注意点
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "脱出用ハンマーの備えについて正しいものをすべて選んでください",
            choices: ["手が届く位置に固定しておく", "サイドガラスは必ず割れると考えてよい", "車種によっては合わせガラスのことがある", "傘やスマホでも代用は容易である"],
            correctIndices: [0, 2],
            explanation: "手が届く位置への固定、車種によるサイドガラスの違いへの注意が正しい理解です。代用品での窓割りは水の抵抗もあり極めて困難です。",
            hintText: "「代用品の限界」に注意しよう"
        )),

        // トピック4: 被災後の車両の扱い
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "被災後の車両の扱いとして正しいものをすべて選んでください",
            choices: ["浸水した車はエンジンをかけない", "ガソリン車はバッテリーのマイナス端子を外す", "HV・EVは自分で判断して触ってよい", "車を置いて避難する際はドアをロックしない"],
            correctIndices: [0, 1, 3],
            explanation: "エンジンをかけないこと、ガソリン車のバッテリー端子の処置、ドアをロックせず離れることが正しい対応です。HV・EVは高電圧バッテリーのため専門家に相談すべきです。",
            hintText: "「高電圧バッテリー」の扱いに注意しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "車を置いて避難する際の対応として正しいものをすべて選んでください",
            choices: ["キーは付けたまま離れる", "ドアはロックせずに離れる", "緊急車両の通行を妨げないようにする", "できるだけ道路の真ん中に停める"],
            correctIndices: [0, 1, 2],
            explanation: "キーを付けたまま、ドアをロックせずに離れることで、緊急車両の通行を妨げないようにします。道路の真ん中に停めることは通行の妨げになるため避けるべきです。",
            hintText: "「通行の妨げにならない」ことを意識しよう"
        ))
    ]
}
