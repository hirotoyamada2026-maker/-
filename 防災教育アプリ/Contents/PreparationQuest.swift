//
//  PreparationQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - PreparednessSection.swift
enum PreparednessSection: String, CaseIterable, Identifiable {
    case evacuationBag     // ① 非常用持ち出しチェックリスト
    case dailyStockpile    // ② 日常備蓄
    case homeSafety        // ③ 自宅の備え(物の配置など)
    case information       // ④ 情報収集・連絡

    var id: String { rawValue }

    var label: String {
        switch self {
        case .evacuationBag:  return "持ち出し袋"
        case .dailyStockpile: return "日常備蓄"
        case .homeSafety:     return "自宅の備え"
        case .information:    return "情報収集・連絡"
        }
    }

    var image: String {
        switch self {
        case .evacuationBag:  return "backpack.fill"
        case .dailyStockpile: return "shippingbox.fill"
        case .homeSafety:     return "house.fill"
        case .information:    return "antenna.radiowaves.left.and.right"
        }
    }

    var questContent: QuestContentProvidable {
        switch self {
        case .evacuationBag:  return PreparednessEvacuationBagSectionContent()
        case .dailyStockpile: return PreparednessDailyStockpileSectionContent()
        case .homeSafety:     return PreparednessHomeSafetySectionContent()
        case .information:    return PreparednessInformationSectionContent()
        }
    }
}


