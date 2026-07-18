//
//  TsunamiQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - TsunamiSection.swift
enum TsunamiSection: String, CaseIterable, Identifiable {
    case dailyPreparedness  // ① 日頃の備え
    case warningLevel       // ② 警戒レベルと避難の判断
    case outdoorCarEvac     // ③ 屋外・車内での避難行動
    case aftermath          // ④ 被災後の対応

    var id: String { rawValue }

    var label: String {
        switch self {
        case .dailyPreparedness: return "日頃の備え"
        case .warningLevel:      return "警戒レベルと避難"
        case .outdoorCarEvac:    return "屋外・車内での避難"
        case .aftermath:         return "被災後の対応"
        }
    }

    var image: String {
        switch self {
        case .dailyPreparedness: return "checklist"
        case .warningLevel:      return "exclamationmark.triangle.fill"
        case .outdoorCarEvac:    return "figure.walk"
        case .aftermath:         return "doc.text.fill"
        }
    }

    var questContent: QuestContentProvidable {
        switch self {
        case .dailyPreparedness: return TsunamiDailyPreparednessSectionContent()
        case .warningLevel:      return TsunamiWarningLevelSectionContent()
        case .outdoorCarEvac:    return TsunamiOutdoorCarEvacSectionContent()
        case .aftermath:         return TsunamiAftermathSectionContent()
        }
    }
}

// MARK: - セクション別 QuestContentProvidable 実装
struct TsunamiDailyPreparednessSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { TsunamiDailyPreparednessTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { TsunamiDailyPreparednessAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { TsunamiDailyPreparednessAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { TsunamiDailyPreparednessVeteranData.quizItems }
}

struct TsunamiWarningLevelSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { TsunamiWarningLevelTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { TsunamiWarningLevelAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { TsunamiWarningLevelAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { TsunamiWarningLevelVeteranData.quizItems }
}

struct TsunamiOutdoorCarEvacSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { TsunamiOutdoorCarEvacTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { TsunamiOutdoorCarEvacAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { TsunamiOutdoorCarEvacAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { TsunamiOutdoorCarEvacVeteranData.quizItems }
}

struct TsunamiAftermathSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { TsunamiAftermathTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { TsunamiAftermathAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { TsunamiAftermathAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { TsunamiAftermathVeteranData.quizItems }
}


// MARK: =========================================================
// MARK: ① 日頃の備え
// MARK: =========================================================

enum TsunamiDailyPreparednessTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "マイ・タイムラインの作成",
            keypointText: "ハザードマップで浸水深に加え「家屋倒壊等氾濫想定区域」を確認し、警戒レベルに応じた家族の行動基準を事前に決めます。",
            supportingPoints: [
                "気象庁「キキクル」の色や自治体の警戒レベルが何になったら動くか、家族ごとの行動基準を決める",
                "完成した計画は冷蔵庫など家族の目に触れる場所に貼っておく"
            ]
        ),
        TraineeGuideItem(
            title: "家庭でできる浸水対策",
            keypointText: "側溝や雨どいの掃除に加え、豪雨予報時にはカーステップやプランターを移動させます。",
            supportingPoints: [
                "雨水の流入を妨げるものは豪雨予報時に移動させる",
                "止水板がない場合は水のうを段ボール箱に入れて並べる",
                "ブルーシートで包むと簡易的な防水壁になる"
            ]
        ),
        TraineeGuideItem(
            title: "非常持ち出し袋(水害・津波向け)の準備",
            keypointText: "重さは1人あたり約10kg以内。長靴ではなく底の厚いひも付き運動靴を選びます。",
            supportingPoints: [
                "両手が空くリュックを使用する",
                "長靴は浸水すると水が入り歩行不能になるため避ける",
                "スマートフォンの予備バッテリー(電池タイプを含む)を必ず入れる"
            ]
        ),
        TraineeGuideItem(
            title: "保険の確認",
            keypointText: "火災保険の水災補償の条件と、車両保険の津波被害の適用範囲を事前に確認しておきます。",
            supportingPoints: [
                "水災補償が「床上浸水のみ」など条件付きになっていないか確認する",
                "損害額の30%以上などの条件がないかも確認する",
                "車両保険は地震による津波被害が対象外となることが多く、特約を検討する"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "マイ・タイムラインでは、浸水深だけを確認すればよい",
            correctAnswer: false,
            hint: "「家ごと流される」危険もあります",
            explanation: "浸水深に加えて、家ごと流される危険がある「家屋倒壊等氾濫想定区域」に入っていないかも確認する必要があります。",
            choiceExplanations: [
                true: "浸水深だけでなく、家屋倒壊等氾濫想定区域への該当有無も確認が必要です。",
                false: "その通りです。両方を確認することがマイ・タイムライン作成の基本です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "非常持ち出し袋(水害・津波向け)には、長靴を入れておくのがよい",
            correctAnswer: false,
            hint: "浸水した場合の履き心地を考えましょう",
            explanation: "長靴は浸水すると水が入り歩行不能になるため、底の厚い「ひも付きの運動靴」を選ぶことが推奨されています。",
            choiceExplanations: [
                true: "長靴は浸水すると水が入り、歩行が困難になる危険があります。",
                false: "その通りです。底の厚いひも付き運動靴の方が水害時の歩行に適しています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "非常持ち出し袋の重さの目安は、1人あたり約10kg以内である",
            correctAnswer: true,
            hint: "両手が空くリュックを使う理由を考えましょう",
            explanation: "非常持ち出し袋の重さの目安は1人あたり約10kg以内で、両手が空くリュックを使用することが推奨されています。",
            choiceExplanations: [
                true: "その通りです。約10kg以内という重さの目安が設定されています。",
                false: "実際には約10kg以内という具体的な目安があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "車両保険は、地震による津波被害であれば必ず補償の対象になる",
            correctAnswer: false,
            hint: "特約が必要になるケースがあります",
            explanation: "車両保険は地震による津波被害が対象外となることが多いため、必要に応じて特約を検討する必要があります。",
            choiceExplanations: [
                true: "地震による津波被害は対象外となることが多く、特約の検討が必要です。",
                false: "その通りです。対象外となるケースが多いため、事前の確認が重要です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum TsunamiDailyPreparednessAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "tsunami-prep-slide-1",
            cards: [
                AmateurRecapCard(id: "tsunami-prep-card-1", kind: .corePrinciple, text: "ハザードマップで浸水深と家屋倒壊等氾濫想定区域を確認し、家族の行動基準を事前に決める"),
                AmateurRecapCard(id: "tsunami-prep-card-2", kind: .cautionReminder, text: "非常持ち出し袋には長靴ではなく底の厚いひも付き運動靴を入れる"),
                AmateurRecapCard(id: "tsunami-prep-card-3", kind: .thinkingPoint, text: "もし今、豪雨予報が出たら、自宅で最初に何を移動させる？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: マイ・タイムラインの作成
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "マイ・タイムライン作成時に確認すべき区域として正しいものは？",
            choices: ["家屋倒壊等氾濫想定区域", "商業地域", "工業専用地域", "風致地区"],
            correctIndex: 0,
            hint: "「家ごと流される」危険がある区域です",
            explanation: "浸水深に加え、家ごと流される危険がある「家屋倒壊等氾濫想定区域」に入っていないかを確認します。",
            choiceExplanations: [
                0: "家ごと流される危険がある区域として確認が必要です。",
                1: "水害リスクの確認とは直接関係のない区分です。",
                2: "水害リスクの確認とは直接関係のない区分です。",
                3: "水害リスクの確認とは直接関係のない区分です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("完成したマイ・タイムラインは、冷蔵庫など家族の目に触れる場所に"), .blank, .text("おく。")],
            correctAnswer: "貼って",
            choices: ["貼って", "隠して", "捨てて", "しまって"],
            explanation: "完成した計画は冷蔵庫など家族の目に触れる場所に貼っておくことが推奨されています。",
            hintText: "家族全員がすぐ確認できるようにする行動です"
        )),

        // トピック2: 家庭でできる浸水対策
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "止水板がない場合の簡易的な防水壁の作り方は？",
            choices: ["土のうをそのまま積む", "水のうを段ボール箱に入れて並べブルーシートで包む", "タオルを敷き詰める", "新聞紙を積む"],
            correctIndex: 1,
            hint: "水を入れた袋を活用します",
            explanation: "止水板がない場合は、水のうを段ボール箱に入れて並べ、ブルーシートで包むと簡易的な防水壁になります。",
            choiceExplanations: [
                0: "土のうより手軽に用意できる水のうの方法が紹介されています。",
                1: "水のうと段ボール、ブルーシートを組み合わせた方法が正しい対策です。",
                2: "タオルでは防水壁としての効果が不十分です。",
                3: "新聞紙では防水壁としての効果が不十分です。"
            ]
        )),

        // トピック3: 非常持ち出し袋(水害・津波向け)の準備
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "水害・津波向けの非常持ち出し袋に適した履物は？",
            choices: ["長靴", "底の厚いひも付き運動靴", "サンダル", "スリッパ"],
            correctIndex: 1,
            hint: "浸水した場合の歩きやすさを考えよう",
            explanation: "長靴は浸水すると水が入り歩行不能になるため、底の厚い「ひも付きの運動靴」を選びます。",
            choiceExplanations: [
                0: "長靴は浸水すると水が入り歩行不能になる危険があります。",
                1: "底の厚いひも付き運動靴が水害時の歩行に適しています。",
                2: "サンダルは歩行の安定性に欠け危険です。",
                3: "スリッパは避難時の履物として不適切です。"
            ]
        )),

        // トピック4: 保険の確認
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("車両保険は地震による"), .blank, .text("被害が対象外となることが多いため、特約を検討する。")],
            correctAnswer: "津波",
            choices: ["津波", "洪水", "土砂崩れ", "落雷"],
            explanation: "車両保険は地震による津波被害が対象外となることが多いため、必要に応じて特約を検討します。",
            hintText: "地震に伴って発生する海の災害です"
        ))
    ]
}

enum TsunamiDailyPreparednessVeteranData {

