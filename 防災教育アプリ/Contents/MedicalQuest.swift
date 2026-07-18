//
//  MedicalQuest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - FirstAidRescueSection.swift
enum FirstAidRescueSection: String, CaseIterable, Identifiable {
    case cpr            // ① 心肺蘇生法について
    case woundsAndCare  // ② けが・出血・打撲
    case entrapment     // ③ 挟まれた・閉じ込められた人の救助
    case carrying       // ④ 人の運び出す方法

    var id: String { rawValue }

    var label: String {
        switch self {
        case .cpr:           return "心肺蘇生法"
        case .woundsAndCare: return "けが・出血・打撲"
        case .entrapment:    return "挟まれた人の救助"
        case .carrying:      return "運び出す方法"
        }
    }

    var image: String {
        switch self {
        case .cpr:           return "heart.fill"
        case .woundsAndCare: return "bandage.fill"
        case .entrapment:    return "person.crop.rectangle.badge.exclamationmark"
        case .carrying:      return "figure.walk.motion"
        }
    }

    var questContent: QuestContentProvidable {
        switch self {
        case .cpr:           return CPRSectionContent()
        case .woundsAndCare: return WoundsAndCareSectionContent()
        case .entrapment:    return EntrapmentSectionContent()
        case .carrying:      return CarryingSectionContent()
        }
    }
}

// MARK: - セクション別 QuestContentProvidable 実装
struct CPRSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { CPRTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { CPRAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { CPRAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { CPRVeteranData.quizItems }
}

struct WoundsAndCareSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { WoundsAndCareTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { WoundsAndCareAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { WoundsAndCareAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { WoundsAndCareVeteranData.quizItems }
}

struct EntrapmentSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { EntrapmentTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { EntrapmentAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { EntrapmentAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { EntrapmentVeteranData.quizItems }
}

struct CarryingSectionContent: QuestContentProvidable {
    var traineeSteps: [TraineeQuestStep] { CarryingTraineeData.steps }
    var amateurRecapSlides: [RecapSlide] { CarryingAmateurData.recapSlides }
    var amateurQuizItems: [AmateurQuizQuestion] { CarryingAmateurData.quizItems }
    var veteranQuizItems: [VeteranQuizQuestion] { CarryingVeteranData.quizItems }
}


// MARK: =========================================================
// MARK: ① 心肺蘇生法について
// MARK: =========================================================

enum CPRTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "反応確認と119番通報",
            keypointText: "周囲の安全を確認してから、肩を叩き大声で呼びかけます。反応がなければ心停止の可能性を考えて行動します。",
            supportingPoints: [
                "反応がない・判断に迷う場合も心停止の可能性を考えて行動する",
                "協力者には「あなたは119番」「あなたはAEDを」と具体的に役割を指示する",
                "誰もいない場合はまず自分で119番通報する"
            ]
        ),
        TraineeGuideItem(
            title: "呼吸確認と胸骨圧迫",
            keypointText: "胸と腹の動きを10秒以内で観察し、呼吸がなければ直ちに胸骨圧迫を開始します。",
            supportingPoints: [
                "しゃくりあげるような「死戦期呼吸」は普段通りの呼吸ではない",
                "胸の真ん中を、1分間に100〜120回のテンポで約5cm沈むまで圧迫する",
                "圧迫のたびに胸が元の高さに戻るまでしっかり手を緩める(手は離さない)"
            ]
        ),
        TraineeGuideItem(
            title: "人工呼吸とAEDの使用",
            keypointText: "訓練を受けていない場合は胸骨圧迫のみでよく、AEDが届いたら音声メッセージに従います。",
            supportingPoints: [
                "パッドは胸の右上と左脇の下に貼る",
                "体が濡れていたら拭き取り、貼り薬があれば剥がして薬剤を拭き取る",
                "ショックボタンを押す際は「離れて！」と周囲に確認する",
                "ショック後は直ちに胸骨圧迫を再開する"
            ]
        ),
        TraineeGuideItem(
            title: "乳児・小児への対応",
            keypointText: "乳児は2本の指で、小児は片手または両手で、胸の厚みの約1/3沈む深さまで圧迫します。",
            supportingPoints: [
                "乳児(1歳未満)は2本の指で胸骨圧迫を行う",
                "小児(1歳以上)は片手または両手で胸骨圧迫を行う",
                "子どもの心停止は呼吸障害が原因のことが多く、可能な限り人工呼吸を組み合わせる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "倒れている人を発見した際、反応があるか迷う場合は何もせず様子を見るべきである",
            correctAnswer: false,
            hint: "迷った場合こそ行動が必要です",
            explanation: "反応がない・判断に迷う場合も心停止の可能性を考えて行動することが基本です。",
            choiceExplanations: [
                true: "様子を見ている間に対応が遅れると、救命の可能性が下がってしまいます。",
                false: "その通りです。迷う場合も心停止の可能性を考えて行動を開始します。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "「死戦期呼吸」は、普段通りの正常な呼吸として扱ってよい",
            correctAnswer: false,
            hint: "しゃくりあげるような呼吸です",
            explanation: "しゃくりあげるような「死戦期呼吸」は普段通りの呼吸ではなく、胸骨圧迫が必要な状態です。",
            choiceExplanations: [
                true: "死戦期呼吸は正常な呼吸ではなく、直ちに胸骨圧迫を開始する必要があります。",
                false: "その通りです。死戦期呼吸は正常な呼吸とは異なるため、注意が必要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "胸骨圧迫は、圧迫のたびに胸が元の高さに戻るまでしっかり手を緩めるとよい",
            correctAnswer: true,
            hint: "圧迫と解除のバランスが重要です",
            explanation: "圧迫のたびに胸が元の高さに戻るまでしっかり手を緩めることが正しい方法です(ただし手は離しません)。",
            choiceExplanations: [
                true: "その通りです。胸を元の高さに戻すことで、血流の回復を助けます。",
                false: "しっかり緩めないと、血流が十分に回復せず効果的な圧迫になりません。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "訓練を受けていない場合、人工呼吸をためらうのであれば胸骨圧迫のみを継続してよい",
            correctAnswer: true,
            hint: "無理に人工呼吸をする必要はありません",
            explanation: "訓練を受けていない・ためらう場合は胸骨圧迫のみを継続してよいとされています。",
            choiceExplanations: [
                true: "その通りです。胸骨圧迫のみでも救命の効果があるとされています。",
                false: "実際には、胸骨圧迫のみの継続でも問題ないとされています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum CPRAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "cpr-slide-1",
            cards: [
                AmateurRecapCard(id: "cpr-card-1", kind: .corePrinciple, text: "反応がない・判断に迷う場合も心停止の可能性を考えて行動する"),
                AmateurRecapCard(id: "cpr-card-2", kind: .cautionReminder, text: "胸骨圧迫は1分間に100〜120回、約5cm沈むまで圧迫し、しっかり手を緩める"),
                AmateurRecapCard(id: "cpr-card-3", kind: .thinkingPoint, text: "もし今、目の前で人が倒れて反応がなかったら、最初に何をする？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 反応確認と119番通報
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "協力者がいる場合、正しい役割の指示の仕方は？",
            choices: ["「誰か手伝って」とだけ叫ぶ", "「あなたは119番」「あなたはAEDを」と具体的に指示する", "指示せず自分だけで対応する", "全員に同じことをお願いする"],
            correctIndex: 1,
            hint: "誰が何をするか明確にすることが重要です",
            explanation: "協力者には「あなたは119番」「あなたはAEDを」と具体的に役割を指示することが推奨されています。",
            choiceExplanations: [
                0: "曖昧な呼びかけでは誰が動くべきか分からず、対応が遅れる可能性があります。",
                1: "具体的な指示により、周囲の人がすぐに行動しやすくなります。",
                2: "自分だけで対応すると、救命の効率が下がってしまいます。",
                3: "同じ指示では役割が重複し、必要な行動が漏れる可能性があります。"
            ]
        )),

        // トピック2: 呼吸確認と胸骨圧迫(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "呼吸確認は何秒以内で行うべき？",
            choices: ["3秒以内", "10秒以内", "30秒以内", "1分以内"],
            correctIndex: 1,
            hint: "短時間で判断することが重要です",
            explanation: "胸と腹の動きを10秒以内で観察し、呼吸の有無を判断します。",
            choiceExplanations: [
                0: "短すぎて正確な判断が難しい時間です。",
                1: "10秒以内という具体的な時間の目安が示されています。",
                2: "長すぎて、対応の開始が遅れてしまいます。",
                3: "長すぎて、対応の開始が遅れてしまいます。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("胸骨圧迫は、胸の真ん中を1分間に100〜"), .blank, .text("回のテンポで圧迫する。")],
            correctAnswer: "120",
            choices: ["120", "60", "80", "200"],
            explanation: "胸骨圧迫は1分間に100〜120回のテンポで、約5cm沈むまで圧迫します。",
            hintText: "テンポの上限を考えよう"
        )),

        // トピック3: 人工呼吸とAEDの使用
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "AEDのパッドを貼る位置として正しいものは？",
            choices: ["胸の中央のみ", "胸の右上と左脇の下", "両足の裏", "額と胸の中央"],
            correctIndex: 1,
            hint: "心臓を挟むような位置です",
            explanation: "AEDのパッドは胸の右上と左脇の下に貼ります。",
            choiceExplanations: [
                0: "1箇所だけでは正しい通電経路が確保できません。",
                1: "胸の右上と左脇の下という位置が正しいパッドの貼り方です。",
                2: "AEDのパッドを貼る位置として想定されていません。",
                3: "AEDのパッドを貼る位置として想定されていません。"
            ]
        )),

        // トピック4: 乳児・小児への対応
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "乳児(1歳未満)への胸骨圧迫の方法として正しいものは？",
            choices: ["2本の指で行う", "片手全体で行う", "両手を重ねて行う", "圧迫はしない"],
            correctIndex: 0,
            hint: "体の小ささを考えよう",
            explanation: "乳児(1歳未満)の胸骨圧迫は2本の指で、胸の厚みの約1/3沈む深さまで行います。",
            choiceExplanations: [
                0: "乳児は体が小さいため、2本の指で行うことが正しい方法です。",
                1: "片手全体では力が強すぎて乳児には不適切です。",
                2: "両手を重ねる方法は成人向けの方法です。",
                3: "反応や呼吸がなければ圧迫を行う必要があります。"
            ]
        ))
    ]
}

enum CPRVeteranData {