// MARK: - セクション別 QuestContentProvidable 実装
struct PreparednessEvacuationBagSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { PreparednessEvacuationBagTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { PreparednessEvacuationBagAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { PreparednessEvacuationBagAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { PreparednessEvacuationBagVeteranData.quizItems }
}

struct PreparednessDailyStockpileSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { PreparednessDailyStockpileTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { PreparednessDailyStockpileAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { PreparednessDailyStockpileAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { PreparednessDailyStockpileVeteranData.quizItems }
}

struct PreparednessHomeSafetySectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { PreparednessHomeSafetyTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { PreparednessHomeSafetyAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { PreparednessHomeSafetyAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { PreparednessHomeSafetyVeteranData.quizItems }
}

struct PreparednessInformationSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { PreparednessInformationTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { PreparednessInformationAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { PreparednessInformationAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { PreparednessInformationVeteranData.quizItems }
}


// MARK: ① 非常用持ち出しチェックリスト

enum PreparednessEvacuationBagTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "持ち出し袋の基本",
            keypointText: "リュック型がベストで、重さの目安は成人で10kg程度(小走りできる重さ)です。半年に1回は点検します。",
            supportingPoints: [
                "両手を空けてすぐ避難できるようにリュック型を選ぶ",
                "重すぎると避難の妨げになるため、小走りできる重さを目安にする",
                "半年に1回、賞味期限・電池残量・季節の衣類を点検する"
            ]
        ),
        TraineeGuideItem(
            title: "生命維持に関わる必需品",
            keypointText: "飲料水は避難所までの「つなぎ」、非常食は調理不要で高カロリーなものを選びます。",
            supportingPoints: [
                "飲料水(500ml×数本)は避難所までの「つなぎ」として最低限備える",
                "非常食は調理不要で高カロリー・コンパクトなものを選ぶ",
                "携帯トイレ・簡易トイレは最低3〜5回分を用意する",
                "懐中電灯・ヘッドライトは両手が空くヘッドライトを推奨"
            ]
        ),
        TraineeGuideItem(
            title: "情報・通信・衛生用品",
            keypointText: "携帯ラジオやモバイルバッテリーは通信手段の確保に、小銭は公衆電話や自販機用に備えます。",
            supportingPoints: [
                "携帯ラジオはスマホが使えない時の貴重な情報源",
                "モバイルバッテリーは10,000mAh以上、充電済みを常備する",
                "現金(10円・100円玉など小銭)は通信障害時の公衆電話や自販機用",
                "除菌シート・マスクは衛生維持と感染症予防に役立つ"
            ]
        ),
        TraineeGuideItem(
            title: "家族構成に応じた追加品目",
            keypointText: "乳幼児・高齢者・ペットなど、家族構成に応じた品目を追加で備えます。",
            supportingPoints: [
                "乳幼児には粉ミルク、哺乳瓶、紙おむつ、おしり拭きを用意する",
                "高齢者には入れ歯、洗浄剤、介護ケア用品を用意する",
                "ペットには首輪、リード、フード、水、キャリーケースを用意する",
                "身分証明書のコピーや眼鏡・コンタクトの予備は防水袋に入れておく"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "非常用持ち出し袋の重さは、できるだけ重くして多くの物を入れるべきである",
            correctAnswer: false,
            hint: "避難時に動ける重さを考えましょう",
            explanation: "重さの目安は成人で10kg程度(小走りできる重さ)とされ、避難の妨げにならない重さにすることが重要です。",
            choiceExplanations: [
                true: "重すぎると避難時に素早く動けず、かえって危険になります。",
                false: "その通りです。小走りできる重さを目安に、必要な物を厳選します。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "持ち出し袋の非常食は、調理が必要な本格的なメニューを選ぶとよい",
            correctAnswer: false,
            hint: "避難直後の状況を考えましょう",
            explanation: "非常食は調理不要で高カロリー・コンパクトなもの(ビスケット、チョコ等)を選ぶことが推奨されています。",
            choiceExplanations: [
                true: "調理が必要な食品は避難直後の状況では使いにくく不向きです。",
                false: "その通りです。調理不要ですぐ食べられるものが適しています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "モバイルバッテリーは、10,000mAh以上のものを充電済みで常備するとよい",
            correctAnswer: true,
            hint: "容量と充電状態の両方がポイントです",
            explanation: "モバイルバッテリーは10,000mAh以上、充電済みの状態で常備しておくことが推奨されています。",
            choiceExplanations: [
                true: "その通りです。容量と充電状態の両方を満たしておくことが重要です。",
                false: "実際には10,000mAh以上、充電済みという具体的な目安があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "持ち出し袋には、家族構成に関わらず全員同じ内容を用意すればよい",
            correctAnswer: false,
            hint: "乳幼児や高齢者、ペットのことを考えましょう",
            explanation: "乳幼児には粉ミルクやおむつ、高齢者には入れ歯洗浄剤、ペットにはリードやフードなど、家族構成に応じた追加品目が必要です。",
            choiceExplanations: [
                true: "家族構成によって必要な品目は異なるため、一律の内容では不十分です。",
                false: "その通りです。乳幼児・高齢者・ペットなど、家族構成に応じた追加が必要です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum PreparednessEvacuationBagAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "prep-bag-slide-1",
            cards: [
                AmateurRecapCard(id: "prep-bag-card-1", kind: .corePrinciple, text: "持ち出し袋はリュック型、重さの目安は成人で10kg程度(小走りできる重さ)"),
                AmateurRecapCard(id: "prep-bag-card-2", kind: .cautionReminder, text: "半年に1回、賞味期限・電池残量・季節の衣類を点検する"),
                AmateurRecapCard(id: "prep-bag-card-3", kind: .thinkingPoint, text: "もし今、家族に乳幼児や高齢者がいたら、持ち出し袋に何を追加する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 持ち出し袋の基本
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "非常用持ち出し袋として最も適した形は？",
            choices: ["リュック型", "スーツケース型", "手提げバッグ型", "ショルダーバッグ型"],
            correctIndex: 0,
            hint: "両手を空けられる形を考えよう",
            explanation: "リュック型がベストで、両手を空けてすぐ避難できるようにします。",
            choiceExplanations: [
                0: "両手が空くリュック型が避難時に最も適しています。",
                1: "スーツケースは持ち運びに両手が必要で避難に不向きです。",
                2: "手提げバッグは片手がふさがり避難の妨げになります。",
                3: "ショルダーバッグより両手が完全に空くリュック型が推奨されます。"
            ]
        )),

        // トピック2: 生命維持に関わる必需品(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "持ち出し袋の飲料水の位置づけとして正しいものは？",
            choices: ["1週間分の生活用水", "避難所までの「つなぎ」として最低限", "入浴に使う分量", "調理に使う分量"],
            correctIndex: 1,
            hint: "「つなぎ」という言葉がヒントです",
            explanation: "飲料水(500ml×数本)は避難所までの「つなぎ」として最低限備えるものです。",
            choiceExplanations: [
                0: "1週間分は日常備蓄で用意するもので、持ち出し袋の位置づけとは異なります。",
                1: "避難所に着くまでの「つなぎ」として最低限の量を備えます。",
                2: "入浴用の水として想定されたものではありません。",
                3: "調理用の水として想定されたものではありません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("懐中電灯は、"), .blank, .text("が空くヘッドライトを推奨。")],
            correctAnswer: "両手",
            choices: ["両手", "片手", "片足", "口"],
            explanation: "懐中電灯・ヘッドライトは両手が空くヘッドライトを推奨します。",
            hintText: "他の作業をしながら使える体の部分を考えよう"
        )),

        // トピック3: 情報・通信・衛生用品
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "通信障害時に公衆電話や自販機で役立つ持ち物は？",
            choices: ["紙幣のみ", "小銭(10円・100円玉など)", "クレジットカードのみ", "商品券"],
            correctIndex: 1,
            hint: "公衆電話や自販機で使いやすいお金の種類です",
            explanation: "現金(10円・100円玉など小銭)は通信障害時の公衆電話や自販機用に備えます。",
            choiceExplanations: [
                0: "紙幣だけでは公衆電話や自販機で使いにくい場合があります。",
                1: "小銭は公衆電話や自販機で直接使いやすく便利です。",
                2: "停電・通信障害時はカード決済が使えないことがあります。",
                3: "商品券は公衆電話や自販機での使用には向きません。"
            ]
        )),

        // トピック4: 家族構成に応じた追加品目
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("身分証明書のコピーや眼鏡の予備は、"), .blank, .text("袋に入れておく。")],
            correctAnswer: "防水",
            choices: ["防水", "紙", "布", "紙製"],
            explanation: "身分証明書のコピー・眼鏡やコンタクトの予備も防水袋に入れておくことが推奨されています。",
            hintText: "水害でも中身を守れる袋の種類です"
        ))
    ]
}

enum PreparednessEvacuationBagVeteranData {

    private static let checkSteps: [OrderableItem] = [
        OrderableItem(text: "賞味期限を確認する"),
        OrderableItem(text: "電池残量を確認する"),
        OrderableItem(text: "季節の衣類を入れ替える"),
        OrderableItem(text: "袋の重さが10kg程度か確認する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 持ち出し袋の基本
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "持ち出し袋の基本として正しいものをすべて選んでください",
            choices: ["リュック型を選ぶ", "重さは小走りできる程度にする", "点検は5年に1回でよい", "半年に1回点検する"],
            correctIndices: [0, 1, 3],
            explanation: "リュック型の選択、小走りできる重さ、半年に1回の点検が正しい対応です。5年に1回では点検頻度として不十分です。",
            hintText: "「点検の頻度」に注意しよう"
        )),

        // トピック2: 生命維持に関わる必需品
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "生命維持に関わる必需品として正しいものをすべて選んでください",
            choices: ["調理不要な高カロリー食品", "携帯トイレ(最低3〜5回分)", "本格的な調理器具一式", "両手が空くヘッドライト"],
            correctIndices: [0, 1, 3],
            explanation: "調理不要な高カロリー食品、携帯トイレ、両手が空くヘッドライトが正しい必需品です。本格的な調理器具は持ち出し袋には不向きです。",
            hintText: "「すぐ使える・軽量である」ことを意識しよう"
        )),

