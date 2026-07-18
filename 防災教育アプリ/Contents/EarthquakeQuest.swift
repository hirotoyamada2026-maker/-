//
//  EarthquakeQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - EarthquakeSection.swift
enum EarthquakeSection: String, CaseIterable, Identifiable {
    case evacuation      // ① 地震の避難方法
    case homeSafety      // ② 自宅の安全ガイド
    case outdoorSafety   // ③ 外出先での安全ガイド
    case rescueAid       // ④ 救助・応急対応

    var id: String { rawValue }

    /// セクションの表示名
    var label: String {
        switch self {
        case .evacuation:    return "避難方法"
        case .homeSafety:    return "自宅の安全"
        case .outdoorSafety: return "外出先の安全"
        case .rescueAid:     return "救助・応急対応"
        }
    }

    /// セクションのアイコン(SF Symbols)
    var image: String {
        switch self {
        case .evacuation:    return "figure.walk"
        case .homeSafety:    return "house.fill"
        case .outdoorSafety: return "building.2.fill"
        case .rescueAid:     return "cross.case.fill"
        }
    }
    
    var questContent: QuestContentProvidable {
        switch self {
        case .evacuation:    return EvacuationSectionContent()
        case .homeSafety:    return HomeSafetySectionContent()
        case .outdoorSafety: return OutdoorSafetySectionContent()
        case .rescueAid:     return RescueAidSectionContent()
        }
    }
}


// MARK: - セクション別 QuestContentProvidable 実装
struct EvacuationSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EarthquakeEvacuationTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EarthquakeEvacuationAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EarthquakeEvacuationAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EarthquakeEvacuationVeteranData.quizItems }
}

struct HomeSafetySectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EarthquakeHomeSafetyTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EarthquakeHomeSafetyAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EarthquakeHomeSafetyAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EarthquakeHomeSafetyVeteranData.quizItems }
}

struct OutdoorSafetySectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EarthquakeOutdoorSafetyTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EarthquakeOutdoorSafetyAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EarthquakeOutdoorSafetyAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EarthquakeOutdoorSafetyVeteranData.quizItems }
}

struct RescueAidSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EarthquakeRescueAidTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EarthquakeRescueAidAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EarthquakeRescueAidAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EarthquakeRescueAidVeteranData.quizItems }
}



