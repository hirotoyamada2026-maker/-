//
//  FireQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - FireSection.swift
enum FireSection: String, CaseIterable, Identifiable {
    case evacuation      // ① 火災からの避難方法
    case extinguisher    // ② 消火器・消火栓の使い方
    case cookingOilFire  // ③ 台所・油火災への対応
    case electricalFire  // ④ 電気火災への対応

    var id: String { rawValue }

    /// セクションの表示名
    var label: String {
        switch self {
        case .evacuation:     return "避難方法"
        case .extinguisher:   return "消火器・消火栓"
        case .cookingOilFire: return "油火災対策"
        case .electricalFire: return "電気火災対策"
        }
    }

    /// セクションのアイコン(SF Symbols)
    var image: String {
        switch self {
        case .evacuation:     return "figure.run"
        case .extinguisher:   return "flame.fill"
        case .cookingOilFire: return "fork.knife"
        case .electricalFire: return "bolt.fill"
        }
    }

    var questContent: QuestContentProvidable {
        switch self {
        case .evacuation:     return FireEvacuationSectionContent()
        case .extinguisher:   return FireExtinguisherSectionContent()
        case .cookingOilFire: return FireCookingOilSectionContent()
        case .electricalFire: return FireElectricalSectionContent()
        }
    }
}

// MARK: - セクション別 QuestContentProvidable 実装
struct FireEvacuationSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FireEvacuationTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FireEvacuationAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FireEvacuationAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FireEvacuationVeteranData.quizItems }
}

struct FireExtinguisherSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FireExtinguisherTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FireExtinguisherAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FireExtinguisherAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FireExtinguisherVeteranData.quizItems }
}

struct FireCookingOilSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FireCookingOilTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FireCookingOilAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FireCookingOilAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FireCookingOilVeteranData.quizItems }
}