        // トピック3: 情報・通信・衛生用品
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "情報・通信・衛生用品として正しいものをすべて選んでください",
            choices: ["携帯ラジオ", "10,000mAh以上のモバイルバッテリー", "紙幣のみの現金", "除菌シート・マスク"],
            correctIndices: [0, 1, 3],
            explanation: "携帯ラジオ、モバイルバッテリー、除菌シート・マスクが正しい備えです。現金は公衆電話や自販機で使いやすい小銭を含めるべきです。",
            hintText: "「小銭を含める」ことに注意しよう"
        )),

        // トピック4: 家族構成に応じた追加品目
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "家族構成に応じた追加品目として正しい組み合わせをすべて選んでください",
            choices: ["乳幼児には粉ミルクや紙おむつ", "高齢者には入れ歯洗浄剤", "ペットにはリードやキャリーケース", "全員に同一の内容でよい"],
            correctIndices: [0, 1, 2],
            explanation: "乳幼児・高齢者・ペットそれぞれに応じた品目の追加が正しい対応です。全員同一の内容では家族構成に応じたニーズを満たせません。",
            hintText: "「一律ではない」備えを意識しよう"
        )),
        .ordering(VeteranOrderingQuizItem(
            promptText: "持ち出し袋の定期点検で確認すべき項目を、チェックリストとして正しい順に並べてください",
            items: checkSteps,
            correctOrder: checkSteps.map(\.id),
            explanation: "賞味期限、電池残量、季節の衣類、袋全体の重さの順に確認していくと、点検漏れを防ぎやすくなります。",
            hintText: "「食品→電池→衣類→全体」の流れで考えよう"
        ))
    ]
}


// MARK: ② 日常備蓄


enum PreparednessDailyStockpileTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "備蓄の基本",
            keypointText: "ローリングストックで、家族の人数×3日分、できれば1週間分を目安に備蓄します。",
            supportingPoints: [
                "ローリングストックは日常品を多めに買い、使った分を買い足す方法",
                "目安は家族の人数×3日分、できれば1週間分",
                "普段食べ慣れた食品・使い慣れた日用品を選ぶ"
            ]
        ),
        TraineeGuideItem(
            title: "具体的な備蓄量の計算",
            keypointText: "飲料水は1人1日3リットルで1週間21リットル、非常用トイレは1週間で1人35回分が目安です。",
            supportingPoints: [
                "飲料水は1週間で2Lボトル10〜11本が目安",
                "非常用トイレは不安や寒さで増えるため2〜3割増しが理想",
                "カセットボンベは4人家族で1週間約24本が目安",
                "トイレットペーパーは1人3日で1ロールが最低限"
            ]
        ),
        TraineeGuideItem(
            title: "収納の工夫",
            keypointText: "「先入れ先出し」を徹底し、賞味期限の近いものを手前に、重いものは下段に収納します。",
            supportingPoints: [
                "透明ボックス＋賞味期限ラベルで見える化する",
                "玄関・キッチン・寝室など複数箇所に分散収納する",
                "重いもの(水・缶詰)は下段、軽いものは上段に配置する"
            ]
        ),
        TraineeGuideItem(
            title: "消費と補充のサイクル",
            keypointText: "日常の中で備蓄品を消費し、消費した分はすぐ買い足すルールを作ります。",
            supportingPoints: [
                "週末の料理や外出時に備蓄品を使うなど日常の中で消費する",
                "3カ月に1回は棚全体を見直す",
                "期限切れの水は生活用水(トイレ・掃除・水やり)に転用できる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "ローリングストックとは、普段食べない特別な非常食だけを買い集める方法である",
            correctAnswer: false,
            hint: "「日常品」がキーワードです",
            explanation: "ローリングストックは日常品を多めに買い、使った分を買い足す方法で、普段食べ慣れた食品を選ぶことが推奨されています。",
            choiceExplanations: [
                true: "特別な非常食だけを集める方法ではなく、日常品を活用する方法です。",
                false: "その通りです。日常品を多めに買い、使った分を買い足すのがローリングストックです。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "非常用トイレの備蓄量は、通常の使用回数より少なめに見積もってよい",
            correctAnswer: false,
            hint: "不安や寒さで回数が増えることがあります",
            explanation: "非常用トイレは不安や寒さで使用回数が増えるため、2〜3割増しで見積もることが理想とされています。",
            choiceExplanations: [
                true: "少なめに見積もると、実際の使用時に不足する可能性があります。",
                false: "その通りです。2〜3割増しで見積もることで、不足を防ぐことができます。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "備蓄品の収納では、重いものを上段、軽いものを下段に置くとよい",
            correctAnswer: false,
            hint: "安定性を考えましょう",
            explanation: "重いもの(水・缶詰)は下段、軽いものは上段に配置することが推奨されています。",
            choiceExplanations: [
                true: "重いものを上段に置くと、落下時に危険で不安定になります。",
                false: "その通りです。重心を下げることで安定性が高まります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "期限切れの水は、すべて廃棄するしかない",
            correctAnswer: false,
            hint: "飲用以外の使い道があります",
            explanation: "期限切れの水は生活用水(トイレ・掃除・水やり)に転用できるため、すべて廃棄する必要はありません。",
            choiceExplanations: [
                true: "飲用には適さなくなっても、生活用水として活用できます。",
                false: "その通りです。トイレや掃除、水やりなどに転用することができます。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum PreparednessDailyStockpileAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "prep-stock-slide-1",
            cards: [
                AmateurRecapCard(id: "prep-stock-card-1", kind: .corePrinciple, text: "ローリングストックで家族の人数×3日分、できれば1週間分を備蓄する"),
                AmateurRecapCard(id: "prep-stock-card-2", kind: .cautionReminder, text: "非常用トイレは不安や寒さで増えるため2〜3割増しで備える"),
                AmateurRecapCard(id: "prep-stock-card-3", kind: .thinkingPoint, text: "もし今、備蓄品の賞味期限が近づいていたらどう活用する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 備蓄の基本
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "ローリングストックの考え方として正しいものは？",
            choices: ["特別な非常食だけを備蓄する", "日常品を多めに買い使った分を買い足す", "備蓄品は一切使わない", "1年に1回だけ備蓄品を購入する"],
            correctIndex: 1,
            hint: "「日常」の中で回していく方法です",
            explanation: "ローリングストックは日常品を多めに買い、使った分を買い足す方法です。",
            choiceExplanations: [
                0: "特別な非常食に限定する方法ではありません。",
                1: "日常品を多めに買い、使った分を買い足すのがローリングストックです。",
                2: "備蓄品を使わずに保管し続けると期限切れを招きます。",
                3: "1年に1回だけでは日常的な循環になりません。"
            ]
        )),

        // トピック2: 具体的な備蓄量の計算(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "飲料水の1週間分の備蓄目安として正しいものは？",
            choices: ["1人7リットル", "1人21リットル", "1人3リットル", "1人50リットル"],
            correctIndex: 1,
            hint: "1日3リットル×7日で計算しよう",
            explanation: "飲料水は1人1日3リットルなので、1週間で21リットル(2Lボトル10〜11本)が目安です。",
            choiceExplanations: [
                0: "1日分と1週間分を混同した量になっています。",
                1: "1人1日3リットル×7日=21リットルが正しい計算です。",
                2: "これは1日分の目安量です。",
                3: "実際の目安より多い量です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("カセットボンベは、大人1人1週間で約"), .blank, .text("本が目安。")],
            correctAnswer: "6",
            choices: ["6", "1", "20", "50"],
            explanation: "カセットボンベは大人1人1週間で約6本(4人家族で約24本)が目安です。",
            hintText: "4人家族で約24本という数字から逆算しよう"
        )),

        // トピック3: 収納の工夫
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "備蓄品の収納で徹底すべき原則は？",
            choices: ["後入れ先出し", "先入れ先出し", "重いものを上段に", "1箇所に集中収納"],
            correctIndex: 1,
            hint: "賞味期限の近いものから使う考え方です",
            explanation: "「先入れ先出し」を徹底し、賞味期限の近いものを手前に置くことが推奨されています。",
            choiceExplanations: [
                0: "後入れ先出しでは古いものが手前に来ず期限切れのリスクが高まります。",
                1: "先入れ先出しにより、賞味期限の近いものから消費できます。",
                2: "重いものは下段に置くのが正しい収納方法です。",
                3: "複数箇所への分散収納が推奨されています。"
            ]
        )),

        // トピック4: 消費と補充のサイクル
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("備蓄の棚全体は、"), .blank, .text("カ月に1回見直すとよい。")],
            correctAnswer: "3",
            choices: ["3", "1", "12", "24"],
            explanation: "消費した分はすぐ買い足し、3カ月に1回は棚全体を見直すことが推奨されています。",
            hintText: "季節の変わり目に近いペースを考えよう"
        ))
    ]
}