// Section 1 for the evacuation section
enum EarthquakeEvacuationTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "在宅避難か避難所かの判断",
            keypointText: "新耐震基準(1981年6月以降)か、家具固定や3日分の備蓄があるかで、在宅避難か避難所かを判断します。",
            supportingPoints: [
                "水・食料の備蓄は最低3日分、できれば1週間分(1人1日3L)",
                "家具がL字金具・突っ張り棒などで固定されているか確認する",
                "いずれかが不十分なら避難所への移動を検討する"
            ]
        ),
        TraineeGuideItem(
            title: "避難のタイミングと行動の原則",
            keypointText: "緊急速報メールや防災行政無線、体感の異変が避難のきっかけです。行動の基本は「お・は・し・も」です。",
            supportingPoints: [
                "お=押さない、は=走らない、し=しゃべらない、も=戻らない",
                "地鳴りや異臭などの体感異常も避難のきっかけになる",
                "消防団・近隣住民からの呼びかけにも注意する"
            ]
        ),
        TraineeGuideItem(
            title: "津波避難の特例",
            keypointText: "強い揺れ、または弱くても長く続く揺れを感じたら、警報を待たずただちに高台へ避難します。",
            supportingPoints: [
                "津波警報は地震発生から約3分で発表されるが、間に合わないことがある",
                "目安は海抜10m以上の高台や津波避難ビル",
                "「潮が引いたら津波が来る」は誤解。引かずに来ることもある",
                "津波は繰り返し襲来する。解除されるまで海岸に戻らない"
            ]
        ),
        TraineeGuideItem(
            title: "外出先で被災した場合",
            keypointText: "発災後72時間は人命救助最優先の期間。むやみに移動せず職場等に留まる「一斉帰宅抑制」が基本です。",
            supportingPoints: [
                "安否確認は災害用伝言ダイヤル「171」(1で録音／2で再生)やWeb171を活用",
                "徒歩帰宅時は「災害時帰宅支援ステーション」のステッカーがある店舗を頼る",
                "コンビニ・ガソリンスタンド等で水・トイレ・道路情報を提供してもらえる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "建築確認日が1981年6月1日より前の建物は、新耐震基準に該当する",
            correctAnswer: false,
            hint: "「新」という字がどちらの基準を指すか考えましょう",
            explanation: "1981年6月1日以降の建築確認が新耐震基準です。それより前は旧耐震基準で、震度5強程度が目安とされています。",
            choiceExplanations: [
                true: "1981年6月1日より前は旧耐震基準にあたり、新耐震基準ではありません。",
                false: "その通りです。1981年6月1日以降の建築確認が新耐震基準にあたります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "避難行動の基本「お・は・し・も」の「も」は、忘れ物があっても戻らないという意味である",
            correctAnswer: true,
            hint: "取りに戻りたくなる気持ちを抑える合言葉です",
            explanation: "「も」は「戻らない」を意味します。お=押さない、は=走らない、し=しゃべらない、も=戻らない、が避難行動の基本です。",
            choiceExplanations: [
                true: "その通りです。忘れ物を取りに戻ることは大きな危険を伴うため、戻らないことが原則です。",
                false: "「も」は戻らないという意味で、忘れ物があっても取りに戻ってはいけません。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "強い揺れを感じたら、津波警報の発表を待ってから避難を始めるべきである",
            correctAnswer: false,
            hint: "気象庁の警報発表が間に合わないケースがあります",
            explanation: "津波警報は地震発生から約3分で発表されますが、震源が近いと間に合いません。強い揺れ、または弱くても長く続く揺れを感じたら警報を待たずただちに避難します。",
            choiceExplanations: [
                true: "警報を待つと避難が手遅れになる恐れがあります。揺れを感じた時点で避難を開始してください。",
                false: "その通りです。「1cmでも高く、1秒でも早く」が合言葉で、警報を待たず行動することが命を守ります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "外出先で被災した場合、発災後72時間はできるだけ早く自宅へ帰宅するべきである",
            correctAnswer: false,
            hint: "「一斉帰宅抑制」という言葉を思い出しましょう",
            explanation: "発災後72時間は人命救助最優先の期間です。むやみに移動せず職場等に留まる「一斉帰宅抑制」が基本とされています。",
            choiceExplanations: [
                true: "72時間以内の一斉帰宅は救助活動の妨げになる可能性があり、推奨されていません。",
                false: "その通りです。72時間は人命救助が最優先されるため、むやみに移動しないことが基本です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EarthquakeEvacuationAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "eq-evac-slide-1",
            cards: [
                AmateurRecapCard(id: "eq-evac-card-1", kind: .corePrinciple, text: "在宅避難か避難所かは、耐震基準・家具固定・備蓄の3点で判断する"),
                AmateurRecapCard(id: "eq-evac-card-2", kind: .cautionReminder, text: "「潮が引いたら津波が来る」は誤解。引かずに来ることもある"),
                AmateurRecapCard(id: "eq-evac-card-3", kind: .thinkingPoint, text: "もし今、海の近くで強い揺れを感じたらどこへ向かう？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 在宅避難か避難所かの判断
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "在宅避難が可能かどうかを判断する基準として正しいものは？",
            choices: ["家の広さ", "建築確認日が1981年6月以降かどうか", "家族の人数", "近所付き合いの有無"],
            correctIndex: 1,
            hint: "「新耐震基準」という言葉を思い出そう",
            explanation: "1981年6月1日以降の建築確認は新耐震基準で、震度6強〜7でも倒壊しないことを想定しています。",
            choiceExplanations: [
                0: "家の広さは在宅避難の可否を直接左右する基準ではありません。",
                1: "新耐震基準かどうかは、建物が大きな揺れに耐えられるかの重要な目安です。",
                2: "家族の人数は在宅避難の判断基準そのものではありません。",
                3: "近所付き合いは共助には役立ちますが、耐震性の判断基準ではありません。"
            ]
        )),

        // トピック2: 避難のタイミングと行動の原則
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("避難行動の基本は「お・は・し・"), .blank, .text("」。戻らないことを意味する。")],
            correctAnswer: "も",
            choices: ["も", "な", "き", "て"],
            explanation: "お=押さない、は=走らない、し=しゃべらない、も=戻らない、が避難行動の基本です。",
            hintText: "取りに戻りたくなる気持ちを抑える合言葉です"
        )),

        // トピック3: 津波避難の特例(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "津波避難の目安として正しいものは？",
            choices: ["海抜10m以上の高台や津波避難ビル", "海の様子が見える防波堤の上", "近くの駐車場", "自宅の2階"],
            correctIndex: 0,
            hint: "「高さ」がキーワードです",
            explanation: "津波避難の目安は海抜10m以上の高台や津波避難ビルです。間に合わなければ鉄筋コンクリート造の高い建物へ避難します。",
            choiceExplanations: [
                0: "海抜10m以上という具体的な高さが津波避難の目安として示されています。",
                1: "波の様子を見ようとすること自体が避難の遅れにつながり危険です。",
                2: "駐車場は津波の高さに対して十分な避難場所とはいえません。",
                3: "自宅の2階は津波の規模によっては十分な高さではありません。"
            ]
        )),
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "「潮が引いたら津波が来る」という言い伝えについて正しい理解は？",
            choices: ["必ず潮が引いてから津波が来る", "誤解であり、引かずに来ることもある", "潮の満ち引きと津波は無関係で気にしなくてよい", "潮が引いたら避難しなくてよい合図である"],
            correctIndex: 1,
            hint: "PDFに「誤解」とはっきり書かれています",
            explanation: "「潮が引いたら津波が来る」は誤解です。引かずに津波が来ることもあるため、揺れを感じた時点で避難することが重要です。",
            choiceExplanations: [
                0: "必ず潮が引くとは限らず、これは誤解です。",
                1: "その通りです。引かずに津波が来ることもあるため、潮の様子を待たず避難することが大切です。",
                2: "無関係というより、「引く」ことを避難の判断材料にしてはいけない、という誤解への注意が重要です。",
                3: "潮が引いていないからといって油断してはいけません。"
            ]
        )),

        // トピック4: 外出先で被災した場合
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("安否確認には災害用伝言ダイヤル「"), .blank, .text("」が有効。1で録音、2で再生できる。")],
            correctAnswer: "171",
            choices: ["171", "119", "110", "177"],
            explanation: "災害用伝言ダイヤル「171」(1で録音／2で再生)やWeb171、SNSを活用して安否確認を行います。",
            hintText: "災害時によく耳にする3桁の番号です"
        ))
    ]
}

enum EarthquakeEvacuationVeteranData {

    private static let judgmentSteps: [OrderableItem] = [
        OrderableItem(text: "建築確認日が新耐震基準かどうかを確認する"),
        OrderableItem(text: "家具の固定状況を確認する"),
        OrderableItem(text: "水・食料の備蓄が3日分以上あるか確認する"),
        OrderableItem(text: "いずれかが不十分なら避難所への移動を検討する")
    ]