    private static let timelineSteps: [OrderableItem] = [
        OrderableItem(text: "ハザードマップでリスクを確認する"),
        OrderableItem(text: "警戒レベルごとの行動基準を家族で決める"),
        OrderableItem(text: "完成した計画を家族の目に触れる場所に貼る"),
        OrderableItem(text: "定期的に内容を見直す")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: マイ・タイムラインの作成
        .ordering(VeteranOrderingQuizItem(
            promptText: "マイ・タイムラインを作成する正しい手順を並べてください",
            items: timelineSteps,
            correctOrder: timelineSteps.map(\.id),
            explanation: "リスク確認、行動基準の設定、家族への共有・掲示、定期的な見直しという順序が基本です。",
            hintText: "「確認する→決める→共有する→見直す」の流れです"
        )),

        // トピック2: 家庭でできる浸水対策
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "家庭でできる浸水対策として正しいものをすべて選んでください",
            choices: ["側溝や雨どいのゴミ掃除", "豪雨予報時にプランターを移動させる", "止水板がなければ何もしない", "水のうとブルーシートで防水壁を作る"],
            correctIndices: [0, 1, 3],
            explanation: "側溝・雨どいの掃除、プランターの移動、水のうによる簡易防水壁の作成が正しい対策です。止水板がなくても代替手段があります。",
            hintText: "「代替手段がある」ことに注目しよう"
        )),