    private static let cprSteps: [OrderableItem] = [
        OrderableItem(text: "周囲の安全を確認し反応を確かめる"),
        OrderableItem(text: "119番通報とAEDの手配を依頼する"),
        OrderableItem(text: "呼吸を10秒以内で確認する"),
        OrderableItem(text: "呼吸がなければ胸骨圧迫を開始する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 反応確認と119番通報
        .ordering(VeteranOrderingQuizItem(
            promptText: "倒れている人を発見してからの正しい対応順序を並べてください",
            items: cprSteps,
            correctOrder: cprSteps.map(\.id),
            explanation: "安全確認と反応確認、通報とAED手配の依頼、呼吸確認、胸骨圧迫の開始という順序が心肺蘇生の基本の流れです。",
            hintText: "「確認する→依頼する→観察する→行動する」の流れです"
        )),

        // トピック2: 呼吸確認と胸骨圧迫
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "胸骨圧迫について正しいものをすべて選んでください",
            choices: ["1分間に100〜120回のテンポ", "約5cm沈むまで圧迫する", "圧迫後は胸を戻さず押さえ続ける", "圧迫のたびにしっかり手を緩める"],
            correctIndices: [0, 1, 3],
            explanation: "テンポ、深さ、圧迫後にしっかり手を緩めることが正しい方法です。胸を押さえ続けると血流の回復を妨げます。",
            hintText: "「緩める」ことの重要性に注意しよう"
        )),