struct FireElectricalSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { FireElectricalTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { FireElectricalAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { FireElectricalAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { FireElectricalVeteranData.quizItems }
}


// MARK: - FireEvacuationData.swift (① 火災からの避難方法)
enum FireEvacuationTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "避難の三原則",
            keypointText: "早く逃げる・煙を吸わない・絶対に戻らないが火災避難の三原則です。エレベーターは使わず階段を使いましょう。",
            supportingPoints: [
                "住宅火災で逃げられる時間は3〜5分程度と言われている",
                "姿勢を低くし、床付近の空気を吸いながら避難する",
                "タオルは乾いたままでも構わないので、すぐに口・鼻に当てる",
                "エレベーターはシャフトが煙の通り道になるため使用禁止"
            ]
        ),
        TraineeGuideItem(
            title: "延焼を防ぐ・安全確認の行動",
            keypointText: "部屋を出る際はドアや窓を閉めて延焼を防ぎ、ドアノブが熱ければ開けずに待機します。",
            supportingPoints: [
                "ドアや窓を閉めることで空気の供給を遮断し延焼・煙の拡散を遅らせる",
                "ドアを開ける前にドアノブを手の甲でそっと触れて確認する",
                "服に火がついたら「ぴたっ・ばたっ・ごろごろん」で消す"
            ]
        ),
        TraineeGuideItem(
            title: "建物タイプ別の避難",
            keypointText: "地下街の出口は約60m間隔、高層マンションは一斉避難せず放送の指示に従うなど、建物タイプごとに避難方法が異なります。",
            supportingPoints: [
                "地下街は停電時、姿勢を低くし壁を伝って歩く",
                "高層マンションは出火階と周辺階から優先避難する",
                "廊下が煙で充満していれば無理に出ず、室内で救助を待つ判断も重要",
                "階段が1つしかない建物は、避難ハシゴのあるバルコニーや退避区画へ移動する"
            ]
        ),
        TraineeGuideItem(
            title: "避難が困難な場合の対応",
            keypointText: "避難できない場合はドアの隙間を目張りして煙の侵入を防ぎ、窓から居場所を知らせて救助を待ちます。飛び降りは厳禁です。",
            supportingPoints: [
                "衣類やテープでドアの隙間に目張りをする",
                "窓から目立つものを振る、大声を出すなどで居場所を知らせる",
                "飛び降りは厳禁。後ろ向きに窓枠にぶら下がってから手を離すと落下距離を2〜3m短縮できる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "火災時は、タオルを必ず濡らしてから口や鼻に当てるべきである",
            correctAnswer: false,
            hint: "濡れタオルにはデメリットもあります",
            explanation: "濡れタオルは目詰まりして呼吸を妨げることがあるため、乾いたままでも即座に口・鼻に当てることが優先されます。",
            choiceExplanations: [
                true: "濡らすことにこだわると避難が遅れ、また目詰まりのリスクもあります。",
                false: "その通りです。乾いたタオルでも構わないので、すぐに口・鼻に当てて避難することが優先です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "ドアを開ける前に、ドアノブが熱いかどうかは手のひらで触って確認するとよい",
            correctAnswer: false,
            hint: "やけどのリスクが低い触り方があります",
            explanation: "ドアノブは手の甲でそっと触れて確認します。手のひらで触れると熱い場合に咄嗟に握り込んでしまう危険があるためです。",
            choiceExplanations: [
                true: "手のひらで触れると咄嗟に握り込んでしまう危険があるため、手の甲で確認するのが正しい方法です。",
                false: "その通りです。手の甲でそっと触れることで、熱ければ瞬時に手を離すことができます。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "高層マンションで火災が起きたら、居住者全員が一斉に避難するべきである",
            correctAnswer: false,
            hint: "「一斉」ではなく放送に従います",
            explanation: "高層マンションでは一斉避難はせず、放送の指示に従い出火階と周辺階から優先的に避難します。",
            choiceExplanations: [
                true: "一斉避難はかえって混乱や危険を招くことがあります。",
                false: "その通りです。放送の指示に従い、出火階と周辺階から優先的に避難することが基本です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "避難ができない場合、できるだけ早く助かるために飛び降りるべきである",
            correctAnswer: false,
            hint: "落下距離を短くする別の方法があります",
            explanation: "飛び降りは厳禁です。後ろ向きに窓枠やベランダにぶら下がってから手を離すことで落下距離を2〜3m短縮できます。",
            choiceExplanations: [
                true: "飛び降りは非常に危険で厳禁とされています。",
                false: "その通りです。飛び降りは厳禁で、ぶら下がってから手を離す方法で落下距離を減らすことができます。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FireEvacuationAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "fire-evac-slide-1",
            cards: [
                AmateurRecapCard(id: "fire-evac-card-1", kind: .corePrinciple, text: "早く逃げる・煙を吸わない・絶対に戻らないが火災避難の三原則"),
                AmateurRecapCard(id: "fire-evac-card-2", kind: .cautionReminder, text: "ドアノブが熱ければ開けずに待機し、無理に出ようとしない"),
                AmateurRecapCard(id: "fire-evac-card-3", kind: .thinkingPoint, text: "もし今、部屋の外で火事が起きていて出口がふさがれていたらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 避難の三原則(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "住宅火災で安全に逃げられる時間の目安は？",
            choices: ["10分程度", "3〜5分程度", "30分程度", "1時間程度"],
            correctIndex: 1,
            hint: "意外と短い時間です",
            explanation: "住宅火災で逃げられる時間は3〜5分程度と言われています。",
            choiceExplanations: [
                0: "実際にはそこまで長い時間は残されていません。",
                1: "3〜5分程度が住宅火災で逃げられる時間の目安です。",
                2: "実際にはそこまで長い時間は残されていません。",
                3: "実際にはそこまで長い時間は残されていません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("火災時は姿勢を低くし、"), .blank, .text("付近の空気を吸いながら避難する。")],
            correctAnswer: "床",
            choices: ["床", "天井", "窓", "壁"],
            explanation: "煙は上に溜まりやすいため、姿勢を低くし床付近の空気を吸いながら避難します。",
            hintText: "煙がたまりにくい高さを考えよう"
        )),

        // トピック2: 延焼を防ぐ・安全確認の行動
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "服に火がついたときの正しい消し方の合言葉は？",
            choices: ["ぴたっ・ばたっ・ごろごろん", "はしる・とぶ・さけぶ", "おす・はしる・もどる", "たたく・こする・ふく"],
            correctIndex: 0,
            hint: "止まる・倒れる・転がるの3動作です",
            explanation: "服に火がついたら「ぴたっ（止まる）・ばたっ（倒れる）・ごろごろん（転がる）」で消します。",
            choiceExplanations: [
                0: "止まる・倒れる・転がるの3動作で火を消す正しい方法です。",
                1: "動き回ると火が燃え広がる危険があります。",
                2: "これは避難行動の合言葉であり、消火の方法ではありません。",
                3: "叩いたりこすったりすると火が広がる危険があります。"
            ]
        )),

        // トピック3: 建物タイプ別の避難
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "高層マンションで火災が起きた際の正しい行動は？",
            choices: ["全員一斉に避難する", "放送の指示に従い出火階と周辺階から避難する", "エレベーターで急いで降りる", "窓を全部開けて待つ"],
            correctIndex: 1,
            hint: "「一斉」ではなく放送に従います",
            explanation: "高層マンションでは一斉避難はせず、放送の指示に従い出火階と周辺階から優先避難します。",
            choiceExplanations: [
                0: "一斉避難はかえって混乱や危険を招くことがあります。",
                1: "放送の指示に従い、出火階と周辺階から優先避難することが基本です。",
                2: "火災時のエレベーター使用は大変危険です。",
                3: "窓を開ける行動は状況によって延焼を助長する危険があります。"
            ]
        )),

        // トピック4: 避難が困難な場合の対応
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("避難できない場合、ドアの隙間に衣類やテープで"), .blank, .text("し、煙の侵入を防ぐ。")],
            correctAnswer: "目張り",
            choices: ["目張り", "封印", "消毒", "清掃"],
            explanation: "ドアの隙間に衣類やテープで目張りをし、煙の侵入を防いで救助を待ちます。",
            hintText: "隙間をふさぐ行為を表す言葉です"
        ))
    ]
}

enum FireEvacuationVeteranData {

    private static let evacuationSteps: [OrderableItem] = [
        OrderableItem(text: "火事だと気づいたらすぐに避難を始める"),
        OrderableItem(text: "姿勢を低くして煙を避けながら移動する"),
        OrderableItem(text: "階段を使って避難する"),
        OrderableItem(text: "荷物を取りに戻らずそのまま避難を続ける")
    ]

