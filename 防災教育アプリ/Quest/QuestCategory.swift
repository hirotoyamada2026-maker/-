//
//  QuestCategory.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/14.
//

import SwiftUI

// MARK: - Quest Progress Store

class QuestProgressStore: ObservableObject {
    @Published var completedQuests: Set<String> = []
    @Published var questLives: Int = 5  // 最大5、1クエストごとに-1

    init() {
        if let saved = UserDefaults.standard.array(forKey: "completedQuests") as? [String] {
            completedQuests = Set(saved)
        }
        questLives = UserDefaults.standard.integer(forKey: "questLives")
        if questLives == 0 { questLives = 5 }
    }

    func complete(_ questID: String) {
        completedQuests.insert(questID)
        UserDefaults.standard.set(Array(completedQuests), forKey: "completedQuests")

        // 1クエストするたびに-1ライフ（0以下にはならない）
        questLives = max(0, questLives - 1)
        UserDefaults.standard.set(questLives, forKey: "questLives")
    }

    func refillLives() {
        questLives = 5
        UserDefaults.standard.set(questLives, forKey: "questLives")
    }

    func isCompleted(_ questID: String) -> Bool {
        completedQuests.contains(questID)
    }

    func isLocked(questIndex: Int, sectionID: String, allQuests: [QuestItem]) -> Bool {
        guard questIndex > 0 else { return false }
        let previous = allQuests[questIndex - 1]
        return !isCompleted(previous.id)
    }

    // 5ライフ = 100%、1ライフ = 20%
    var livesProgress: Double {
        Double(questLives) / 5.0
    }

    var livesColor: Color {
        switch questLives {
        case 4...5: return Color(red: 0.96, green: 0.65, blue: 0.14)  // 黄色 満タン
        case 2...3: return Color(red: 0.90, green: 0.40, blue: 0.10)  // オレンジ 残り少ない
        default:    return Color(red: 0.85, green: 0.15, blue: 0.15)  // 赤 危険
        }
    }

    var livesDarkColor: Color {
        switch questLives {
        case 4...5: return Color(red: 0.70, green: 0.45, blue: 0.05)
        case 2...3: return Color(red: 0.65, green: 0.25, blue: 0.05)
        default:    return Color(red: 0.60, green: 0.08, blue: 0.08)
        }
    }
}

// MARK: - Quest Data Models

enum GuideQuestContent {