        // トピック3: 人工呼吸とAEDの使用
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "AEDの使用について正しいものをすべて選んでください",
            choices: ["体が濡れていたら拭き取る", "貼り薬があれば剥がして拭き取る", "ショック時は周囲に離れるよう声をかける", "ショック後はAEDの反応を待つだけでよい"],
            correctIndices: [0, 1, 2],
            explanation: "濡れの拭き取り、貼り薬の除去、周囲への声かけが正しい対応です。ショック後は直ちに胸骨圧迫を再開する必要があります。",
            hintText: "「ショック後」に何をすべきか考えよう"
        )),

        // トピック4: 乳児・小児への対応
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "乳児・小児への対応について正しいものをすべて選んでください",
            choices: ["乳児は2本の指で圧迫する", "小児は片手または両手で圧迫する", "子どもの心停止は呼吸障害が原因のことが多い", "子どもには人工呼吸を行わない方がよい"],
            correctIndices: [0, 1, 2],
            explanation: "乳児・小児それぞれの圧迫方法、呼吸障害が原因になりやすいことが正しい理解です。子どもには可能な限り人工呼吸を組み合わせることが推奨されています。",
            hintText: "「人工呼吸の重要性」に注目しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "訓練を受けていない人の対応として正しいものをすべて選んでください",
            choices: ["胸骨圧迫のみを継続してよい", "人工呼吸を無理に行う必要はない", "何もせず専門家を待つべき", "できる範囲で行動することが重要"],
            correctIndices: [0, 1, 3],
            explanation: "胸骨圧迫のみの継続、無理な人工呼吸をしないこと、できる範囲での行動が正しい対応です。何もせず待つだけでは救命の可能性が下がります。",
            hintText: "「何もしない」選択肢のリスクを考えよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ② けが・出血・打撲
// MARK: =========================================================

enum WoundsAndCareTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "打撲・捻挫のRICE処置",
            keypointText: "Rest(安静)・Ice(冷却)・Compression(圧迫)・Elevation(挙上)の4つがRICE処置の基本です。",
            supportingPoints: [
                "Rest(安静)は損傷部位を固定し動かさない",
                "Ice(冷却)は薄い布を挟んで15〜20分冷やす(凍傷防止)",
                "Compression(圧迫)は弾力包帯で軽く圧迫し内出血・腫れを防ぐ",
                "Elevation(挙上)は患部を心臓より高い位置に上げる"
            ]
        ),
        TraineeGuideItem(
            title: "止血の基本",
            keypointText: "出血には清潔なガーゼやハンカチで傷口を直接強く押さえる「直接圧迫止血法」が基本です。",
            supportingPoints: [
                "片手で止まらなければ両手で体重をかける",
                "血液に直接触れないようビニール袋や手袋を使う"
            ]
        ),
        TraineeGuideItem(
            title: "傷の手当(湿潤治療)",
            keypointText: "水道水などの清潔な流水で洗い流し、消毒せず食品用ラップを傷口に当てて乾かさないようにします。",
            supportingPoints: [
                "毎日(汚れたら都度)洗浄しラップを交換する",
                "深い刺し傷・動物に噛まれた傷・ひどく汚れた傷は必ず医療機関を受診する"
            ]
        ),
        TraineeGuideItem(
            title: "身近なものを使った代用手当",
            keypointText: "食品用ラップやレジ袋、新聞紙、ペットボトルなど、身近なものを応急手当に活用できます。",
            supportingPoints: [
                "食品用ラップは傷口保護、骨折時の添え木固定、防寒に活用できる",
                "レジ袋・ポリ袋は三角巾代わりに腕を吊る、感染防止グローブとして使える",
                "新聞紙・雑誌は厚く丸めて添え木にし、患部の上下の関節を含めて固定する",
                "ペットボトルはキャップに穴を開けて洗浄用シャワーにできる"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "RICE処置のIce(冷却)は、氷を直接肌に当てて冷やすとよい",
            correctAnswer: false,
            hint: "凍傷のリスクを考えましょう",
            explanation: "Ice(冷却)は薄い布を挟んで15〜20分冷やします。凍傷防止のため直接肌に当てません。",
            choiceExplanations: [
                true: "氷を直接肌に当てると凍傷のリスクがあるため避けるべきです。",
                false: "その通りです。薄い布を挟むことで凍傷を防ぎながら冷却できます。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "出血している傷口を止血する際、血液に素手で直接触れても問題ない",
            correctAnswer: false,
            hint: "感染症のリスクを考えましょう",
            explanation: "血液に直接触れないようビニール袋や手袋を使うことが推奨されています。",
            choiceExplanations: [
                true: "素手で血液に触れると、感染症のリスクが生じます。",
                false: "その通りです。ビニール袋や手袋を使い、直接血液に触れないようにします。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "傷の手当では、消毒液を使ってから食品用ラップで覆うのが正しい方法である",
            correctAnswer: false,
            hint: "湿潤治療の考え方を思い出しましょう",
            explanation: "水道水などの清潔な流水で洗い流し、消毒はせずに食品用ラップを傷口に当てて乾かさないようにします。",
            choiceExplanations: [
                true: "湿潤治療では消毒を行わず、流水で洗い流すことが基本です。",
                false: "その通りです。消毒はせず、流水で洗い流してからラップで覆います。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "動物に噛まれた傷は、自宅での手当だけで済ませてよい",
            correctAnswer: false,
            hint: "感染症のリスクが高い傷です",
            explanation: "深い刺し傷・動物に噛まれた傷・ひどく汚れた傷は必ず医療機関を受診する必要があります。",
            choiceExplanations: [
                true: "動物に噛まれた傷は感染症のリスクが高く、医療機関の受診が必要です。",
                false: "その通りです。自宅での手当だけでなく、必ず医療機関を受診します。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum WoundsAndCareAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "wounds-slide-1",
            cards: [
                AmateurRecapCard(id: "wounds-card-1", kind: .corePrinciple, text: "打撲・捻挫はRICE処置(安静・冷却・圧迫・挙上)が基本"),
                AmateurRecapCard(id: "wounds-card-2", kind: .cautionReminder, text: "出血には直接圧迫止血法。血液には素手で触れず手袋やビニール袋を使う"),
                AmateurRecapCard(id: "wounds-card-3", kind: .thinkingPoint, text: "もし今、身近な人が転んで足首を捻挫したらどう対応する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 打撲・捻挫のRICE処置
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "RICE処置の「E」が意味する処置は？",
            choices: ["Elevation(挙上)", "Emergency(緊急)", "Exercise(運動)", "Extend(伸展)"],
            correctIndex: 0,
            hint: "患部を高い位置に上げる処置です",
            explanation: "Elevation(挙上)は患部を心臓より高い位置に上げる処置です。",
            choiceExplanations: [
                0: "Elevation(挙上)は患部を高く上げる処置を指します。",
                1: "RICE処置の一部として想定されていません。",
                2: "運動は損傷部位を悪化させる可能性があり、RICE処置には含まれません。",
                3: "RICE処置の一部として想定されていません。"
            ]
        )),

        // トピック2: 止血の基本(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "出血の止血で最も基本となる方法は？",
            choices: ["直接圧迫止血法", "冷やして待つだけ", "放置して自然に止まるのを待つ", "水で洗い流すだけ"],
            correctIndex: 0,
            hint: "傷口を直接押さえる方法です",
            explanation: "清潔なガーゼやハンカチで傷口を直接強く押さえる「直接圧迫止血法」が止血の基本です。",
            choiceExplanations: [
                0: "直接圧迫止血法が出血への基本的な対応です。",
                1: "冷やすだけでは出血を止める効果は不十分です。",
                2: "放置すると出血が続き危険です。",
                3: "水で洗い流すだけでは止血の効果はありません。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("片手で出血が止まらなければ、"), .blank, .text("で体重をかけて圧迫する。")],
            correctAnswer: "両手",
            choices: ["両手", "片足", "膝", "肘"],
            explanation: "片手で止まらなければ両手で体重をかけることが推奨されています。",
            hintText: "力を強くするために使う体の部分です"
        )),

        // トピック3: 傷の手当(湿潤治療)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "湿潤治療で傷を洗う際に使うべきものは？",
            choices: ["消毒液のみ", "清潔な流水", "アルコール", "洗剤"],
            correctIndex: 1,
            hint: "水道水などが基本です",
            explanation: "水道水などの清潔な流水で汚れや細菌を十分に洗い流します。",
            choiceExplanations: [
                0: "消毒液は使わず、流水での洗浄が基本です。",
                1: "清潔な流水での洗浄が湿潤治療の基本です。",
                2: "アルコールは傷口への刺激が強く不適切です。",
                3: "洗剤は傷口への使用に適していません。"
            ]
        )),

        // トピック4: 身近なものを使った代用手当
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("レジ袋・ポリ袋は、"), .blank, .text("代わりに腕を吊るのに使える。")],
            correctAnswer: "三角巾",
            choices: ["三角巾", "包帯", "湿布", "テープ"],
            explanation: "レジ袋・ポリ袋は三角巾代わりに腕を吊る、感染防止グローブとして使用できます。",
            hintText: "腕を吊る際に使う布状の道具です"
        ))
    ]
}