enum PreparednessDailyStockpileVeteranData {

    private static let storageSteps: [OrderableItem] = [
        OrderableItem(text: "重いものを下段に配置する"),
        OrderableItem(text: "賞味期限ラベルを貼り見える化する"),
        OrderableItem(text: "先入れ先出しを徹底する"),
        OrderableItem(text: "複数箇所に分散収納する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 備蓄の基本
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "備蓄の基本として正しいものをすべて選んでください",
            choices: ["ローリングストックを活用する", "家族の人数×3日分を目安にする", "普段食べ慣れないものだけを選ぶ", "できれば1週間分を目安にする"],
            correctIndices: [0, 1, 3],
            explanation: "ローリングストックの活用、人数×3日分の目安、できれば1週間分という目安が正しい理解です。普段食べ慣れた食品を選ぶことが推奨されています。",
            hintText: "「食べ慣れたもの」を選ぶ理由を考えよう"
        )),

        // トピック2: 具体的な備蓄量の計算
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "具体的な備蓄量の計算について正しいものをすべて選んでください",
            choices: ["飲料水は1週間で1人21リットル", "非常用トイレは1週間で1人35回分が目安", "非常用トイレは減らして見積もってよい", "トイレットペーパーは1人3日で1ロールが最低限"],
            correctIndices: [0, 1, 3],
            explanation: "飲料水21リットル、非常用トイレ35回分、トイレットペーパー1ロールが正しい目安です。非常用トイレは不安や寒さで増えるため、減らすのではなく2〜3割増しが理想です。",
            hintText: "「増やす」方向で見積もることが大切です"
        )),

        // トピック3: 収納の工夫
        .ordering(VeteranOrderingQuizItem(
            promptText: "備蓄品を管理しやすく収納するための工夫を正しい順に並べてください",
            items: storageSteps,
            correctOrder: storageSteps.map(\.id),
            explanation: "重いものを下段に配置し、賞味期限ラベルで見える化し、先入れ先出しを徹底しながら複数箇所に分散収納する、という流れが管理のしやすさにつながります。",
            hintText: "「配置→見える化→運用ルール→分散」の流れです"
        )),

        // トピック4: 消費と補充のサイクル
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "消費と補充のサイクルとして正しいものをすべて選んでください",
            choices: ["日常の中で備蓄品を消費する", "消費した分はすぐ買い足す", "3カ月に1回棚全体を見直す", "期限切れの水はすべて廃棄する"],
            correctIndices: [0, 1, 2],
            explanation: "日常での消費、すぐの買い足し、3カ月に1回の見直しが正しいサイクルです。期限切れの水は生活用水として転用できるため、すべて廃棄する必要はありません。",
            hintText: "「転用できる」ことを思い出そう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "収納の工夫として正しいものをすべて選んでください",
            choices: ["透明ボックスと賞味期限ラベルを使う", "1箇所にまとめて収納する", "玄関・キッチン・寝室に分散収納する", "重いものは下段に配置する"],
            correctIndices: [0, 2, 3],
            explanation: "透明ボックスとラベルの活用、複数箇所への分散収納、重いものを下段に配置することが正しい工夫です。1箇所にまとめると被災時に取り出せなくなるリスクがあります。",
            hintText: "「分散」させる理由を考えよう"
        ))
    ]
}