    private static let highRiseSteps: [OrderableItem] = [
        OrderableItem(text: "放送や指示を確認する"),
        OrderableItem(text: "廊下の煙の状況を確認する"),
        OrderableItem(text: "出火階と周辺階の住民が優先的に避難する"),
        OrderableItem(text: "煙が充満していれば室内に留まり救助を待つ")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .ordering(VeteranOrderingQuizItem(
            promptText: "火災発生時に取るべき避難行動を正しい順に並べてください",
            items: evacuationSteps,
            correctOrder: evacuationSteps.map(\.id),
            explanation: "気づいたらすぐに避難を始め、姿勢を低くして煙を避けながら階段を使い、荷物を取りに戻らないことが基本です。",
            hintText: "「気づく→低くする→階段→戻らない」の流れです"
        )),

        // トピック2
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "火災時、部屋を出る際に行うべき安全確認として正しいものをすべて選んでください",
            choices: ["ドアや窓を閉める", "ドアノブを手の甲で確認する", "エレベーターを呼ぶ", "窓を全開にする"],
            correctIndices: [0, 1],
            explanation: "ドアや窓を閉めることと、ドアノブを手の甲で確認することが正しい安全確認です。エレベーター使用や窓の全開は危険です。",
            hintText: "「延焼を防ぐ」「安全に確認する」行動を選ぼう"
        )),

        // トピック3
        .ordering(VeteranOrderingQuizItem(
            promptText: "高層マンションで出火した際の避難行動を正しい順に並べてください",
            items: highRiseSteps,
            correctOrder: highRiseSteps.map(\.id),
            explanation: "放送の指示を確認し、廊下の煙の状況を見て出火階と周辺階から優先避難、煙が充満していれば室内で救助を待つという順序です。",
            hintText: "「確認する→見る→避難する→留まる判断」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "地下街で停電が発生した際の正しい行動をすべて選んでください",
            choices: ["姿勢を低くする", "壁を伝って歩く", "走って出口を探す", "非常照明を待たず動き回る"],
            correctIndices: [0, 1],
            explanation: "停電時は姿勢を低くし壁を伝って歩くことが基本です。走ったり非常照明を待たず動き回るのは転倒や混乱の危険があります。",
            hintText: "「落ち着いて」「慎重に」動く行動を選ぼう"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "避難が困難な場合に取るべき行動として正しいものをすべて選んでください",
            choices: ["ドアの隙間を目張りする", "窓から居場所を知らせる", "すぐに飛び降りる", "大声で助けを求める"],
            correctIndices: [0, 1, 3],
            explanation: "ドアの目張り、窓からの合図、大声での呼びかけが正しい対応です。飛び降りは厳禁です。",
            hintText: "「厳禁」とされている行動に注意しよう"
        ))
    ]
}