    static let earthquake: [GuideQuestSection] = [

        GuideQuestSection(
            id: "gq_eq_0",
            title: "発生から数秒間の命を守る初動",
            subtitle: "地震発生の瞬間、反射的に正しい行動が取れるか",
            icon: "exclamationmark.triangle.fill",
            color: Color(red: 0.58, green: 0.46, blue: 0.82),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "揺れている間に絶対にしてはいけないことは？",
                        options: ["頭を守る", "姿勢を低くする", "動き回る"],
                        correctIndex: 2,
                        explanation: "「揺れている間は動かない、まず身を守る」が鉄則です。落下物や転倒家具に当たる危険があるため、揺れが収まるまでその場で身を守りましょう。"
                    ),
                    keyPoint: "揺れている間は動かない。まず身を守る！",
                    additionalFacts: [
                        "地震の揺れは通常10〜30秒で収まる",
                        "ドアを開けて逃げ道を確保するのは揺れが収まってから",
                        "キッチンや窓際は特に危険なエリア"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "「落ちてこない・倒れてこない・移動してこない」場所に身を寄せる理由は？",
                        options: ["助けを呼びやすいから", "その場所が最も安全だから", "揺れが早く収まるから"],
                        correctIndex: 1,
                        explanation: "この3つの条件を満たす場所が地震時に最も安全です。揺れが収まるまでその場所から動かないことが命を守る初動です。"
                    ),
                    keyPoint: "「落ちてこない・倒れてこない・移動してこない」場所に身を寄せる！",
                    additionalFacts: [
                        "テーブルがなければカバンや座布団で頭を保護",
                        "机の脚をしっかり握り机ごと動いても守られる姿勢を保つ",
                        "姿勢はできるだけ低くする"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "揺れ中に火を消しに行かなくていい理由は？",
                        options: ["消火器があるから", "火はすぐ消えるから", "最近のコンロやガスメーターは震度5以上で自動遮断されるから"],
                        correctIndex: 0,
                        explanation: "最近のコンロやガスメーターは震度5以上で自動遮断されます。揺れ中に動くほうが危険なため、消火は揺れが完全に収まってから行いましょう。"
                    ),
                    keyPoint: "揺れ中に火を消しに行かない！コンロは自動遮断される！",
                    additionalFacts: [
                        "消火は揺れが完全に収まってから行う",
                        "揺れ中の移動は転倒・落下物でむしろ危険"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "揺れている間に絶対にしてはいけないことは？", systemImage: "exclamationmark.triangle.fill",
                    options: ["頭を守る", "姿勢を低くする", "動き回る"],
                    correctIndex: 2, explanation: "「揺れている間は動かない、まず身を守る」が鉄則です。落下物や転倒家具に当たる危険があるため、揺れが収まるまでその場で身を守りましょう。"),
                ConfirmQuizItem(question: "「落ちてこない・倒れてこない・移動してこない」場所に身を寄せる理由は？", systemImage: "house.fill",
                    options: ["助けを呼びやすいから", "その場所が最も安全だから", "揺れが早く収まるから"],
                    correctIndex: 1, explanation: "この3つの条件を満たす場所が地震時に最も安全です。揺れが収まるまでその場所から動かないことが命を守る初動です。"),
                ConfirmQuizItem(question: "テーブルの下に隠れる時、机の脚を握る理由は？", systemImage: "hand.raised.fill",
                    options: ["机が動いても一緒に守られるため", "揺れを感じるため", "体を安定させるため"],
                    correctIndex: 0, explanation: "家の中では丈夫な机の下に潜り、机の脚をしっかり握ることで机が動いても落下物から頭を守り続けることができます。"),
                ConfirmQuizItem(question: "揺れ中に火を消しに行かなくていい理由は？", systemImage: "flame.fill",
                    options: ["消火器があるから", "火はすぐ消えるから", "最近のコンロやガスメーターは震度5以上で自動遮断されるから"],
                    correctIndex: 2, explanation: "最近のコンロやガスメーターは震度5以上で自動遮断されます。揺れ中に動くほうが危険なため、消火は揺れが完全に収まってから行いましょう。"),
                ConfirmQuizItem(question: "テーブルがない場合に頭を守る正しい方法は？", systemImage: "person.fill.questionmark",
                    options: ["カバンや座布団で頭を保護し姿勢を低くする", "窓から外の様子を確認する", "壁際に立って待つ"],
                    correctIndex: 0, explanation: "机がない場合はカバンや座布団で頭を保護し、姿勢を低くすることで落下物から身を守ることができます。"),
            ]
        ),

        GuideQuestSection(
            id: "gq_eq_1",
            title: "建物倒壊から逃れる避難の判断",
            subtitle: "揺れが収まった後、自宅に留まるか外に出るかの判断基準",
            icon: "building.2.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "1981年6月以前の建物が危険な理由は？",
                        options: ["修理されていないから", "古くて汚いから", "旧耐震基準のため倒壊の危険が高いから"],
                        correctIndex: 2,
                        explanation: "1981年6月以前の建物は旧耐震基準で建てられており、大きな地震で倒壊する危険が高いです。揺れが収まったら直ちに屋外の安全な広場へ避難しましょう。"
                    ),
                    keyPoint: "1981年6月以前の建物は揺れが収まったら直ちに屋外へ避難！",
                    additionalFacts: [
                        "旧耐震基準の建物は倒壊リスクが特に高い",
                        "揺れが収まったら直ちに広い安全な場所へ移動",
                        "土砂災害・津波リスクのある地域も即座に避難を開始"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "新しい建物でも即避難すべきサインは？",
                        options: ["ドアが重くなっている", "壁や柱に大きな亀裂が入っている", "窓が曇っている"],
                        correctIndex: 1,
                        explanation: "建物の新旧に関わらず、壁や柱に大きな亀裂が入っていれば倒壊の危険があります。土砂災害・津波リスクのある地域でも即座に避難を開始してください。"
                    ),
                    keyPoint: "壁や柱に大きな亀裂が入っていたら新しい家でも即避難！",
                    additionalFacts: [
                        "目で見える損傷が安全判断の最重要サイン",
                        "就寝中の倒壊・家具転倒は死亡率が跳ね上がる",
                        "寝室の家具固定は最優先事項"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "在宅避難を選べる条件として正しいのは？",
                        options: ["テレビで情報が見られる", "家族がそろっている", "家が安全で1週間分の食料と水の備蓄がある"],
                        correctIndex: 2,
                        explanation: "在宅避難は家が安全で損傷がなく、食料・水などの備蓄が1週間分ある場合にのみ選択できます。条件を満たさない場合は避難所へ行きましょう。"
                    ),
                    keyPoint: "在宅避難は1週間分の備蓄がある場合のみ選択できる！",
                    additionalFacts: [
                        "家が安全・無損傷であることが前提条件",
                        "条件を満たさない場合は迷わず避難所へ"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "1981年6月以前の建物が危険な理由は？", systemImage: "building.2.fill",
                    options: ["修理されていないから", "古くて汚いから", "旧耐震基準のため倒壊の危険が高いから"],
                    correctIndex: 2, explanation: "1981年6月以前の建物は旧耐震基準で建てられており、大きな地震で倒壊する危険が高いです。揺れが収まったら直ちに屋外の安全な広場へ避難しましょう。"),
                ConfirmQuizItem(question: "新しい建物でも即避難すべきサインは？", systemImage: "exclamationmark.triangle.fill",
                    options: ["ドアが重くなっている", "壁や柱に大きな亀裂が入っている", "窓が曇っている"],
                    correctIndex: 1, explanation: "建物の新旧に関わらず、壁や柱に大きな亀裂が入っていれば倒壊の危険があります。土砂災害・津波リスクのある地域でも即座に避難を開始してください。"),
                ConfirmQuizItem(question: "就寝中の地震が特に危険な理由は？", systemImage: "bed.double.fill",
                    options: ["無防備な時に建物倒壊や家具転倒が起きると死亡率が跳ね上がるから", "暗くて逃げにくいから", "寝ていると揺れに気づかないから"],
                    correctIndex: 0, explanation: "建物の倒壊や家具の転倒は就寝中など無防備な時間帯に発生すると死亡率が大幅に上がります。そのため寝室の家具固定は最優先事項です。"),
                ConfirmQuizItem(question: "在宅避難を選べる条件として正しいのは？", systemImage: "house.fill",
                    options: ["テレビで情報が見られる", "家族がそろっている", "家が安全で1週間分の食料と水の備蓄がある"],
                    correctIndex: 2, explanation: "在宅避難は家が安全で損傷がなく、食料・水などの備蓄が1週間分ある場合にのみ選択できます。条件を満たさない場合は避難所へ行きましょう。"),
                ConfirmQuizItem(question: "揺れが収まった後、旧耐震基準の建物にいたらどうすべき？", systemImage: "figure.run",
                    options: ["直ちに屋外の安全な広場へ避難する", "しばらく室内で様子を見る", "2階へ移動する"],
                    correctIndex: 0, explanation: "1981年6月以前の旧耐震基準の建物は倒壊リスクが高いため、揺れが収まったら直ちに屋外の安全な場所へ避難することが重要です。"),
            ]
        ),

        GuideQuestSection(
            id: "gq_eq_2",
            title: "街中・オフィス街での落下物回避",
            subtitle: "外出先での地震は上空からの脅威が大きくなる",
            icon: "building.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "ビル街で地震が起きた時に最も危険なものは？",
                        options: ["街路樹の倒木", "道路上の自動車", "窓ガラス・看板・外壁タイルの落下"],
                        correctIndex: 2,
                        explanation: "ビル街で最も危険なのは窓ガラスの破片、看板、外壁タイルの落下です。広範囲に飛び散るため建物から離れるか、丈夫なビルの中に一時避難しましょう。"
                    ),
                    keyPoint: "ビル街では建物から離れるか、丈夫なビルの中へ一時避難！",
                    additionalFacts: [
                        "窓ガラス・看板・外壁タイルは広範囲に飛び散る",
                        "建物の入口付近も落下物の危険がある",
                        "頭を守りながら素早く安全な場所へ移動する"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "住宅街で地震の際に即座に離れるべきものは？",
                        options: ["ブロック塀・石塀・自動販売機", "木造の建物の壁", "電柱"],
                        correctIndex: 0,
                        explanation: "ブロック塀・石塀・自動販売機は強い揺れで根元から倒れることが多く非常に危険です。揺れを感じたらすぐにそばから離れましょう。"
                    ),
                    keyPoint: "住宅街ではブロック塀・石塀・自動販売機のそばからすぐ離れる！",
                    additionalFacts: [
                        "これらは強い揺れで根元から倒れることが多い",
                        "倒れる方向は予測できないので素早く距離を取る"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "地下街で停電した時の正しい行動は？",
                        options: ["その場に座って救助を待つ", "非常照明が点灯するまで落ち着いて待ち壁づたいに避難する", "すぐに出口へ走って逃げる"],
                        correctIndex: 2,
                        explanation: "地下街は比較的安全な構造です。停電しても非常照明が点灯するまで落ち着いて待ち、壁づたいに出口へ向かいましょう。"
                    ),
                    keyPoint: "地下街は比較的安全。非常照明が点灯するまで落ち着いて待つ！",
                    additionalFacts: [
                        "デパートやスーパーでは陳列棚から離れ柱や階段の踊り場へ",
                        "地下街は構造上比較的安全だが慌てず行動する"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "ビル街で地震が起きた時に最も危険なものは？", systemImage: "building.fill",
                    options: ["街路樹の倒木", "道路上の自動車", "窓ガラス・看板・外壁タイルの落下"],
                    correctIndex: 2, explanation: "ビル街で最も危険なのは窓ガラスの破片、看板、外壁タイルの落下です。広範囲に飛び散るため建物から離れるか、丈夫なビルの中に一時避難しましょう。"),
                ConfirmQuizItem(question: "住宅街で地震の際に即座に離れるべきものは？", systemImage: "exclamationmark.triangle.fill",
                    options: ["ブロック塀・石塀・自動販売機", "木造の建物の壁", "電柱"],
                    correctIndex: 0, explanation: "ブロック塀・石塀・自動販売機は強い揺れで根元から倒れることが多く非常に危険です。揺れを感じたらすぐにそばから離れましょう。"),
                ConfirmQuizItem(question: "デパートやスーパーで地震が起きた時の正しい行動は？", systemImage: "cart.fill",
                    options: ["その場に寝転ぶ", "すぐに出口へ走る", "陳列棚から離れ柱や階段の踊り場へ身を寄せる"],
                    correctIndex: 2, explanation: "デパートやスーパーでは陳列棚の商品落下やショーケースの破損に注意し、階段の踊り場や柱のそばに身を寄せて揺れが収まるのを待ちましょう。"),
                ConfirmQuizItem(question: "地下街で停電した時の正しい行動は？", systemImage: "lightbulb.fill",
                    options: ["非常照明が点灯するまで落ち着いて待ち壁づたいに避難する", "その場に座って救助を待つ", "すぐに出口へ走って逃げる"],
                    correctIndex: 0, explanation: "地下街は比較的安全な構造です。停電しても非常照明が点灯するまで落ち着いて待ち、壁づたいに出口へ向かいましょう。"),
                ConfirmQuizItem(question: "ビル街で落下物から身を守る正しい行動は？", systemImage: "shield.fill",
                    options: ["道路の中央に移動する", "建物から離れるか丈夫なビルの中に一時避難する", "建物の入口付近に立つ"],
                    correctIndex: 1, explanation: "ビル街では窓ガラスや看板が広範囲に飛散します。建物から離れるか、丈夫なビルの内部に一時避難することで落下物から身を守れます。"),
            ]
        ),

        GuideQuestSection(
            id: "gq_eq_3",
            title: "エレベーターでの閉じ込め対策",
            subtitle: "エレベーター内で大きな揺れに遭遇した際の行動ルール",
            icon: "elevator",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "エレベーター内で揺れを感じたら最初にすべきことは？",
                        options: ["ドアを手でこじ開ける", "全ての行先階ボタンをすぐに押す", "非常ベルを鳴らして待つ"],
                        correctIndex: 1,
                        explanation: "揺れを感じたらすぐに全ての行先階ボタンを押し、最初に止まった階で即座に降りて階段で避難しましょう。エレベーター内にいる時間を最短にすることが最優先です。"
                    ),
                    keyPoint: "揺れを感じたら全ての行先階ボタンをすぐに押す！",
                    additionalFacts: [
                        "最初に止まった階で即座に降りて階段で避難",
                        "エレベーター内にいる時間を最短にすることが最優先",
                        "震度5弱以上でエレベーターは自動停止する"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "エレベーターに閉じ込められた場合の正しい行動は？",
                        options: ["無理にドアをこじ開ける", "インターホンで救助要請し体力を温存して待つ", "大声で叫び続けて助けを求める"],
                        correctIndex: 1,
                        explanation: "閉じ込められたら無理に扉を開けようとせず、インターホンで救助を要請して体力を温存することが重要です。"
                    ),
                    keyPoint: "閉じ込められたら扉を無理に開けず、インターホンで救助要請！",
                    additionalFacts: [
                        "体力を温存して救助を待つことが生存の鍵",
                        "復旧には安全点検が必要なため半日〜数日かかる",
                        "暗闇と孤立感が最大のストレス要因"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "閉じ込めに備えてカバンに入れておくべきものは？",
                        options: ["食料と水", "小型ライト・モバイルバッテリー・携帯トイレ", "ロープと工具"],
                        correctIndex: 1,
                        explanation: "小型ライト・モバイルバッテリー・携帯トイレを備えておくことで閉じ込め時間が長くなっても精神的安定につながります。"
                    ),
                    keyPoint: "カバンに小型ライト・モバイルバッテリー・携帯トイレを常備！",
                    additionalFacts: [
                        "閉じ込め時間が長くなっても精神的安定につながる",
                        "暗闇への備えが冷静な判断力を保つ"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "エレベーター内で揺れを感じたら最初にすべきことは？", systemImage: "elevator",
                    options: ["ドアを手でこじ開ける", "全ての行先階ボタンをすぐに押す", "非常ベルを鳴らして待つ"],
                    correctIndex: 1, explanation: "揺れを感じたらすぐに全ての行先階ボタンを押し、最初に止まった階で即座に降りて階段で避難しましょう。"),
                ConfirmQuizItem(question: "エレベーターに閉じ込められた場合の正しい行動は？", systemImage: "lock.fill",
                    options: ["無理にドアをこじ開ける", "インターホンで救助要請し体力を温存して待つ", "大声で叫び続けて助けを求める"],
                    correctIndex: 1, explanation: "閉じ込められたら無理に扉を開けようとせず、インターホンで救助を要請して体力を温存することが重要です。"),
                ConfirmQuizItem(question: "震度5弱以上でエレベーターが止まった後、復旧にかかる時間は？", systemImage: "clock.fill",
                    options: ["数分〜30分", "1時間以内", "半日〜数日"],
                    correctIndex: 2, explanation: "震度5弱以上の揺れでエレベーターは自動停止します。安全点検が必要なため復旧には半日から数日かかることを覚悟しておきましょう。"),
                ConfirmQuizItem(question: "閉じ込めに備えてカバンに入れておくべきものは？", systemImage: "bag.fill",
                    options: ["小型ライト・モバイルバッテリー・携帯トイレ", "ロープと工具", "食料と水"],
                    correctIndex: 0, explanation: "小型ライト・モバイルバッテリー・携帯トイレを備えておくことで閉じ込め時間が長くなっても精神的安定につながります。"),
                ConfirmQuizItem(question: "エレベーターに閉じ込められた時に体力を温存する理由は？", systemImage: "bolt.heart.fill",
                    options: ["眠くなるから", "救助まで長時間かかる可能性があるから", "運動になるから"],
                    correctIndex: 1, explanation: "エレベーターの復旧には半日〜数日かかることがあります。無駄に体力を使わず、インターホンで救助を要請して静かに待つことが生存の鍵です。"),
            ]
        ),
        
        GuideQuestSection(
            id: "gq_eq_4",
            title: "運転中の事故と二次被害の防止",
            subtitle: "走行中に地震に遭った際、自分と周囲の安全を守る",
            icon: "car.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "運転中に地震を感じた時、まず何をすべき？",
                        options: ["急ブレーキで止まる", "すぐに車を降りて逃げる", "ハザードランプを点灯し徐々に減速して左側に停車する"],
                        correctIndex: 2,
                        explanation: "急ブレーキは後続車との追突事故を招きます。ハザードランプを点灯して周囲に異常を知らせ、徐々に減速しながら道路の左側に安全に停車しましょう。"
                    ),
                    keyPoint: "急ブレーキはNG！ハザードを点灯して徐々に左側へ停車！",
                    additionalFacts: [
                        "急停車は後続車との追突事故を招く",
                        "橋やトンネル付近は避け、駐車場や空き地に停車する",
                        "停車後はエンジンを切る"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "車を離れる時にキーをつけたままにする理由は？",
                        options: ["バッテリーを守るため", "緊急車両の通行を妨げる場合に車を移動できるようにするため", "キーを忘れないため"],
                        correctIndex: 1,
                        explanation: "避難のために車を離れる際はキーをつけたまま・ドアロックなしにすることで緊急車両の通行を妨げる場合に第三者が車を移動できます。"
                    ),
                    keyPoint: "キーはつけたまま・ドアロックなし・窓を閉めて離れる！",
                    additionalFacts: [
                        "緊急車両の通行を確保するためのルール",
                        "窓は閉めた状態で離れる",
                        "車内に連絡先メモを残しておく"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "車を離れる前に車内に残しておくと後処理が楽になるものは？",
                        options: ["連絡先を書いたメモ", "非常食", "貴重品"],
                        correctIndex: 0,
                        explanation: "車を離れる際に車内に連絡先を書いたメモを残しておくと、事後の処理や照合がスムーズになります。"
                    ),
                    keyPoint: "車内に連絡先を書いたメモを残しておく！",
                    additionalFacts: [
                        "事後の処理・照合がスムーズになる",
                        "車を離れた後は徒歩で安全な場所へ避難する"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "運転中に地震を感じた時、まず何をすべき？", systemImage: "car.fill",
                    options: ["急ブレーキで止まる", "すぐに車を降りて逃げる", "ハザードランプを点灯し徐々に減速して左側に停車する"],
                    correctIndex: 2, explanation: "急ブレーキは後続車との追突事故を招きます。ハザードランプを点灯して周囲に異常を知らせ、徐々に減速しながら道路の左側に安全に停車しましょう。"),
                ConfirmQuizItem(question: "車を離れる時にキーをつけたままにする理由は？", systemImage: "key.fill",
                    options: ["バッテリーを守るため", "緊急車両の通行を妨げる場合に車を移動できるようにするため", "キーを忘れないため"],
                    correctIndex: 1, explanation: "避難のために車を離れる際はキーをつけたまま・ドアロックなしにすることで緊急車両の通行を妨げる場合に第三者が車を移動できます。"),
                ConfirmQuizItem(question: "車を離れる際にドアロックをしてはいけない理由は？", systemImage: "lock.open.fill",
                    options: ["緊急車両の通行を確保するため車を移動できる状態にするため", "電池が切れるから", "鍵が壊れるから"],
                    correctIndex: 0, explanation: "ドアロックをしないことで緊急車両が通行できない場合に車を移動できます。窓は閉めた状態で、キーをつけたまま離れましょう。"),
                ConfirmQuizItem(question: "地震時に車を停める場所として避けるべきなのは？", systemImage: "exclamationmark.triangle.fill",
                    options: ["道路の左側", "橋やトンネルの付近", "空き地や駐車場"],
                    correctIndex: 1, explanation: "橋やトンネルは地震で崩落する危険があります。可能な限り駐車場や空き地に車を入れて停車しましょう。"),
                ConfirmQuizItem(question: "車内に連絡先メモを残しておく理由は？", systemImage: "note.text",
                    options: ["警察に見せるため", "家族に連絡するため", "事後の処理・照合がスムーズになるため"],
                    correctIndex: 2, explanation: "車を離れる際に車内に連絡先を書いたメモを残しておくと、事後の処理や照合がスムーズになります。"),
            ]
        ),
        
        GuideQuestSection(
            id: "gq_eq_5",
            title: "二次被害を食い止める設備の処置",
            subtitle: "避難を開始する前に家屋内の設備を適切に処理する",
            icon: "bolt.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "避難前にブレーカーを落とす理由は？",
                        options: ["避難所で電気が使えるようにするため", "電気復旧時に損傷した家電から出火する通電火災を防ぐため", "電気代を節約するため"],
                        correctIndex: 1,
                        explanation: "電気が復旧した際に損傷した家電から出火する「通電火災」を防ぐため、避難前には必ずブレーカーを落としましょう。"
                    ),
                    keyPoint: "避難する際は必ずブレーカーを落とす！通電火災を防ぐ！",
                    additionalFacts: [
                        "通電火災は阪神大震災の出火原因の多くを占めた",
                        "電気復旧時に損傷した家電から出火する",
                        "感震ブレーカーの設置も有効な対策"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "震度5弱以上の後にトイレをすぐ流してはいけない理由は？",
                        options: ["水道代が高くなるから", "浄水場が停止しているから", "配管が破損していると階下への水漏れや逆流の原因になるから"],
                        correctIndex: 2,
                        explanation: "大きな揺れで配管が破損している可能性があります。すぐに流すと階下への水漏れや逆流の原因になるため、配管の安全確認が取れてから使用しましょう。"
                    ),
                    keyPoint: "震度5弱以上の後はトイレをすぐに流さない！",
                    additionalFacts: [
                        "配管が破損している可能性がある",
                        "流すと階下への水漏れや逆流の原因になる",
                        "配管の安全確認が取れてから使用する"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "最近のマイコンメーターの特徴は？",
                        options: ["揺れを感知して自動遮断される", "電気と連動して止まる", "手動で操作が必要"],
                        correctIndex: 0,
                        explanation: "最近のマイコンメーターは揺れを感知して自動遮断されることが多いですが、念のため手動でも元栓を確認することが安心につながります。"
                    ),
                    keyPoint: "ガスのマイコンメーターは自動遮断されるが念のため確認！",
                    additionalFacts: [
                        "念のため手動でも元栓を確認することが安心",
                        "断水に備えてお風呂に水を溜めるのも有効",
                        "揺れで浴槽が破損するリスクもあるため注意"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "避難前にブレーカーを落とす理由は？", systemImage: "bolt.fill",
                    options: ["避難所で電気が使えるようにするため", "電気復旧時に損傷した家電から出火する通電火災を防ぐため", "電気代を節約するため"],
                    correctIndex: 1, explanation: "電気が復旧した際に損傷した家電から出火する「通電火災」を防ぐため、避難前には必ずブレーカーを落としましょう。"),
                ConfirmQuizItem(question: "震度5弱以上の後にトイレをすぐ流してはいけない理由は？", systemImage: "toilet.fill",
                    options: ["水道代が高くなるから", "浄水場が停止しているから", "配管が破損していると階下への水漏れや逆流の原因になるから"],
                    correctIndex: 2, explanation: "大きな揺れで配管が破損している可能性があります。すぐに流すと階下への水漏れや逆流の原因になるため、配管の安全確認が取れてから使用しましょう。"),
                ConfirmQuizItem(question: "最近のマイコンメーターの特徴は？", systemImage: "gauge.fill",
                    options: ["揺れを感知して自動遮断される", "電気と連動して止まる", "手動で操作が必要"],
                    correctIndex: 0, explanation: "最近のマイコンメーターは揺れを感知して自動遮断されることが多いですが、念のため手動でも元栓を確認することが安心につながります。"),
                ConfirmQuizItem(question: "通電火災とは何？", systemImage: "flame.fill",
                    options: ["ガス漏れによる火災", "雷が落ちて起きる火災", "電気が復旧した時に損傷した家電から起きる火災"],
                    correctIndex: 2, explanation: "通電火災は停電復旧時に損傷した家電や配線から出火する火災です。これを防ぐために避難前に必ずブレーカーを落とすことが重要です。"),
                ConfirmQuizItem(question: "断水に備えてお風呂に水を溜める際の注意点は？", systemImage: "bathtub.fill",
                    options: ["揺れで浴槽が破損するリスクもあることを知っておく", "蓋を開けたままにする", "熱いお湯を入れる"],
                    correctIndex: 0, explanation: "断水に備えてお風呂に水を溜めることは有効ですが、揺れで浴槽が破損するリスクもあるため注意が必要です。"),
            ]
        ),
        
        GuideQuestSection(
            id: "gq_eq_6",
            title: "津波・土砂災害からの決断的避難",
            subtitle: "特定の自然環境下では一瞬の迷いが命取りになる",
            icon: "wave.3.right.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "海岸付近で揺れを感じたらすべきことは？",
                        options: ["海の様子を確認してから判断する", "津波警報を待たずに直ちに高台や避難ビルへ逃げる", "津波警報が出るまで様子を見る"],
                        correctIndex: 1,
                        explanation: "津波は警報が間に合わない場合があり、引き波なしで突然来ることもあります。海岸付近で揺れを感じたら警報を待たずに直ちに高台へ避難しましょう。"
                    ),
                    keyPoint: "津波警報を待たずに直ちに高台や避難ビルへ避難！",
                    additionalFacts: [
                        "津波は引き波なしで突然来ることがある",
                        "警報が間に合わない場合もある",
                        "「揺れ＝逃げる」を鉄則とする"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "津波避難の鉄則「1cmでも高く・1秒でも早く」が意味することは？",
                        options: ["完璧な避難場所を探すこと", "少しでも高い場所へ少しでも早く逃げることが命を救う", "家族と一緒に逃げること"],
                        correctIndex: 1,
                        explanation: "「1cmでも高く、1秒でも早く」が津波避難の鉄則です。着替えや荷物の準備よりも移動を最優先にして高い場所へ逃げましょう。"
                    ),
                    keyPoint: "「1cmでも高く・1秒でも早く」が津波避難の鉄則！",
                    additionalFacts: [
                        "着替えや荷物の準備より移動を最優先",
                        "津波は繰り返し襲ってくる",
                        "警報が完全解除されるまで絶対に戻らない"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "崖や急傾斜地の近くで揺れが収まった後も危険な理由は？",
                        options: ["地盤が緩んで土砂崩れが発生しやすいから", "建物が遅れて倒壊するから", "余震が来るから"],
                        correctIndex: 0,
                        explanation: "揺れによって地盤が緩んでいるため、揺れが収まった後も土砂崩れが発生しやすい状態が続きます。速やかに斜面から離れた安全な場所へ移動しましょう。"
                    ),
                    keyPoint: "崖・急傾斜地は揺れ後も土砂崩れの危険がある！すぐ離れる！",
                    additionalFacts: [
                        "揺れが収まっても地盤が緩んでいるため油断禁物",
                        "速やかに斜面から離れた安全な場所へ移動する"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "海岸付近で揺れを感じたらすべきことは？", systemImage: "wave.3.right.fill",
                    options: ["海の様子を確認してから判断する", "津波警報を待たずに直ちに高台や避難ビルへ逃げる", "津波警報が出るまで様子を見る"],
                    correctIndex: 1, explanation: "津波は警報が間に合わない場合があり、引き波なしで突然来ることもあります。海岸付近で揺れを感じたら警報を待たずに直ちに高台へ避難しましょう。"),
                ConfirmQuizItem(question: "津波避難の鉄則「1cmでも高く・1秒でも早く」が意味することは？", systemImage: "arrow.up.fill",
                    options: ["完璧な避難場所を探すこと", "少しでも高い場所へ少しでも早く逃げることが命を救う", "家族と一緒に逃げること"],
                    correctIndex: 1, explanation: "「1cmでも高く、1秒でも早く」が津波避難の鉄則です。着替えや荷物の準備よりも移動を最優先にして高い場所へ逃げましょう。"),
                ConfirmQuizItem(question: "津波が繰り返し襲ってくることを踏まえた正しい行動は？", systemImage: "arrow.counterclockwise.fill",
                    options: ["波が引いたら様子を見に行く", "第一波が来たら戻る", "警報が完全解除されるまで絶対に元の場所に戻らない"],
                    correctIndex: 2, explanation: "津波は繰り返し襲ってくることがあり、第二波・第三波の方が大きいこともあります。警報が完全に解除されるまで絶対に元の場所へ戻ってはいけません。"),
                ConfirmQuizItem(question: "崖や急傾斜地の近くで揺れが収まった後も危険な理由は？", systemImage: "mountain.2.fill",
                    options: ["地盤が緩んで土砂崩れが発生しやすいから", "建物が遅れて倒壊するから", "余震が来るから"],
                    correctIndex: 0, explanation: "揺れによって地盤が緩んでいるため、揺れが収まった後も土砂崩れが発生しやすい状態が続きます。速やかに斜面から離れた安全な場所へ移動しましょう。"),
                ConfirmQuizItem(question: "津波避難で荷物より移動を優先する理由は？", systemImage: "figure.run",
                    options: ["1秒でも早く高台へ逃げることが生存率を上げるから", "荷物は重いから", "荷物は後で取りに来られるから"],
                    correctIndex: 0, explanation: "津波は非常に速く迫ってきます。着替えや荷物の準備に時間をかけるより、1秒でも早く高い場所へ移動することが命を守ることにつながります。"),
            ]
        ),
        
        GuideQuestSection(
            id: "gq_eq_7",
            title: "瓦礫に挟まれた・閉じ込められた時の生存術",
            subtitle: "倒壊物の下敷きになった際、救助を待つための正しい知識",
            icon: "person.fill.questionmark",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "瓦礫に閉じ込められた時、大声で叫び続けてはいけない理由は？",
                        options: ["救助隊が混乱するから", "声が届かないから", "体力を消耗し粉塵を吸い込む危険があるから"],
                        correctIndex: 2,
                        explanation: "大声で叫び続けると体力を消耗し、粉塵を吸い込む危険があります。ホイッスルを吹くか固い物でドアや壁を叩いて音で知らせる方が効果的です。"
                    ),
                    keyPoint: "大声で叫び続けない！ホイッスルか固い物で音を出す！",
                    additionalFacts: [
                        "叫ぶと体力を消耗し粉塵を吸い込む危険がある",
                        "ホイッスルは少ない息で遠くまで届く高周波音が出せる",
                        "固い物でドアや壁を叩いて居場所を知らせる"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "ホイッスルが閉じ込め時の最強ツールといわれる理由は？",
                        options: ["少ない息でも遠くまで届く高周波音が出せるから", "大きな音が出るから", "使い方が簡単だから"],
                        correctIndex: 0,
                        explanation: "ホイッスルは少ない息でも高周波の音が遠くまで響くため、体力を温存しながら救助を求めることができます。枕元やカバンに常備しておきましょう。"
                    ),
                    keyPoint: "ホイッスルは少ない息で遠くまで届く生存率を上げる最強ツール！",
                    additionalFacts: [
                        "体力を温存しながら救助を求めることができる",
                        "枕元やカバンに常備しておくことが重要",
                        "LEDライトも暗闇での不安を和らげるために有効"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "スマホがある場合に閉じ込め時で有効な行動は？",
                        options: ["音楽を聴いて落ち着く", "懐中電灯として使い続ける", "SNSで位置情報と状況を発信し「#救助」を活用する"],
                        correctIndex: 2,
                        explanation: "SNSで位置情報と状況を発信し「#救助」のハッシュタグを活用することで救助隊や周囲の人に状況を伝えられます。発信後は機内モードでバッテリーを節約しましょう。"
                    ),
                    keyPoint: "スマホでSNS発信と「#救助」ハッシュタグを活用！",
                    additionalFacts: [
                        "位置情報と状況をSNSで発信する",
                        "発信後は機内モードでバッテリーを節約",
                        "音とデジタルの両方で救助信号を出す"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "瓦礫に閉じ込められた時、大声で叫び続けてはいけない理由は？", systemImage: "mic.slash.fill",
                    options: ["救助隊が混乱するから", "声が届かないから", "体力を消耗し粉塵を吸い込む危険があるから"],
                    correctIndex: 2, explanation: "大声で叫び続けると体力を消耗し、粉塵を吸い込む危険があります。ホイッスルを吹くか固い物でドアや壁を叩いて音で知らせる方が効果的です。"),
                ConfirmQuizItem(question: "ホイッスルが閉じ込め時の最強ツールといわれる理由は？", systemImage: "bell.fill",
                    options: ["少ない息でも遠くまで届く高周波音が出せるから", "大きな音が出るから", "使い方が簡単だから"],
                    correctIndex: 0, explanation: "ホイッスルは少ない息でも高周波の音が遠くまで響くため、体力を温存しながら救助を求めることができます。枕元やカバンに常備しておきましょう。"),
                ConfirmQuizItem(question: "閉じ込められた時にLEDライトを備えておく理由は？", systemImage: "flashlight.on.fill",
                    options: ["読書をするため", "救助隊を呼ぶため", "暗闇での不安を和らげ冷静さを保てるから"],
                    correctIndex: 2, explanation: "暗闇は不安と判断力の低下を引き起こします。LEDライトがあるだけで精神的安定を保ちやすくなり、落ち着いて行動できます。"),
                ConfirmQuizItem(question: "スマホがある場合に閉じ込め時で有効な行動は？", systemImage: "iphone.fill",
                    options: ["音楽を聴いて落ち着く", "SNSで位置情報と状況を発信し「#救助」を活用する", "懐中電灯として使い続ける"],
                    correctIndex: 1, explanation: "SNSで位置情報と状況を発信し「#救助」のハッシュタグを活用することで救助隊や周囲の人に状況を伝えられます。発信後は機内モードでバッテリーを節約しましょう。"),
                ConfirmQuizItem(question: "瓦礫の中で固い物でドアや壁を叩く目的は？", systemImage: "hammer.fill",
                    options: ["体を温めるため", "壁を壊して脱出するため", "音で自分の居場所を救助隊に知らせるため"],
                    correctIndex: 2, explanation: "大声を出さずに固い物でドアや壁を叩くことで、少ない体力で自分の居場所を周囲に知らせることができます。"),
            ]
        ),
        
        GuideQuestSection(
            id: "gq_eq_8",
            title: "クラッシュ症候群の危険と応急救護",
            subtitle: "下敷きになった人を助ける際、善意が逆効果になるリスク",
            icon: "cross.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "2時間以上挟まれている人をすぐ助け出してはいけない理由は？",
                        options: ["急に圧迫を解くと溜まった毒素が全身に回り死亡する危険があるから", "骨折している可能性があるから", "体が固まっていて動かせないから"],
                        correctIndex: 0,
                        explanation: "長時間圧迫された部位には毒素が溜まっており、急に解放すると「クラッシュ症候群」により死亡する危険があります。まず救助隊を呼ぶことが最優先です。"
                    ),
                    keyPoint: "2時間以上挟まれている人はむやみに助け出さない！",
                    additionalFacts: [
                        "急に圧迫を解くと溜まった毒素が全身に回り死亡する危険がある",
                        "まず救助隊を呼ぶことが最優先",
                        "挟まれたまま飲める範囲で大量の水（1L以上）を飲ませる"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "挟まれている人に大量の水を飲ませる理由は？",
                        options: ["体温を下げるため", "血中の毒素濃度を下げるため", "脱水症状を防ぐため"],
                        correctIndex: 1,
                        explanation: "挟まれたままの状態で大量の水（1L以上）を飲ませることで血中の毒素濃度を薄める応急処置になります。救助隊が到着するまでこの処置を継続しましょう。"
                    ),
                    keyPoint: "挟まれたまま大量の水（1L以上）を飲ませて毒素濃度を下げる！",
                    additionalFacts: [
                        "血中の毒素濃度を薄めることが唯一の応急処置",
                        "水が手元にない場合は救助を最優先に待つ",
                        "救助隊が到着するまでこの処置を継続する"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "救出後に尿がコーラ色になった時の正しい対応は？",
                        options: ["水をたくさん飲ませる", "様子を見る", "直ちに透析可能な病院へ搬送する"],
                        correctIndex: 2,
                        explanation: "尿の色がコーラ色になったり尿が出なくなった場合は腎臓が危機状態のサインです。元気そうに見えても直ちに透析可能な病院へ搬送してください。"
                    ),
                    keyPoint: "救出後に尿がコーラ色・尿が出ない場合は直ちに透析可能な病院へ！",
                    additionalFacts: [
                        "元気そうに見えても内部で臓器が危機状態の可能性がある",
                        "救出後の経過観察が命を左右する",
                        "止血帯法は30分に一度緩めて組織死を防ぐ"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "2時間以上挟まれている人をすぐ助け出してはいけない理由は？", systemImage: "exclamationmark.triangle.fill",
                    options: ["急に圧迫を解くと溜まった毒素が全身に回り死亡する危険があるから", "骨折している可能性があるから", "体が固まっていて動かせないから"],
                    correctIndex: 0, explanation: "長時間圧迫された部位には毒素が溜まっており、急に解放すると「クラッシュ症候群」により死亡する危険があります。まず救助隊を呼ぶことが最優先です。"),
                ConfirmQuizItem(question: "挟まれている人に大量の水を飲ませる理由は？", systemImage: "drop.fill",
                    options: ["体温を下げるため", "血中の毒素濃度を下げるため", "脱水症状を防ぐため"],
                    correctIndex: 1, explanation: "挟まれたままの状態で大量の水（1L以上）を飲ませることで血中の毒素濃度を薄める応急処置になります。救助隊が到着するまでこの処置を継続しましょう。"),
                ConfirmQuizItem(question: "救出後に尿がコーラ色になった時の正しい対応は？", systemImage: "cross.fill",
                    options: ["水をたくさん飲ませる", "様子を見る", "直ちに透析可能な病院へ搬送する"],
                    correctIndex: 2, explanation: "尿の色がコーラ色になったり尿が出なくなった場合は腎臓が危機状態のサインです。元気そうに見えても直ちに透析可能な病院へ搬送してください。"),
                ConfirmQuizItem(question: "止血帯法を使う際に30分に一度緩める理由は？", systemImage: "bandage.fill",
                    options: ["血流を確認するため", "組織死を防ぐため", "痛みを和らげるため"],
                    correctIndex: 1, explanation: "止血帯で縛り続けると組織が死滅する危険があります。救助が大幅に遅れる場合のみ使用し、30分に一度は数分緩めて組織死を防ぎましょう。"),
                ConfirmQuizItem(question: "クラッシュ症候群を引き起こすのはどんな状況？", systemImage: "person.fill.questionmark",
                    options: ["頭を強く打った時", "骨折した直後", "2時間以上身体が圧迫され続けた後に急に解放された時"],
                    correctIndex: 2, explanation: "クラッシュ症候群は2時間以上身体が圧迫された後に急に圧迫を解くと、溜まった毒素が全身に回ることで発症します。むやみに助け出さないことが重要です。"),
            ]
        ),
        
        GuideQuestSection(
            id: "gq_eq_9",
            title: "家族と再会するための安否確認と帰宅制限",
            subtitle: "大地震後の大混乱の中で情報を確実にやり取りする方法",
            icon: "person.3.fill",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            loops: [
                GuideLoop(
                    question: GuideQuestion(
                        text: "大規模地震後72時間、一斉帰宅しない理由は？",
                        options: ["道路が渋滞するから", "救助活動の妨げや群集事故による二次被害を防ぐため", "公共交通機関が止まるから"],
                        correctIndex: 1,
                        explanation: "大規模地震後の一斉帰宅は救助活動の妨げとなり群集事故による二次被害を招きます。72時間は安全な場所（勤務先・学校等）に留まることが原則です。"
                    ),
                    keyPoint: "大規模地震後72時間は一斉帰宅せず安全な場所に留まる！",
                    additionalFacts: [
                        "救助活動の妨げや群集事故による二次被害を防ぐ",
                        "勤務先・学校などその場に留まるのが原則",
                        "徒歩帰宅時は災害時帰宅支援ステーションを活用"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "大地震後に電話が繋がらない時の安否確認手段は？",
                        options: ["警察に安否照会する", "固定電話で家族に電話する", "災害用伝言ダイヤル（171）とSNSを活用する"],
                        correctIndex: 2,
                        explanation: "大規模災害時は電話回線がつながらなくなります。「災害用伝言ダイヤル171」やSNS、LINEの「既読」機能を安否確認に活用しましょう。"
                    ),
                    keyPoint: "安否確認は災害用伝言ダイヤル（171）とSNSを使う！",
                    additionalFacts: [
                        "電話回線は大規模災害時につながらなくなる",
                        "LINEの「既読」機能も有効な安否確認手段",
                        "データ通信は電話回線より比較的つながりやすい"
                    ]
                ),
                GuideLoop(
                    question: GuideQuestion(
                        text: "災害用伝言ダイヤル171でメッセージを録音する手順は？",
                        options: ["171→1→被災地の人の電話番号", "171→9→電話番号", "171→0→電話番号"],
                        correctIndex: 0,
                        explanation: "「171→1（録音）→被災地の人の電話番号」というシンプルな手順を事前に家族全員で覚えておきましょう。再生は「171→2」です。"
                    ),
                    keyPoint: "171の使い方：171→1（録音）または2（再生）を覚えておく！",
                    additionalFacts: [
                        "シンプルな手順を事前に家族全員で覚えておく",
                        "再生は「171→2」",
                        "コンビニ等の災害時帰宅支援ステーションで水・トイレ・情報を入手できる"
                    ]
                )
            ],
            confirmItems: [
                ConfirmQuizItem(question: "大規模地震後72時間、一斉帰宅しない理由は？", systemImage: "person.3.fill",
                    options: ["道路が渋滞するから", "救助活動の妨げや群集事故による二次被害を防ぐため", "公共交通機関が止まるから"],
                    correctIndex: 1, explanation: "大規模地震後の一斉帰宅は救助活動の妨げとなり群集事故による二次被害を招きます。72時間は安全な場所（勤務先・学校等）に留まることが原則です。"),
                ConfirmQuizItem(question: "大地震後に電話が繋がらない時の安否確認手段は？", systemImage: "phone.fill",
                    options: ["警察に安否照会する", "固定電話で家族に電話する", "災害用伝言ダイヤル（171）とSNSを活用する"],
                    correctIndex: 2, explanation: "大規模災害時は電話回線がつながらなくなります。「災害用伝言ダイヤル171」やSNS、LINEの「既読」機能を安否確認に活用しましょう。"),
                ConfirmQuizItem(question: "災害用伝言ダイヤル171でメッセージを録音する手順は？", systemImage: "mic.fill",
                    options: ["171→1→被災地の人の電話番号", "171→9→電話番号", "171→0→電話番号"],
                    correctIndex: 0, explanation: "「171→1（録音）→被災地の人の電話番号」というシンプルな手順を事前に家族全員で覚えておきましょう。再生は「171→2」です。"),
                ConfirmQuizItem(question: "徒歩帰宅時に水やトイレ・情報を提供してくれる場所は？", systemImage: "storefront.fill",
                    options: ["コンビニやガソリンスタンドなどの災害時帰宅支援ステーション", "公園や広場", "市役所や区役所"],
                    correctIndex: 0, explanation: "コンビニやガソリンスタンドなどは「災害時帰宅支援ステーション」として水・トイレ・情報を提供してくれます。徒歩帰宅時に積極的に活用しましょう。"),
                ConfirmQuizItem(question: "LINEの「既読」機能が安否確認に有効な理由は？", systemImage: "message.fill",
                    options: ["グループで使えるから", "無料で使えるから", "電話回線が混雑していてもデータ通信で安否を確認できるから"],
                    correctIndex: 2, explanation: "大規模災害時は電話回線が混雑しますがデータ通信は比較的つながりやすいです。LINEの「既読」機能で相手がメッセージを読んだことを確認できます。"),
            ]
        ),
    ]

    static let fire: [GuideQuestSection] = [
       
    ]

    static let flood: [GuideQuestSection] = [
        
    ]

    static let tsunami: [GuideQuestSection] = [
      
    ]
}