        // トピック3: 非常持ち出し袋(水害・津波向け)の準備
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "非常持ち出し袋(水害・津波向け)の準備として正しいものをすべて選んでください",
            choices: ["重さは1人あたり約10kg以内", "長靴を用意する", "両手が空くリュックを使う", "予備バッテリーを入れる"],
            correctIndices: [0, 2, 3],
            explanation: "重さの目安、両手が空くリュック、予備バッテリーの準備が正しい対策です。長靴は浸水時に歩行不能になるため避けるべきです。",
            hintText: "「歩行の妨げになるもの」を除外しよう"
        )),

        // トピック4: 保険の確認
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "保険の確認として正しいものをすべて選んでください",
            choices: ["水災補償の条件を確認する", "損害額の割合条件を確認する", "車両保険はすべての水害を補償すると考える", "地震による津波は特約の検討が必要"],
            correctIndices: [0, 1, 3],
            explanation: "水災補償の条件確認、損害額割合の確認、津波被害への特約検討が正しい対応です。車両保険がすべて補償するとは限りません。",
            hintText: "「対象外になり得るケース」に注意しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "非常持ち出し袋の準備における注意点として正しいものをすべて選んでください",
            choices: ["重さを増やすほど安心である", "スマホの予備バッテリーを入れる", "電池タイプの予備バッテリーも対象になる", "履物は歩きやすさを優先する"],
            correctIndices: [1, 2, 3],
            explanation: "予備バッテリーの準備と履物の選び方が正しい対応です。重さを増やしすぎると避難の妨げになるため、10kg程度を目安に抑えるべきです。",
            hintText: "「重さの上限」を意識しよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ② 警戒レベルと避難の判断
// MARK: =========================================================

enum TsunamiWarningLevelTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "新しい防災気象情報",
            keypointText: "2026年5月29日から、大雨・河川氾濫・土砂災害・高潮の情報名称に「レベル1〜5」の数字が付記されるようになりました。",
            supportingPoints: [
                "例：「大雨警報」→「レベル3大雨警報」、「大雨特別警報」→「レベル5大雨特別警報」",
                "警報と特別警報の間に、レベル4として「危険警報」が新設された",
                "「洪水注意報・警報」は廃止され、大河川は「氾濫」、中小河川は「大雨」の情報に整理された"
            ]
        ),
        TraineeGuideItem(
            title: "レベル別の具体的行動",
            keypointText: "レベル3で高齢者等は避難開始、レベル4で危険な場所から全員避難、レベル5で命を守る最善の行動をとります。",
            supportingPoints: [
                "レベル1(早期注意情報)は災害への心構えを高める段階",
                "レベル3(大雨警報など)は高齢者・障害者・乳幼児連れが避難を開始する段階",
                "レベル4(危険警報)は危険な場所から全員避難する目安",
                "レベル5(特別警報)は命を守るための最善の行動をとる段階"
            ]
        ),
        TraineeGuideItem(
            title: "キキクルの活用",
            keypointText: "地図上のメッシュが「紫(災害切迫)」になったらレベル4〜5相当で、迷わず行動します。",
            supportingPoints: [
                "紫色のメッシュは災害切迫を意味する",
                "危険を察知したら情報を待たずに自ら避難することも重要"
            ]
        ),
        TraineeGuideItem(
            title: "津波避難の判断基準",
            keypointText: "強い揺れ、または弱くても長く続く揺れを感じたら、警報を待たずに避難を開始します。",
            supportingPoints: [
                "「津波フラッグ(赤白の格子模様)」やオレンジ旗は「直ちに避難」のサイン",
                "放送が聞こえない場所では旗による合図を確認する",
                "津波は繰り返し襲来するため、解除されるまで海岸に戻らない"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "「洪水注意報・警報」は現在も従来通り使われている",
            correctAnswer: false,
            hint: "河川の規模によって情報が整理されました",
            explanation: "「洪水注意報・警報」は廃止され、大河川は「氾濫」、その他の中小河川は「大雨」の情報に整理されました。",
            choiceExplanations: [
                true: "「洪水注意報・警報」は廃止され、河川の規模に応じた情報に整理されています。",
                false: "その通りです。大河川は「氾濫」、中小河川は「大雨」の情報に整理されました。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "レベル4(危険警報)は、危険な場所から全員が避難する目安である",
            correctAnswer: true,
            hint: "レベル3との違いを意識しましょう",
            explanation: "レベル4(危険警報)は危険な場所から全員避難する目安で、速やかに安全な場所へ移動する必要があります。",
            choiceExplanations: [
                true: "その通りです。レベル4は全員が避難すべき目安として新設されました。",
                false: "レベル4は全員避難の目安であり、一部の人だけが対象ではありません。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "キキクルのメッシュが紫色になった場合、まだ様子を見てよい",
            correctAnswer: false,
            hint: "紫色は最も危険度が高い状態です",
            explanation: "紫(災害切迫)はレベル4〜5相当であり、迷わず行動することが必要です。",
            choiceExplanations: [
                true: "紫色は災害切迫を意味し、様子を見ている余裕はありません。",
                false: "その通りです。紫色になったら迷わず避難行動を取るべきです。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "津波フラッグは、放送が聞こえる場所でのみ意味を持つ合図である",
            correctAnswer: false,
            hint: "音が届かない状況を想定した合図です",
            explanation: "津波フラッグ(赤白の格子模様)やオレンジ旗は、放送が聞こえない場所での「直ちに避難」のサインとして使われます。",
            choiceExplanations: [
                true: "津波フラッグは放送が聞こえない場所でこそ重要な合図です。",
                false: "その通りです。放送が届かない状況でも視覚で避難を伝える手段です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum TsunamiWarningLevelAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "tsunami-level-slide-1",
            cards: [
                AmateurRecapCard(id: "tsunami-level-card-1", kind: .corePrinciple, text: "レベル4(危険警報)は危険な場所から全員が避難する目安"),
                AmateurRecapCard(id: "tsunami-level-card-2", kind: .cautionReminder, text: "強い揺れや長く続く揺れを感じたら、警報を待たずに避難を開始する"),
                AmateurRecapCard(id: "tsunami-level-card-3", kind: .thinkingPoint, text: "もし今、海の近くで強い揺れを感じたらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 新しい防災気象情報
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "2026年5月29日からの新しい防災気象情報で新設されたレベル4の名称は？",
            choices: ["危険警報", "特別警報", "避難警報", "緊急警報"],
            correctIndex: 0,
            hint: "警報と特別警報の間に新設されたものです",
            explanation: "警報と特別警報の間に、レベル4として新設された「危険警報」が加わりました。",
            choiceExplanations: [
                0: "警報と特別警報の間に新設されたレベル4の名称です。",
                1: "特別警報はレベル5に相当する情報です。",
                2: "新設されたのは「危険警報」という名称です。",
                3: "新設されたのは「危険警報」という名称です。"
            ]
        )),

        // トピック2: レベル別の具体的行動(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "レベル3(大雨警報など)で避難を開始すべき人は？",
            choices: ["全住民", "高齢者・障害者・乳幼児連れ", "健康な成人のみ", "誰も避難しなくてよい"],
            correctIndex: 1,
            hint: "避難に時間がかかる人が対象です",
            explanation: "レベル3では高齢者・障害者・乳幼児連れは避難を開始し、それ以外の人も避難準備を終えます。",
            choiceExplanations: [
                0: "全員避難の目安はレベル4です。",
                1: "避難に時間がかかる人がレベル3の段階で避難を開始します。",
                2: "健康な成人はレベル3では避難準備の段階です。",
                3: "レベル3の段階でも避難準備などの行動が必要です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("レベル5(特別警報)は、命を守るための"), .blank, .text("の行動をとる段階である。")],
            correctAnswer: "最善",
            choices: ["最善", "通常", "簡易", "追加"],
            explanation: "レベル5(特別警報)は命を守るための最善の行動をとる段階で、屋外移動が困難なら建物内のより安全な場所へ移動します。",
            hintText: "できる限りの行動を意味する言葉です"
        )),

        // トピック3: キキクルの活用
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "キキクルのメッシュが紫(災害切迫)になったときの正しい行動は？",
            choices: ["様子を見る", "迷わず行動する", "翌日確認する", "近隣に確認してから動く"],
            correctIndex: 1,
            hint: "紫はレベル4〜5相当です",
            explanation: "紫(災害切迫)になったらレベル4〜5相当であり、迷わず行動することが重要です。",
            choiceExplanations: [
                0: "様子を見ている時間的余裕はありません。",
                1: "紫色は災害切迫を意味し、迷わず避難行動をとるべきです。",
                2: "翌日まで待つのは危険です。",
                3: "確認に時間をかけず、すぐに行動することが重要です。"
            ]
        )),

        // トピック4: 津波避難の判断基準
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "放送が聞こえない場所で「直ちに避難」を伝える合図は？",
            choices: ["津波フラッグ", "青色の旗", "白色の旗のみ", "緑色の旗"],
            correctIndex: 0,
            hint: "赤白の格子模様が特徴です",
            explanation: "「津波フラッグ(赤白の格子模様)」やオレンジ旗は、放送が聞こえない場所での「直ちに避難」のサインです。",
            choiceExplanations: [
                0: "赤白の格子模様の津波フラッグが直ちに避難のサインです。",
                1: "青色の旗は津波避難の合図として使われていません。",
                2: "白色のみの旗は津波避難の合図として使われていません。",
                3: "緑色の旗は津波避難の合図として使われていません。"
            ]
        ))
    ]
}

enum TsunamiWarningLevelVeteranData {