enum WoundsAndCareVeteranData {

    private static let riceSteps: [OrderableItem] = [
        OrderableItem(text: "損傷部位を固定し動かさない(Rest)"),
        OrderableItem(text: "薄い布を挟んで15〜20分冷やす(Ice)"),
        OrderableItem(text: "弾力包帯で軽く圧迫する(Compression)"),
        OrderableItem(text: "患部を心臓より高く上げる(Elevation)")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 打撲・捻挫のRICE処置
        .ordering(VeteranOrderingQuizItem(
            promptText: "打撲・捻挫のRICE処置を正しい順に並べてください",
            items: riceSteps,
            correctOrder: riceSteps.map(\.id),
            explanation: "安静(Rest)、冷却(Ice)、圧迫(Compression)、挙上(Elevation)の順で行うのがRICE処置の基本です。",
            hintText: "「R・I・C・E」の順番そのものです"
        )),

        // トピック2: 止血の基本
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "止血の基本について正しいものをすべて選んでください",
            choices: ["清潔なガーゼで直接圧迫する", "片手で止まらなければ両手で体重をかける", "血液に素手で直接触れてよい", "ビニール袋や手袋を使う"],
            correctIndices: [0, 1, 3],
            explanation: "直接圧迫、両手での体重をかけた圧迫、手袋等の使用が正しい対応です。血液に素手で触れることは感染症のリスクがあり避けるべきです。",
            hintText: "「感染症のリスク」に注意しよう"
        )),

        // トピック3: 傷の手当(湿潤治療)
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "傷の手当(湿潤治療)について正しいものをすべて選んでください",
            choices: ["清潔な流水で洗い流す", "消毒液を使って消毒する", "食品用ラップを当てて乾かさない", "深い刺し傷は医療機関を受診する"],
            correctIndices: [0, 2, 3],
            explanation: "流水での洗浄、ラップでの保護、深い刺し傷の受診が正しい対応です。湿潤治療では消毒を行いません。",
            hintText: "「消毒しない」ことがポイントです"
        )),

        // トピック4: 身近なものを使った代用手当
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "身近なものを使った代用手当について正しいものをすべて選んでください",
            choices: ["食品用ラップは傷口保護に使える", "新聞紙は添え木として活用できる", "ペットボトルは洗浄用シャワーに使える", "レジ袋は止血には一切使えない"],
            correctIndices: [0, 1, 2],
            explanation: "食品用ラップ、新聞紙、ペットボトルの活用が正しい代用手当です。レジ袋は感染防止グローブとしても活用できます。",
            hintText: "「レジ袋の使い道」を思い出そう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "新聞紙・雑誌を使った添え木の固定方法として正しいものをすべて選んでください",
            choices: ["厚く丸めて使う", "患部の上下の関節を含めて固定する", "患部のみをピンポイントで固定する", "薄いまま1枚で使う"],
            correctIndices: [0, 1],
            explanation: "厚く丸めること、患部の上下の関節を含めて固定することが正しい方法です。患部のみのピンポイント固定や薄い1枚での使用は十分な固定になりません。",
            hintText: "「上下の関節を含める」ことが重要です"
        ))
    ]
}