    private static let tsunamiSteps: [OrderableItem] = [
        OrderableItem(text: "強い揺れ、または弱くても長く続く揺れを感じる"),
        OrderableItem(text: "警報を待たずただちに避難を開始する"),
        OrderableItem(text: "海抜10m以上の高台や津波避難ビルへ向かう"),
        OrderableItem(text: "警報・注意報が解除されるまで海岸に戻らない")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .ordering(VeteranOrderingQuizItem(
            promptText: "在宅避難か避難所かを判断する正しい手順を並べてください",
            items: judgmentSteps,
            correctOrder: judgmentSteps.map(\.id),
            explanation: "耐震基準・家具固定・備蓄の3点を確認し、いずれかが不十分なら避難所への移動を検討する、という順序が基本です。",
            hintText: "「基準を見る→固定を見る→備蓄を見る→判断する」の流れです"
        )),

        // トピック2
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "避難のきっかけとなる合図として正しいものをすべて選んでください",
            choices: ["緊急速報メール", "防災行政無線", "地鳴りや異臭などの体感異常", "テレビの通常番組の放送内容"],
            correctIndices: [0, 1, 2],
            explanation: "緊急速報メール、防災行政無線、テレビ・ラジオの避難情報、体感の異変、近隣からの呼びかけが避難のきっかけです。",
            hintText: "PDFに列挙されている具体的な合図を思い出そう"
        )),

        // トピック3
        .ordering(VeteranOrderingQuizItem(
            promptText: "津波が想定される揺れを感じた際の正しい避難順序を並べてください",
            items: tsunamiSteps,
            correctOrder: tsunamiSteps.map(\.id),
            explanation: "警報を待たず、まず高台へ避難し、解除されるまで戻らないことが命を守ります。",
            hintText: "「感じる→動く→高台→戻らない」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "津波避難について正しいものをすべて選んでください",
            choices: ["津波警報は必ず避難前に間に合う", "目安は海抜10m以上の高台", "津波は一度来たら二度と来ない", "警報・注意報の解除まで海岸に戻らない"],
            correctIndices: [1, 3],
            explanation: "津波警報は震源が近いと間に合わないことがあり、津波は繰り返し襲来するため解除まで海岸に戻らないことが重要です。",
            hintText: "「間に合わないことがある」「繰り返し来る」という記述に注意しよう"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "外出先で被災した際に活用すべき安否確認の手段として正しいものをすべて選んでください",
            choices: ["災害用伝言ダイヤル171", "Web171", "SNS", "一般回線への繰り返し発信"],
            correctIndices: [0, 1, 2],
            explanation: "171・Web171・SNSはいずれも有効な安否確認手段です。一般回線への繰り返し発信は回線混雑を悪化させる可能性があります。",
            hintText: "PDFに明記されている3つの手段を思い出そう"
        ))
    ]
}