    private static let tsunamiJudgmentSteps: [OrderableItem] = [
        OrderableItem(text: "強い揺れ、または長く続く揺れを感じる"),
        OrderableItem(text: "警報を待たず避難を開始する"),
        OrderableItem(text: "津波フラッグやオレンジ旗があれば直ちに避難する"),
        OrderableItem(text: "警報・注意報が解除されるまで海岸に戻らない")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 新しい防災気象情報
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "2026年5月29日からの新しい防災気象情報について正しいものをすべて選んでください",
            choices: ["名称にレベル1〜5の数字が付記される", "洪水注意報・警報は廃止された", "レベル4として危険警報が新設された", "大河川と中小河川で情報の区別はない"],
            correctIndices: [0, 1, 2],
            explanation: "名称へのレベル付記、洪水注意報・警報の廃止、危険警報の新設が正しい変更点です。大河川は「氾濫」、中小河川は「大雨」に区別されています。",
            hintText: "「大河川」と「中小河川」の扱いに注意しよう"
        )),

        // トピック2: レベル別の具体的行動
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "警戒レベルとその行動の組み合わせとして正しいものをすべて選んでください",
            choices: ["レベル1は心構えを高める段階", "レベル3は高齢者等が避難開始", "レベル4は危険な場所から全員避難", "レベル5は避難準備を終える段階"],
            correctIndices: [0, 1, 2],
            explanation: "レベル1は心構え、レベル3は高齢者等の避難開始、レベル4は全員避難が正しい対応です。レベル5は命を守る最善の行動をとる段階です。",
            hintText: "「避難準備」はレベル3の段階の行動です"
        )),

        // トピック3: キキクルの活用
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "キキクルの活用について正しいものをすべて選んでください",
            choices: ["紫はレベル4〜5相当", "危険を察知したら情報を待たず避難する", "情報が出るまでは絶対に動かない", "メッシュの色で危険度を把握できる"],
            correctIndices: [0, 1, 3],
            explanation: "紫色の意味の理解、情報を待たない自主避難、メッシュの色による危険度把握が正しい活用法です。情報を待つだけの姿勢は危険です。",
            hintText: "「自ら判断する」ことの重要性に注目しよう"
        )),

        // トピック4: 津波避難の判断基準
        .ordering(VeteranOrderingQuizItem(
            promptText: "津波避難の判断における正しい行動順序を並べてください",
            items: tsunamiJudgmentSteps,
            correctOrder: tsunamiJudgmentSteps.map(\.id),
            explanation: "強い揺れを感じたら警報を待たず避難を開始し、津波フラッグ等があれば直ちに避難、解除まで海岸に戻らないという順序が基本です。",
            hintText: "「感じる→避難する→旗を確認→戻らない」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "津波避難の判断基準について正しいものをすべて選んでください",
            choices: ["弱い揺れでも長く続けば避難対象になる", "警報が出るまで動いてはいけない", "津波は一度で終わることが多い", "解除されるまで海岸に戻らない"],
            correctIndices: [0, 3],
            explanation: "弱くても長く続く揺れへの警戒、解除まで戻らないことが正しい理解です。警報を待たず避難することが重要で、津波は繰り返し襲来します。",
            hintText: "「繰り返し襲来する」ことに注意しよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ③ 屋外・車内での避難行動
// MARK: =========================================================

enum TsunamiOutdoorCarEvacTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "歩行避難の限界と垂直避難",
            keypointText: "浸水が50cm(大人の膝上程度)を超えると歩行が非常に困難になります。その場合は近くの頑丈な建物へ垂直避難します。",
            supportingPoints: [
                "流れが速い場合は20cm程度でも危険",
                "この水深を超えたら無理な水平避難はやめる",
                "用水路やマンホールなど、浸水で見えなくなった段差への転落にも注意する"
            ]
        ),
        TraineeGuideItem(
            title: "車内に閉じ込められたときの脱出手順",
            keypointText: "脱出用ハンマーはシートベルトがロックされても手が届く位置に固定し、割るならサイドガラスの四隅を狙います。",
            supportingPoints: [
                "フロントガラスは合わせガラスで割れないため注意する",
                "窓もドアも開かない場合は車内に水が入るのを待つ",
                "内外の水位差が小さくなった瞬間に足でドアを蹴り開ける"
            ]
        ),
        TraineeGuideItem(
            title: "夜間の避難の注意点",
            keypointText: "視界が悪い夜間は単独行動を避け、2人以上で傘などの棒を使い足元を確認しながら進みます。",
            supportingPoints: [
                "2人以上で行動し、単独行動を避ける",
                "傘などの棒で地面を突きながら進む",
                "マンホールの蓋が外れていないかを確認する"
            ]
        ),
        TraineeGuideItem(
            title: "津波避難時の建物・場所の選び方",
            keypointText: "海岸の最前列の建物は漂流物の衝突リスクがあるため、2列目以降の鉄筋コンクリート造ビルの3階以上がより安全です。",
            supportingPoints: [
                "近くに高台や津波避難ビルがなければ、頑丈な建物の上層階を目指す",
                "海岸の最前列は避け、2列目以降の建物を選ぶ",
                "鉄筋コンクリート造の3階以上を目安にする"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "流れの速い水害では、浸水が20cm程度でも危険な場合がある",
            correctAnswer: true,
            hint: "水深だけでなく流れの速さも関係します",
            explanation: "浸水が50cmを超えると歩行が非常に困難になりますが、流れが速い場合は20cm程度でも危険です。",
            choiceExplanations: [
                true: "その通りです。流れが速い場合は20cm程度の浸水でも危険とされています。",
                false: "流れが速い場合は、浅い水深でも歩行が困難になり危険です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "車内に閉じ込められた際、脱出用ハンマーでフロントガラスを割るとよい",
            correctAnswer: false,
            hint: "ガラスの種類によって割れやすさが異なります",
            explanation: "フロントガラスは合わせガラスで割れないため、割るならサイドガラスの四隅を狙う必要があります。",
            choiceExplanations: [
                true: "フロントガラスは合わせガラスのため、ハンマーで割ることは困難です。",
                false: "その通りです。サイドガラスの四隅を狙うのが正しい脱出方法です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "車の窓もドアも開かない場合は、車内に水が入るのを待ってから脱出するとよい",
            correctAnswer: true,
            hint: "水位差がポイントです",
            explanation: "窓もドアも開かない場合は、車内に水が入るのを待ち、内外の水位差が小さくなった瞬間に足でドアを蹴り開けます。",
            choiceExplanations: [
                true: "その通りです。水位差が大きいとドアは開けにくいため、差が小さくなるのを待ちます。",
                false: "水位差が大きいままではドアを開けることが非常に困難です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "津波避難の際は、海岸の最前列にある頑丈な建物が最も安全である",
            correctAnswer: false,
            hint: "漂流物のリスクを考えましょう",
            explanation: "海岸の最前列の建物は漂流物の衝突リスクがあるため、2列目以降の鉄筋コンクリート造ビルの3階以上がより安全です。",
            choiceExplanations: [
                true: "最前列の建物は漂流物の衝突リスクが高く、最も安全とはいえません。",
                false: "その通りです。2列目以降の建物の方が漂流物のリスクが低く安全です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum TsunamiOutdoorCarEvacAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "tsunami-outdoor-slide-1",
            cards: [
                AmateurRecapCard(id: "tsunami-outdoor-card-1", kind: .corePrinciple, text: "浸水50cmを超えたら無理な水平避難はやめ、頑丈な建物への垂直避難に切り替える"),
                AmateurRecapCard(id: "tsunami-outdoor-card-2", kind: .cautionReminder, text: "津波避難時は海岸の最前列を避け、2列目以降の鉄筋コンクリート造ビルの3階以上を選ぶ"),
                AmateurRecapCard(id: "tsunami-outdoor-card-3", kind: .thinkingPoint, text: "もし今、車を運転中に道路が冠水し始めたらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 歩行避難の限界と垂直避難
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "歩行が非常に困難になる浸水の目安は？",
            choices: ["10cm", "20cm", "50cm", "100cm"],
            correctIndex: 2,
            hint: "大人の膝上程度の深さです",
            explanation: "浸水が50cm(大人の膝上程度)を超えると歩行が非常に困難になります。",
            choiceExplanations: [
                0: "この深さではまだ歩行は可能とされています。",
                1: "流れが速い場合はこの深さでも危険ですが、基本の目安は異なります。",
                2: "大人の膝上程度である50cmが歩行困難になる目安です。",
                3: "50cmの時点で既に歩行困難とされています。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("浸水で見えなくなった"), .blank, .text("やマンホールへの転落に注意する。")],
            correctAnswer: "用水路",
            choices: ["用水路", "駐車場", "歩道橋", "公園"],
            explanation: "用水路やマンホールなど、浸水で見えなくなった段差への転落に注意が必要です。",
            hintText: "田畑などの近くにある水路です"
        )),

        // トピック2: 車内に閉じ込められたときの脱出手順
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "車内に閉じ込められた際、割るべきガラスの部位は？",
            choices: ["フロントガラス中央", "サイドガラスの四隅", "リアガラス中央", "サンルーフ"],
            correctIndex: 1,
            hint: "強度が低い部分を狙います",
            explanation: "フロントガラスは合わせガラスで割れないため、割るならサイドガラスの四隅を狙います。",
            choiceExplanations: [
                0: "フロントガラスは合わせガラスのため割ることは困難です。",
                1: "サイドガラスの四隅が最も割りやすい部分です。",
                2: "サイドガラスの方が確実に割れやすいとされています。",
                3: "サンルーフは脱出用ハンマーで割る対象として想定されていません。"
            ]
        )),

        // トピック3: 夜間の避難の注意点
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "夜間に避難する際、注意すべき点として正しいものは？",
            choices: ["単独で素早く動く", "2人以上で行動する", "スマートフォンの光だけを頼りに走る", "近道を選んで急ぐ"],
            correctIndex: 1,
            hint: "視界が悪い状況を考えよう",
            explanation: "視界が悪いため単独行動を避け、2人以上で行動することが推奨されています。",
            choiceExplanations: [
                0: "単独行動は視界不良の中で危険が大きくなります。",
                1: "2人以上での行動が夜間避難の基本です。",
                2: "光だけを頼りに走ると足元の危険に気づけません。",
                3: "急いで近道を選ぶと危険箇所を見落とす可能性があります。"
            ]
        )),

        // トピック4: 津波避難時の建物・場所の選び方
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("津波避難では、海岸の"), .blank, .text("列以降の鉄筋コンクリート造ビルの3階以上がより安全。")],
            correctAnswer: "2",
            choices: ["2", "1", "5", "10"],
            explanation: "海岸の最前列の建物は漂流物の衝突リスクがあるため、2列目以降の鉄筋コンクリート造ビルの3階以上がより安全です。",
            hintText: "最前列を避けた次の位置を考えよう"
        ))
    ]
}