// MARK: =========================================================
// MARK: ③ 挟まれた・閉じ込められた人の救助
// MARK: =========================================================

enum EntrapmentTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "重量物に挟まれた時の救助",
            keypointText: "パンタグラフジャッキで持ち上げ、隙間ができたら角材などで支えて再び下がってこないようにします。",
            supportingPoints: [
                "車のタイヤ交換用パンタグラフジャッキで持ち上げる",
                "隙間ができたら角材など硬いもので支え、再び下がってこないようにする",
                "無理に引っ張らず、声をかけながら他の部位が挟まっていないか確認する"
            ]
        ),
        TraineeGuideItem(
            title: "クラッシュ症候群への注意",
            keypointText: "2時間以上挟まれていた場合は、急に助け出すと血流の再開で容態が急変する危険があります。",
            supportingPoints: [
                "急に助け出すと血流の再開で毒素が全身に回り、容態が急変する危険がある",
                "自己判断で無理に引き出さず、119番通報して専門の救助隊を待つ",
                "意識があれば水分を摂らせる(誤嚥に注意)"
            ]
        ),
        TraineeGuideItem(
            title: "狭隘空間・エレベーターの閉じ込め対応",
            keypointText: "倒壊建物の隙間への進入はガス検知器で確認してから、エレベーターはまず管理会社に連絡します。",
            supportingPoints: [
                "進入は原則2人1組、外部と連絡を取りながら進入時間を制限する",
                "エレベーターは電源を切ってから対応する",
                "床の段差が大きい場合は無理に開けずプロを待つ"
            ]
        ),
        TraineeGuideItem(
            title: "二次被害防止と個人防護",
            keypointText: "倒れている人を発見してもすぐに近づかず、火災・感電・瓦礫の崩落がないか確認します。",
            supportingPoints: [
                "救助者はヘルメット・手袋・マスクなどの個人防護装備を装着する",
                "血液や嘔吐物に直接触れないよう注意する",
                "声をかけて安心感を与える"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "重量物に挟まれた人を救助する際、隙間ができたらすぐにジャッキを外してよい",
            correctAnswer: false,
            hint: "再び下がってくる危険を考えましょう",
            explanation: "隙間ができたら角材など硬いもので支え、再び下がってこないようにする必要があります。",
            choiceExplanations: [
                true: "ジャッキだけに頼ると、再び物が下がってくる危険があります。",
                false: "その通りです。角材などで支えて安全を確保することが重要です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "2時間以上挟まれていた人は、急いで引き出すことが最優先である",
            correctAnswer: false,
            hint: "クラッシュ症候群という言葉を思い出しましょう",
            explanation: "急に助け出すと血流の再開で毒素が全身に回り、容態が急変する危険があるため、自己判断で無理に引き出さず119番通報して専門の救助隊を待ちます。",
            choiceExplanations: [
                true: "急いで引き出すと、クラッシュ症候群により容態が急変する危険があります。",
                false: "その通りです。専門の救助隊による適切な救助を待つことが安全です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "倒壊建物の隙間へ進入する際は、ガス検知器で確認してから進入するべきである",
            correctAnswer: true,
            hint: "酸素濃度や可燃性ガスの確認が必要です",
            explanation: "倒壊建物の隙間(VOID)への進入は、ガス検知器で酸素濃度・可燃性ガスを確認してから行います。",
            choiceExplanations: [
                true: "その通りです。ガス検知器での確認により、進入時の二次被害を防ぐことができます。",
                false: "確認せずに進入すると、酸素不足や可燃性ガスによる二次被害の危険があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "倒れている人を発見したら、周囲の安全を確認する前にすぐに駆け寄るべきである",
            correctAnswer: false,
            hint: "二次被害を防ぐことを考えましょう",
            explanation: "倒れている人を発見してもすぐに近づかず、火災・感電・瓦礫の崩落がないか確認することが重要です。",
            choiceExplanations: [
                true: "すぐに駆け寄ると、火災や感電などの二次被害に巻き込まれる危険があります。",
                false: "その通りです。周囲の安全を確認してから近づくことが救助者自身を守ります。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum EntrapmentAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "entrap-slide-1",
            cards: [
                AmateurRecapCard(id: "entrap-card-1", kind: .corePrinciple, text: "重量物はジャッキで持ち上げ、角材などで支えて再び下がらないようにする"),
                AmateurRecapCard(id: "entrap-card-2", kind: .cautionReminder, text: "2時間以上の挟まれはクラッシュ症候群のリスクがあり、自己判断で引き出さない"),
                AmateurRecapCard(id: "entrap-card-3", kind: .thinkingPoint, text: "もし今、近所の人が倒壊した家具に挟まれていたらどう対応する？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 重量物に挟まれた時の救助
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "重量物を持ち上げる際に使う道具として正しいものは？",
            choices: ["パンタグラフジャッキ", "ドライバー", "スコップ", "ロープのみ"],
            correctIndex: 0,
            hint: "車のタイヤ交換時に使う道具です",
            explanation: "車のタイヤ交換用パンタグラフジャッキで重量物を持ち上げます。",
            choiceExplanations: [
                0: "パンタグラフジャッキが重量物を持ち上げる道具として紹介されています。",
                1: "ドライバーでは重量物を持ち上げることはできません。",
                2: "スコップでは重量物を持ち上げることはできません。",
                3: "ロープのみでは持ち上げに使う道具として不十分です。"
            ]
        )),

        // トピック2: クラッシュ症候群への注意(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "クラッシュ症候群のリスクが高まる挟まれ時間の目安は？",
            choices: ["30分以上", "1時間以上", "2時間以上", "6時間以上"],
            correctIndex: 2,
            hint: "長時間の圧迫が影響します",
            explanation: "2時間以上挟まれていた場合は特に注意が必要とされています。",
            choiceExplanations: [
                0: "この時間ではまだリスクが特に高いとはされていません。",
                1: "この時間ではまだリスクが特に高いとはされていません。",
                2: "2時間以上という具体的な時間がリスクの目安として示されています。",
                3: "2時間以上という、より短い時間からリスクが指摘されています。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("クラッシュ症候群では、急に助け出すと血流の再開で"), .blank, .text("が全身に回る危険がある。")],
            correctAnswer: "毒素",
            choices: ["毒素", "酸素", "水分", "熱"],
            explanation: "急に助け出すと血流の再開で毒素が全身に回り、容態が急変する危険があります。",
            hintText: "血流とともに全身に広がる有害な物質です"
        )),

        // トピック3: 狭隘空間・エレベーターの閉じ込め対応
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "エレベーターに人が閉じ込められた際、最初に連絡すべき先は？",
            choices: ["管理会社", "近隣住民", "新聞社", "友人"],
            correctIndex: 0,
            hint: "エレベーターの専門的な対応ができる先です",
            explanation: "エレベーターはまず管理会社に連絡し、電源を切ってから対応します。",
            choiceExplanations: [
                0: "管理会社への連絡がエレベーター閉じ込め対応の第一歩です。",
                1: "近隣住民では専門的な対応ができません。",
                2: "新聞社は閉じ込め対応の連絡先として想定されていません。",
                3: "友人は閉じ込め対応の連絡先として想定されていません。"
            ]
        )),

        // トピック4: 二次被害防止と個人防護
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("救助者は"), .blank, .text("・手袋・マスクなどの個人防護装備を装着する。")],
            correctAnswer: "ヘルメット",
            choices: ["ヘルメット", "サングラス", "マフラー", "リュック"],
            explanation: "救助者はヘルメット・手袋・マスクなどの個人防護装備を装着することが重要です。",
            hintText: "頭を守るための防護装備です"
        ))
    ]
}