// MARK: - EarthquakeHomeSafetyData.swift
enum EarthquakeHomeSafetyTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "揺れている最中の行動",
            keypointText: "低く姿勢を落とし、丈夫な机の下に隠れ、机の脚をつかむのが基本です。火を消しに動いてはいけません。",
            supportingPoints: [
                "震度5相当以上でガスのマイコンメーターが自動遮断される",
                "浴室・トイレは揺れでドア枠が歪み閉じ込められることがある",
                "強い揺れを感じたら早めに数センチでもドアを開けておく"
            ]
        ),
        TraineeGuideItem(
            title: "寝室・家具の対策",
            keypointText: "家具は倒れるものと考え、L字金具などで壁に固定します。寝室は家具を減らし、出入口を塞がない配置にします。",
            supportingPoints: [
                "寝室・子ども部屋はできるだけ家具を減らす",
                "倒れても出入口を塞がない配置にする",
                "枕元に懐中電灯・スリッパ・ホイッスルを常備する"
            ]
        ),
        TraineeGuideItem(
            title: "避難前に行う設備の処置",
            keypointText: "避難前にブレーカーを落とし、通電火災を予防します。ガス臭がしたら元栓を閉め、換気します。",
            supportingPoints: [
                "感震ブレーカーの設置も有効",
                "ガス臭時は窓を2方向以上開けて換気し、火気厳禁",
                "断水時は排水管の破損が確認できるまで簡易トイレを使用する"
            ]
        ),
        TraineeGuideItem(
            title: "日頃の備蓄",
            keypointText: "水・食料は最低3日分、できれば1週間分(1人1日3L×日数)を備蓄します。",
            supportingPoints: [
                "ローリングストックで日常品を多めに買い、使った分を補充する",
                "キッチン・寝室・車など複数箇所に分散配置する",
                "備蓄量は家族の人数分をまとめて計算する"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "揺れを感じたら、まず火を消しに行くべきである",
            correctAnswer: false,
            hint: "震度5相当以上では機器が自動で作動します",
            explanation: "火を消しに動くのは危険です。震度5相当以上ではガスのマイコンメーターが自動遮断するため、まず自分の身を守ることが優先です。",
            choiceExplanations: [
                true: "揺れている最中に火元まで動くのは転倒物などで危険です。自動遮断の仕組みがあるため、まず身を守りましょう。",
                false: "その通りです。マイコンメーターが自動で遮断するため、揺れている間は身を守ることを優先してください。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "寝室の家具は、倒れても出入口を塞がない配置にするとよい",
            correctAnswer: true,
            hint: "逃げ道を確保するための配置です",
            explanation: "寝室・子ども部屋はできるだけ家具を減らし、倒れても出入口を塞がない配置にすることが推奨されています。",
            choiceExplanations: [
                true: "その通りです。出入口を塞がない配置にすることで、揺れの後の避難経路を確保できます。",
                false: "配置を考えないと、家具が倒れて出入口を塞ぎ、避難できなくなる危険があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "避難する前には、ブレーカーを落としておくとよい",
            correctAnswer: true,
            hint: "「通電火災」という言葉を思い出しましょう",
            explanation: "ブレーカーを落とすことで、停電復旧時に発生する通電火災を予防できます。過去の大震災でも火災原因の半数以上が電気関係でした。",
            choiceExplanations: [
                true: "その通りです。ブレーカーを落とすことは通電火災の予防に直結します。",
                false: "ブレーカーを落とさないままだと、通電再開時に火災が発生する危険が残ります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "水・食料の備蓄は、1箇所にまとめて保管するのがよい",
            correctAnswer: false,
            hint: "「分散」という言葉を思い出しましょう",
            explanation: "水・食料はキッチン・寝室・車など複数箇所に分散配置することが推奨されています。1箇所にまとめると、被災状況によっては取り出せなくなる危険があります。",
            choiceExplanations: [
                true: "1箇所にまとめると、その場所が被災した場合に備蓄を使えなくなる危険があります。",
                false: "その通りです。複数箇所に分散配置することで、どこかが被災しても備蓄を確保しやすくなります。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EarthquakeHomeSafetyAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "eq-home-slide-1",
            cards: [
                AmateurRecapCard(id: "eq-home-card-1", kind: .corePrinciple, text: "揺れの最中はDrop・Cover・Hold on。火を消しに動かない"),
                AmateurRecapCard(id: "eq-home-card-2", kind: .cautionReminder, text: "避難前にブレーカーを落とし、通電火災を防ぐ"),
                AmateurRecapCard(id: "eq-home-card-3", kind: .thinkingPoint, text: "もし今、自宅でガス臭を感じたらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 揺れている最中の行動(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "揺れている最中にまず取るべき行動は？",
            choices: ["外に飛び出す", "火を消しに行く", "机の下に隠れる", "窓を開ける"],
            correctIndex: 2,
            hint: "Drop・Cover・Hold onの合言葉を思い出そう",
            explanation: "低く姿勢を落とし、丈夫な机の下に隠れ、机の脚をつかむのが基本です。",
            choiceExplanations: [
                0: "外に飛び出すと落下物に当たる危険があります。",
                1: "火を消しに動くのは危険です。自動遮断の仕組みがあります。",
                2: "机の下に隠れることが最優先の行動です。",
                3: "窓を開ける行動は揺れの最中には危険が伴います。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("浴室・トイレは強い揺れを感じたら、早めにドアを"), .blank, .text("おく。")],
            correctAnswer: "開けて",
            choices: ["開けて", "閉めて", "施錠して", "叩いて"],
            explanation: "浴室・トイレは揺れでドア枠が歪み閉じ込められることがあるため、早めに数センチでもドアを開けておきます。",
            hintText: "閉じ込め防止のために逆の行動をとろう"
        )),

        // トピック2: 寝室・家具の対策
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "家具の転倒防止に有効な金具は？",
            choices: ["L字金具", "T字金具", "十字金具", "丸型金具"],
            correctIndex: 0,
            hint: "アルファベットの形をした金具です",
            explanation: "家具はL字金具などで壁に固定することが転倒防止に有効です。",
            choiceExplanations: [
                0: "L字金具で家具を壁に固定するのが一般的な方法です。",
                1: "T字金具は家具固定の一般的な方法ではありません。",
                2: "十字金具は家具固定の一般的な方法ではありません。",
                3: "丸型金具は家具固定の一般的な方法ではありません。"
            ]
        )),

        // トピック3: 避難前に行う設備の処置
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "避難前に行うべき設備の処置は？",
            choices: ["窓を全部閉める", "ブレーカーを落とす", "コンセント全部抜く", "テレビを消す"],
            correctIndex: 1,
            hint: "「通電火災」という言葉がヒントです",
            explanation: "ブレーカーを落とすことで、停電復旧時に発生する通電火災を予防できます。",
            choiceExplanations: [
                0: "窓を閉め切ることはガス臭がある場合はむしろ危険です。",
                1: "通電火災を防ぐため、避難前にブレーカーを落とすことが推奨されています。",
                2: "個別のコンセントを抜くより、ブレーカーを落とす方が確実です。",
                3: "テレビを消すことは火災予防の主な対策ではありません。"
            ]
        )),

        // トピック4: 日頃の備蓄
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("備蓄は日常品を多めに買い、使った分を補充する"), .blank, .text("が有効。")],
            correctAnswer: "ローリングストック",
            choices: ["ローリングストック", "フードロス対策", "備蓄ゼロ運動", "使い切り方式"],
            explanation: "ローリングストック(日常品を多めに買い、使った分を補充する方法)は日頃の備蓄に有効です。",
            hintText: "「回転させる」という意味の言葉です"
        ))
    ]
}

enum EarthquakeHomeSafetyVeteranData {