enum TsunamiOutdoorCarEvacVeteranData {

    private static let carEscapeSteps: [OrderableItem] = [
        OrderableItem(text: "脱出用ハンマーで窓が開くか試す"),
        OrderableItem(text: "サイドガラスの四隅をハンマーで割る"),
        OrderableItem(text: "車内に水が入るのを待つ"),
        OrderableItem(text: "内外の水位差が小さくなった瞬間にドアを蹴り開ける")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 歩行避難の限界と垂直避難
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "歩行避難の限界について正しいものをすべて選んでください",
            choices: ["浸水50cmを超えたら垂直避難を検討する", "流れが速ければ20cmでも危険", "浸水中は段差が見えなくなることがある", "浸水していれば必ず水平避難を続ける"],
            correctIndices: [0, 1, 2],
            explanation: "50cmを超えたら垂直避難、流れが速ければ20cmでも危険、段差が見えなくなることへの注意が正しい理解です。無理な水平避難の継続は危険です。",
            hintText: "「無理な水平避難」は避けるべき選択です"
        )),

        // トピック2: 車内に閉じ込められたときの脱出手順
        .ordering(VeteranOrderingQuizItem(
            promptText: "車内に閉じ込められた際の正しい脱出手順を並べてください",
            items: carEscapeSteps,
            correctOrder: carEscapeSteps.map(\.id),
            explanation: "まず窓が開くか試し、開かなければサイドガラスを割り、それも難しければ水が入るのを待って水位差が小さくなった瞬間にドアを蹴り開けます。",
            hintText: "「試す→割る→待つ→蹴る」の流れです"
        )),

        // トピック3: 夜間の避難の注意点
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "夜間の避難で注意すべきこととして正しいものをすべて選んでください",
            choices: ["2人以上で行動する", "棒で地面を突きながら進む", "単独で最短ルートを急ぐ", "マンホールの蓋の状態を確認する"],
            correctIndices: [0, 1, 3],
            explanation: "2人以上での行動、棒での地面確認、マンホールの状態確認が正しい対応です。単独での行動は視界不良時に危険です。",
            hintText: "「視界が悪い」ことへの対策を考えよう"
        )),

        // トピック4: 津波避難時の建物・場所の選び方
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "津波避難時の建物選びとして正しいものをすべて選んでください",
            choices: ["海岸の最前列の建物を選ぶ", "2列目以降の鉄筋コンクリート造ビルを選ぶ", "3階以上を目安にする", "高台や津波避難ビルがなければ諦める"],
            correctIndices: [1, 2],
            explanation: "2列目以降の鉄筋コンクリート造ビルの3階以上を選ぶことが正しい判断です。最前列は漂流物のリスクが高く、諦めるのではなく頑丈な建物の上層階を目指すべきです。",
            hintText: "「諦めない」姿勢も重要なポイントです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "屋外・車内での避難行動全般について正しいものをすべて選んでください",
            choices: ["水深50cm超で垂直避難を検討する", "車の脱出はフロントガラスから試みる", "夜間は単独行動を避ける", "津波避難は頑丈な建物の上層階を目指す"],
            correctIndices: [0, 2, 3],
            explanation: "垂直避難の判断基準、単独行動を避けること、頑丈な建物の上層階を目指すことが正しい理解です。車の脱出はフロントガラスではなくサイドガラスの四隅を狙うべきです。",
            hintText: "「割りやすいガラスの位置」を思い出そう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ④ 被災後の対応