// MARK: ③ 自宅の備え(物の配置など)

enum PreparednessHomeSafetyTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "配置の基本原則",
            keypointText: "「家具は必ず倒れるもの」という前提で対策し、寝室・避難経路・窓際には背の高い家具を置きません。",
            supportingPoints: [
                "負傷原因の約3〜5割が家具の転倒・落下によるもの",
                "寝室・避難経路・窓際には背の高い家具や重量物を置かない",
                "寝室に置く場合はベッドや布団を直撃しない向き・位置に調整する"
            ]
        ),
        TraineeGuideItem(
            title: "固定のテクニック",
            keypointText: "最も効果的なのは壁の下地にネジで留める「L字金具」で、賃貸では突っ張り棒との組み合わせが有効です。",
            supportingPoints: [
                "賃貸などで穴を開けられない場合は「突っ張り棒＋耐震ジェル」等でL字金具と同等の効果",
                "テレビは転倒防止ベルト＋テレビ台の固定で対策する",
                "冷蔵庫は背面ベルトで壁と連結、照明は落下防止ワイヤーで複数箇所固定する"
            ]
        ),
        TraineeGuideItem(
            title: "収納の工夫",
            keypointText: "重いものは下段に収納して重心を下げ、扉には耐震ラッチ、棚には滑り止めシートを使います。",
            supportingPoints: [
                "重いものは下段、軽いものは上段に収納し重心を下げる",
                "「耐震ラッチ」で扉の飛び出しを防止する",
                "棚には滑り止めシートを敷き、ガラス面には飛散防止フィルムを貼る"
            ]
        ),
        TraineeGuideItem(
            title: "安全エリアの確保とチェック",
            keypointText: "家の中に「物が倒れてこない・落ちてこない」安全エリアをあらかじめ決めておきます。",
            supportingPoints: [
                "安全エリアには厚手の手袋や底の厚い履物を用意する",
                "テレビ・家具の固定状況を定期的にチェックリストで確認する",
                "窓際の家具配置も定期的に見直す"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "背の高い家具は、寝室や避難経路に置いても特に問題はない",
            correctAnswer: false,
            hint: "負傷原因の割合を思い出しましょう",
            explanation: "負傷原因の約3〜5割が家具の転倒・落下によるものであり、寝室・避難経路・窓際には背の高い家具や重量物を置かないことが基本です。",
            choiceExplanations: [
                true: "寝室や避難経路に背の高い家具を置くと、転倒時に大きな危険となります。",
                false: "その通りです。負傷リスクが高いため、これらの場所には背の高い家具を置きません。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "賃貸住宅で壁に穴を開けられない場合、家具の固定方法は諦めるしかない",
            correctAnswer: false,
            hint: "穴を開けない固定方法もあります",
            explanation: "賃貸などで穴を開けられない場合は「突っ張り棒＋耐震ジェル」や「突っ張り棒＋ストッパー」の組み合わせでL字金具と同等の効果が得られます。",
            choiceExplanations: [
                true: "穴を開けなくても、突っ張り棒などを使った代替方法があります。",
                false: "その通りです。突っ張り棒とジェルやストッパーの組み合わせで対策が可能です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "収納棚では、重いものを上段、軽いものを下段に置くことで安定性が高まる",
            correctAnswer: false,
            hint: "重心の位置を考えましょう",
            explanation: "重いものは下段、軽いものは上段に収納し重心を下げることが安定性を高める正しい方法です。",
            choiceExplanations: [
                true: "重いものを上段に置くと重心が高くなり、かえって不安定になります。",
                false: "その通りです。重いものを下段に置くことで重心が下がり安定します。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "家の中に安全エリアをあらかじめ決めておくことは、地震対策として有効である",
            correctAnswer: true,
            hint: "「物が倒れてこない場所」を考えましょう",
            explanation: "家の中に「物が倒れてこない・落ちてこない」安全エリアをあらかじめ決めておくことが推奨されています。",
            choiceExplanations: [
                true: "その通りです。安全エリアを事前に決めておくことで、揺れの最中に安全を確保しやすくなります。",
                false: "実際には安全エリアの事前確保が有効な対策として推奨されています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum PreparednessHomeSafetyAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "prep-home-slide-1",
            cards: [
                AmateurRecapCard(id: "prep-home-card-1", kind: .corePrinciple, text: "「家具は必ず倒れるもの」という前提で、寝室・避難経路・窓際には背の高い家具を置かない"),
                AmateurRecapCard(id: "prep-home-card-2", kind: .cautionReminder, text: "賃貸でも突っ張り棒とジェルの組み合わせでL字金具と同等の効果が得られる"),
                AmateurRecapCard(id: "prep-home-card-3", kind: .thinkingPoint, text: "もし今、自分の部屋を見渡したら、倒れてきそうな家具はある？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 配置の基本原則
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "負傷原因の約3〜5割を占めるものは？",
            choices: ["家具の転倒・落下", "食器の破損", "電化製品の故障", "水道管の破裂"],
            correctIndex: 0,
            hint: "地震の揺れで起きやすい現象です",
            explanation: "負傷原因の約3〜5割が家具の転倒・落下によるものとされています。",
            choiceExplanations: [
                0: "家具の転倒・落下が負傷原因として大きな割合を占めます。",
                1: "食器の破損は負傷原因の主要な割合を占めるものではありません。",
                2: "電化製品の故障は負傷原因の主要な割合を占めるものではありません。",
                3: "水道管の破裂は負傷原因の主要な割合を占めるものではありません。"
            ]
        )),

        // トピック2: 固定のテクニック(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "家具の固定として最も効果的な方法は？",
            choices: ["L字金具で壁の下地に固定", "本を積んで支える", "テープで軽く留める", "特に固定しなくてよい"],
            correctIndex: 0,
            hint: "壁のしっかりした部分に留める方法です",
            explanation: "最も効果的なのは壁の下地にネジで留める「L字金具」です。",
            choiceExplanations: [
                0: "壁の下地にネジで留めるL字金具が最も効果的な固定方法です。",
                1: "本を積む方法では地震の揺れに耐えられません。",
                2: "テープでは強い揺れに対して固定力が不十分です。",
                3: "固定しないと転倒・落下のリスクが高まります。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("冷蔵庫は"), .blank, .text("ベルトで壁と連結する。")],
            correctAnswer: "背面",
            choices: ["背面", "側面", "上面", "底面"],
            explanation: "冷蔵庫は背面ベルトで壁と連結することが推奨されています。",
            hintText: "冷蔵庫のどの面が壁に向いているか考えよう"
        )),

        // トピック3: 収納の工夫
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "扉の飛び出しを防止する道具は？",
            choices: ["耐震ラッチ", "粘着テープ", "紐で縛る", "何もしなくてよい"],
            correctIndex: 0,
            hint: "扉専用の防止器具です",
            explanation: "「耐震ラッチ」で扉の飛び出しを防止します。",
            choiceExplanations: [
                0: "耐震ラッチは扉の飛び出しを防ぐ専用の器具です。",
                1: "粘着テープでは強い揺れに対して不十分です。",
                2: "紐で縛る方法は扉の開閉に支障が出ます。",
                3: "対策をしないと収納物が飛び出す危険があります。"
            ]
        )),

        // トピック4: 安全エリアの確保とチェック
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("安全エリアには厚手の手袋や"), .blank, .text("の厚い履物を用意する。")],
            correctAnswer: "底",
            choices: ["底", "つま先", "かかと", "側面"],
            explanation: "安全エリアには厚手の手袋や底の厚い履物を用意しておくことが推奨されています。",
            hintText: "ガラスの破片などから足を守る部分です"
        ))
    ]
}