    private static let shakeSteps: [OrderableItem] = [
        OrderableItem(text: "低く姿勢を落とす"),
        OrderableItem(text: "机の下に隠れる"),
        OrderableItem(text: "机の脚をつかむ"),
        OrderableItem(text: "収まったらブレーカーを落とす")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .ordering(VeteranOrderingQuizItem(
            promptText: "屋内で強い揺れを感じた際の正しい行動順序を並べてください",
            items: shakeSteps,
            correctOrder: shakeSteps.map(\.id),
            explanation: "Drop・Cover・Hold onの順で身を守り、揺れがおさまってから通電火災予防のためブレーカーを落とします。",
            hintText: "「低くする→隠れる→つかむ→処置する」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "揺れている最中にとるべき行動として正しいものをすべて選んでください",
            choices: ["低く姿勢を落とす", "机の下に隠れる", "火を消しに行く", "外に飛び出す"],
            correctIndices: [0, 1],
            explanation: "低く姿勢を落とし机の下に隠れることが基本で、火を消しに行くことや外に飛び出すことは危険です。",
            hintText: "Drop・Coverに該当する行動を選ぼう"
        )),

        // トピック2
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "寝室・家具の対策として正しいものをすべて選んでください",
            choices: ["L字金具で固定", "寝室の家具を減らす", "出入口をふさぐ配置", "枕元に懐中電灯"],
            correctIndices: [0, 1, 3],
            explanation: "L字金具での固定、家具を減らすこと、枕元の懐中電灯は有効な対策です。出入口をふさぐ配置は避けるべきです。",
            hintText: "「ふさぐ」は逆の対策であることに注意しよう"
        )),

        // トピック3
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "地震後にガス臭がする場合、してはいけない行動をすべて選んでください",
            choices: ["窓を開けて換気", "換気扇のスイッチを入れる", "ガスの元栓を閉める", "ライターで確認"],
            correctIndices: [1, 3],
            explanation: "換気扇のスイッチ操作やライターの使用は、電気火花や火気でガスに引火する危険があるため避けるべき行動です。",
            hintText: "「スイッチ」や「火」を使う操作に注意しよう"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "日頃の備蓄の考え方として正しいものをすべて選んでください",
            choices: ["最低3日分を備蓄", "1箇所に集中配置", "ローリングストック", "複数箇所に分散配置"],
            correctIndices: [0, 2, 3],
            explanation: "最低3日分の備蓄、ローリングストック、複数箇所への分散配置が推奨されます。1箇所への集中配置は避けるべきです。",
            hintText: "「集中」ではなく「分散」がキーワードです"
        ))
    ]
}


// MARK: - EarthquakeOutdoorSafetyData.swift
enum EarthquakeOutdoorSafetyTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "屋外を歩いているときの注意点",
            keypointText: "繁華街では建物からできるだけ離れ、住宅街ではブロック塀や自動販売機の転倒に注意します。",
            supportingPoints: [
                "強化ガラス・看板・外壁タイルの落下に注意する",
                "新耐震基準の建物のエントランスなど安定した場所へ一時退避する",
                "山間部・崖付近では落石や斜面の異変があれば直ちに離れる"
            ]
        ),
        TraineeGuideItem(
            title: "商業施設・地下街での行動",
            keypointText: "商業施設では陳列棚やガラスケースから離れ、柱のそばなど安定した場所へ移動します。",
            supportingPoints: [
                "地下街の非常口はおおむね60m間隔で設置されている",
                "停電時は非常照明の点灯を待つ",
                "慌てず誘導灯に沿って歩く"
            ]
        ),
        TraineeGuideItem(
            title: "エレベーターに乗っているとき",
            keypointText: "揺れを感じたら行き先階のボタンをすべて押し、最寄り階での停止を狙います。",
            supportingPoints: [
                "閉じ込められたら非常用インターホンで連絡する",
                "無理にドアをこじ開けない",
                "2018年大阪府北部地震では閉じ込め者の約87%が3時間以内に救出された"
            ]
        ),
        TraineeGuideItem(
            title: "運転中に地震が起きたとき",
            keypointText: "ハザードランプを点灯し徐々に減速、道路左側に停車します。急ブレーキは厳禁です。",
            supportingPoints: [
                "車を離れる時はキーを付けたまま、鍵はかけず窓は閉める",
                "緊急車両のため鍵はかけないことが重要",
                "避ける場所は橋・トンネル・高架下"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "繁華街で揺れを感じたら、建物からできるだけ離れるべきである",
            correctAnswer: true,
            hint: "上から落ちてくるものを想像しましょう",
            explanation: "強化ガラスや看板、外壁タイルなどの落下に注意し、建物からできるだけ離れることが基本です。",
            choiceExplanations: [
                true: "その通りです。建物に近いと落下物に巻き込まれる危険があります。",
                false: "建物のそばに留まると、看板やタイルなどの落下物に当たる危険があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "地下街で停電したら、すぐに走って出口を探すべきである",
            correctAnswer: false,
            hint: "慌てて行動すると転倒などの二次被害を招きます",
            explanation: "停電時は非常照明の点灯を待ち、慌てず誘導灯に沿って歩くことが基本です。走ると転倒や混乱を招く危険があります。",
            choiceExplanations: [
                true: "走って探すと転倒や将棋倒しなどの危険があります。",
                false: "その通りです。非常照明を待ち、誘導灯に沿って落ち着いて歩くことが安全です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "エレベーターの中で揺れを感じたら、行き先階のボタンをすべて押すとよい",
            correctAnswer: true,
            hint: "最寄りの階で確実に止めるための行動です",
            explanation: "すべての階のボタンを押すことで、最寄り階で確実に停止させることができます。閉じ込められた場合は非常用インターホンで連絡します。",
            choiceExplanations: [
                true: "その通りです。全階のボタンを押すことで最寄り階での停止を狙えます。",
                false: "ボタンを押さないと目的階まで停止せず、閉じ込めのリスクが高まります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "運転中に揺れを感じたら、車を離れる際に鍵をかけて避難するべきである",
            correctAnswer: false,
            hint: "緊急車両の通行を妨げないための配慮です",
            explanation: "車を離れるときはキーを付けたまま、鍵はかけず、窓は閉めます。これは緊急車両が車両を移動させられるようにするためです。",
            choiceExplanations: [
                true: "鍵をかけてしまうと、緊急車両が通行のために車を動かせなくなります。",
                false: "その通りです。鍵はかけず窓は閉めることで、緊急車両の通行を妨げません。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EarthquakeOutdoorSafetyAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "eq-outdoor-slide-1",
            cards: [
                AmateurRecapCard(id: "eq-outdoor-card-1", kind: .corePrinciple, text: "屋外では建物や塀から離れ、落下・転倒物から距離を取る"),
                AmateurRecapCard(id: "eq-outdoor-card-2", kind: .cautionReminder, text: "運転中は急ブレーキ厳禁。徐々に減速し左側に停車する"),
                AmateurRecapCard(id: "eq-outdoor-card-3", kind: .thinkingPoint, text: "もし今、エレベーターの中で揺れを感じたらどうする？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 屋外を歩いているときの注意点(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "繁華街で揺れを感じたときの正しい行動は？",
            choices: ["建物に近づく", "建物から離れる", "看板の下で待つ", "その場に座る"],
            correctIndex: 1,
            hint: "落下物を想像しよう",
            explanation: "強化ガラスや看板、外壁タイルなどの落下に注意し、建物からできるだけ離れることが基本です。",
            choiceExplanations: [
                0: "建物に近づくと落下物に当たる危険が高まります。",
                1: "建物から離れることで落下物のリスクを減らせます。",
                2: "看板の下は最も危険な場所の一つです。",
                3: "座り込むと落下物からの回避が難しくなります。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("住宅街では"), .blank, .text("や自動販売機の転倒に注意する。")],
            correctAnswer: "ブロック塀",
            choices: ["ブロック塀", "電柱", "街路樹", "郵便ポスト"],
            explanation: "住宅街ではブロック塀(特に古いもの)・自動販売機の転倒に注意し、そばから離れます。",
            hintText: "古い塀は倒れやすいことで知られています"
        )),

        // トピック2: 商業施設・地下街での行動
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "商業施設内で揺れを感じたら向かうべき場所は？",
            choices: ["陳列棚のそば", "ガラスケースの前", "柱のそば", "エスカレーター上"],
            correctIndex: 2,
            hint: "構造的に安定した場所を考えよう",
            explanation: "商業施設では陳列棚やガラスケースから離れ、柱のそばなど構造的に安定した場所へ移動します。",
            choiceExplanations: [
                0: "陳列棚は倒れたり物が落ちてくる危険があります。",
                1: "ガラスケースは破損の危険があります。",
                2: "柱のそばは構造的に安定しており安全性が高い場所です。",
                3: "エスカレーター上は転倒などの危険があります。"
            ]
        )),

        // トピック3: エレベーターに乗っているとき
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("エレベーターで揺れを感じたら、行き先階の"), .blank, .text("をすべて押す。")],
            correctAnswer: "ボタン",
            choices: ["ボタン", "非常ベル", "扉", "手すり"],
            explanation: "揺れを感じたら行き先階のボタンをすべて押すことで、最寄り階での停止を狙えます。",
            hintText: "最寄り階に止めるための操作です"
        )),

        // トピック4: 運転中に地震が起きたとき
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "運転中に揺れを感じたときの正しい行動は？",
            choices: ["急ブレーキで止まる", "徐々に減速し停車", "橋の上に停車", "そのまま走行"],
            correctIndex: 1,
            hint: "「徐々に」という言葉に注目しよう",
            explanation: "ハザードランプを点灯し徐々に減速、道路左側に停車します。急ブレーキは厳禁です。",
            choiceExplanations: [
                0: "急ブレーキは後続車との追突などの危険があります。",
                1: "徐々に減速し道路左側に停車するのが正しい行動です。",
                2: "橋の上は避けるべき場所です。",
                3: "そのまま走行し続けるのは危険です。"
            ]
        ))
    ]
}