// MARK: =========================================================

enum TsunamiAftermathTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "片付け前の記録",
            keypointText: "罹災証明書の申請に必要なため、掃除の前に建物の外観や浸水の高さがわかる写真を撮っておきます。",
            supportingPoints: [
                "建物の4方向からの外観を撮影する",
                "浸水の高さがわかる柱を撮影する",
                "家財の被害状況も撮影し、購入時期などのメモも残しておく"
            ]
        ),
        TraineeGuideItem(
            title: "清掃と消毒の基準",
            keypointText: "汚水に浸かった畳やマットレスは原則廃棄し、消毒には塩素系漂白剤を適切な濃度に希釈して使います。",
            supportingPoints: [
                "汚水に浸かった畳やマットレスはカビ・雑菌の温床になるため原則廃棄する",
                "家庭用塩素系漂白剤は0.02〜0.1%に希釈する",
                "必ず換気しながら皮膚を保護して作業する"
            ]
        ),
        TraineeGuideItem(
            title: "罹災証明書の申請",
            keypointText: "市町村の被害認定調査を受け、罹災証明書の交付を受けることが各種支援制度の申請の起点になります。",
            supportingPoints: [
                "罹災証明書の交付は各種支援制度申請の起点となる",
                "申請には片付け前に撮影した写真が役立つ"
            ]
        ),
        TraineeGuideItem(
            title: "公的支援制度の活用",
            keypointText: "被災者生活再建支援金は最大300万円、住宅の応急修理は1世帯あたり約57万円が支援の目安です。",
            supportingPoints: [
                "被災者生活再建支援金は住宅が全壊するなど著しい被害を受けた世帯が対象",
                "基礎支援金と加算支援金の合計で最大300万円",
                "住宅の応急修理は自ら修理する資力のない半壊世帯等が対象で、限度額は約57万円"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "被災後は、罹災証明書の申請より先にすぐ掃除を始めるべきである",
            correctAnswer: false,
            hint: "証拠を残すことが先です",
            explanation: "罹災証明書の申請に必要なため、掃除の前に建物の外観や浸水の高さがわかる柱などを撮影しておく必要があります。",
            choiceExplanations: [
                true: "掃除を先に始めると、罹災証明書の申請に必要な記録が残せなくなります。",
                false: "その通りです。写真撮影などの記録を先に行うことが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "汚水に浸かった畳やマットレスは、乾燥させれば再利用できる",
            correctAnswer: false,
            hint: "カビや雑菌のリスクを考えましょう",
            explanation: "汚水に浸かった畳やマットレスはカビ・雑菌の温床になるため、原則廃棄することが推奨されています。",
            choiceExplanations: [
                true: "乾燥させてもカビや雑菌が残るリスクが高く、再利用は推奨されません。",
                false: "その通りです。衛生面のリスクから原則廃棄することが推奨されています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "消毒に使う塩素系漂白剤は、濃度を気にせず多めに使うとよい",
            correctAnswer: false,
            hint: "適切な希釈濃度があります",
            explanation: "家庭用塩素系漂白剤は0.02〜0.1%に希釈し、必ず換気しながら皮膚を保護して作業する必要があります。",
            choiceExplanations: [
                true: "濃度が高すぎると健康被害のリスクがあり、適切な希釈が必要です。",
                false: "その通りです。0.02〜0.1%という適切な濃度への希釈が重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "被災者生活再建支援金は、住宅が全壊するなど著しい被害を受けた世帯を対象に、最大300万円が支給される",
            correctAnswer: true,
            hint: "基礎支援金と加算支援金の合計です",
            explanation: "被災者生活再建支援金は、住宅が全壊するなど著しい被害を受けた世帯に最大300万円(基礎支援金＋加算支援金の合計)が支給されます。",
            choiceExplanations: [
                true: "その通りです。最大300万円が基礎支援金と加算支援金の合計として支給されます。",
                false: "実際には最大300万円という具体的な支援額が定められています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum TsunamiAftermathAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "tsunami-after-slide-1",
            cards: [
                AmateurRecapCard(id: "tsunami-after-card-1", kind: .corePrinciple, text: "掃除の前に建物の外観・浸水の高さ・家財の被害状況を写真に残す"),
                AmateurRecapCard(id: "tsunami-after-card-2", kind: .cautionReminder, text: "汚水に浸かった畳やマットレスは原則廃棄する"),
                AmateurRecapCard(id: "tsunami-after-card-3", kind: .thinkingPoint, text: "もし今、自宅が浸水被害を受けたら、掃除の前に何を記録する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 片付け前の記録
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "罹災証明書の申請のために掃除前に撮っておくべき写真は？",
            choices: ["家族の集合写真", "建物の4方向からの外観", "近所の様子", "空の写真"],
            correctIndex: 1,
            hint: "建物の被害を証明する写真です",
            explanation: "建物の4方向からの外観、浸水の高さがわかる柱、家財の被害状況を写真に撮っておく必要があります。",
            choiceExplanations: [
                0: "罹災証明書の申請には直接関係のない写真です。",
                1: "建物の4方向からの外観は申請に必要な記録です。",
                2: "罹災証明書の申請には直接関係のない写真です。",
                3: "罹災証明書の申請には直接関係のない写真です。"
            ]
        )),

        // トピック2: 清掃と消毒の基準(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "汚水に浸かった畳やマットレスの扱いとして正しいものは？",
            choices: ["洗って再利用する", "原則廃棄する", "天日干しすれば問題ない", "そのまま使い続ける"],
            correctIndex: 1,
            hint: "カビ・雑菌のリスクを考えよう",
            explanation: "汚水に浸かった畳やマットレスはカビ・雑菌の温床になるため、原則廃棄します。",
            choiceExplanations: [
                0: "洗っても内部のカビ・雑菌までは除去しきれません。",
                1: "衛生面のリスクから原則廃棄することが推奨されます。",
                2: "天日干しだけでは内部の雑菌まで除去できません。",
                3: "そのまま使い続けると健康被害のリスクがあります。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("家庭用塩素系漂白剤で消毒する場合は0.02〜0.1%に希釈し、必ず"), .blank, .text("しながら作業する。")],
            correctAnswer: "換気",
            choices: ["換気", "密閉", "加熱", "冷却"],
            explanation: "消毒作業は必ず換気しながら、皮膚を保護して行う必要があります。",
            hintText: "塩素臭がこもらないようにする行動です"
        )),

        // トピック3: 罹災証明書の申請
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "罹災証明書の交付を受けるために必要なものは？",
            choices: ["市町村による被害認定調査", "近隣住民の証言のみ", "SNSへの投稿", "保険会社の許可"],
            correctIndex: 0,
            hint: "公的な調査が起点になります",
            explanation: "市町村の被害認定調査を受け、罹災証明書の交付を受けることが各種支援制度の申請の起点になります。",
            choiceExplanations: [
                0: "市町村による被害認定調査が罹災証明書交付の起点です。",
                1: "証言のみでは公式な証明書の交付にはつながりません。",
                2: "SNSへの投稿は罹災証明書の交付要件ではありません。",
                3: "保険会社の許可は罹災証明書の交付要件ではありません。"
            ]
        )),

        // トピック4: 公的支援制度の活用
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("住宅の応急修理の限度額は、1世帯あたり約"), .blank, .text("万円である。")],
            correctAnswer: "57",
            choices: ["57", "10", "100", "300"],
            explanation: "住宅の応急修理は、修理限度額が1世帯あたり約57万円(57.4万円)とされています。",
            hintText: "被災者生活再建支援金とは異なる金額です"
        ))
    ]
}