// MARK: - FireExtinguisherData.swift (② 消火器・消火栓の使い方)
enum FireExtinguisherTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "消火器の種類と選び方",
            keypointText: "消火器には粉末・強化液・二酸化炭素などの種類があり、火災の種類に応じて選びます。",
            supportingPoints: [
                "粉末(ABC)消火器は普通火災・油火災・電気火災すべてに対応するが、木材の深部火災は再燃しやすい",
                "強化液(中性)消火器は油火災に強く、冷却効果が高いため再燃しにくい",
                "二酸化炭素消火器は電気火災・精密機器に最適だが、密閉空間では窒息リスクに注意"
            ]
        ),
        TraineeGuideItem(
            title: "消火器の使い方「ピノキオ」",
            keypointText: "消火器は「ピ・ノ・キ・オ」の順で使います。安全ピンを抜き、ノズルを火元に向け、3〜5m離れてレバーを握ります。",
            supportingPoints: [
                "まず「火事だ！」と叫び、119番通報を依頼する",
                "自分の背後に逃げ道を確保してから消火する",
                "放射時間は15〜20秒程度。天井に火が届いたら消火をあきらめて避難する"
            ]
        ),
        TraineeGuideItem(
            title: "消火器の維持管理",
            keypointText: "消火器の使用期限は業務用がおおむね10年、住宅用がおおむね5年です。定期的な点検が必要です。",
            supportingPoints: [
                "蓄圧式は圧力計の針が緑色(0.7〜0.98MPa)であれば正常",
                "玄関やキッチンなど見やすい場所に、湿気・直射日光・転倒を避けて設置",
                "期限切れは不燃ゴミに出せず、専用の窓口に依頼する"
            ]
        ),
        TraineeGuideItem(
            title: "屋内消火栓の種類と使い方",
            keypointText: "1号消火栓は原則2人以上、2号・易操作性1号消火栓は1人でも操作可能です。水を使うため電気火災・油火災には使用できません。",
            supportingPoints: [
                "1号消火栓は起動ボタンを押し、ホースを全部引き出してからバルブを開ける",
                "2号消火栓はドラム式で、バルブを開けてノズルのコックをひねって放水する",
                "反動が強いので両手でノズルを持ち足を踏ん張る"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "粉末(ABC)消火器で消した木材火災は、再燃しにくいという特徴がある",
            correctAnswer: false,
            hint: "深部まで熱が残っていることがあります",
            explanation: "粉末消火器は窒息効果で消すため、木材の深部火災は再燃しやすいという特徴があります。",
            choiceExplanations: [
                true: "粉末消火器は窒息効果で消すため、深部の熱までは消せず再燃しやすい特徴があります。",
                false: "その通りです。木材の深部火災は再燃しやすいため注意が必要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "消火器で消火する際、天井まで火が届いていても消火を続けるべきである",
            correctAnswer: false,
            hint: "消火器で対応できる限界があります",
            explanation: "天井に火が届いたら消火をあきらめて避難することが基本です。それ以上は消火器での対応が困難になります。",
            choiceExplanations: [
                true: "天井まで火が達した場合、消火器での対応は困難で危険です。",
                false: "その通りです。天井に火が届いたら消火をあきらめ、すぐに避難してください。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "使用期限が切れた消火器は、不燃ゴミとして処分してよい",
            correctAnswer: false,
            hint: "専用の処分ルートがあります",
            explanation: "期限切れの消火器は不燃ゴミに出せず、「消火器リサイクル推進センター」等の特定窓口に依頼する必要があります。",
            choiceExplanations: [
                true: "消火器は不燃ゴミとして出すことができず、専用の窓口への依頼が必要です。",
                false: "その通りです。専用の窓口に依頼して処分する必要があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "屋内消火栓は、油火災や電気火災にも使用できる",
            correctAnswer: false,
            hint: "水を使う消火設備であることを思い出しましょう",
            explanation: "消火栓は水を使うため、電気火災・油火災には使用できません。",
            choiceExplanations: [
                true: "水を使う消火栓は、油火災や電気火災には使用できません。",
                false: "その通りです。屋内消火栓は水を使うため、油火災・電気火災には不向きです。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FireExtinguisherAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "fire-ext-slide-1",
            cards: [
                AmateurRecapCard(id: "fire-ext-card-1", kind: .corePrinciple, text: "消火器は「ピ・ノ・キ・オ」の順で使う。安全ピンを抜き、ノズルを火元に向け、3〜5m離れてレバーを握る"),
                AmateurRecapCard(id: "fire-ext-card-2", kind: .cautionReminder, text: "天井に火が届いたら消火をあきらめてすぐに避難する"),
                AmateurRecapCard(id: "fire-ext-card-3", kind: .thinkingPoint, text: "もし今、目の前で小さな火が上がったら、どの種類の消火器を選ぶ？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 消火器の種類と選び方
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "電気火災・精密機器に最適な消火器は？",
            choices: ["粉末(ABC)消火器", "強化液消火器", "二酸化炭素消火器", "エアゾール式簡易消火具"],
            correctIndex: 2,
            hint: "汚損が残らないタイプです",
            explanation: "二酸化炭素消火器は電気火災・精密機器に最適で、汚損が残りません。",
            choiceExplanations: [
                0: "粉末消火器は使用後の粉が広範囲に飛散し、精密機器には不向きです。",
                1: "強化液消火器は主に油火災に強いタイプです。",
                2: "汚損が残らないため、電気火災・精密機器に最適です。",
                3: "エアゾール式は消火能力が限定的です。"
            ]
        )),

        // トピック2: 消火器の使い方「ピノキオ」(2問)
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("消火器の使い方の合言葉は「ピ・ノ・"), .blank, .text("・オ」である。")],
            correctAnswer: "キ",
            choices: ["キ", "ト", "カ", "レ"],
            explanation: "ピ=安全ピンを引き抜く、ノ=ノズルを向ける、キ=火元から離れる、オ=レバーを握る、が合言葉です。",
            hintText: "「離れる」という行動を表す音です"
        )),
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "消火器を使う際、火元からどのくらい離れるべき？",
            choices: ["1m", "3〜5m", "10m", "20m"],
            correctIndex: 1,
            hint: "近すぎても遠すぎてもいけません",
            explanation: "「キ」=火元から3〜5m離れることが消火器使用の基本です。",
            choiceExplanations: [
                0: "近すぎると危険です。",
                1: "3〜5m離れることが適切な距離です。",
                2: "遠すぎると放射が届かないことがあります。",
                3: "遠すぎると放射が届かないことがあります。"
            ]
        )),

        // トピック3: 消火器の維持管理
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "住宅用消火器の使用期限の目安は？",
            choices: ["1年", "3年", "5年", "10年"],
            correctIndex: 2,
            hint: "業務用とは期限が異なります",
            explanation: "住宅用消火器の使用期限はおおむね5年です(業務用はおおむね10年)。",
            choiceExplanations: [
                0: "5年より短い期間です。",
                1: "5年より短い期間です。",
                2: "住宅用消火器の使用期限はおおむね5年です。",
                3: "10年は業務用消火器の目安です。"
            ]
        )),

        // トピック4: 屋内消火栓の種類と使い方
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("屋内消火栓は"), .blank, .text("を使うため、電気火災・油火災には使用できない。")],
            correctAnswer: "水",
            choices: ["水", "泡", "粉末", "ガス"],
            explanation: "屋内消火栓は水を使う設備のため、電気火災・油火災には使用できません。",
            hintText: "水蒸気爆発や感電のリスクを考えよう"
        ))
    ]
}

enum FireExtinguisherVeteranData {

    private static let usageSteps: [OrderableItem] = [
        OrderableItem(text: "「火事だ！」と叫び通報を依頼する"),
        OrderableItem(text: "安全ピンを引き抜く"),
        OrderableItem(text: "ノズルを火元に向け3〜5m離れる"),
        OrderableItem(text: "レバーを握り放射する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "油火災に有効な消火器として正しいものをすべて選んでください",
            choices: ["強化液消火器", "粉末(ABC)消火器", "二酸化炭素消火器", "エアゾール式簡易消火具"],
            correctIndices: [0, 1],
            explanation: "強化液消火器は油火災に強く再燃しにくく、粉末(ABC)消火器も油火災に対応します。二酸化炭素消火器は主に電気火災向けです。",
            hintText: "「油火災に対応」と明記されているタイプを選ぼう"
        )),

        // トピック2
        .ordering(VeteranOrderingQuizItem(
            promptText: "消火器を使った消火の正しい手順を並べてください",
            items: usageSteps,
            correctOrder: usageSteps.map(\.id),
            explanation: "「火事だ！」と叫び通報を依頼した後、安全ピンを抜き、ノズルを向けて離れ、レバーを握って放射するのが「ピノキオ」の手順です。",
            hintText: "「ピ・ノ・キ・オ」の順序を思い出そう"
        )),