struct QuestSection: Identifiable {
    let id: String
    let name: String
    let icon: String
    let color: Color
    let quests: [QuestItem]
}

struct QuestItem: Identifiable {
    let id: String
    let name: String
    let subtitle: String
    let icon: String
    let color: Color
    let guideSection: GuideQuestSection    // ← GuideSectionData から変更
}

// MARK: - Visible section tracking via PreferenceKey

struct SectionAnchorKey: PreferenceKey {
    static var defaultValue: [Int: CGFloat] = [:]
    static func reduce(value: inout [Int: CGFloat], nextValue: () -> [Int: CGFloat]) {
        value.merge(nextValue()) { $1 }
    }
}

// MARK: - Quest Category

enum QuestCategory: String, CaseIterable, Identifiable {
    case earthquake
    case fire
    case flood
    case tsunami

    var id: String { rawValue }

    var name: String {
        switch self {
        case .earthquake: return "地震"
        case .fire:       return "火災"
        case .flood:      return "水害"
        case .tsunami:    return "津波"
        }
    }

    var icon: String {
        switch self {
        case .earthquake: return "waveform.path"
        case .fire:       return "flame.fill"
        case .flood:      return "drop.triangle.fill"
        case .tsunami:    return "water.waves"
        }
    }

    // Bright, friendly, Duolingo-style colors
    var color: Color {
        switch self {
        case .earthquake: return Color(red: 0.98, green: 0.55, blue: 0.22)  // warm orange
        case .fire:       return Color(red: 0.95, green: 0.25, blue: 0.35)  // cheerful red-pink
        case .flood:      return Color(red: 0.22, green: 0.65, blue: 0.95)  // sky blue
        case .tsunami:    return Color(red: 0.18, green: 0.78, blue: 0.72)  // teal-mint
        }
    }