enum TsunamiAftermathVeteranData {

    private static let recordSteps: [OrderableItem] = [
        OrderableItem(text: "建物の4方向からの外観を撮影する"),
        OrderableItem(text: "浸水の高さがわかる柱を撮影する"),
        OrderableItem(text: "家財の被害状況を撮影する"),
        OrderableItem(text: "市町村の被害認定調査を受ける")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 片付け前の記録
        .ordering(VeteranOrderingQuizItem(
            promptText: "被災後、罹災証明書の申請に向けて行う正しい手順を並べてください",
            items: recordSteps,
            correctOrder: recordSteps.map(\.id),
            explanation: "建物の外観、浸水の高さ、家財の被害状況を撮影した後に、市町村の被害認定調査を受けるという順序が基本です。",
            hintText: "「記録する→調査を受ける」の流れです"
        )),

        // トピック2: 清掃と消毒の基準
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "清掃と消毒の基準について正しいものをすべて選んでください",
            choices: ["汚水に浸かった畳は原則廃棄する", "塩素系漂白剤は高濃度で使う", "0.02〜0.1%に希釈して使う", "換気しながら皮膚を保護して作業する"],
            correctIndices: [0, 2, 3],
            explanation: "畳の原則廃棄、適切な濃度への希釈、換気と皮膚保護をしながらの作業が正しい対応です。高濃度での使用は危険です。",
            hintText: "「適切な濃度」を意識しよう"
        )),

        // トピック3: 罹災証明書の申請
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "罹災証明書について正しいものをすべて選んでください",
            choices: ["市町村の被害認定調査が起点になる", "各種支援制度の申請に必要", "掃除後に申請すればよい", "写真の記録が申請の助けになる"],
            correctIndices: [0, 1, 3],
            explanation: "被害認定調査、各種支援制度への活用、写真記録の有用性が正しい理解です。掃除後では被害状況の証明が難しくなります。",
            hintText: "「掃除の前」に行うべきことを意識しよう"
        )),

        // トピック4: 公的支援制度の活用
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "公的支援制度について正しいものをすべて選んでください",
            choices: ["被災者生活再建支援金は最大300万円", "住宅の応急修理は約57万円が限度額", "応急修理は資力のある世帯が優先される", "支援金は基礎支援金と加算支援金の合計"],
            correctIndices: [0, 1, 3],
            explanation: "被災者生活再建支援金の最大額、住宅応急修理の限度額、支援金の内訳が正しい理解です。応急修理は自ら修理する資力のない世帯が対象です。",
            hintText: "「資力のない世帯」が対象であることに注意しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "被災後の対応全般について正しいものをすべて選んでください",
            choices: ["写真は掃除の前に撮る", "消毒液は薄めずそのまま使う", "罹災証明書は各種支援の起点になる", "家財は購入時期のメモも残す"],
            correctIndices: [0, 2, 3],
            explanation: "掃除前の撮影、罹災証明書の役割、家財のメモ書きが正しい対応です。消毒液は0.02〜0.1%に希釈して使う必要があります。",
            hintText: "「希釈する」ことを忘れないようにしよう"
        ))
    ]
}