        // トピック3
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "消火器の維持管理として正しいものをすべて選んでください",
            choices: ["圧力計の針が緑色か確認する", "直射日光の当たる場所に設置する", "期限切れは専用窓口に依頼する", "湿気を避けて設置する"],
            correctIndices: [0, 2, 3],
            explanation: "圧力計の確認、専用窓口への処分依頼、湿気を避けた設置が正しい管理です。直射日光が当たる場所への設置は避けるべきです。",
            hintText: "「避けるべき設置環境」に注意しよう"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "1号消火栓の操作として正しいものをすべて選んでください",
            choices: ["原則2人以上で操作する", "起動ボタンを押す", "ホースを全部引き出す", "1人操作を基本とする"],
            correctIndices: [0, 1, 2],
            explanation: "1号消火栓は放水量が多く重いため、原則2人以上で操作し、起動ボタンを押してホースを全部引き出してから放水します。",
            hintText: "「重く太いホース」であることを思い出そう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "屋内消火栓の使用について正しいものをすべて選んでください",
            choices: ["電気火災に使用できる", "反動が強いので両手で持つ", "足を踏ん張って構える", "油火災に使用できる"],
            correctIndices: [1, 2],
            explanation: "消火栓は反動が強いため両手で持ち足を踏ん張って構えます。水を使うため電気火災・油火災には使用できません。",
            hintText: "「水を使う」ことによる制約を考えよう"
        ))
    ]
}


// MARK: - FireCookingOilData.swift (③ 台所・油火災への対応)
enum FireCookingOilTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "油火災の危険性",
            keypointText: "天ぷら油は約360〜380℃に達すると自然発火します。家庭用コンロでは20〜30分程度で発火点に達することがあります。",
            supportingPoints: [
                "油の量が少ないほど短時間で発火点に達する",
                "揚げ焼きなど少量調理は特に危険",
                "IHコンロでも油が高温になれば発火する"
            ]
        ),
        TraineeGuideItem(
            title: "油火災の消火手順",
            keypointText: "まずコンロの火を止め、強化液消火器がなければ濡れタオルや鍋の蓋で覆い、空気を遮断します。水は絶対にかけません。",
            supportingPoints: [
                "まず火を止める(IHは電源オフ)→大声で知らせる→119番通報",
                "強化液消火器は4〜5m離れた場所から放射し、徐々に近づく",
                "消えたように見えても油が冷めるまで蓋やタオルは絶対に取らない",
                "水をかけると水蒸気爆発が起き、燃える油が飛び散るため厳禁"
            ]
        ),
        TraineeGuideItem(
            title: "油火災の予防策",
            keypointText: "調理中はその場を離れず、適正な油量を守ることが油火災の予防につながります。",
            supportingPoints: [
                "電話や来客時も必ず火を消してから離れる",
                "Siセンサー等の過熱防止装置は、油が少なすぎたり鍋底が変形していると正しく作動しないことがある",
                "排気フード・ダクトの油脂汚れは定期的に清掃する"
            ]
        ),
        TraineeGuideItem(
            title: "見落としがちなリスク",
            keypointText: "油が染み込んだ布や紙は自然発火することがあり、油がついた衣類は乾燥機に入れてはいけません。",
            supportingPoints: [
                "天ぷら油や美容オイルが染み込んだ布・紙は酸化熱で自然発火することがある",
                "捨てる際は水に十分浸してから処分する",
                "台所に強化液タイプの消火器を1本常備しておく"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "油の量が多いほど、短時間で発火点に達し危険である",
            correctAnswer: false,
            hint: "少量調理の方が危険なケースがあります",
            explanation: "油の量が少ないほど短時間で発火点に達するため、揚げ焼きなど少量調理はとくに危険です。",
            choiceExplanations: [
                true: "実際には油の量が少ないほど短時間で発火点に達しやすくなります。",
                false: "その通りです。少量調理の方が急速に温度が上がりやすく危険です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "燃えている油の火を消すには、大量の水をかけるのが効果的である",
            correctAnswer: false,
            hint: "水蒸気爆発という現象があります",
            explanation: "水をかけると一瞬で水蒸気となり約1,700倍に膨張し、燃える油が飛び散る水蒸気爆発が起きるため絶対厳禁です。",
            choiceExplanations: [
                true: "水をかけると水蒸気爆発が起き、燃える油が飛び散る大変危険な行為です。",
                false: "その通りです。水をかけるのは絶対厳禁で、蓋やタオルで空気を遮断するのが正しい方法です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "Siセンサー等の過熱防止装置があれば、鍋底が変形していても必ず正常に作動する",
            correctAnswer: false,
            hint: "装置にも作動条件があります",
            explanation: "過熱防止装置は油が少なすぎたり鍋底が変形していると正しく作動しないことがあります。",
            choiceExplanations: [
                true: "鍋底の変形などがあると、装置が正しく作動しないことがあります。",
                false: "その通りです。装置に頼りきらず、調理中はその場を離れないことが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "油がついた衣類は、洗濯すれば乾燥機に入れても問題ない",
            correctAnswer: false,
            hint: "洗濯だけでは落ちきらない油分があります",
            explanation: "洗濯しても油分が残ることがあるため、油がついた衣類は乾燥機に入れてはいけません。",
            choiceExplanations: [
                true: "洗濯しても油分が完全に落ちないことがあり、乾燥機の熱で自然発火する危険があります。",
                false: "その通りです。油がついた衣類を乾燥機に入れるのは危険です。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FireCookingOilAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "fire-oil-slide-1",
            cards: [
                AmateurRecapCard(id: "fire-oil-card-1", kind: .corePrinciple, text: "油火災は天ぷら油が約360〜380℃で自然発火することを理解し、水は絶対にかけない"),
                AmateurRecapCard(id: "fire-oil-card-2", kind: .cautionReminder, text: "消えたように見えても、油が冷めるまで蓋やタオルは取らない"),
                AmateurRecapCard(id: "fire-oil-card-3", kind: .thinkingPoint, text: "もし今、キッチンの鍋から火が上がったらまず何をする？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 油火災の危険性
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "天ぷら油が自然発火する温度の目安は？",
            choices: ["100℃前後", "200℃前後", "360〜380℃", "500℃以上"],
            correctIndex: 2,
            hint: "コンロで20〜30分ほど加熱すると達する温度です",
            explanation: "天ぷら油は約360〜380℃に達すると自然発火します。",
            choiceExplanations: [
                0: "この温度ではまだ発火点に達していません。",
                1: "この温度ではまだ発火点に達していません。",
                2: "約360〜380℃が天ぷら油の発火点の目安です。",
                3: "発火点はこれより低い温度です。"
            ]
        )),

        // トピック2: 油火災の消火手順(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "燃えている油に絶対にしてはいけないことは？",
            choices: ["コンロの火を止める", "119番通報する", "水をかける", "鍋の蓋で覆う"],
            correctIndex: 2,
            hint: "水蒸気爆発が起きる行為です",
            explanation: "水をかけると水蒸気爆発が起き、燃える油が飛び散るため絶対厳禁です。",
            choiceExplanations: [
                0: "コンロの火を止めることは正しい初動対応です。",
                1: "119番通報は必要な対応です。",
                2: "水をかけると水蒸気爆発が起き、油が飛び散る大変危険な行為です。",
                3: "鍋の蓋で覆い空気を遮断するのは正しい消火方法です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("消火器がない場合は、固く絞った濡れタオルや鍋の"), .blank, .text("で隙間なく覆う。")],
            correctAnswer: "蓋",
            choices: ["蓋", "布巾", "皿", "スポンジ"],
            explanation: "消火器がない場合は、固く絞った濡れタオルや鍋の蓋で手前から隙間なく覆い、空気を遮断します。",
            hintText: "鍋に付いているものを思い出そう"
        )),

        // トピック3: 油火災の予防策
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "油火災の予防策として正しいものは？",
            choices: ["調理中に電話に出るために離れる", "適正な油量を守る", "排気フードの掃除はしなくてよい", "過熱防止装置があれば目を離してよい"],
            correctIndex: 1,
            hint: "「量」に注目しよう",
            explanation: "適正な油量を守ることが油火災の予防につながります。少量調理は温度が急上昇しやすく危険です。",
            choiceExplanations: [
                0: "調理中はその場を絶対に離れないことが原則です。",
                1: "適正な油量を守ることで急激な温度上昇を防げます。",
                2: "排気フード・ダクトの油脂汚れは延焼の原因になるため定期的な清掃が必要です。",
                3: "過熱防止装置は正しく作動しないこともあるため、目を離すべきではありません。"
            ]
        )),

        // トピック4: 見落としがちなリスク
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("油が染み込んだ布は"), .blank, .text("熱で自然発火することがあるため、水に浸してから捨てる。")],
            correctAnswer: "酸化",
            choices: ["酸化", "摩擦", "発酵", "放射"],
            explanation: "天ぷら油や美容オイルが染み込んだ布・紙は酸化熱で自然発火することがあるため、水に十分浸してから処分します。",
            hintText: "油が空気に触れて起こる化学反応です"
        ))
    ]
}