enum EntrapmentVeteranData {

    private static let rescueSteps: [OrderableItem] = [
        OrderableItem(text: "パンタグラフジャッキで持ち上げる"),
        OrderableItem(text: "隙間に角材などを入れて支える"),
        OrderableItem(text: "声をかけながら他の部位を確認する"),
        OrderableItem(text: "無理に引っ張らず救助を進める")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 重量物に挟まれた時の救助
        .ordering(VeteranOrderingQuizItem(
            promptText: "重量物に挟まれた人を救助する正しい手順を並べてください",
            items: rescueSteps,
            correctOrder: rescueSteps.map(\.id),
            explanation: "ジャッキで持ち上げ、隙間を角材で支え、他の部位の確認をしながら無理に引っ張らずに救助を進めるという順序が基本です。",
            hintText: "「持ち上げる→支える→確認する→救助する」の流れです"
        )),

        // トピック2: クラッシュ症候群への注意
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "クラッシュ症候群への対応として正しいものをすべて選んでください",
            choices: ["2時間以上の挟まれに特に注意する", "自己判断で無理に引き出す", "119番通報し専門の救助隊を待つ", "意識があれば水分を摂らせる"],
            correctIndices: [0, 2, 3],
            explanation: "2時間以上への注意、119番通報と救助隊を待つこと、水分摂取が正しい対応です。自己判断での無理な引き出しは危険です。",
            hintText: "「自己判断」は避けるべき行動です"
        )),

        // トピック3: 狭隘空間・エレベーターの閉じ込め対応
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "狭隘空間・エレベーターの閉じ込め対応として正しいものをすべて選んでください",
            choices: ["ガス検知器で確認してから進入する", "進入は原則2人1組で行う", "床の段差が大きくても無理に開ける", "エレベーターは電源を切ってから対応する"],
            correctIndices: [0, 1, 3],
            explanation: "ガス検知器での確認、2人1組での進入、電源を切ってからの対応が正しい方法です。床の段差が大きい場合は無理に開けずプロを待つべきです。",
            hintText: "「無理に開ける」ことのリスクに注意しよう"
        )),

        // トピック4: 二次被害防止と個人防護
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "二次被害防止と個人防護について正しいものをすべて選んでください",
            choices: ["すぐに駆け寄って助ける", "火災・感電・崩落の危険を確認する", "ヘルメットや手袋を装着する", "血液や嘔吐物に直接触れないよう注意する"],
            correctIndices: [1, 2, 3],
            explanation: "危険の確認、個人防護装備の装着、血液等への注意が正しい対応です。すぐに駆け寄ることは二次被害のリスクを高めます。",
            hintText: "「安全確認が先」であることを意識しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "救助時の声かけについて正しいものをすべて選んでください",
            choices: ["声をかけて安心感を与える", "無言で作業を進める方がよい", "他の部位の状態も確認しながら声をかける", "焦らせるような言葉をかける"],
            correctIndices: [0, 2],
            explanation: "安心感を与える声かけ、他の部位を確認しながらの声かけが正しい対応です。無言での作業や焦らせる言葉は避けるべきです。",
            hintText: "「安心感」を与えることの重要性を考えよう"
        ))
    ]
}


// MARK: =========================================================
// MARK: ④ 人の運び出す方法
// MARK: =========================================================

enum CarryingTraineeData {