enum PreparednessHomeSafetyVeteranData {

    private static let fixingSteps: [OrderableItem] = [
        OrderableItem(text: "寝室・避難経路に背の高い家具を置かない"),
        OrderableItem(text: "L字金具や突っ張り棒で家具を固定する"),
        OrderableItem(text: "重いものを下段に収納する"),
        OrderableItem(text: "家の中に安全エリアを決めておく")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 配置の基本原則
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "配置の基本原則として正しいものをすべて選んでください",
            choices: ["家具は必ず倒れるものと考える", "寝室に背の高い家具を置いてよい", "避難経路に重量物を置かない", "ベッドを直撃しない向きに家具を配置する"],
            correctIndices: [0, 2, 3],
            explanation: "家具は倒れるものという前提、避難経路への配慮、ベッドを直撃しない配置が正しい原則です。寝室に背の高い家具を置くのは避けるべきです。",
            hintText: "「寝室」への家具配置に注意しよう"
        )),

        // トピック2: 固定のテクニック
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "固定のテクニックとして正しいものをすべて選んでください",
            choices: ["L字金具は壁の下地にネジで留める", "賃貸では突っ張り棒とジェルを組み合わせる", "テレビは何もしなくてよい", "照明は落下防止ワイヤーで固定する"],
            correctIndices: [0, 1, 3],
            explanation: "L字金具の使い方、賃貸での代替方法、照明のワイヤー固定が正しい対応です。テレビは転倒防止ベルトとテレビ台の固定が必要です。",
            hintText: "「テレビの対策」を思い出そう"
        )),

        // トピック3: 収納の工夫
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "収納の工夫として正しいものをすべて選んでください",
            choices: ["重心を下げるよう配置する", "耐震ラッチで扉を固定する", "ガラス面はそのままにする", "棚に滑り止めシートを敷く"],
            correctIndices: [0, 1, 3],
            explanation: "重心を下げる配置、耐震ラッチの使用、滑り止めシートの活用が正しい工夫です。ガラス面には飛散防止フィルムを貼るべきです。",
            hintText: "「ガラス面の対策」を思い出そう"
        )),

        // トピック4: 安全エリアの確保とチェック
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "安全エリアの確保とチェックについて正しいものをすべて選んでください",
            choices: ["物が倒れてこないエリアを決めておく", "厚手の手袋や底の厚い履物を用意する", "固定状況は一度確認すれば十分", "定期的にチェックリストで確認する"],
            correctIndices: [0, 1, 3],
            explanation: "安全エリアの事前確保、手袋や履物の準備、定期的な確認が正しい対応です。固定状況は一度きりでなく、定期的な確認が必要です。",
            hintText: "「定期的な確認」の重要性に注目しよう"
        )),
        .ordering(VeteranOrderingQuizItem(
            promptText: "自宅の地震対策を進める際の正しい取り組み順序を並べてください",
            items: fixingSteps,
            correctOrder: fixingSteps.map(\.id),
            explanation: "危険な家具配置を避け、固定を行い、収納を工夫し、最後に安全エリアを決めておくという流れが対策の基本です。",
            hintText: "「配置を見直す→固定する→収納を工夫する→エリアを決める」の流れです"
        ))
    ]
}