enum FireCookingOilVeteranData {

    private static let extinguishSteps: [OrderableItem] = [
        OrderableItem(text: "コンロの火を止める(IHは電源オフ)"),
        OrderableItem(text: "大声で知らせる"),
        OrderableItem(text: "119番通報する"),
        OrderableItem(text: "濡れタオルや鍋の蓋で覆う")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "油火災の危険性について正しいものをすべて選んでください",
            choices: ["油の量が少ないほど発火点に早く達する", "IHコンロでは油は発火しない", "家庭用コンロで20〜30分程度で発火点に達することがある", "少量調理は特に危険"],
            correctIndices: [0, 2, 3],
            explanation: "油の量が少ないほど早く発火点に達し、家庭用コンロでは20〜30分程度で発火点に達することがあります。IHコンロでも油が高温になれば発火します。",
            hintText: "「IHでも発火する」という記述に注意しよう"
        )),

        // トピック2
        .ordering(VeteranOrderingQuizItem(
            promptText: "油火災が発生した際の正しい消火手順を並べてください",
            items: extinguishSteps,
            correctOrder: extinguishSteps.map(\.id),
            explanation: "コンロの火を止め、大声で知らせて119番通報し、濡れタオルや鍋の蓋で覆う、という順序が基本です。",
            hintText: "「止める→知らせる→通報する→覆う」の流れです"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "油火災の消火について正しいものをすべて選んでください",
            choices: ["水をかけて消す", "強化液消火器を使う", "冷めるまで蓋を取らない", "消えたらすぐ蓋を取る"],
            correctIndices: [1, 2],
            explanation: "強化液消火器の使用と、冷めるまで蓋を取らないことが正しい対応です。水をかけることや、消えたように見えてすぐ蓋を取ることは再燃・爆発の危険があります。",
            hintText: "「再燃」を防ぐための行動を選ぼう"
        )),

        // トピック3
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "油火災の予防策として正しいものをすべて選んでください",
            choices: ["調理中はその場を離れない", "適正な油量を守る", "排気フードを定期的に清掃する", "過熱防止装置があれば油量は気にしなくてよい"],
            correctIndices: [0, 1, 2],
            explanation: "調理中に離れないこと、適正な油量、排気フードの清掃が正しい予防策です。過熱防止装置に頼りきるのは危険です。",
            hintText: "「装置に頼りきらない」ことがポイントです"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "見落としがちな油のリスクとして正しいものをすべて選んでください",
            choices: ["油が染み込んだ布は自然発火することがある", "油がついた衣類は乾燥機に入れてよい", "布は水に浸してから捨てる", "美容オイルも自然発火のリスクがある"],
            correctIndices: [0, 2, 3],
            explanation: "油が染み込んだ布や美容オイルも酸化熱で自然発火することがあり、捨てる際は水に浸します。油がついた衣類を乾燥機に入れるのは危険です。",
            hintText: "「乾燥機」の扱いに注意しよう"
        ))
    ]
}