    static let guideItems: [TraineeGuideItem] = [
        TraineeGuideItem(
            title: "搬送前の基本原則",
            keypointText: "搬送前に全身を観察し必要な処置を行い、頸椎損傷の疑いがあれば極力動かしません。",
            supportingPoints: [
                "搬送前に全身を観察し、必要な止血・固定を行う",
                "頸椎損傷の疑いや病態不明の場合は、緊急性がなければ極力動かさない",
                "持ち上げる際は膝を使い、自分の重心を傷病者に近づけて腰痛を防ぐ"
            ]
        ),
        TraineeGuideItem(
            title: "1人で行う搬送法",
            keypointText: "支持搬送・背負い搬送・横抱き搬送・ファイヤーマンズキャリーなど、状況に応じた1人搬送法があります。",
            supportingPoints: [
                "支持搬送は足の負傷で歩行が困難な人を、肩を貸して支えながら歩く方法",
                "背負い搬送は比較的長い距離向き(意識不良や骨折疑いには不向き)",
                "横抱き搬送は小児や小柄な人向け",
                "ファイヤーマンズキャリー(肩担ぎ)は片手が空くため手すりや照明を使える"
            ]
        ),
        TraineeGuideItem(
            title: "2人で行う搬送法と日用品の活用",
            keypointText: "前屈2人搬送や毛布・シーツ担架など、2人での搬送法や身近な道具の活用法があります。",
            supportingPoints: [
                "前屈2人搬送は狭い通路や障害物がある場所で、頭側と足側で分担して運ぶ",
                "毛布・シーツ担架は端を丸めて持ち手を作り、足を進行方向に向けて運ぶ",
                "ビニール袋を手に被せるなど感染防止策も忘れずに行う"
            ]
        ),
        TraineeGuideItem(
            title: "瓦礫・狭隘空間での搬送と配慮",
            keypointText: "ブルーシートやラップで低体温症を防ぎ、段差は下にいる救助者の体を足場にして乗り越えます。",
            supportingPoints: [
                "スケッドストレッチャーなど滑りやすい特殊担架を活用する",
                "段差は下にいる救助者の膝や肩を足場にして乗り越える",
                "搬送中は「もうすぐ安全な場所です」など声をかけ続け、顔色や呼吸の変化を観察する"
            ]
        )
    ]

    static let quizItems: [TraineeTrueFalseQuizItem] = [
        TraineeTrueFalseQuizItem(
            question: "頸椎損傷の疑いがある場合、緊急性がなくても迅速に動かして搬送するべきである",
            correctAnswer: false,
            hint: "動かすこと自体にリスクがあります",
            explanation: "頸椎損傷の疑いや病態不明の場合は、緊急性がなければ極力動かさないことが基本です。",
            choiceExplanations: [
                true: "頸椎損傷の疑いがある場合、不用意に動かすと状態を悪化させる危険があります。",
                false: "その通りです。緊急性がなければ動かさず、専門家の対応を待つことが安全です。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "背負い搬送は、骨折の疑いがある人にも適した搬送方法である",
            correctAnswer: false,
            hint: "骨折部位への負担を考えましょう",
            explanation: "背負い搬送は比較的長い距離向きですが、意識不良や骨折疑いには不向きとされています。",
            choiceExplanations: [
                true: "骨折疑いのある人には背負い搬送は不向きで、状態を悪化させる可能性があります。",
                false: "その通りです。骨折疑いのある人には別の搬送法を選ぶ必要があります。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "毛布・シーツ担架を使う際は、頭を進行方向に向けて運ぶとよい",
            correctAnswer: false,
            hint: "足元と頭のどちらを先に進めるか考えましょう",
            explanation: "毛布・シーツ担架は端を丸めて持ち手を作り、足を進行方向に向けて運ぶことが基本です。",
            choiceExplanations: [
                true: "頭を先に進めると、進行方向の異変にすぐ対応しにくくなります。",
                false: "その通りです。足を進行方向に向けることで、傷病者の状態を確認しながら運べます。"
            ]
        ),
        TraineeTrueFalseQuizItem(
            question: "瓦礫の中で段差を乗り越える際、下にいる救助者の体を足場として使うことがある",
            correctAnswer: true,
            hint: "他の救助者と協力する方法です",
            explanation: "段差は下にいる救助者の膝や肩を足場にして乗り越えることがあります。",
            choiceExplanations: [
                true: "その通りです。救助者同士が協力し、体を足場にして段差を乗り越えます。",
                false: "実際には、救助者の体を足場として使う方法が紹介されています。"
            ]
        )
    ]

    static var steps: [TraineeQuestStep] {
        zip(guideItems, quizItems).flatMap { guide, quiz in
            [.guide(TraineeGuideStepData(item: guide)), .quiz(TraineeQuizStepData(item: quiz))]
        }
    }
}

enum CarryingAmateurData {

    static let recapSlides: [RecapSlide] = [
        RecapSlide(
            id: "carry-slide-1",
            cards: [
                AmateurRecapCard(id: "carry-card-1", kind: .corePrinciple, text: "頸椎損傷の疑いがあれば、緊急性がなければ極力動かさない"),
                AmateurRecapCard(id: "carry-card-2", kind: .cautionReminder, text: "持ち上げる際は膝を使い、重心を傷病者に近づけて腰痛を防ぐ"),
                AmateurRecapCard(id: "carry-card-3", kind: .thinkingPoint, text: "もし今、瓦礫の中でけが人を安全な場所まで運ぶとしたら、どんな方法を選ぶ？")
            ]
        )
    ]

    static let quizItems: [AmateurQuizQuestion] = [
        // トピック1: 搬送前の基本原則
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "傷病者を持ち上げる際、腰痛を防ぐために正しい姿勢は？",
            choices: ["膝を使い重心を近づける", "背中を丸めて持ち上げる", "腕の力だけで持ち上げる", "できるだけ遠くから持ち上げる"],
            correctIndex: 0,
            hint: "足の関節を使う姿勢を考えよう",
            explanation: "持ち上げる際は膝を使い、自分の重心を傷病者に近づけて腰痛を防ぎます。",
            choiceExplanations: [
                0: "膝を使い重心を近づけることで、腰への負担を減らせます。",
                1: "背中を丸めると腰に大きな負担がかかります。",
                2: "腕の力だけでは十分な力が出せず、腰にも負担がかかります。",
                3: "遠くから持ち上げると、腰への負担がさらに大きくなります。"
            ]
        )),

        // トピック2: 1人で行う搬送法(2問)
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "足の負傷で歩行が困難な人に適した1人搬送法は？",
            choices: ["支持搬送", "背負い搬送", "横抱き搬送", "ファイヤーマンズキャリー"],
            correctIndex: 0,
            hint: "肩を貸して支えながら歩く方法です",
            explanation: "支持搬送は足の負傷で歩行が困難な人を、肩を貸して支えながら歩く方法です。",
            choiceExplanations: [
                0: "支持搬送は肩を貸して歩行を助ける方法で、足の負傷者に適しています。",
                1: "背負い搬送は意識不良や骨折疑いには不向きな方法です。",
                2: "横抱き搬送は主に小児や小柄な人向けの方法です。",
                3: "ファイヤーマンズキャリーは片手を空けたい場合に適した方法です。"
            ]
        )),
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("ファイヤーマンズキャリー(肩担ぎ)は"), .blank, .text("が空くため手すりや照明を使える。")],
            correctAnswer: "片手",
            choices: ["片手", "両手", "両足", "頭"],
            explanation: "ファイヤーマンズキャリー(肩担ぎ)は片手が空くため手すりや照明を使えます。",
            hintText: "肩に担ぐことで自由になる体の部分です"
        )),

        // トピック3: 2人で行う搬送法と日用品の活用
        .fourChoice(AmateurFourChoiceQuizItem(
            question: "狭い通路や障害物がある場所で使う2人搬送法は？",
            choices: ["前屈2人搬送", "背負い搬送", "横抱き搬送", "支持搬送"],
            correctIndex: 0,
            hint: "頭側と足側で分担する方法です",
            explanation: "前屈2人搬送は狭い通路や障害物がある場所で、頭側と足側で分担して運ぶ方法です。",
            choiceExplanations: [
                0: "前屈2人搬送は狭い場所での2人搬送法として適しています。",
                1: "背負い搬送は1人で行う搬送法です。",
                2: "横抱き搬送は1人で行う搬送法です。",
                3: "支持搬送は1人で行う搬送法です。"
            ]
        )),

        // トピック4: 瓦礫・狭隘空間での搬送と配慮
        .fillInBlank(AmateurFillInBlankQuizItem(
            sentenceTokens: [.text("瓦礫の中での搬送では、"), .blank, .text("やラップで身体を包み低体温症を防ぐ。")],
            correctAnswer: "ブルーシート",
            choices: ["ブルーシート", "新聞紙のみ", "段ボールのみ", "ガムテープ"],
            explanation: "ブルーシートやラップで身体を包み、低体温症を防ぐ(保温・保護)ことが推奨されています。",
            hintText: "防水性のある大きなシートです"
        ))
    ]
}