// MARK: ④ 情報収集・連絡

enum PreparednessInformationTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "防災アプリの事前準備",
            keypointText: "気象庁／Yahoo!防災速報などの防災アプリは、発災後ではなく事前にインストールしておく必要があります。",
            supportingPoints: [
                "気象庁／Yahoo!防災速報は地震・津波・大雨警報を現在地基準でプッシュ通知する",
                "自治体の公式防災アプリは地域の避難指示・ハザードマップ・避難所情報を提供する",
                "全国避難所ガイドは近くの避難所検索とルート案内ができ、オフライン対応もある",
                "発災後のダウンロードは通信負荷が高く困難なため、事前インストールと設定を済ませておく"
            ]
        ),
        TraineeGuideItem(
            title: "通信が使えない時の代替手段",
            keypointText: "緊急速報メールは登録不要で一斉配信され、携帯ラジオは電池があれば停電時も使えます。",
            supportingPoints: [
                "緊急速報メールは登録不要で対象地域に一斉配信される",
                "携帯ラジオは電池があれば停電・通信障害時も情報入手可能",
                "防災行政無線・広報車は屋外スピーカーや車両放送で避難指示等を伝達する",
                "SNSは地域公式アカウントをフォローするが、情報の真偽には注意が必要"
            ]
        ),
        TraineeGuideItem(
            title: "災害用伝言ダイヤル(171)の使い方",
            keypointText: "録音は「171+1+被災地の電話番号」、再生は「171+2+被災地の電話番号」で利用します。",
            supportingPoints: [
                "1伝言あたり30秒以内で、安否と現在地、待ち合わせ場所・時間を録音する",
                "携帯電話・スマホからも利用可能(契約する通信事業者に要確認)",
                "ネット版のWeb171や、LINEの安否確認機能も併用できる"
            ]
        ),
        TraineeGuideItem(
            title: "緊急時の電話番号一覧",
            keypointText: "警察は110、火事・救急は119など、緊急時の電話番号を事前にリスト化して携帯しておきます。",
            supportingPoints: [
                "子供の急病には#8000、救急車を呼ぶか迷った時には#7119",
                "道路の落下物などの発見には#9910",
                "電話番号リストを作成し、常に携帯しておく"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "防災アプリは、発災後にダウンロードすればよい",
            correctAnswer: false,
            hint: "発災後は通信状況が悪化します",
            explanation: "発災後のダウンロードは通信負荷が高く困難なため、事前インストールと通知・位置情報設定を済ませておく必要があります。",
            choiceExplanations: [
                true: "発災後は通信が混雑しダウンロードが困難になる可能性が高いです。",
                false: "その通りです。事前にインストールと設定を済ませておくことが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "緊急速報メールは、事前に自分で登録しなければ受け取れない",
            correctAnswer: false,
            hint: "対象地域にいれば自動的に届きます",
            explanation: "緊急速報メールは登録不要で対象地域に一斉配信されます。",
            choiceExplanations: [
                true: "緊急速報メールは登録不要で、対象地域にいれば自動的に受信できます。",
                false: "その通りです。登録手続きなしに対象地域へ一斉配信される仕組みです。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "災害用伝言ダイヤル171で録音する際は、1伝言あたり30秒以内にまとめる必要がある",
            correctAnswer: true,
            hint: "時間に制限があります",
            explanation: "1伝言あたり30秒以内で、安否と現在地、待ち合わせ場所・時間を録音する必要があります。",
            choiceExplanations: [
                true: "その通りです。30秒以内という制限内で要点を伝える必要があります。",
                false: "実際には1伝言あたり30秒以内という制限が設けられています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "救急車を呼ぶか迷った時に相談できる電話番号は#7119である",
            correctAnswer: true,
            hint: "子供の急病用の番号とは異なります",
            explanation: "救急車を呼ぶか迷った時には#7119、子供の急病には#8000という番号があります。",
            choiceExplanations: [
                true: "その通りです。#7119は救急車を呼ぶか迷った際の相談窓口です。",
                false: "実際には#7119が救急車を呼ぶか迷った際の番号として設定されています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum PreparednessInformationAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "prep-info-slide-1",
            cards: [
                AmateurRecapCard(id: "prep-info-card-1", kind: .corePrinciple, text: "防災アプリは発災後ではなく事前にインストールし、通知・位置情報を設定しておく"),
                AmateurRecapCard(id: "prep-info-card-2", kind: .cautionReminder, text: "SNSの情報は地域公式アカウントを中心に、真偽には注意しながら活用する"),
                AmateurRecapCard(id: "prep-info-card-3", kind: .thinkingPoint, text: "もし今、スマホが使えなくなったら、家族との連絡手段は何にする？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 防災アプリの事前準備
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "防災アプリを準備するタイミングとして正しいものは？",
            choices: ["発災後すぐ", "事前にインストールしておく", "避難所に着いてから", "特に準備しなくてよい"],
            correctIndex: 1,
            hint: "発災後は通信状況が悪化することを考えよう",
            explanation: "発災後のダウンロードは通信負荷が高く困難なため、事前インストールと通知・位置情報設定を済ませておく必要があります。",
            choiceExplanations: [
                0: "発災後は通信が混雑し、ダウンロードが困難になる可能性が高いです。",
                1: "事前のインストールと設定が、確実に使うための方法です。",
                2: "避難所に着いてからでは情報収集が遅れてしまいます。",
                3: "備えがないと、必要な情報をすぐに得られません。"
            ]
        )),

        // トピック2: 通信が使えない時の代替手段(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "停電・通信障害時にも情報を得やすい手段は？",
            choices: ["携帯ラジオ", "動画配信アプリ", "オンラインゲーム", "ビデオ通話アプリ"],
            correctIndex: 0,
            hint: "電池だけで動く昔からの情報源です",
            explanation: "携帯ラジオは電池があれば停電・通信障害時も情報入手が可能です。",
            choiceExplanations: [
                0: "携帯ラジオは電池だけで動き、通信障害時にも有効な情報源です。",
                1: "動画配信アプリは通信環境が必要で、通信障害時には使えません。",
                2: "オンラインゲームは通信障害時の情報収集手段ではありません。",
                3: "ビデオ通話アプリは通信環境が必要で、通信障害時には使えません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("防災行政無線・広報車は、屋外"), .blank, .text("や車両放送で避難指示等を伝達する。")],
            correctAnswer: "スピーカー",
            choices: ["スピーカー", "掲示板", "看板", "ポスター"],
            explanation: "防災行政無線・広報車は屋外スピーカーや車両放送で避難指示等を伝達します。",
            hintText: "音で情報を伝える屋外の設備です"
        )),

        // トピック3: 災害用伝言ダイヤル(171)の使い方
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "災害用伝言ダイヤルで伝言を録音する際の番号操作は？",
            choices: ["171+1+被災地の電話番号", "171+2+被災地の電話番号", "110+1+被災地の電話番号", "119+1+被災地の電話番号"],
            correctIndex: 0,
            hint: "録音は「1」、再生は「2」です",
            explanation: "送る人(録音)は171+1+被災地の電話番号、受け取る人(再生)は171+2+被災地の電話番号で利用します。",
            choiceExplanations: [
                0: "171+1が録音(送る)側の正しい操作です。",
                1: "171+2は再生(受け取る)側の操作です。",
                2: "110は警察の番号であり、伝言ダイヤルとは異なります。",
                3: "119は火事・救急の番号であり、伝言ダイヤルとは異なります。"
            ]
        )),

        // トピック4: 緊急時の電話番号一覧
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("道路の落下物などを発見した際の電話番号は"), .blank, .text("である。")],
            correctAnswer: "#9910",
            choices: ["#9910", "#8000", "#7119", "110"],
            explanation: "道路の落下物などの発見には#9910という専用の電話番号があります。",
            hintText: "道路管理に関する専用番号です"
        ))
    ]
}