// MARK: - FireElectricalData.swift (④ 電気火災への対応)
enum FireElectricalTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "電気火災の主な原因",
            keypointText: "トラッキング現象、たこ足配線、コードの損傷、リチウムイオン電池の熱暴走が電気火災の主な原因です。",
            supportingPoints: [
                "トラッキング現象はプラグの隙間のホコリと湿気が原因で、スイッチOFFでも発生する",
                "延長コードの定格容量(一般に1,500W)を超える接続は過熱発火につながる",
                "コードが家具の下敷きになると内部が半断線し異常発熱することがある"
            ]
        ),
        TraineeGuideItem(
            title: "災害時特有の「通電火災」",
            keypointText: "停電復旧時、転倒した発熱器具のそばに可燃物があると再作動して火災になることがあります。これを通電火災といいます。",
            supportingPoints: [
                "地震で損傷した屋内配線がショートして発火することもある",
                "浸水で濡れた家電がショートして発火することもある",
                "避難前にブレーカーを落とすことが通電火災の予防になる"
            ]
        ),
        TraineeGuideItem(
            title: "電気火災の予防法",
            keypointText: "たこ足配線を避け、コードやコンセントを定期的に点検・交換することが電気火災の予防になります。",
            supportingPoints: [
                "テーブルタップ・延長コードの交換目安は3〜5年、コンセント・スイッチは10年",
                "コードは束ねたまま使わず、家具の下敷きにしない",
                "消費電力の大きい家電は壁のコンセントに直接つなぐ"
            ]
        ),
        TraineeGuideItem(
            title: "電気火災の消火手順",
            keypointText: "可能であればプラグを抜くかブレーカーを落としてから、青色マーク(C火災用)の消火器で消火します。通電中に水をかけるのは厳禁です。",
            supportingPoints: [
                "消火剤は青色の丸マーク(C火災用)のある消火器を使用する",
                "精密機器やサーバー室には不導電性の二酸化炭素消火器が適する",
                "通電中の電気設備に水をかけると感電の危険がある"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "トラッキング現象は、コンセントのスイッチをOFFにしていれば発生しない",
            correctAnswer: false,
            hint: "ホコリと湿気が原因の現象です",
            explanation: "トラッキング現象はプラグの隙間にたまったホコリと湿気による火花放電で、スイッチOFFの状態でも発生します。",
            choiceExplanations: [
                true: "スイッチをOFFにしていても、プラグの隙間の状態次第で発生することがあります。",
                false: "その通りです。スイッチOFFでも発生するため、こまめな掃除が予防になります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "通電火災は、停電が復旧した際に発熱器具が再作動することで起きることがある",
            correctAnswer: true,
            hint: "「再作動」がキーワードです",
            explanation: "転倒した電気ストーブなど発熱器具のそばに可燃物があると、停電復旧時に再作動して出火する通電火災が起きることがあります。",
            choiceExplanations: [
                true: "その通りです。避難前にブレーカーを落としておくことが通電火災の予防になります。",
                false: "実際には停電復旧時の再作動によって通電火災が発生することがあります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "延長コードは、劣化していなければ何年でも使い続けてよい",
            correctAnswer: false,
            hint: "見た目に問題がなくても交換の目安があります",
            explanation: "テーブルタップ・延長コードの交換目安は3〜5年とされており、定期的な交換が推奨されます。",
            choiceExplanations: [
                true: "見た目に問題がなくても、内部劣化が進んでいる可能性があります。",
                false: "その通りです。3〜5年を目安に交換することが推奨されています。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "通電中の電気設備の火災に、水をかけて消火してよい",
            correctAnswer: false,
            hint: "感電の危険を考えましょう",
            explanation: "通電中に水をかけると感電の危険があるため厳禁です。まずプラグを抜くかブレーカーを落としてから対応します。",
            choiceExplanations: [
                true: "通電中に水をかけると感電する危険があり、大変危険な行為です。",
                false: "その通りです。まずプラグを抜くかブレーカーを落としてから消火にあたります。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum FireElectricalAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "fire-elec-slide-1",
            cards: [
                AmateurRecapCard(id: "fire-elec-card-1", kind: .corePrinciple, text: "電気火災の主な原因はトラッキング現象・たこ足配線・コード損傷・電池の熱暴走"),
                AmateurRecapCard(id: "fire-elec-card-2", kind: .cautionReminder, text: "通電中の電気設備に水をかけるのは感電の危険があるため厳禁"),
                AmateurRecapCard(id: "fire-elec-card-3", kind: .thinkingPoint, text: "もし今、停電から復旧した直後にコンセント付近から煙が出たらどう行動する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 電気火災の主な原因(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "プラグの隙間にホコリと湿気がたまり発火する現象は？",
            choices: ["トラッキング現象", "ショート現象", "漏電現象", "過負荷現象"],
            correctIndex: 0,
            hint: "「トラック」とは異なる意味の言葉です",
            explanation: "プラグの隙間にたまったホコリと湿気が火花放電を繰り返して発火する現象をトラッキング現象といいます。",
            choiceExplanations: [
                0: "ホコリと湿気による火花放電がトラッキング現象です。",
                1: "ショートは配線の異常接触による現象で、原因が異なります。",
                2: "漏電は電気が本来の経路以外に流れる現象です。",
                3: "過負荷は容量を超えた電流が流れる現象です。"
            ]
        )),
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "延長コードの一般的な定格容量の目安は？",
            choices: ["500W", "1,500W", "3,000W", "5,000W"],
            correctIndex: 1,
            hint: "これを超えると過熱発火につながります",
            explanation: "延長コードの定格容量は一般に1,500Wとされ、これを超えて機器を接続すると過熱発火の危険があります。",
            choiceExplanations: [
                0: "実際の目安より小さい数値です。",
                1: "一般的な延長コードの定格容量の目安です。",
                2: "実際の目安より大きい数値です。",
                3: "実際の目安より大きい数値です。"
            ]
        )),

        // トピック2: 通電火災
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("停電復旧時に発熱器具が再作動して起きる火災を"), .blank, .text("火災という。")],
            correctAnswer: "通電",
            choices: ["通電", "漏電", "感電", "放電"],
            explanation: "停電が復旧した際に発熱器具が再作動して起きる火災を通電火災といいます。",
            hintText: "電気が「通る」ことがきっかけの火災です"
        )),

        // トピック3: 電気火災の予防法
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "テーブルタップ・延長コードの交換目安は？",
            choices: ["1年", "3〜5年", "10年", "20年"],
            correctIndex: 1,
            hint: "コンセント・スイッチより短い周期です",
            explanation: "テーブルタップ・延長コードの交換目安は3〜5年、コンセント・スイッチは10年です。",
            choiceExplanations: [
                0: "実際の目安より短い期間です。",
                1: "3〜5年がテーブルタップ・延長コードの交換目安です。",
                2: "10年はコンセント・スイッチの交換目安です。",
                3: "実際の目安より長い期間です。"
            ]
        )),

        // トピック4: 電気火災の消火手順
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "電気火災に使用する消火器のマークの色は？",
            choices: ["赤色", "黄色", "青色", "緑色"],
            correctIndex: 2,
            hint: "C火災用のマークです",
            explanation: "消火剤は青色の丸マーク(C火災用)のある消火器を使用します。",
            choiceExplanations: [
                0: "電気火災用のマークではありません。",
                1: "電気火災用のマークではありません。",
                2: "青色の丸マークがC火災(電気火災)用の目印です。",
                3: "電気火災用のマークではありません。"
            ]
        ))
    ]
}