    var darkColor: Color {
        switch self {
        case .earthquake: return Color(red: 0.75, green: 0.35, blue: 0.05)
        case .fire:       return Color(red: 0.72, green: 0.10, blue: 0.18)
        case .flood:      return Color(red: 0.10, green: 0.42, blue: 0.72)
        case .tsunami:    return Color(red: 0.08, green: 0.55, blue: 0.50)
        }
    }

    // Light pastel backgrounds for cards/badges
    var lightColor: Color {
        switch self {
        case .earthquake: return Color(red: 1.0,  green: 0.92, blue: 0.80)
        case .fire:       return Color(red: 1.0,  green: 0.88, blue: 0.90)
        case .flood:      return Color(red: 0.86, green: 0.94, blue: 1.0)
        case .tsunami:    return Color(red: 0.84, green: 0.97, blue: 0.95)
        }
    }

    // MARK: - QuestCategory sections (GuideQuestContent と id を一致させる)

    var sections: [QuestSection] {
        switch self {
        case .earthquake:
            return GuideQuestContent.earthquake.enumerated().map { i, gqs in
                QuestSection(
                    id: "eq_section_\(i)",
                    name: gqs.title,
                    icon: gqs.icon,
                    color: gqs.color,
                    quests: [
                        QuestItem(
                            id: gqs.id,           // ← "gq_eq_0", "gq_eq_1" ... で一致
                            name: gqs.title,
                            subtitle: gqs.subtitle,
                            icon: gqs.icon,
                            color: gqs.color,
                            guideSection: gqs     // ← GuideSectionData の代わりに GuideQuestSection
                        )
                    ]
                )
            }
        case .fire:
            return GuideQuestContent.fire.enumerated().map { i, gqs in
                QuestSection(
                    id: "fire_section_\(i)",
                    name: gqs.title,
                    icon: gqs.icon,
                    color: gqs.color,
                    quests: [
                        QuestItem(
                            id: gqs.id,
                            name: gqs.title,
                            subtitle: gqs.subtitle,
                            icon: gqs.icon,
                            color: gqs.color,
                            guideSection: gqs
                        )
                    ]
                )
            }
        case .flood:
            return GuideQuestContent.flood.enumerated().map { i, gqs in
                QuestSection(
                    id: "flood_section_\(i)",
                    name: gqs.title,
                    icon: gqs.icon,
                    color: gqs.color,
                    quests: [
                        QuestItem(
                            id: gqs.id,
                            name: gqs.title,
                            subtitle: gqs.subtitle,
                            icon: gqs.icon,
                            color: gqs.color,
                            guideSection: gqs
                        )
                    ]
                )
            }
        case .tsunami:
            return GuideQuestContent.tsunami.enumerated().map { i, gqs in
                QuestSection(
                    id: "tsunami_section_\(i)",
                    name: gqs.title,
                    icon: gqs.icon,
                    color: gqs.color,
                    quests: [
                        QuestItem(
                            id: gqs.id,
                            name: gqs.title,
                            subtitle: gqs.subtitle,
                            icon: gqs.icon,
                            color: gqs.color,
                            guideSection: gqs
                        )
                    ]
                )
            }
        }
    }

    var allQuests: [QuestItem] {
        sections.flatMap { $0.quests }
    }
}