enum PreparednessInformationVeteranData {

    private static let dialSteps: [OrderableItem] = [
        OrderableItem(text: "被災地の電話番号を確認する"),
        OrderableItem(text: "171をダイヤルする"),
        OrderableItem(text: "録音なら1、再生なら2を選ぶ"),
        OrderableItem(text: "30秒以内で安否と現在地を伝える")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 防災アプリの事前準備
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "防災アプリの事前準備として正しいものをすべて選んでください",
            choices: ["気象庁アプリは現在地基準で通知する", "自治体アプリはハザードマップ情報を提供する", "発災後にまとめてダウンロードすればよい", "通知・位置情報の設定を事前に済ませる"],
            correctIndices: [0, 1, 3],
            explanation: "現在地基準の通知、ハザードマップ情報の提供、事前の設定完了が正しい理解です。発災後のダウンロードは通信負荷が高く困難です。",
            hintText: "「発災後の通信状況」に注意しよう"
        )),

        // トピック2: 通信が使えない時の代替手段
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "通信が使えない時の代替手段として正しいものをすべて選んでください",
            choices: ["緊急速報メールは登録不要", "携帯ラジオは電池があれば使える", "SNSの情報は真偽を気にせず信じてよい", "防災行政無線は屋外スピーカーで伝達する"],
            correctIndices: [0, 1, 3],
            explanation: "緊急速報メールの登録不要な仕組み、携帯ラジオの有効性、防災行政無線の伝達方法が正しい理解です。SNSの情報は真偽に注意する必要があります。",
            hintText: "「SNSの情報の扱い方」に注意しよう"
        )),

        // トピック3: 災害用伝言ダイヤル(171)の使い方
        .ordering(VeteranOrderingQuizItem(
            promptText: "災害用伝言ダイヤル171で伝言を録音する正しい手順を並べてください",
            items: dialSteps,
            correctOrder: dialSteps.map(\.id),
            explanation: "被災地の電話番号を確認し、171をダイヤルして録音(1)を選び、30秒以内で安否と現在地を伝えるという順序が基本です。",
            hintText: "「番号確認→ダイヤル→選択→伝える」の流れです"
        )),

        // トピック4: 緊急時の電話番号一覧
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "緊急時の電話番号として正しい組み合わせをすべて選んでください",
            choices: ["警察は110", "火事・救急は119", "子供の急病は#8000", "道路の落下物は119"],
            correctIndices: [0, 1, 2],
            explanation: "警察110、火事・救急119、子供の急病#8000が正しい組み合わせです。道路の落下物などの発見は#9910という専用番号です。",
            hintText: "「専用番号」があることに注意しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "災害用伝言ダイヤル171の活用について正しいものをすべて選んでください",
            choices: ["携帯電話・スマホからも利用可能", "Web171も併用できる", "LINEの安否確認機能は無関係", "1伝言は30秒以内にまとめる"],
            correctIndices: [0, 1, 3],
            explanation: "携帯電話・スマホからの利用、Web171の併用、30秒以内の制限が正しい理解です。LINEの安否確認機能も併用できる手段の一つです。",
            hintText: "「併用できる手段」に注目しよう"
        ))
    ]
}