enum FireElectricalVeteranData {

    private static let preventionSteps: [OrderableItem] = [
        OrderableItem(text: "コンセント周りのホコリを掃除する"),
        OrderableItem(text: "コードが家具の下敷きになっていないか確認する"),
        OrderableItem(text: "延長コードの使用年数を確認する"),
        OrderableItem(text: "消費電力の大きい家電は壁のコンセントに直接つなぐ")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "電気火災の主な原因として正しいものをすべて選んでください",
            choices: ["トラッキング現象", "たこ足配線", "天ぷら油の過熱", "リチウムイオン電池の熱暴走"],
            correctIndices: [0, 1, 3],
            explanation: "トラッキング現象、たこ足配線、リチウムイオン電池の熱暴走が電気火災の主な原因です。天ぷら油の過熱は油火災の原因です。",
            hintText: "「電気」に直接関係する原因を選ぼう"
        )),

        // トピック2
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "通電火災について正しいものをすべて選んでください",
            choices: ["停電復旧時に発熱器具が再作動して起きることがある", "地震による配線損傷が原因になることがある", "浸水した家電は関係ない", "避難前のブレーカー遮断が予防になる"],
            correctIndices: [0, 1, 3],
            explanation: "発熱器具の再作動、地震による配線損傷、浸水した家電のショートが通電火災の原因になり得ます。避難前のブレーカー遮断が予防になります。",
            hintText: "「浸水」も原因の一つであることに注意しよう"
        )),

        // トピック3
        .ordering(VeteranOrderingQuizItem(
            promptText: "電気火災を予防するための日頃の対策の一例を順に並べてください",
            items: preventionSteps,
            correctOrder: preventionSteps.map(\.id),
            explanation: "コンセント周りの清掃、コードの点検、延長コードの使用年数確認、消費電力の大きい家電の直接接続が日頃の予防策として重要です。",
            hintText: "「清掃→点検→年数確認→適切な接続」の流れで考えよう"
        )),

        // トピック4
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "電気火災の消火手順として正しいものをすべて選んでください",
            choices: ["可能であればプラグを抜く", "ブレーカーを落とす", "青色マークの消火器を使う", "通電中でも水をかける"],
            correctIndices: [0, 1, 2],
            explanation: "プラグを抜くかブレーカーを落としてから、青色マーク(C火災用)の消火器で消火します。通電中に水をかけるのは感電の危険があり厳禁です。",
            hintText: "「感電」のリスクを避ける行動を選ぼう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "精密機器やサーバー室の電気火災に適した対応をすべて選んでください",
            choices: ["二酸化炭素消火器を使う", "粉末消火器で汚損させる", "水をかけて消す", "不導電性の消火剤を使う"],
            correctIndices: [0, 3],
            explanation: "精密機器やサーバー室には、汚損せず不導電性の二酸化炭素消火器が適しています。粉末消火器による汚損や水の使用は避けるべきです。",
            hintText: "「汚損しない」「不導電性」がキーワードです"
        ))
    ]
}