enum EarthquakeOutdoorSafetyVeteranData {

    private static let drivingSteps: [OrderableItem] = [
        OrderableItem(text: "ハザードランプを点灯する"),
        OrderableItem(text: "徐々に減速する"),
        OrderableItem(text: "道路左側に停車する"),
        OrderableItem(text: "キーを付けたまま鍵をかけず離れる")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "屋外を歩いているときに離れるべきものをすべて選んでください",
            choices: ["ブロック塀", "自動販売機", "柱のそば", "外壁タイルのある建物"],
            correctIndices: [0, 1, 3],
            explanation: "ブロック塀や自動販売機の転倒、外壁タイルの落下に注意し、これらから離れることが基本です。柱のそばはむしろ安定した避難先です。",
            hintText: "「倒れる・落ちる」ものに注目しよう"
        )),

        // トピック2
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "商業施設・地下街での正しい行動をすべて選んでください",
            choices: ["柱のそばへ移動", "陳列棚に近づく", "誘導灯に沿って歩く", "非常照明を待つ"],
            correctIndices: [0, 2, 3],
            explanation: "柱のそばへの移動、誘導灯に沿った避難、非常照明を待つことが正しい行動です。陳列棚に近づくのは危険です。",
            hintText: "「安定した場所」と「落ち着いた避難」を選ぼう"
        )),

        // トピック3
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "エレベーターに閉じ込められた際の正しい行動をすべて選んでください",
            choices: ["非常用インターホンで連絡", "ドアを無理にこじ開ける", "全階のボタンを押す", "揺れの前に助けを待つ"],
            correctIndices: [0, 2],
            explanation: "非常用インターホンでの連絡と全階のボタンを押すことが正しい対応です。ドアを無理にこじ開けるのは危険です。",
            hintText: "「無理な自力脱出」は避けるべき行動です"
        )),

        // トピック4
        .ordering(VeteranOrderingQuizItem(
            promptText: "運転中に地震が起きた際の正しい行動順序を並べてください",
            items: drivingSteps,
            correctOrder: drivingSteps.map(\.id),
            explanation: "ハザードランプ点灯→徐々に減速→道路左側に停車→キーを付けたまま鍵をかけず離れる、という順序が基本です。",
            hintText: "「知らせる→止まる→停める→離れる」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "運転中の地震で避けるべき場所をすべて選んでください",
            choices: ["橋の上", "トンネル内", "広い駐車場", "高架下"],
            correctIndices: [0, 1, 3],
            explanation: "橋・トンネル・高架下は構造物の落下や損傷の危険があるため避けるべき場所です。広い駐車場は比較的安全です。",
            hintText: "PDFに明記されている3つの場所を思い出そう"
        ))
    ]
}