enum CarryingVeteranData {

    private static let liftSteps: [OrderableItem] = [
        OrderableItem(text: "全身を観察し必要な止血・固定を行う"),
        OrderableItem(text: "頸椎損傷の疑いがないか確認する"),
        OrderableItem(text: "膝を使い重心を近づけて持ち上げる"),
        OrderableItem(text: "声をかけながら搬送する")
    ]

    static let quizItems: [VeteranQuizQuestion] = [
        // トピック1: 搬送前の基本原則
        .ordering(VeteranOrderingQuizItem(
            promptText: "傷病者を搬送する前後の正しい対応順序を並べてください",
            items: liftSteps,
            correctOrder: liftSteps.map(\.id),
            explanation: "全身観察と処置、頸椎損傷の確認、正しい姿勢での持ち上げ、声かけをしながらの搬送という順序が基本です。",
            hintText: "「観察する→確認する→持ち上げる→運ぶ」の流れです"
        )),

        // トピック2: 1人で行う搬送法
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "1人で行う搬送法として正しい組み合わせをすべて選んでください",
            choices: ["支持搬送は足の負傷者に向く", "背負い搬送は骨折疑いに向く", "横抱き搬送は小児に向く", "ファイヤーマンズキャリーは片手が空く"],
            correctIndices: [0, 2, 3],
            explanation: "支持搬送、横抱き搬送、ファイヤーマンズキャリーの特徴は正しい理解です。背負い搬送は骨折疑いには不向きとされています。",
            hintText: "「骨折疑いに不向きな搬送法」に注意しよう"
        )),

        // トピック3: 2人で行う搬送法と日用品の活用
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "2人で行う搬送法と日用品の活用について正しいものをすべて選んでください",
            choices: ["前屈2人搬送は狭い通路に向く", "毛布・シーツ担架は端を丸めて持ち手を作る", "頭を進行方向に向けて運ぶ", "ビニール袋で感染防止策を行う"],
            correctIndices: [0, 1, 3],
            explanation: "前屈2人搬送、毛布・シーツ担架の作り方、感染防止策が正しい対応です。足を進行方向に向けて運ぶことが基本です。",
            hintText: "「進行方向に向ける部位」に注意しよう"
        )),

        // トピック4: 瓦礫・狭隘空間での搬送と配慮
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "瓦礫・狭隘空間での搬送と配慮について正しいものをすべて選んでください",
            choices: ["ブルーシートやラップで保温する", "特殊担架は使わない方がよい", "段差は救助者の体を足場にすることがある", "搬送中は声をかけ続ける"],
            correctIndices: [0, 2, 3],
            explanation: "保温の工夫、救助者の体を足場にすること、声かけの継続が正しい対応です。スケッドストレッチャーなどの特殊担架は積極的に活用すべきです。",
            hintText: "「特殊担架の活用」に注目しよう"
        )),
        .multipleChoice(VeteranMultipleChoiceQuizItem(
            question: "搬送中の観察と声かけについて正しいものをすべて選んでください",
            choices: ["顔色や呼吸の変化を観察する", "安心させる声かけを続ける", "観察は搬送開始前だけでよい", "「もうすぐ安全な場所です」などと伝える"],
            correctIndices: [0, 1, 3],
            explanation: "顔色や呼吸の観察、安心させる声かけ、具体的な声かけの内容が正しい対応です。観察は搬送中も継続して行う必要があります。",
            hintText: "「搬送中も観察を続ける」ことが重要です"
        ))
    ]
}