// MARK: - EarthquakeRescueAidData.swift
enum EarthquakeRescueAidTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "自分が閉じ込められたら",
            keypointText: "体力を消耗しない方法で助けを呼び、SNSでは位置情報をオンにして状況を発信します。",
            supportingPoints: [
                "ホイッスルや金属音など、体力を消耗しない方法で助けを呼ぶ",
                "SNS投稿には建物名・住所・階数・自分の状態を明記する",
                "位置情報をオンにしておく"
            ]
        ),
        TraineeGuideItem(
            title: "下敷きになった人を見つけたら",
            keypointText: "2時間以上挟まれていた場合はクラッシュ症候群に注意し、自己判断で引き出さず119番通報します。",
            supportingPoints: [
                "長時間圧迫された部位を自己判断で無理に引き出さない",
                "119番通報し、専門の救助隊を要請する",
                "意識があれば水分を摂らせる(誤嚥に注意)",
                "救出後、尿の色が濃い・尿量が急減した場合は直ちに医療機関へ"
            ]
        ),
        TraineeGuideItem(
            title: "出血・骨折の応急手当",
            keypointText: "出血は清潔なガーゼで直接圧迫し、骨折は無理に動かさず副子で固定します。",
            supportingPoints: [
                "出血は直接圧迫止血法。片手で止まらなければ両手で体重をかける",
                "血液に直接触れないようビニール袋や手袋を使う",
                "骨折は雑誌・傘・段ボールなどを副子代わりに当てて固定する",
                "応急手当のうえ、できるだけ早く医療機関の治療を受ける"
            ]
        ),
        TraineeGuideItem(
            title: "地域での協力(共助)",
            keypointText: "油圧ジャッキやバールなどを使い、近隣と協力してがれきを除去します。",
            supportingPoints: [
                "大規模災害時は公的な救助(公助)に限りがある",
                "近隣同士の初期対応が生存率を左右する",
                "油圧ジャッキ、バール、のこぎりなどの道具を活用する"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "自分が閉じ込められたら、大声を出し続けて助けを呼び続けるべきである",
            correctAnswer: false,
            hint: "体力の消耗を考えましょう",
            explanation: "大声を出し続けると体力を消耗します。ホイッスルや金属音など、体力を消耗しない方法で助けを呼ぶことが推奨されています。",
            choiceExplanations: [
                true: "大声を出し続けると体力を消耗し、長期戦になった際に不利になります。",
                false: "その通りです。ホイッスルや金属音など、体力を使わない方法で助けを呼びましょう。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "2時間以上下敷きになっていた人は、すぐに引き出して助けるべきである",
            correctAnswer: false,
            hint: "クラッシュ症候群という言葉を思い出しましょう",
            explanation: "2時間以上挟まれていた場合、自己判断で無理に引き出すとクラッシュ症候群を招く危険があります。119番通報し専門の救助隊を要請します。",
            choiceExplanations: [
                true: "長時間圧迫された部位を無理に引き出すと、クラッシュ症候群のリスクがあります。",
                false: "その通りです。119番通報し、専門の救助隊による救助を待つことが安全です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "出血している傷口は、清潔なガーゼで直接強く圧迫するとよい",
            correctAnswer: true,
            hint: "「直接圧迫止血法」という名称があります",
            explanation: "清潔なガーゼやハンカチで傷口を直接強く圧迫する直接圧迫止血法が基本です。片手で止まらなければ両手で体重をかけます。",
            choiceExplanations: [
                true: "その通りです。直接圧迫止血法は出血への基本的な応急手当です。",
                false: "圧迫しないと出血が止まらず、失血が進んでしまいます。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "大規模災害時は、近隣同士の初期対応よりも公的な救助(公助)を待つ方が確実である",
            correctAnswer: false,
            hint: "公助には限りがあることを思い出しましょう",
            explanation: "大規模災害時は公的な救助(公助)に限りがあるため、近隣同士の初期対応(共助)が生存率を左右します。",
            choiceExplanations: [
                true: "公助には限りがあり、待つだけでは対応が遅れる可能性があります。",
                false: "その通りです。共助による初期対応が、公助が届くまでの生存率を左右します。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EarthquakeRescueAidAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "eq-rescue-slide-1",
            cards: [
                AmateurRecapCard(id: "eq-rescue-card-1", kind: .corePrinciple, text: "閉じ込められたら体力を温存し、ホイッスルなどで助けを呼ぶ"),
                AmateurRecapCard(id: "eq-rescue-card-2", kind: .cautionReminder, text: "長時間の下敷きは自己判断で引き出さず119番へ"),
                AmateurRecapCard(id: "eq-rescue-card-3", kind: .thinkingPoint, text: "もし今、近所の人が下敷きになっていたらどう動く？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 自分が閉じ込められたら
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "自分が閉じ込められた際、体力を消耗しない助けの呼び方は？",
            choices: ["大声で叫び続ける", "ホイッスルを吹く", "走って探し回る", "何もしない"],
            correctIndex: 1,
            hint: "音を鳴らす道具を考えよう",
            explanation: "ホイッスルや金属音など、体力を消耗しない方法で助けを呼ぶことが推奨されています。",
            choiceExplanations: [
                0: "大声を出し続けると体力を早く消耗してしまいます。",
                1: "ホイッスルは少ない体力で音を発信できる有効な手段です。",
                2: "閉じ込められた状況で走り回ることは危険です。",
                3: "何もしないと発見が遅れる可能性があります。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("SNS投稿では建物名・住所・階数・状態と共に、"), .blank, .text("をオンにする。")],
            correctAnswer: "位置情報",
            choices: ["位置情報", "画面の明るさ", "通知設定", "音量"],
            explanation: "SNS投稿には建物名・住所・階数・自分の状態を明記し、位置情報をオンにすることが推奨されています。",
            hintText: "居場所を特定してもらうための機能です"
        )),

        // トピック2: 下敷きになった人を見つけたら
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "2時間以上下敷きになっていた人への対応で正しいものは？",
            choices: ["すぐ引き出す", "119番通報する", "放置して立ち去る", "水を飲ませない"],
            correctIndex: 1,
            hint: "専門の救助隊に任せるべき理由を考えよう",
            explanation: "119番通報し、専門の救助隊を要請します。自己判断で無理に引き出すとクラッシュ症候群のリスクがあります。",
            choiceExplanations: [
                0: "無理に引き出すとクラッシュ症候群を招く危険があります。",
                1: "専門の救助隊による適切な救助が必要です。",
                2: "放置すると症状が悪化する危険があります。",
                3: "意識があれば誤嚥に注意しつつ水分を摂らせます。"
            ]
        )),

        // トピック3: 出血・骨折の応急手当
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("出血には清潔なガーゼで傷口を"), .blank, .text("圧迫する止血法が基本。")],
            correctAnswer: "直接",
            choices: ["直接", "間接", "軽く", "遠くから"],
            explanation: "清潔なガーゼやハンカチで傷口を直接強く圧迫する直接圧迫止血法が基本です。",
            hintText: "傷口そのものを押さえる方法です"
        )),
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "骨折時の応急手当として正しいものは？",
            choices: ["無理に動かす", "副子で固定する", "強く引っ張る", "そのまま放置"],
            correctIndex: 1,
            hint: "雑誌や段ボールを使う方法です",
            explanation: "骨折は無理に動かさず、雑誌・傘・段ボールなどを副子代わりに当てて三角巾などで固定します。",
            choiceExplanations: [
                0: "無理に動かすと悪化させる危険があります。",
                1: "副子で固定することで悪化を防げます。",
                2: "強く引っ張る行為は危険で避けるべきです。",
                3: "放置すると症状が悪化する可能性があります。"
            ]
        )),

        // トピック4: 地域での協力(共助)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "地域での共助について正しいものは？",
            choices: ["公助を待つだけでよい", "近隣と協力し合う", "個人で全て対応", "何もしなくてよい"],
            correctIndex: 1,
            hint: "公助には限りがあることを思い出そう",
            explanation: "大規模災害時は公助に限りがあるため、近隣同士で協力するがれき除去などの初期対応が生存率を左右します。",
            choiceExplanations: [
                0: "公助には限りがあり、待つだけでは対応が遅れます。",
                1: "近隣との協力が初期対応の生存率を左右します。",
                2: "個人だけでの対応には限界があります。",
                3: "何もしないと初期対応が遅れてしまいます。"
            ]
        ))
    ]
}

enum EarthquakeRescueAidVeteranData {

    private static let crushSteps: [OrderableItem] = [
        OrderableItem(text: "無理に引き出さない"),
        OrderableItem(text: "119番通報する"),
        OrderableItem(text: "意識があれば水分を摂らせる"),
        OrderableItem(text: "救出後は尿の異常に注意する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "自分が閉じ込められた際の正しい行動をすべて選んでください",
            choices: ["ホイッスルを吹く", "大声を出し続ける", "SNSで状況発信", "位置情報をオン"],
            correctIndices: [0, 2, 3],
            explanation: "ホイッスルや金属音、SNSでの状況発信、位置情報のオンが体力を消耗せず助けを呼ぶ方法です。大声を出し続けるのは体力を消耗します。",
            hintText: "「体力を使わない」方法に注目しよう"
        )),

        // トピック2
        .ordering(VeteranOrderingQuizItem(
            promptText: "下敷きになった人を見つけた際の正しい対応順序を並べてください",
            items: crushSteps,
            correctOrder: crushSteps.map(\.id),
            explanation: "無理に引き出さず119番通報し、意識があれば水分を摂らせ、救出後は尿の異常に注意する、という順序が基本です。",
            hintText: "「引き出さない→通報する→対応→観察」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "クラッシュ症候群への対応として正しいものをすべて選んでください",
            choices: ["自己判断で引き出す", "119番へ通報", "専門の救助隊を待つ", "尿の異常を確認"],
            correctIndices: [1, 2, 3],
            explanation: "119番通報し専門の救助隊を待つこと、救出後の尿の異常確認が正しい対応です。自己判断での引き出しは避けるべきです。",
            hintText: "「自己判断」は避けるべき行動です"
        )),

        // トピック3
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "出血・骨折の応急手当として正しいものをすべて選んでください",
            choices: ["直接圧迫止血法", "血液に素手で触れる", "副子で固定", "無理に動かす"],
            correctIndices: [0, 2],
            explanation: "直接圧迫止血法と副子での固定が正しい応急手当です。血液に素手で触れることや無理に動かすことは避けるべきです。",
            hintText: "「素手」「無理に」は危険を伴う行動です"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "地域での共助に使う道具として正しいものをすべて選んでください",
            choices: ["油圧ジャッキ", "バール", "のこぎり", "消火器のみ"],
            correctIndices: [0, 1, 2],
            explanation: "油圧ジャッキ、バール、のこぎりなどを使い近隣と協力してがれきを除去します。消火器のみでは不十分です。",
            hintText: "PDFに列挙されている3つの道具を思い出そう"
        ))
    ]
}
