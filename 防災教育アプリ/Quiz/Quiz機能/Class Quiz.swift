//
//  Enum Quiz.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/13.
//

import SwiftUI

// MARK: - Pattern helper
private let answerPattern = [2,3,0,2,0,2,0,3,1,0,2,0,1,1,2,1,3,0]
private func idx(_ i: Int) -> Int { answerPattern[i % answerPattern.count] }

// MARK: - KidsQuizTypes

enum KidsQuizTypes: String, CaseIterable, Identifiable, QuizTypesDisplayable {
    case naturaldisaster
    case preparation
    case evacuation
    case information

    var id: String { rawValue }

    var name: String {
        switch self {
        case .naturaldisaster: return "自然災害"
        case .preparation:     return "事前防災"
        case .evacuation:      return "避難行動"
        case .information:     return "情報・知識"
        }
    }

    var subtitle: String {
        switch self {
        case .naturaldisaster: return "地しん・津波・水害・火山の知識"
        case .preparation:     return "備えと非常持ち出し袋"
        case .evacuation:      return "逃げ方・避難所・助け合い"
        case .information:     return "警報・ハザードマップ・連絡手段"
        }
    }

    var icon: String {
        switch self {
        case .naturaldisaster: return "waveform.path"
        case .preparation:     return "bag.fill"
        case .evacuation:      return "figure.run"
        case .information:     return "antenna.radiowaves.left.and.right"
        }
    }

    var color: Color {
        switch self {
        case .naturaldisaster: return .indigo.opacity(0.6)
        case .preparation:     return .indigo.opacity(0.6)
        case .evacuation:      return .indigo.opacity(0.6)
        case .information:     return .indigo.opacity(0.6)
        }
    }

    var imageName: String {
        switch self {
        case .naturaldisaster: return "waveform.path"
        case .preparation:     return "bag.fill"
        case .evacuation:      return "figure.run"
        case .information:     return "antenna.radiowaves.left.and.right"
        }
    }
}

// MARK: - Kids Quiz Content

enum KidsDisasterQuizContent {

    // MARK: 自然災害（35問）

    static let naturaldisaster: [QuizItem] = [
        QuizItem(question: "じしんがきたら、まず何をする？", options: ["外に走り出る", "頭をまもってかくれる", "窓をあける", "ご飯を食べる"], correctAnswerIndex: idx(0), description: "頭をまもってかくれよう。"),
        QuizItem(question: "じしんのゆれ中にしてはいけないことは？", options: ["低くなる", "あわてて外に飛び出す", "頭をまもる", "たなから離れる"], correctAnswerIndex: idx(1), description: "あわてて外に飛び出してはいけないよ。"),
        QuizItem(question: "じしんのとき、エレベーターを使っていい？", options: ["使っていい", "使ってはいけない", "大人だけ使える", "急げば使える"], correctAnswerIndex: idx(2), description: "エレベーターは使ってはいけないよ。"),
        QuizItem(question: "じしんのとき、ブロックのかべの近くにいたら？", options: ["かべにくっつく", "すぐ遠くに離れる", "かべの上にのる", "そのまま待つ"], correctAnswerIndex: idx(3), description: "ブロックのかべから離れよう。"),
        QuizItem(question: "じしんの後も「よしん」がくることがある。よしんとは？", options: ["大きな地しん", "その後にくる小さな地しん", "台風のこと", "大雨のこと"], correctAnswerIndex: idx(4), description: "よしんは地しんの後にくる小さな揺れだよ。"),
        QuizItem(question: "じしんのとき、たなの上の物が危ない。どうする？", options: ["走って取りに行く", "たなから遠くに離れる", "たなの下にいる", "上を見る"], correctAnswerIndex: idx(5), description: "たなから遠くに離れよう。"),
        QuizItem(question: "じしんのとき、ガスのにおいがしたらどうする？", options: ["火をつける", "窓をあけて外に出る", "そのまま寝る", "水をかける"], correctAnswerIndex: idx(6), description: "窓をあけて外に出よう。"),
        QuizItem(question: "じしんで電気が消えた時、ろうそくを使っていい？", options: ["すぐ使っていい", "火事になる危険があるので使わない方がいい", "いつでも使える", "大人だけ使える"], correctAnswerIndex: idx(7), description: "ろうそくは火事になる危険があるよ。"),
        QuizItem(question: "じしんのとき、一番大切なことは？", options: ["荷物をまとめる", "自分の命をまもる", "写真を撮る", "友だちに知らせる"], correctAnswerIndex: idx(8), description: "自分の命をまもることが一番大切だよ。"),
        QuizItem(question: "大きな地しんの後、海のそばにいたら？", options: ["波を見に行く", "高い場所へ走る", "海で遊ぶ", "およいで逃げる"], correctAnswerIndex: idx(9), description: "高い場所へ走って逃げよう。"),
        QuizItem(question: "津波から逃げる時、どこに向かう？", options: ["海の方向", "高い山や丘の方", "低い場所", "地下"], correctAnswerIndex: idx(10), description: "高い山や丘の方へ逃げよう。"),
        QuizItem(question: "津波はどのくらいの速さで進む？", options: ["歩くくらい", "飛行機に近い速さ", "自転車くらい", "カメの速さ"], correctAnswerIndex: idx(11), description: "津波は飛行機に近いとても速い速さで進むよ。"),
        QuizItem(question: "川の水が急にひいた時、何のサイン？", options: ["晴れのサイン", "津波のサイン", "魚が逃げた", "水がとまった"], correctAnswerIndex: idx(12), description: "川の水が急にひいたら津波のサインだよ。"),
        QuizItem(question: "津波警報が解けた。すぐ海に戻っていい？", options: ["すぐ戻れる", "安全をよく確かめてから戻る", "大人だけ戻れる", "翌日から戻れる"], correctAnswerIndex: idx(13), description: "安全をよく確かめてから戻ろう。"),
        QuizItem(question: "津波は何回もくることがある？", options: ["一回だけ", "何回もくり返しくる", "三回まで", "もうこない"], correctAnswerIndex: idx(14), description: "津波は何回もくり返しくることがあるよ。"),
        QuizItem(question: "大雨の時、川に近づいていい？", options: ["いい", "いけない", "大人となら大丈夫", "浅ければ大丈夫"], correctAnswerIndex: idx(15), description: "大雨の時は川に近づいてはいけないよ。"),
        QuizItem(question: "大雨の時、地下にいたらどうする？", options: ["そのまま待つ", "すぐ地上へ逃げる", "地下でかくれる", "窓をあける"], correctAnswerIndex: idx(16), description: "すぐ地上へ逃げよう。"),
        QuizItem(question: "大雨の「警戒レベル4」が出た時どうする？", options: ["そのまま家にいる", "全員すぐ安全な場所に逃げる", "少し待つ", "テレビを見てから決める"], correctAnswerIndex: idx(17), description: "全員すぐ安全な場所に逃げよう。"),
        QuizItem(question: "大雨の時、川の水が急に増えたらどうする？", options: ["川を見に行く", "川から離れて高い場所へ逃げる", "橋の上で見る", "およいで渡る"], correctAnswerIndex: idx(18), description: "川から離れて高い場所へ逃げよう。"),
        QuizItem(question: "台風の時、外に出てはいけない理由は？", options: ["雨で濡れるから", "風で飛ばされる危険があるから", "暗いから", "寒いから"], correctAnswerIndex: idx(19), description: "風で飛ばされる危険があるよ。"),
        QuizItem(question: "水害の時に長ぐつを履いてはいけない理由は？", options: ["かっこ悪いから", "水が入ると重くて歩けなくなるから", "高いから", "理由はない"], correctAnswerIndex: idx(20), description: "水が入ると重くて歩けなくなるよ。"),
        QuizItem(question: "台風の前に外に出した方がいいものはどれ？", options: ["大きな石", "植木鉢や自転車", "砂", "水"], correctAnswerIndex: idx(21), description: "植木鉢や自転車は風で飛ばされるよ。"),
        QuizItem(question: "火山がふん火した時、降ってくる危険なものは？", options: ["雨", "火山灰や大きな石", "雪", "砂"], correctAnswerIndex: idx(22), description: "火山灰や大きな石が降ってくるよ。"),
        QuizItem(question: "火山灰が降ってきた時、外に出る時どうする？", options: ["そのまま出る", "マスクとめがねで体をまもる", "走って逃げる", "関係ない"], correctAnswerIndex: idx(23), description: "マスクとめがねで体をまもろう。"),
        QuizItem(question: "火山灰が積もった屋根はなぜ危ない？", options: ["すべりやすいから", "重さで屋根がくずれる危険があるから", "見えないから", "汚れるから"], correctAnswerIndex: idx(24), description: "重さで屋根がくずれる危険があるよ。"),
        QuizItem(question: "火山のふん火で流れてくる「ようがん」とは何？", options: ["熱いお湯", "高温でとけた岩や石", "大雨", "煙だけ"], correctAnswerIndex: idx(25), description: "ようがんは高温でとけた岩や石だよ。"),
        QuizItem(question: "火山灰が目に入ったらどうする？", options: ["こする", "水でやさしく洗い流す", "放っておく", "手で取る"], correctAnswerIndex: idx(26), description: "水でやさしく洗い流そう。"),
        QuizItem(question: "火山の近くに住んでいる人が準備しておくものは？", options: ["水着", "防じんマスクとめがね", "傘だけ", "特に何もいらない"], correctAnswerIndex: idx(27), description: "防じんマスクとめがねを準備しておこう。"),
        QuizItem(question: "火山のふん火が起きた時、どこに逃げる？", options: ["ふん火口に近い場所", "市や町が決めた安全な場所", "山の上", "川の近く"], correctAnswerIndex: idx(28), description: "市や町が決めた安全な場所へ逃げよう。"),
        QuizItem(question: "自然災害で一番大切な心がまえは？", options: ["一人で全部決める", "家族や地いきの人と一緒に準備しておく", "何もしない", "テレビを見るだけ"], correctAnswerIndex: idx(29), description: "家族や地いきの人と一緒に準備しておこう。"),
        QuizItem(question: "じしんのとき、まずどこをまもる？", options: ["あし", "おなか", "あたまとくび", "うで"], correctAnswerIndex: idx(30), description: "あたまとくびをまもろう。"),
        QuizItem(question: "じしんのとき、つくえがあったらどうする？", options: ["つくえのうえにのる", "そとにでる", "つくえのしたにもぐる", "まどのそばにいく"], correctAnswerIndex: idx(31), description: "つくえのしたにもぐって、あたまをまもろう。"),
        QuizItem(question: "火事のとき、けむりの中ではどうする？", options: ["ひくくしてくちをおさえる", "はしってにげる", "まどをあける", "そのばにいる"], correctAnswerIndex: idx(32), description: "けむりはすうとあぶないよ。"),
        QuizItem(question: "うみの近くで大きなゆれをかんじたら？", options: ["うみを見にいく", "くるまでにげる", "家の中にいる", "高いところへにげる"], correctAnswerIndex: idx(33), description: "つなみにそなえて高いところへ。"),
        QuizItem(question: "かみなりのとき、木の下にいていい？", options: ["いい", "高い木ならいい", "だめ", "雨が強いならいい"], correctAnswerIndex: idx(34), description: "木の下はあぶないよ。"),
    ]

    // MARK: 事前防災（35問）

    static let preparation: [QuizItem] = [
        QuizItem(question: "非常持ち出し袋に入れるものはどれ？", options: ["ゲーム機", "水と食べ物", "大きなテレビ", "ぬいぐるみだけ"], correctAnswerIndex: idx(0), description: "水と食べ物を入れよう。"),
        QuizItem(question: "非常持ち出し袋はどこに置いておくとよい？", options: ["物入れの中", "すぐ持ち出せる玄関の近く", "屋根の上", "車のトランク"], correctAnswerIndex: idx(1), description: "玄関の近くに置いておこう。"),
        QuizItem(question: "家族と別れたとき、集合する場所を決めるのはいつ？", options: ["災害が起きた後", "災害が起きる前", "先生が決める", "決めなくていい"], correctAnswerIndex: idx(2), description: "災害が起きる前に決めておこう。"),
        QuizItem(question: "家具が倒れないようにするにはどうする？", options: ["重い物を上に置く", "家具を壁に固定する", "窓の近くに置く", "そのままでいい"], correctAnswerIndex: idx(3), description: "家具を壁に固定しよう。"),
        QuizItem(question: "非常食はどのくらい用意するといい？", options: ["一食分", "三日から一週間分", "一か月分", "いらない"], correctAnswerIndex: idx(4), description: "三日から一週間分用意しよう。"),
        QuizItem(question: "非常持ち出し袋にお金を入れる。なぜ？", options: ["買い物するため", "電気が止まると使えない支払い方もあるから", "重くするため", "いらない"], correctAnswerIndex: idx(5), description: "停電時は電子決済が使えないことがあるよ。"),
        QuizItem(question: "飲み水は一人一日どのくらい必要？", options: ["コップ一ぱい", "ペットボトル一本半くらい", "一口だけ", "水はいらない"], correctAnswerIndex: idx(6), description: "一日にペットボトル一本半くらい必要だよ。"),
        QuizItem(question: "家の中で一番安全な場所はどこ？", options: ["窓の近く", "倒れてくる物がない場所", "玄関", "たんすの近く"], correctAnswerIndex: idx(7), description: "倒れてくる物がない場所が安全だよ。"),
        QuizItem(question: "防災グッズの見直しはいつする？", options: ["使い切った時だけ", "半年から一年に一回くらい", "一度決めたら変えない", "見直さなくていい"], correctAnswerIndex: idx(8), description: "半年から一年に一回見直そう。"),
        QuizItem(question: "地しんに備えて家具をどうするといい？", options: ["高いところに物を置く", "重い物は下、軽い物は上に置く", "窓の前に置く", "そのままでいい"], correctAnswerIndex: idx(9), description: "重い物は下に置こう。"),
        QuizItem(question: "非常持ち出し袋に入れる電池はどのくらい？", options: ["一本だけ", "多めに用意する", "いらない", "電池切れを確かめない"], correctAnswerIndex: idx(10), description: "電池は多めに用意しよう。"),
        QuizItem(question: "大雨の前にしておくといいことは？", options: ["窓を全部あける", "排水口のゴミを取り除く", "玄関を開けておく", "何もしない"], correctAnswerIndex: idx(11), description: "排水口のゴミを取り除いておこう。"),
        QuizItem(question: "家族みんなで話し合っておくことは？", options: ["好きな食べ物", "会う場所や連絡の方法", "テレビの番組", "洋服の話"], correctAnswerIndex: idx(12), description: "会う場所や連絡の方法を話し合っておこう。"),
        QuizItem(question: "お薬を飲んでいる人が非常袋に入れるものは？", options: ["おもちゃ", "飲んでいる薬とお薬手帳", "花", "教科書"], correctAnswerIndex: idx(13), description: "薬とお薬手帳を入れておこう。"),
        QuizItem(question: "「ローリングストック」とはどんな方法？", options: ["食べ物を転がして保存する", "使った分を買い足して量を保つ方法", "食べ物を冷やす方法", "食べ物を捨てる方法"], correctAnswerIndex: idx(14), description: "使った分を買い足して量を保つ方法だよ。"),
        QuizItem(question: "非常持ち出し袋はどのくらいの重さがいい？", options: ["できるだけ重い方がいい", "走れるくらいの重さ", "持てない重さでいい", "重さは関係ない"], correctAnswerIndex: idx(15), description: "走れるくらいの重さにしよう。"),
        QuizItem(question: "停電になった時、明かりにつかえるものは？", options: ["ろうそく", "電池で動くライト", "火", "スマホだけ"], correctAnswerIndex: idx(16), description: "電池で動くライトを使おう。"),
        QuizItem(question: "家の近くの避難場所はいつ確かめる？", options: ["災害が起きてから", "災害が起きる前に確かめる", "先生に聞く", "確かめなくていい"], correctAnswerIndex: idx(17), description: "災害が起きる前に確かめておこう。"),
        QuizItem(question: "非常持ち出し袋にはどんな形のかばんがいい？", options: ["手さげバッグ", "両手が使えるリュック", "ショルダーバッグ", "形は関係ない"], correctAnswerIndex: idx(18), description: "両手が使えるリュックがいいよ。"),
        QuizItem(question: "非常食に向いている食べ物はどれ？", options: ["生魚", "長くもつレトルト食品や缶詰", "生野菜", "ケーキ"], correctAnswerIndex: idx(19), description: "長くもつレトルト食品や缶詰がいいよ。"),
        QuizItem(question: "停電になった時、冷ぞう庫はどうする？", options: ["すぐあける", "なるべく開けないで食べ物を守る", "電源を抜く", "全部食べる"], correctAnswerIndex: idx(20), description: "なるべく開けないで食べ物を守ろう。"),
        QuizItem(question: "災害の時、トイレが使えなくなることがある。準備するものは？", options: ["ビニール袋だけ", "非常用トイレ", "バケツだけ", "いらない"], correctAnswerIndex: idx(21), description: "非常用トイレを準備しておこう。"),
        QuizItem(question: "家の中で地しんに備えて窓に貼るものは？", options: ["紙", "飛散防止フィルム", "ペンキ", "テープだけ"], correctAnswerIndex: idx(22), description: "飛散防止フィルムを貼ろう。"),
        QuizItem(question: "避難場所に行く時の服はどんなものがいい？", options: ["サンダルと半そで", "長そで長ズボン丈夫な靴", "スリッパ", "なんでもいい"], correctAnswerIndex: idx(23), description: "長そで長ズボンと丈夫な靴がいいよ。"),
        QuizItem(question: "防災リュックを点検するのはなぜ？", options: ["重さを確かめるため", "食品の期限や電池切れを防ぐため", "きれいにするため", "点検しなくていい"], correctAnswerIndex: idx(24), description: "食品の期限や電池切れを確かめよう。"),
        QuizItem(question: "地しんの後に「通電火事」が起きることがある。どうやって防ぐ？", options: ["電気を多く使う", "避難する前にブレーカーを切る", "窓を全部開ける", "何もしない"], correctAnswerIndex: idx(25), description: "ブレーカーを切って避難しよう。"),
        QuizItem(question: "懐中電灯はどこに置いておくといい？", options: ["物入れの奥", "すぐ手が届く場所", "車の中", "どこでもいい"], correctAnswerIndex: idx(26), description: "すぐ手が届く場所に置いておこう。"),
        QuizItem(question: "災害が起きた時の合言葉「おはしも」の「は」は何？", options: ["話す", "走らない", "早く", "話し合う"], correctAnswerIndex: idx(27), description: "「は」は走らないだよ。"),
        QuizItem(question: "「おはしも」の「お」は何？", options: ["大きな声を出す", "押さない", "落ち着く", "教える"], correctAnswerIndex: idx(28), description: "「お」は押さないだよ。"),
        QuizItem(question: "「おはしも」の「し」は何？", options: ["しゃべらない", "しゃがむ", "静かにする", "知らせる"], correctAnswerIndex: idx(29), description: "「し」はしゃべらないだよ。"),
        QuizItem(question: "「おはしも」の「も」は何？", options: ["持ち帰る", "戻らない", "もっと走る", "持ち物を確かめる"], correctAnswerIndex: idx(30), description: "「も」は戻らないだよ。"),
        QuizItem(question: "非常持ち出し袋にホイッスルを入れるのはなぜ？", options: ["音楽を楽しむ", "助けを呼ぶ声が届かない時に使うため", "重さのため", "かわいいから"], correctAnswerIndex: idx(31), description: "声が届かない時に助けを呼べるよ。"),
        QuizItem(question: "「ハザードマップ」とは何？", options: ["遊び場の地図", "災害の危険な場所や避難所を示した地図", "旅行の地図", "買い物の地図"], correctAnswerIndex: idx(32), description: "災害の危険な場所や避難所を示した地図だよ。"),
        QuizItem(question: "非常持ち出し袋に入れる水はなぜ必要？", options: ["重くするため", "すぐ飲み水が必要になるから", "洗うため", "いらない"], correctAnswerIndex: idx(33), description: "すぐ飲み水が必要になるよ。"),
        QuizItem(question: "防災の備えで一番大切なことは？", options: ["高い道具を買うこと", "家族で話し合って準備すること", "学校の先生に任せる", "テレビで見るだけ"], correctAnswerIndex: idx(34), description: "家族で話し合って準備しておこう。"),
    ]

    // MARK: 避難行動（35問）

    static let evacuation: [QuizItem] = [
        QuizItem(question: "避難する時、エレベーターは使っていい？", options: ["使っていい", "使ってはいけない", "大人だけ使える", "急げば使える"], correctAnswerIndex: idx(0), description: "エレベーターは使ってはいけないよ。"),
        QuizItem(question: "火事の時、煙を吸わないためにどうする？", options: ["立ったまま逃げる", "低くなって逃げる", "走って逃げる", "その場で待つ"], correctAnswerIndex: idx(1), description: "低くなって逃げよう。"),
        QuizItem(question: "火事の時、ドアを開ける前にすることは？", options: ["すぐ開ける", "ドアに手を当てて熱くないか確かめる", "ドアを蹴る", "鍵をかける"], correctAnswerIndex: idx(2), description: "ドアに手を当てて熱くないか確かめよう。"),
        QuizItem(question: "避難場所はどこ？", options: ["友だちの家", "学校や公園など決まった場所", "コンビニ", "駅のホーム"], correctAnswerIndex: idx(3), description: "学校や公園など決まった場所だよ。"),
        QuizItem(question: "火事を見つけたら、まず何をする？", options: ["自分で消す", "大人に知らせる", "写真を撮る", "友だちを呼ぶ"], correctAnswerIndex: idx(4), description: "大人に知らせよう。"),
        QuizItem(question: "避難する時、荷物はどうする？", options: ["できるだけ全部持つ", "命が一番、荷物は最小限にする", "全部置いていく", "友だちに頼む"], correctAnswerIndex: idx(5), description: "命が一番、荷物は最小限にしよう。"),
        QuizItem(question: "大雨の時、川に近づいていい？", options: ["いい", "いけない", "大人となら大丈夫", "浅ければ大丈夫"], correctAnswerIndex: idx(6), description: "大雨の時は川に近づいてはいけないよ。"),
        QuizItem(question: "夜に避難する時、明かりは何を使う？", options: ["ろうそく", "電池式のライト", "スマホだけ", "明かりはいらない"], correctAnswerIndex: idx(7), description: "電池式のライトを使おう。"),
        QuizItem(question: "119番は何をする番号？", options: ["警察を呼ぶ", "救急車や消防車を呼ぶ", "タクシーを呼ぶ", "学校に連絡する"], correctAnswerIndex: idx(8), description: "119番は救急車や消防車を呼ぶ番号だよ。"),
        QuizItem(question: "110番は何をする番号？", options: ["消防車を呼ぶ", "警察を呼ぶ", "救急車を呼ぶ", "電話会社に連絡する"], correctAnswerIndex: idx(9), description: "110番は警察を呼ぶ番号だよ。"),
        QuizItem(question: "避難する時、歩いていい道はどれ？", options: ["水があふれた道", "安全が確かめられた道", "川の近くの道", "工事中の道"], correctAnswerIndex: idx(10), description: "安全が確かめられた道を歩こう。"),
        QuizItem(question: "学校で地しんが起きた時、どうする？", options: ["外に走り出る", "先生の言う事を聞いて落ち着いて行動する", "自分で決める", "家に帰る"], correctAnswerIndex: idx(11), description: "先生の言う事を聞いて落ち着いて行動しよう。"),
        QuizItem(question: "「避難指示」が出た時どうする？", options: ["そのまま家にいる", "安全な場所にすぐ逃げる", "少し待つ", "テレビを見てから決める"], correctAnswerIndex: idx(12), description: "安全な場所にすぐ逃げよう。"),
        QuizItem(question: "火事の時、一番してはいけないことは？", options: ["低くなる", "荷物を取りに戻る", "大声を出す", "119番に電話する"], correctAnswerIndex: idx(13), description: "荷物を取りに戻ってはいけないよ。"),
        QuizItem(question: "避難所でほかの人にやさしくするために大切なことは？", options: ["大きな声を出す", "まわりの人のことを考えて行動する", "自分だけ先に行く", "寝てばかりいる"], correctAnswerIndex: idx(14), description: "まわりの人のことを考えて行動しよう。"),
        QuizItem(question: "大雨の時、水があふれた道を歩いてはいけない理由は？", options: ["靴が濡れるから", "側こうに落ちる危険があるから", "遅くなるから", "疲れるから"], correctAnswerIndex: idx(15), description: "側こうに落ちる危険があるよ。"),
        QuizItem(question: "避難する時、一人で逃げていい？", options: ["いつも一人で逃げる", "できるだけ大人や友だちと一緒に逃げる", "関係ない", "先生と逃げない"], correctAnswerIndex: idx(16), description: "できるだけ大人や友だちと一緒に逃げよう。"),
        QuizItem(question: "火事の時、煙がたまるのはどこ？", options: ["床の近く", "天じょうの近く", "部屋の真ん中", "窓の近く"], correctAnswerIndex: idx(17), description: "煙は天じょうの近くにたまるよ。"),
        QuizItem(question: "地しんで道がこわれていた。歩いていい？", options: ["歩いていい", "なるべく安全な道を選ぶ", "走れば大丈夫", "自転車ならいい"], correctAnswerIndex: idx(18), description: "なるべく安全な道を選ぼう。"),
        QuizItem(question: "避難する時の合言葉「おはしも」を守るのはなぜ？", options: ["かっこいいから", "みんなが安全に逃げられるから", "先生に言われたから", "楽しいから"], correctAnswerIndex: idx(19), description: "みんなが安全に逃げられるからだよ。"),
        QuizItem(question: "火事の時、建物の外に出たらどうする？", options: ["中に戻る", "建物から遠ざかる", "窓の近くにいる", "そのまま待つ"], correctAnswerIndex: idx(20), description: "建物から遠ざかろう。"),
        QuizItem(question: "地しんで建物の中にいる時、窓から離れるのはなぜ？", options: ["景色が見えないから", "ガラスが割れてケガするから", "寒いから", "うるさいから"], correctAnswerIndex: idx(21), description: "ガラスが割れてケガするからだよ。"),
        QuizItem(question: "避難所ではどんなことに気をつける？", options: ["大きな声を出す", "まわりの人に思いやりを持つ", "自分だけ快適にする", "何もしない"], correctAnswerIndex: idx(22), description: "まわりの人に思いやりを持とう。"),
        QuizItem(question: "津波から逃げる時、なぜ走って逃げる？", options: ["楽しいから", "津波はとても速く来るから", "運動になるから", "決まりだから"], correctAnswerIndex: idx(23), description: "津波はとても速く来るからだよ。"),
        QuizItem(question: "地しんで閉じこめられた時どうする？", options: ["パニックになる", "落ち着いて助けを呼ぶ", "大声で泣く", "一人で出ようとする"], correctAnswerIndex: idx(24), description: "落ち着いて助けを呼ぼう。"),
        QuizItem(question: "火事で服に火がついたらどうする？", options: ["走る", "止まって倒れてころがる", "水をかける", "そのまま逃げる"], correctAnswerIndex: idx(25), description: "止まって倒れてころがって火を消そう。"),
        QuizItem(question: "避難する時、ペットはどうする？", options: ["置いていく", "連れて行く準備をしておく", "友だちに頼む", "関係ない"], correctAnswerIndex: idx(26), description: "連れて行く準備をしておこう。"),
        QuizItem(question: "「高齢者等避難」が出た時、おじいちゃんおばあちゃんは？", options: ["そのまま家にいる", "早めに安全な場所に逃げる", "少し待つ", "テレビを見てから決める"], correctAnswerIndex: idx(27), description: "早めに安全な場所に逃げよう。"),
        QuizItem(question: "避難する時、長ぐつを履いてはいけない理由は？", options: ["かっこ悪いから", "水が入ると重くて歩けなくなるから", "高いから", "理由はない"], correctAnswerIndex: idx(28), description: "水が入ると重くて歩けなくなるよ。"),
        QuizItem(question: "地しんで火が出た時、まず何をする？", options: ["火を消しに行く", "安全を確かめてから逃げる", "そのまま待つ", "写真を撮る"], correctAnswerIndex: idx(29), description: "安全を確かめてから逃げよう。"),
        QuizItem(question: "避難所に着いたら、まずすることは？", options: ["すぐ寝る", "受け付けをして自分の名前を知らせる", "食べ物をもらう", "外で遊ぶ"], correctAnswerIndex: idx(30), description: "受け付けをして自分の名前を知らせよう。"),
        QuizItem(question: "学校から帰る時に地しんが起きた。どうする？", options: ["走って家に帰る", "その場で安全を確かめてから行動する", "友だちの家に行く", "一人で決める"], correctAnswerIndex: idx(31), description: "その場で安全を確かめてから行動しよう。"),
        QuizItem(question: "避難する時、スマホを使うのはなぜ大切？", options: ["ゲームをするため", "家族に安全を知らせるため", "写真を撮るため", "音楽を聴くため"], correctAnswerIndex: idx(32), description: "家族に安全を知らせるためだよ。"),
        QuizItem(question: "「垂直避難」とはどんな逃げ方？", options: ["外に逃げる", "建物の上の階に逃げる", "横に逃げる", "地下に逃げる"], correctAnswerIndex: idx(33), description: "建物の上の階に逃げる方法だよ。"),
        QuizItem(question: "避難する時に一番大切なことは？", options: ["荷物を全部持つ", "自分の命を一番に考える", "写真を撮る", "友だちを探す"], correctAnswerIndex: idx(34), description: "自分の命を一番に考えよう。"),
    ]

    // MARK: 情報・知識（35問）

    static let information: [QuizItem] = [
        QuizItem(question: "「緊急地しん速報」が鳴ったらどうする？", options: ["外に飛び出す", "すぐ身を守る行動をとる", "スマホを見る", "そのまま待つ"], correctAnswerIndex: idx(0), description: "すぐ身を守る行動をとろう。"),
        QuizItem(question: "地しんの情報を知るにはどうする？", options: ["うわさ話を聞く", "テレビやラジオで正しい情報を聞く", "友だちに聞く", "何もしない"], correctAnswerIndex: idx(1), description: "テレビやラジオで正しい情報を聞こう。"),
        QuizItem(question: "停電になった時、ラジオはなぜ役に立つ？", options: ["音楽が聴けるから", "電気がなくても情報が聞けるから", "かっこいいから", "軽いから"], correctAnswerIndex: idx(2), description: "電気がなくても情報が聞けるよ。"),
        QuizItem(question: "「警戒レベル4」が出た時どうする？", options: ["そのまま家にいる", "全員すぐ安全な場所に逃げる", "少し待つ", "テレビを見てから決める"], correctAnswerIndex: idx(3), description: "全員すぐ安全な場所に逃げよう。"),
        QuizItem(question: "SNSの情報は全部正しい？", options: ["全部正しい", "間違いも多いので注意が必要", "いつも正しい", "大人の情報は正しい"], correctAnswerIndex: idx(4), description: "間違いも多いので注意が必要だよ。"),
        QuizItem(question: "「ハザードマップ」はどこで見られる？", options: ["お店で買う", "市や町のホームページや役所で見られる", "テレビだけ", "友だちに聞く"], correctAnswerIndex: idx(5), description: "市や町のホームページや役所で見られるよ。"),
        QuizItem(question: "災害の時、一番信じていい情報はどれ？", options: ["友だちのうわさ", "テレビ・ラジオ・市や町の公式情報", "SNS", "自分の考え"], correctAnswerIndex: idx(6), description: "テレビ・ラジオ・市や町の公式情報を信じよう。"),
        QuizItem(question: "「津波注意報」が出た。海に入っていい？", options: ["いい", "いけない", "大人となら大丈夫", "少し入るだけなら大丈夫"], correctAnswerIndex: idx(7), description: "津波注意報が出たら海に入ってはいけないよ。"),
        QuizItem(question: "「Jアラート」とは何？", options: ["ゲームのアラート", "国から危険を知らせるシステム", "天気予報", "学校の放送"], correctAnswerIndex: idx(8), description: "国から危険を知らせるシステムだよ。"),
        QuizItem(question: "地しんの後、古い情報と新しい情報どちらを信じる？", options: ["古い情報", "新しい情報", "どちらでもいい", "関係ない"], correctAnswerIndex: idx(9), description: "新しい情報を信じよう。"),
        QuizItem(question: "災害時に電話がつながらない時、どうする？", options: ["あきらめる", "災害用伝言ダイヤル171を使う", "大声で呼ぶ", "走って行く"], correctAnswerIndex: idx(10), description: "災害用伝言ダイヤル171を使おう。"),
        QuizItem(question: "「171」は何のための電話番号？", options: ["火事の時に使う", "災害時に安否を知らせるための番号", "お店に電話する", "学校に電話する"], correctAnswerIndex: idx(11), description: "災害時に安否を知らせるための番号だよ。"),
        QuizItem(question: "防災情報アプリを入れておくのはなぜ？", options: ["ゲームが楽しいから", "緊急情報をすぐ受け取れるから", "かっこいいから", "友だちに言われたから"], correctAnswerIndex: idx(12), description: "緊急情報をすぐ受け取れるよ。"),
        QuizItem(question: "「警戒レベル3」が出た。お年よりはどうする？", options: ["そのまま家にいる", "早めに安全な場所に逃げる", "少し待つ", "テレビを見てから決める"], correctAnswerIndex: idx(13), description: "早めに安全な場所に逃げよう。"),
        QuizItem(question: "地しんのマグニチュードが大きいと何が起きる？", options: ["風が強くなる", "大きな揺れや津波が起きやすくなる", "雨が降る", "暑くなる"], correctAnswerIndex: idx(14), description: "大きな揺れや津波が起きやすくなるよ。"),
        QuizItem(question: "「キキクル」とは何？", options: ["危険な動物の名前", "大雨の危険をリアルタイムで確かめられるサイト", "地しんの速報", "お天気アプリ"], correctAnswerIndex: idx(15), description: "大雨の危険をリアルタイムで確かめられるサイトだよ。"),
        QuizItem(question: "災害の時、うわさ話を広めてはいけない理由は？", options: ["楽しくないから", "間違えた情報でみんなが困るから", "先生に怒られるから", "理由はない"], correctAnswerIndex: idx(16), description: "間違えた情報でみんなが困るからだよ。"),
        QuizItem(question: "緊急速報メールを受け取るためにすることは？", options: ["有料登録をする", "スマホの設定で受け取れるようにする", "申し込みが必要", "何もしなくていい"], correctAnswerIndex: idx(17), description: "スマホの設定で受け取れるようにしよう。"),
        QuizItem(question: "「大雨特別警報」が出た時、どのくらい危険？", options: ["少し雨が強いだけ", "命の危険があるとても危険な状態", "普通の大雨", "心配しなくていい"], correctAnswerIndex: idx(18), description: "命の危険があるとても危険な状態だよ。"),
        QuizItem(question: "地しん速報を聞いた時の心がまえは？", options: ["無視する", "落ち着いて身を守る行動をとる", "パニックになる", "外に逃げる"], correctAnswerIndex: idx(19), description: "落ち着いて身を守る行動をとろう。"),
        QuizItem(question: "避難情報はどこで確かめる？", options: ["友だちのSNS", "市や町の公式ホームページや放送", "うわさ", "勘で判断する"], correctAnswerIndex: idx(20), description: "市や町の公式ホームページや放送で確かめよう。"),
        QuizItem(question: "「避難所」と「避難場所」はちがう？", options: ["同じ", "ちがう（避難場所は一時的に集まる場所）", "関係ない", "どちらでもいい"], correctAnswerIndex: idx(21), description: "避難場所は一時的に集まる場所、避難所は生活する場所だよ。"),
        QuizItem(question: "地しんの後、ガスが使えるか確かめる前に何をする？", options: ["すぐ火をつける", "ガスのにおいがしないか確かめる", "そのまま使う", "電話する"], correctAnswerIndex: idx(22), description: "ガスのにおいがしないか確かめよう。"),
        QuizItem(question: "「通電火事」はいつ起きやすい？", options: ["地しんのゆれ中", "電気が復旧した時", "台風の後", "大雨の後"], correctAnswerIndex: idx(23), description: "電気が復旧した時に起きやすいよ。"),
        QuizItem(question: "災害の時、一番大切な情報はどれ？", options: ["芸能のニュース", "自分の地域の避難情報", "外国のニュース", "天気予報だけ"], correctAnswerIndex: idx(24), description: "自分の地域の避難情報が一番大切だよ。"),
        QuizItem(question: "地しんの「震源」とは何？", options: ["ゆれた場所", "地しんが起きた地下の場所", "海のこと", "建物のこと"], correctAnswerIndex: idx(25), description: "地しんが起きた地下の場所だよ。"),
        QuizItem(question: "「防災無線」の放送が聞こえたらどうする？", options: ["無視する", "内容をよく聞いて行動する", "音を下げる", "関係ない"], correctAnswerIndex: idx(26), description: "内容をよく聞いて行動しよう。"),
        QuizItem(question: "災害時、スマホの電池を長もちさせるには？", options: ["画面を明るくする", "使わないアプリを閉じて画面を暗くする", "アプリをたくさん開く", "関係ない"], correctAnswerIndex: idx(27), description: "使わないアプリを閉じて画面を暗くしよう。"),
        QuizItem(question: "地しんの後、家に戻っていいか確かめる方法は？", options: ["自分で判断する", "市や町の安全確認を待つ", "友だちに聞く", "すぐ戻る"], correctAnswerIndex: idx(28), description: "市や町の安全確認を待とう。"),
        QuizItem(question: "「福祉避難所」は何のための場所？", options: ["子どもだけの場所", "お年よりや体が不自由な人のための避難所", "ペット用の場所", "食事をする場所"], correctAnswerIndex: idx(29), description: "お年よりや体が不自由な人のための避難所だよ。"),
        QuizItem(question: "地しんの情報でまず知るべきことは？", options: ["有名人のコメント", "自分の地域への影響と津波の有無", "外国の反応", "SNSの投稿"], correctAnswerIndex: idx(30), description: "自分の地域への影響と津波の有無を確かめよう。"),
        QuizItem(question: "「マイ・タイムライン」とは何？", options: ["自分の日記", "災害の時に自分がどう行動するか決めておく計画", "時間割", "SNSのページ"], correctAnswerIndex: idx(31), description: "災害の時に自分がどう行動するか決めておく計画だよ。"),
        QuizItem(question: "防災訓練に参加するのはなぜ大切？", options: ["楽しいから", "本当の災害の時に落ち着いて行動できるようになるから", "先生に言われたから", "点数がもらえるから"], correctAnswerIndex: idx(32), description: "本当の災害の時に落ち着いて行動できるようになるよ。"),
        QuizItem(question: "地域の人と防災について話し合うのはなぜ大切？", options: ["暇だから", "みんなで助け合うために知っておくことが大切だから", "決まりだから", "楽しいから"], correctAnswerIndex: idx(33), description: "みんなで助け合うために知っておくことが大切だよ。"),
        QuizItem(question: "「緊急地しん速報」はどこから来る？", options: ["学校から", "気象庁から", "友だちから", "テレビ局だけから"], correctAnswerIndex: idx(34), description: "気象庁から発表されるよ。"),
    ]
}

//大人向けのクイズ
enum AdultQuizTypes: String, CaseIterable, Identifiable {
    case naturaldisasterquiz
    case disasterknowledgequiz

    var id: String { rawValue }

    var name: String {
        switch self {
        case .naturaldisasterquiz:
            return "災害について"
        case .disasterknowledgequiz:
            return "防災知識"
        }
    }

    var subtitle: String {
        switch self {
        case .naturaldisasterquiz:
            return "地震・津波・火災・水害の基本行動を学ぼう"
        case .disasterknowledgequiz:
            return "備え・避難生活・応急手当の知識を身につけよう"
        }
    }

    var icon: String {
        switch self {
        case .naturaldisasterquiz:
            return "globe.asia.australia.fill"
        case .disasterknowledgequiz:
            return "brain.head.profile"
        }
    }

    var colors: [Color] {
        switch self {
        case .naturaldisasterquiz:
            return [.orange, .red]
        case .disasterknowledgequiz:
            return [.teal, .blue]
        }
    }

    var imageName: String {
        switch self {
        case .naturaldisasterquiz:
            return "災害"
        case .disasterknowledgequiz:
            return "防災知識"
        }
    }
}

enum DisasterTypeQuizTypes: String, CaseIterable, Identifiable, QuizTypesDisplayable {
    case typebasic
    case typenormal
    case typecritical
    case typemaster

    var id: String { rawValue }

    var name: String {
        switch self {
        case .typebasic:
            return "基本"
        case .typenormal:
            return "実践"
        case .typecritical:
            return "応用"
        case .typemaster:
            return "専門"
        }
    }

    var subtitle: String {
        switch self {
        case .typebasic:
            return "知らないといけない基本知識・基礎理解"
        case .typenormal:
            return "あらゆる状況における知識をまとめた場面"
        case .typecritical:
            return "基本をもとにより発展的な対応力を身につける"
        case .typemaster:
            return "専門的で高度な防災知識を深く学ぶ"
        }
    }

    var icon: String {
        switch self {
        case .typebasic:
            return "book.fill"
        case .typenormal:
            return "figure.walk.motion"
        case .typecritical:
            return "sparkles"
        case .typemaster:
            return "graduationcap.fill"
        }
    }

    var color: Color {
        switch self {
        case .typebasic:
            return .green
        case .typenormal:
            return .blue
        case .typecritical:
            return .orange
        case .typemaster:
            return .purple
        }
    }

    var imageName: String {
        switch self {
        case .typebasic:
            return "基本"
        case .typenormal:
            return "実践"
        case .typecritical:
            return "応用"
        case .typemaster:
            return "専門"
        }
    }
}

enum DisasterKnowledgeQuizTypes: String, CaseIterable, Identifiable, QuizTypesDisplayable {
    case knowbasic
    case knownormal
    case knowcritical
    case knowmaster

    var id: String { rawValue }

    var name: String {
        switch self {
        case .knowbasic:
            return "基本"
        case .knownormal:
            return "実践"
        case .knowcritical:
            return "応用"
        case .knowmaster:
            return "専門"
        }
    }

    var subtitle: String {
        switch self {
        case .knowbasic:
            return "知らないといけない基本知識・基礎理解"
        case .knownormal:
            return "あらゆる状況における知識をまとめた場面"
        case .knowcritical:
            return "基本をもとにより発展的な対応力を身につける"
        case .knowmaster:
            return "専門的で高度な防災知識を深く学ぶ"
        }
    }

    var icon: String {
        switch self {
        case .knowbasic:
            return "book.fill"
        case .knownormal:
            return "figure.walk.motion"
        case .knowcritical:
            return "sparkles"
        case .knowmaster:
            return "graduationcap.fill"
        }
    }

    var color: Color {
        switch self {
        case .knowbasic:
            return .green
        case .knownormal:
            return .blue
        case .knowcritical:
            return .orange
        case .knowmaster:
            return .purple
        }
    }

    var imageName: String {
        switch self {
        case .knowbasic:
            return "基本"
        case .knownormal:
            return "実践"
        case .knowcritical:
            return "応用"
        case .knowmaster:
            return "専門"
        }
    }
}

enum QuizCategory: String, CaseIterable, Identifiable {
    case earthquake
    case fire
    case water
    case tsunami
    case preparation
    case medical
    case shelter

    var id: String { rawValue }

    var name: String {
        switch self {
        case .earthquake:   return "地震"
        case .fire:         return "火災"
        case .water:        return "水害"
        case .tsunami:      return "津波"
        case .preparation:  return "備え"
        case .medical:      return "応急"
        case .shelter:      return "避難"
        }
    }

    var icon: String {
        switch self {
        case .earthquake:   return "waveform.path"
        case .fire:         return "flame.fill"
        case .water:        return "drop.fill"
        case .tsunami:      return "water.waves"
        case .preparation:  return "checklist"
        case .medical:      return "cross.case.fill"
        case .shelter:      return "house.fill"
        }
    }

    var color: Color {
        switch self {
        case .earthquake:   return .red
        case .fire:         return .orange
        case .water:        return .blue
        case .tsunami:      return .cyan
        case .preparation:  return .mint
        case .medical:      return .pink
        case .shelter:      return .indigo
        }
    }

    var label: String { "\(name)クイズ" }
}

//災害別クイズについて
enum EarthquakeQuizTypes: String, CaseIterable, Identifiable {
    case eqhome
    case eqoutdoor
    case eqrescue

    var id: String { rawValue }

    var name: String {
        switch self {
        case .eqhome:
            return "自宅内の地震"
        case .eqoutdoor:
            return "外出時の地震"
        case .eqrescue:
            return "救助・非常事態"
        }
    }

    var subtitle: String {
        switch self {
        case .eqhome:
            return "場所別の行動と在宅・避難の判断"
        case .eqoutdoor:
            return "街中・乗り物・帰宅困難時の対応"
        case .eqrescue:
            return "挟まれた・閉じ込められた時の知識"
        }
    }

    var icon: String {
        switch self {
        case .eqhome:
            return "house.fill"
        case .eqoutdoor:
            return "figure.walk.motion"
        case .eqrescue:
            return "cross.case.fill"
        }
    }

    var color: Color {
        switch self {
        case .eqhome:
            return .red
        case .eqoutdoor:
            return .red
        case .eqrescue:
            return .red
        }
    }

    var imageName: String {
        switch self {
        case .eqhome:
            return "自宅内"
        case .eqoutdoor:
            return "外出時"
        case .eqrescue:
            return "救助"
        }
    }
}

enum FireQuizTypes: String, CaseIterable, Identifiable {
    case fireEvacuation
    case fireExtinguisher
    case fireHydrant
    case fireOilAndElectric

    var id: String { rawValue }

    var name: String {
        switch self {
        case .fireEvacuation:
            return "火災の避難方法"
        case .fireExtinguisher:
            return "消火器"
        case .fireHydrant:
            return "消火栓"
        case .fireOilAndElectric:
            return "油火災・電気火災"
        }
    }

    var subtitle: String {
        switch self {
        case .fireEvacuation:
            return "煙・炎から命を守る避難の知識"
        case .fireExtinguisher:
            return "消火器の種類・使い方・維持管理"
        case .fireHydrant:
            return "消火栓の種類・操作手順・注意点"
        case .fireOilAndElectric:
            return "天ぷら油・電気から起きる火災の対処"
        }
    }

    var icon: String {
        switch self {
        case .fireEvacuation:
            return "figure.run"
        case .fireExtinguisher:
            return "flamingo"  // 代替: "exclamationmark.triangle.fill"
        case .fireHydrant:
            return "drop.fill"
        case .fireOilAndElectric:
            return "bolt.fill"
        }
    }

    var color: Color {
        switch self {
        case .fireEvacuation:
            return .orange
        case .fireExtinguisher:
            return .orange
        case .fireHydrant:
            return .orange
        case .fireOilAndElectric:
            return .orange
        }
    }

    var imageName: String {
        switch self {
        case .fireEvacuation:
            return "避難方法"
        case .fireExtinguisher:
            return "消火器"
        case .fireHydrant:
            return "消火栓"
        case .fireOilAndElectric:
            return "油・電気火災"
        }
    }

    var quizItems: [QuizItem] {
        switch self {
        case .fireEvacuation:
            return FireQC.fireEvacuation
        case .fireExtinguisher:
            return FireQC.fireExtinguisher
        case .fireHydrant:
            return FireQC.fireHydrant
        case .fireOilAndElectric:
            return FireQC.fireOilAndElectric
        }
    }
}

enum WaterQuizTypes: String, CaseIterable, Identifiable {
    case floodHomeResponse
    case floodStreetEvacuation
    case floodCarEvacuation
    case floodWarningLevels

    var id: String { rawValue }

    var name: String {
        switch self {
        case .floodHomeResponse:      return "自宅での対処"
        case .floodStreetEvacuation:  return "路上での避難"
        case .floodCarEvacuation:     return "車内での避難"
        case .floodWarningLevels:     return "警戒レベル"
        }
    }

    var subtitle: String {
        switch self {
        case .floodHomeResponse:      return "浸水対策・備え・被災後の手続き"
        case .floodStreetEvacuation:  return "夜間避難・冠水路・服装・情報収集"
        case .floodCarEvacuation:     return "車内閉じ込め脱出・浸水後の対処"
        case .floodWarningLevels:     return "レベル1〜5の行動基準とキキクル"
        }
    }

    var icon: String {
        switch self {
        case .floodHomeResponse:      return "house.and.flag.fill"
        case .floodStreetEvacuation:  return "figure.walk.motion"
        case .floodCarEvacuation:     return "car.fill"
        case .floodWarningLevels:     return "exclamationmark.triangle.fill"
        }
    }

    var color: Color {
        switch self {
        case .floodHomeResponse:      return .blue
        case .floodStreetEvacuation:  return .blue
        case .floodCarEvacuation:     return .blue
        case .floodWarningLevels:     return .blue
        }
    }

    var imageName: String {
        switch self {
        case .floodHomeResponse:      return "自宅での対処"
        case .floodStreetEvacuation:  return "路上での避難"
        case .floodCarEvacuation:     return "車内での避難"
        case .floodWarningLevels:     return "警戒レベル"
        }
    }

    var quizItems: [QuizItem] {
        switch self {
        case .floodHomeResponse:      return WaterQC.floodHomeResponse
        case .floodStreetEvacuation:  return WaterQC.floodStreetEvacuation
        case .floodCarEvacuation:     return WaterQC.floodCarEvacuation
        case .floodWarningLevels:     return WaterQC.floodWarningLevels
        }
    }
}

enum TsunamiQuizTypes: String, CaseIterable, Identifiable {
    case tsunamiCoastalEvacuation
    case tsunamiWarningsAndInfo

    var id: String { rawValue }

    var name: String {
        switch self {
        case .tsunamiCoastalEvacuation: return "沿岸部の避難"
        case .tsunamiWarningsAndInfo:   return "警報と情報"
        }
    }

    var subtitle: String {
        switch self {
        case .tsunamiCoastalEvacuation: return "揺れからの即避難・てんでんこ・車の扱い"
        case .tsunamiWarningsAndInfo:   return "警報の種類・Jアラート・情報収集"
        }
    }

    var icon: String {
        switch self {
        case .tsunamiCoastalEvacuation: return "water.waves"
        case .tsunamiWarningsAndInfo:   return "antenna.radiowaves.left.and.right"
        }
    }

    var color: Color {
        switch self {
        case .tsunamiCoastalEvacuation: return .cyan
        case .tsunamiWarningsAndInfo:   return .cyan
        }
    }

    var imageName: String {
        switch self {
        case .tsunamiCoastalEvacuation: return "沿岸部の避難"
        case .tsunamiWarningsAndInfo:   return "警報と情報"
        }
    }

    var quizItems: [QuizItem] {
        switch self {
        case .tsunamiCoastalEvacuation: return TsunamiQC.tsunamiCoastalEvacuation
        case .tsunamiWarningsAndInfo:   return TsunamiQC.tsunamiWarningsAndInfo
        }
    }
}

enum PreparationQuizTypes: String, CaseIterable, Identifiable {
    case emergencyBagChecklist
    case dailyStockpileQuiz
    case homeSafetyPreparation
    case infoAndCommunicationQuiz

    var id: String { rawValue }

    var name: String {
        switch self {
        case .emergencyBagChecklist:    return "持ち出し袋"
        case .dailyStockpileQuiz:       return "日常備蓄"
        case .homeSafetyPreparation:    return "自宅の備え"
        case .infoAndCommunicationQuiz: return "情報・連絡手段"
        }
    }

    var subtitle: String {
        switch self {
        case .emergencyBagChecklist:    return "中身・重さ・家族別の追加品"
        case .dailyStockpileQuiz:       return "ローリングストック・備蓄量の計算"
        case .homeSafetyPreparation:    return "家具固定・配置・安全エリアの作り方"
        case .infoAndCommunicationQuiz: return "防災アプリ・伝言ダイヤル・緊急電話"
        }
    }

    var icon: String {
        switch self {
        case .emergencyBagChecklist:    return "bag.fill"
        case .dailyStockpileQuiz:       return "cart.fill"
        case .homeSafetyPreparation:    return "house.fill"
        case .infoAndCommunicationQuiz: return "antenna.radiowaves.left.and.right"
        }
    }

    var color: Color {
        switch self {
        case .emergencyBagChecklist:    return .mint
        case .dailyStockpileQuiz:       return .mint
        case .homeSafetyPreparation:    return .mint
        case .infoAndCommunicationQuiz: return .mint
        }
    }

    var imageName: String {
        switch self {
        case .emergencyBagChecklist:    return "持ち出し袋"
        case .dailyStockpileQuiz:       return "日常備蓄"
        case .homeSafetyPreparation:    return "自宅の備え"
        case .infoAndCommunicationQuiz: return "情報・連絡手段"
        }
    }

    var quizItems: [QuizItem] {
        switch self {
        case .emergencyBagChecklist:    return PreparationQC.emergencyBagChecklist
        case .dailyStockpileQuiz:       return PreparationQC.dailyStockpileQuiz
        case .homeSafetyPreparation:    return PreparationQC.homeSafetyPreparation
        case .infoAndCommunicationQuiz: return PreparationQC.infoAndCommunicationQuiz
        }
    }
}

enum MedicalQuizTypes: String, CaseIterable, Identifiable{
    case firstAidCPRQuiz
    case firstAidInjuryQuiz
    case firstAidRescueQuiz

    var id: String { rawValue }

    var name: String {
        switch self {
        case .firstAidCPRQuiz:     return "心肺蘇生法"
        case .firstAidInjuryQuiz:  return "けが・出血・打撲"
        case .firstAidRescueQuiz:  return "救助・搬送"
        }
    }

    var subtitle: String {
        switch self {
        case .firstAidCPRQuiz:     return "胸骨圧迫・AED・人工呼吸の手順"
        case .firstAidInjuryQuiz:  return "RICE処置・止血・代用品の活用"
        case .firstAidRescueQuiz:  return "挟まれ・閉じ込め・人の運び出し方"
        }
    }

    var icon: String {
        switch self {
        case .firstAidCPRQuiz:     return "heart.fill"
        case .firstAidInjuryQuiz:  return "bandage.fill"
        case .firstAidRescueQuiz:  return "figure.2.arms.open"
        }
    }

    var color: Color {
        switch self {
        case .firstAidCPRQuiz:     return .pink
        case .firstAidInjuryQuiz:  return .pink
        case .firstAidRescueQuiz:  return .pink
        }
    }

    var imageName: String {
        switch self {
        case .firstAidCPRQuiz:     return "心肺蘇生法"
        case .firstAidInjuryQuiz:  return "けが・出血・打撲"
        case .firstAidRescueQuiz:  return "救助・搬送"
        }
    }

    var quizItems: [QuizItem] {
        switch self {
        case .firstAidCPRQuiz:     return MedicalQC.firstAidCPRQuiz
        case .firstAidInjuryQuiz:  return MedicalQC.firstAidInjuryQuiz
        case .firstAidRescueQuiz:  return MedicalQC.firstAidRescueQuiz
        }
    }
}



enum ShelterLifeQuizTypes: String, CaseIterable, Identifiable{
    case shelterDecisionQuiz
    case utilitiesOutageQuiz
    case shelterLifeTipsQuiz
    case shelterSuppliesQuiz

    var id: String { rawValue }

    var name: String {
        switch self {
        case .shelterDecisionQuiz:  return "避難の判断"
        case .utilitiesOutageQuiz:  return "ライフライン停止"
        case .shelterLifeTipsQuiz:  return "生活の工夫"
        case .shelterSuppliesQuiz:  return "役立つグッズ"
        }
    }

    var subtitle: String {
        switch self {
        case .shelterDecisionQuiz:  return "在宅・避難所・車中泊の選び方"
        case .utilitiesOutageQuiz:  return "水・ガス・電気が止まった時の対処"
        case .shelterLifeTipsQuiz:  return "トイレ・睡眠・衛生・代用アイデア"
        case .shelterSuppliesQuiz:  return "100均グッズから寝具・照明まで"
        }
    }

    var icon: String {
        switch self {
        case .shelterDecisionQuiz:  return "person.fill.checkmark"
        case .utilitiesOutageQuiz:  return "bolt.slash.fill"
        case .shelterLifeTipsQuiz:  return "lightbulb.fill"
        case .shelterSuppliesQuiz:  return "backpack.fill"
        }
    }

    var color: Color {
        switch self {
        case .shelterDecisionQuiz:  return .indigo
        case .utilitiesOutageQuiz:  return .indigo
        case .shelterLifeTipsQuiz:  return .indigo
        case .shelterSuppliesQuiz:  return .indigo
        }
    }

    var imageName: String {
        switch self {
        case .shelterDecisionQuiz:  return "避難の判断"
        case .utilitiesOutageQuiz:  return "ライフライン停止"
        case .shelterLifeTipsQuiz:  return "生活の工夫"
        case .shelterSuppliesQuiz:  return "役立つグッズ"
        }
    }

    var quizItems: [QuizItem] {
        switch self {
        case .shelterDecisionQuiz:  return ShelterLifeQC.shelterDecisionQuiz
        case .utilitiesOutageQuiz:  return ShelterLifeQC.utilitiesOutageQuiz
        case .shelterLifeTipsQuiz:  return ShelterLifeQC.shelterLifeTipsQuiz
        case .shelterSuppliesQuiz:  return ShelterLifeQC.shelterSuppliesQuiz
        }
    }
}

enum EarthquakeQC {
    
    static let earthquakeHome: [QuizItem] = [
        QuizItem(
            question: "台所で料理中に地震が起きた。最初にすべき行動は？",
            options: ["すぐ火を消しに行く", "窓を開けて外に出る", "コンロから離れ揺れを待つ", "鍋に蓋をして隠れる"],
            correctAnswerIndex: 2,
            description: "正解は「コンロから離れ揺れを待つ」です。"
        ),
        QuizItem(
            question: "台所で揺れ中にコンロに近づいてはいけない理由は？",
            options: ["火が消えてしまうから", "ガス管が爆発するから", "電気系統に触れるから", "調理器具が滑り落ちて火傷するから"],
            correctAnswerIndex: 3,
            description: "正解は「調理器具が滑り落ちて火傷するから」です。"
        ),
        QuizItem(
            question: "リビングで身を隠す場所の正しい選び方は？",
            options: ["窓の近く", "落ちない・倒れないスペース", "テレビの近く", "キャスター付き家具の陰"],
            correctAnswerIndex: 1,
            description: "正解は「落ちない・倒れないスペース」です。"
        ),
        QuizItem(
            question: "リビングでキャスター付き家具が危険な理由は？",
            options: ["揺れで割れるから", "火花を出すから", "猛スピードで移動してくるから", "重くて動かせないから"],
            correctAnswerIndex: 2,
            description: "正解は「猛スピードで移動してくるから」です。"
        ),
        QuizItem(
            question: "浴槽内にいる時に地震が起きた。正しい行動は？",
            options: ["体を沈めて頭を守る", "すぐ浴槽から出て逃げる", "浴槽の縁を両手で掴む", "立ち上がって壁に寄る"],
            correctAnswerIndex: 0,
            description: "正解は「体を沈めて頭を守る」です。"
        ),
        QuizItem(
            question: "浴室の洗い場にいる時に地震が起きた。正しい姿勢は？",
            options: ["壁に背をつけてしゃがむ", "立って壁から離れる", "浴槽の縁を掴んでしゃがむ", "床に四つん這いになる"],
            correctAnswerIndex: 0,
            description: "正解は「壁に背をつけてしゃがむ」です。"
        ),
        QuizItem(
            question: "浴室で揺れが収まった後、最初にすべきことは？",
            options: ["すぐ素足で脱出する", "シャワーで破片を流す", "床にタオルを敷いてから移動する", "浴槽に水を溜める"],
            correctAnswerIndex: 2,
            description: "正解は「床にタオルを敷いてから移動する」です。"
        ),
        QuizItem(
            question: "浴室のドアが歪んで開かない時の対処法は？",
            options: ["体当たりで破る", "シャワーホースで窓を叩き助けを呼ぶ", "ガスを使って暖を取る", "ドアノブを外す"],
            correctAnswerIndex: 1,
            description: "正解は「シャワーホースで窓を叩き助けを呼ぶ」です。"
        ),
        QuizItem(
            question: "震度5弱以上の後、トイレでしてはいけないことは？",
            options: ["水を流す", "ドアを開けておく", "便座に座る", "換気扇を回す"],
            correctAnswerIndex: 0,
            description: "正解は「水を流す」です。"
        ),
        QuizItem(
            question: "集合住宅でトイレの水を流してはいけない理由は？",
            options: ["水が勿体ないから", "断水するから", "下水管が詰まるから", "排水管破損で階下全体が水浸しになるから"],
            correctAnswerIndex: 3,
            description: "正解は「排水管破損で階下全体が水浸しになるから」です。"
        ),
        QuizItem(
            question: "トイレで揺れを感じた際、まず何をすべきか？",
            options: ["便座に座ったまま揺れを待つ", "水を流して備える", "ドアをすぐ開けて出口を確保する", "窓を開ける"],
            correctAnswerIndex: 2,
            description: "正解は「ドアをすぐ開けて出口を確保する」です。"
        ),
        QuizItem(
            question: "就寝中に地震が発生した時、まずすべき行動は？",
            options: ["すぐ外へ走って逃げる", "布団・枕で頭を覆い安全な場所へ", "窓を開けて換気する", "スマホで情報確認する"],
            correctAnswerIndex: 1,
            description: "正解は「布団・枕で頭を覆い安全な場所へ」です。"
        ),
        QuizItem(
            question: "寝室で停電になった際に特に危険なことは？",
            options: ["家具が倒れない", "換気ができない", "暗闇で足元のガラスを踏む", "冷蔵庫が止まる"],
            correctAnswerIndex: 2,
            description: "正解は「暗闇で足元のガラスを踏む」です。"
        ),
        QuizItem(
            question: "枕元に用意しておくべきものとして正しいのは？",
            options: ["眼鏡・LEDライト・厚底スリッパ", "携帯食料と水", "消火器と救急箱", "懐中電灯と毛布"],
            correctAnswerIndex: 0,
            description: "正解は「眼鏡・LEDライト・厚底スリッパ」です。"
        ),
        QuizItem(
            question: "階段の途中で揺れに遭った場合の正しい行動は？",
            options: ["急いで上の階へ上がる", "急いで1階へ下りる", "その場にしゃがんで待つ", "手すりを掴みながら走る"],
            correctAnswerIndex: 2,
            description: "正解は「その場にしゃがんで待つ」です。"
        ),
        QuizItem(
            question: "1981年以前の古い建物で大地震が起きた時の行動は？",
            options: ["2階へすぐ移動する", "揺れが収まったらすぐ外へ", "建物中心部に集まる", "バスルームに避難する"],
            correctAnswerIndex: 1,
            description: "正解は「揺れが収まったらすぐ外へ」です。"
        ),
        QuizItem(
            question: "1981年以前の建物で「1階に下りない」判断が必要な理由は？",
            options: ["1階が押しつぶされる危険があるから", "2階の方が景色が良いから", "玄関のドアが開かないから", "1階が浸水するから"],
            correctAnswerIndex: 0,
            description: "正解は「1階が押しつぶされる危険があるから」です。"
        ),
        QuizItem(
            question: "1981年以降の建物で地震時の基本的な考えは？",
            options: ["直ちに外へ飛び出す", "屋上へ避難する", "慌てて外に出ず室内で揺れをやり過ごす", "エレベーターで下りる"],
            correctAnswerIndex: 2,
            description: "正解は「慌てて外に出ず室内で揺れをやり過ごす」です。"
        ),
        QuizItem(
            question: "避難所へ向かう際、通電火災を防ぐためにすべきことは？",
            options: ["ガスの元栓を閉める", "窓をすべて開ける", "ブレーカーを落とす", "プラグを全部抜く"],
            correctAnswerIndex: 2,
            description: "正解は「ブレーカーを落とす」です。"
        ),
        QuizItem(
            question: "通電火災とはいつ起きる現象か？",
            options: ["地震の揺れている最中", "台風が直撃している時", "大雨で浸水した時", "電気が復旧した時に損傷家電から出火"],
            correctAnswerIndex: 3,
            description: "正解は「電気が復旧した時に損傷家電から出火」です。"
        ),
        QuizItem(
            question: "震度5相当以上でガスを自動遮断する仕組みの名前は？",
            options: ["感震ブレーカー", "マイコンメーター", "自動遮断弁", "緊急遮断装置"],
            correctAnswerIndex: 1,
            description: "正解は「マイコンメーター」です。"
        ),
        QuizItem(
            question: "地震後にガスを使う前に確認すべきことは？",
            options: ["圧力計の数値", "ガス会社に電話したか", "ガスの臭いがしないか・器具に損傷がないか", "ブレーカーが上がっているか"],
            correctAnswerIndex: 2,
            description: "正解は「ガスの臭いがしないか・器具に損傷がないか」です。"
        ),
        QuizItem(
            question: "自宅に留まるか避難所へ行くかの判断基準は？",
            options: ["津波・火災・土砂リスクと備蓄で判断", "揺れの大きさだけで判断", "近所の人に合わせて判断", "テレビのニュースだけで判断"],
            correctAnswerIndex: 0,
            description: "正解は「津波・火災・土砂リスクと備蓄で判断」です。"
        ),
        QuizItem(
            question: "沿岸部で津波警報が出た時、浴室からの避難で正しいのは？",
            options: ["タオルと靴だけで即避難する", "服を全部着てから逃げる", "浴槽の水を全部流してから逃げる", "警報解除を待って逃げる"],
            correctAnswerIndex: 0,
            description: "正解は「タオルと靴だけで即避難する」です。"
        ),
        QuizItem(
            question: "揺れが収まった後の余震警戒が必要な期間はどのくらいか？",
            options: ["最初の1時間", "最初の24時間", "最初の1週間（特に2〜3日）", "最初の1カ月"],
            correctAnswerIndex: 2,
            description: "正解は「最初の1週間（特に2〜3日）」です。"
        ),
        QuizItem(
            question: "余震が収まった後に再点検すべきことは？",
            options: ["家電製品の作動確認", "家具固定が外れていないか・高い場所の危険物", "食料の賞味期限", "スマホの充電残量"],
            correctAnswerIndex: 1,
            description: "正解は「家具固定が外れていないか・高い場所の危険物」です。"
        ),
        QuizItem(
            question: "地震時、リビングで窓際が危険な理由は？",
            options: ["家具が窓ガラスを突き破る恐れがあるから", "外の音が聞こえにくいから", "外から見えてしまうから", "日光で熱くなるから"],
            correctAnswerIndex: 0,
            description: "正解は「家具が窓ガラスを突き破る恐れがあるから」です。"
        ),
        QuizItem(
            question: "地震後に家族の安否確認の次にすべきことは？",
            options: ["食事を作る", "テレビをつけて情報収集", "銀行へ連絡する", "近隣住民へ声かけ・下敷きになった人の確認"],
            correctAnswerIndex: 3,
            description: "正解は「近隣住民へ声かけ・下敷きになった人の確認」です。"
        ),
        QuizItem(
            question: "地震時の状況判断で常に意識すべき2点は？",
            options: ["食料と水の残量", "携帯電話の電波と充電", "出口が塞がっていないか・足元にケガの要因がないか", "家族の位置と避難所の距離"],
            correctAnswerIndex: 2,
            description: "正解は「出口が塞がっていないか・足元にケガの要因がないか」です。"
        ),
        QuizItem(
            question: "寝室に家具を置く場合の正しい向きは？",
            options: ["窓に向けて置く", "ベッドや布団を直撃しない方向に置く", "出入口に向けて置く", "向きは関係ない"],
            correctAnswerIndex: 1,
            description: "正解は「ベッドや布団を直撃しない方向に置く」です。"
        ),
        QuizItem(
            question: "地震後にライフラインが途絶えた場合、自宅に留まれる条件は？",
            options: ["揺れが震度4以下だった", "家族が全員揃っている", "備蓄があり生活に大きな支障がない", "近くに避難所がない"],
            correctAnswerIndex: 2,
            description: "正解は「備蓄があり生活に大きな支障がない」です。"
        ),
        QuizItem(
            question: "地震でガスが自動遮断された後の正しい復帰操作は？",
            options: ["全機器を止めた状態で復帰ボタンを押す", "管理会社の許可を得てから操作", "ガス会社が来るまで待つ", "ブレーカーを一度落として入れ直す"],
            correctAnswerIndex: 0,
            description: "正解は「全機器を止めた状態で復帰ボタンを押す」です。"
        ),
        QuizItem(
            question: "感震ブレーカーが設置されている場合の注意点は？",
            options: ["全く対策不要", "毎月テストが必要", "再通電時に可燃物が電気機器の近くにないか確認する", "工事業者が設置できない"],
            correctAnswerIndex: 2,
            description: "正解は「再通電時に可燃物が電気機器の近くにないか確認する」です。"
        ),
        QuizItem(
            question: "古い建物の2階にいる場合に「慌てて1階に下りない」理由は？",
            options: ["1階の方が涼しいから", "1階が押しつぶされる危険があるから", "階段が混雑するから", "1階には出口がないから"],
            correctAnswerIndex: 1,
            description: "正解は「1階が押しつぶされる危険があるから」です。"
        ),
        QuizItem(
            question: "危険を感じた場所からの避難について、最も重要な考えは？",
            options: ["命を守る環境にいるか自問し躊躇せず離れる", "荷物をまとめてから行動する", "隣の人と一緒に判断する", "市区町村の指示だけに従う"],
            correctAnswerIndex: 0,
            description: "正解は「命を守る環境にいるか自問し躊躇せず離れる」です。"
        )
    ]
    
    static let earthquakeOutdoor: [QuizItem] = [
        QuizItem(
            question: "繁華街で地震が起きた際、最初に警戒すべきものは？",
            options: ["電柱の倒壊", "地面の液状化", "窓ガラス・看板・外壁タイルの落下", "停電による暗闇"],
            correctAnswerIndex: 2,
            description: "正解は「窓ガラス・看板・外壁タイルの落下」です。"
        ),
        QuizItem(
            question: "繁華街で頭を保護するための咄嗟の行動は？",
            options: ["地面に伏せる", "建物の軒下に入る", "鞄などで頭を保護し建物から離れる", "ガラス面の前に立つ"],
            correctAnswerIndex: 2,
            description: "正解は「鞄などで頭を保護し建物から離れる」です。"
        ),
        QuizItem(
            question: "繁華街で広い場所へ逃げる余裕がない時の次善策は？",
            options: ["古い木造家屋に避難する", "電柱にしがみつく", "路地裏へ逃げる", "耐震性の高い新しいRC造のビルへ避難する"],
            correctAnswerIndex: 3,
            description: "正解は「耐震性の高い新しいRC造のビルへ避難する」です。"
        ),
        QuizItem(
            question: "住宅街でとくに危険なものとして正しいのは？",
            options: ["木造家屋の窓", "ブロック塀・石塀・自動販売機", "アスファルトの亀裂", "庭木"],
            correctAnswerIndex: 1,
            description: "正解は「ブロック塀・石塀・自動販売機」です。"
        ),
        QuizItem(
            question: "住宅街で古い住宅付近を通過する際に警戒すべきことは？",
            options: ["停電による交通混雑", "下水管の逆流", "屋根瓦やベランダの落下物", "地盤沈下"],
            correctAnswerIndex: 2,
            description: "正解は「屋根瓦やベランダの落下物」です。"
        ),
        QuizItem(
            question: "ショッピングセンターで地震が起きた際、まず離れるべきものは？",
            options: ["陳列棚・ショーケース", "エスカレーター", "インフォメーションカウンター", "トイレの個室"],
            correctAnswerIndex: 0,
            description: "正解は「陳列棚・ショーケース」です。"
        ),
        QuizItem(
            question: "ショッピングセンターで身を守る場所として正しいのは？",
            options: ["柱や階段の踊り場付近", "ガラス張りのショーケース横", "出入口のガラス扉付近", "屋上への非常口前"],
            correctAnswerIndex: 0,
            description: "正解は「柱や階段の踊り場付近」です。"
        ),
        QuizItem(
            question: "飲食店にいる利用者が地震時に優先すべき行動は？",
            options: ["すぐ会計を済ませる", "食事を持って走って逃げる", "テーブルの下や柱・壁際で身を守る", "厨房へ手伝いに行く"],
            correctAnswerIndex: 2,
            description: "正解は「テーブルの下や柱・壁際で身を守る」です。"
        ),
        QuizItem(
            question: "飲食店の従業員が地震前にすべき行動として正しいのは？",
            options: ["お客様を誘導してから調理を止める", "ガスの元栓を閉め油鍋から離れ客席側へ移動", "厨房内にとどまり様子を見る", "窓を開けて換気する"],
            correctAnswerIndex: 1,
            description: "正解は「ガスの元栓を閉め油鍋から離れ客席側へ移動」です。"
        ),
        QuizItem(
            question: "酒販店など瓶類が多い場所で地震が起きた場合の行動は？",
            options: ["即座に店外の安全な場所へ移動する", "棚にしがみついて倒れないようにする", "棚の下に隠れる", "商品を押さえる"],
            correctAnswerIndex: 0,
            description: "正解は「即座に店外の安全な場所へ移動する」です。"
        ),
        QuizItem(
            question: "地下街で地震が起きた際の建物の特性として正しいのは？",
            options: ["倒壊しやすい構造", "煙が排出されやすい構造", "出口が少ない構造", "地震に強い構造で比較的安全"],
            correctAnswerIndex: 3,
            description: "正解は「地震に強い構造で比較的安全」です。"
        ),
        QuizItem(
            question: "地下街で停電した場合の正しい行動は？",
            options: ["すぐに走って出口を探す", "大声で助けを呼ぶ", "動かず非常照明がつくまで待つ", "スマホで照らして走る"],
            correctAnswerIndex: 2,
            description: "正解は「動かず非常照明がつくまで待つ」です。"
        ),
        QuizItem(
            question: "地下街の地上出口はどのくらいの間隔で設置されているか？",
            options: ["約10mごと", "約60mごと", "約30mごと", "約100mごと"],
            correctAnswerIndex: 1,
            description: "正解は「約60mごと」です。"
        ),
        QuizItem(
            question: "地下街で視界が悪い時の正しい移動方法は？",
            options: ["中央を走る", "他の人の後ろをついて行く", "姿勢を低くし壁に手を当てて伝い歩きをする", "走って出口まで向かう"],
            correctAnswerIndex: 2,
            description: "正解は「姿勢を低くし壁に手を当てて伝い歩きをする」です。"
        ),
        QuizItem(
            question: "劇場・ホールで地震が起きた際の正しい行動は？",
            options: ["鞄で頭を守り座席間に身を隠し係員の指示を待つ", "すぐに非常口へ走る", "舞台上へ移動する", "出口に殺到する"],
            correctAnswerIndex: 0,
            description: "正解は「鞄で頭を守り座席間に身を隠し係員の指示を待つ」です。"
        ),
        QuizItem(
            question: "電車内で地震が起きた際、してはいけない行動は？",
            options: ["つり革や手すりを掴む", "乗務員の指示を待つ", "勝手に線路に下りる", "しゃがんで頭を守る"],
            correctAnswerIndex: 2,
            description: "正解は「勝手に線路に下りる」です。"
        ),
        QuizItem(
            question: "電車・地下鉄で急停車に備えるための正しい行動は？",
            options: ["座席に座ったまま腕で頭を守る", "つり革や手すりにしっかりつかまる", "床に伏せる", "ドアの近くへ移動する"],
            correctAnswerIndex: 1,
            description: "正解は「つり革や手すりにしっかりつかまる」です。"
        ),
        QuizItem(
            question: "車で走行中に地震が起きた時の正しい対応は？",
            options: ["ハザードを出し徐々に道路の左側に停車", "急ブレーキをかける", "そのまま走り続ける", "中央線に寄せて停車する"],
            correctAnswerIndex: 0,
            description: "正解は「ハザードを出し徐々に道路の左側に停車」です。"
        ),
        QuizItem(
            question: "車を置いて避難する際の正しい対応はどれか？",
            options: ["キーを抜いてロックする", "ドアを全開にしたまま置く", "キーをつけたままドアロックせず離れる", "ハンドルをロックして離れる"],
            correctAnswerIndex: 2,
            description: "正解は「キーをつけたままドアロックせず離れる」です。"
        ),
        QuizItem(
            question: "車を置く際にキーをつけたままにする理由は？",
            options: ["盗難のリスクが低いから", "エンジンをかけ続けるため", "緊急車両の通行妨げにならないよう移動できるから", "保険適用のための規則だから"],
            correctAnswerIndex: 2,
            description: "正解は「緊急車両の通行妨げにならないよう移動できるから」です。"
        ),
        QuizItem(
            question: "エレベーター内で地震が起きた際の正しい行動は？",
            options: ["最上階のボタンだけ押す", "非常ドアを自力で開ける", "天井の非常口から脱出する", "全階のボタンを押し最初に止まった階で降りる"],
            correctAnswerIndex: 3,
            description: "正解は「全階のボタンを押し最初に止まった階で降りる」です。"
        ),
        QuizItem(
            question: "エレベーターに閉じ込められた場合の正しい対応は？",
            options: ["扉を無理にこじ開ける", "インターホンで外部と連絡し救助を待つ", "ジャンプして脱出を図る", "換気口から叫び続ける"],
            correctAnswerIndex: 1,
            description: "正解は「インターホンで外部と連絡し救助を待つ」です。"
        ),
        QuizItem(
            question: "海岸付近で地震を感じた際、すぐにすべき行動は？",
            options: ["波の状況を確認してから判断する", "警報が出てから高台へ移動する", "揺れを感じたら直ちに高台へ避難する", "建物の2階へ逃げる"],
            correctAnswerIndex: 2,
            description: "正解は「揺れを感じたら直ちに高台へ避難する」です。"
        ),
        QuizItem(
            question: "弱い揺れでも津波を想定すべきケースはどれか？",
            options: ["弱くてもゆっくりと長く続く揺れの場合", "震度4以上の強い揺れの場合", "津波警報が出た場合のみ", "震度6以上の場合のみ"],
            correctAnswerIndex: 0,
            description: "正解は「弱くてもゆっくりと長く続く揺れの場合」です。"
        ),
        QuizItem(
            question: "一度波が引いた後の海岸での正しい行動は？",
            options: ["警報解除まで絶対に戻らない", "安全が確認できたので戻る", "様子を見てから判断する", "自宅の2階に移動する"],
            correctAnswerIndex: 0,
            description: "正解は「警報解除まで絶対に戻らない」です。"
        ),
        QuizItem(
            question: "山間部・崖付近で地震が起きた際の行動は？",
            options: ["斜面に沿って低い場所へ移動する", "揺れが収まるまで斜面で待機する", "速やかに斜面から離れる", "大きな木にしがみつく"],
            correctAnswerIndex: 2,
            description: "正解は「速やかに斜面から離れる」です。"
        ),
        QuizItem(
            question: "揺れが収まった後も山間部で近づいてはいけない理由は？",
            options: ["動物が出没するから", "地盤が緩んで崩れやすくなっているから", "有毒ガスが発生するから", "地熱が高まるから"],
            correctAnswerIndex: 1,
            description: "正解は「地盤が緩んで崩れやすくなっているから」です。"
        ),
        QuizItem(
            question: "大規模地震後に「むやみに移動しない」原則の名称は？",
            options: ["一斉帰宅抑制", "緊急帰宅制限", "強制待機令", "分散避難指示"],
            correctAnswerIndex: 0,
            description: "正解は「一斉帰宅抑制」です。"
        ),
        QuizItem(
            question: "大規模地震後、帰宅せず待機が推奨される時間は？",
            options: ["24時間（1日）", "48時間（2日）", "96時間（4日）", "72時間（3日）"],
            correctAnswerIndex: 3,
            description: "正解は「72時間（3日）」です。"
        ),
        QuizItem(
            question: "鉄道が再開後に「分散帰宅」が重要な理由は？",
            options: ["運賃が高くなるから", "目的地が変わるから", "殺到すると群集事故の危険があるから", "運行本数が増えるから"],
            correctAnswerIndex: 2,
            description: "正解は「殺到すると群集事故の危険があるから」です。"
        ),
        QuizItem(
            question: "鉄道再開後に確認すべきことは？",
            options: ["座席の空き状況", "目的地までの全区間が再開していること", "乗車人数の制限", "改札が開いているか"],
            correctAnswerIndex: 1,
            description: "正解は「目的地までの全区間が再開していること」です。"
        ),
        QuizItem(
            question: "「集団同調性バイアス」として危険な考えはどれか？",
            options: ["専門家の意見だけに従う", "大勢と逆方向へ逃げる", "みんなが避難していないから自分も大丈夫", "危険を過小評価する"],
            correctAnswerIndex: 2,
            description: "正解は「みんなが避難していないから自分も大丈夫」です。"
        ),
        QuizItem(
            question: "「正常性バイアス」とはどのような心理か？",
            options: ["異常事態でも「自分は大丈夫」と思い込む", "危険を過大評価して過剰反応する", "周囲に合わせて行動する", "情報が多すぎて判断できない"],
            correctAnswerIndex: 0,
            description: "正解は「異常事態でも「自分は大丈夫」と思い込む」です。"
        ),
        QuizItem(
            question: "パニック時に「引いて開けるドアを押し続ける」のは何が原因か？",
            options: ["力が強すぎるから", "ドアが壊れているから", "タイムプレッシャーで柔軟な判断ができないから", "暗くて見えないから"],
            correctAnswerIndex: 2,
            description: "正解は「タイムプレッシャーで柔軟な判断ができないから」です。"
        ),
        QuizItem(
            question: "外出先での判断の要として正しいのは？",
            options: ["周囲の人の行動に合わせる", "今いる場所で何が倒れ落ちるかを瞬時に見極める", "最寄りの避難所を目指す", "警察の指示が出るまで動かない"],
            correctAnswerIndex: 1,
            description: "正解は「今いる場所で何が倒れ落ちるかを瞬時に見極める」です。"
        )
    ]
    
    static let earthquakeRescue: [QuizItem] = [
        QuizItem(question: "瓦礫に挟まれた際、最初にすべき行動として正しいのは？", options: ["落ち着いて状況を把握し体力を温存する", "大声で叫び続ける", "自力で脱出を試みる", "ひたすら動き続ける"], correctAnswerIndex: 0, description: "正解は「落ち着いて状況を把握し体力を温存する」です。"),
        QuizItem(question: "挟まれた際に大声で叫び続けてはいけない理由は？", options: ["外に聞こえないから", "周囲が迷惑するから", "体力を消耗し粉塵を吸い込んで呼吸困難になるから", "声帯を傷めるから"], correctAnswerIndex: 2, description: "正解は「体力を消耗し粉塵を吸い込んで呼吸困難になるから」です。"),
        QuizItem(question: "挟まれた際に存在を知らせる最も有効な手段は？", options: ["大声で叫び続ける", "腕を振り続ける", "ホイッスルを鳴らす", "足を動かし続ける"], correctAnswerIndex: 2, description: "正解は「ホイッスルを鳴らす」です。"),
        QuizItem(question: "ホイッスルが救助要請に最も有効な理由は？", options: ["安くて軽いから", "水の中でも使えるから", "暗闇で光るから", "少ない息で遠くまで届く高周波音が出るから"], correctAnswerIndex: 3, description: "正解は「少ない息で遠くまで届く高周波音が出るから」です。"),
        QuizItem(question: "挟まれた際にホイッスルがない場合の対処法は？", options: ["何もできないので待つ", "硬い物でドアや壁を叩いて音を出す", "足を床に打ちつける", "大声で叫び続ける"], correctAnswerIndex: 1, description: "正解は「硬い物でドアや壁を叩いて音を出す」です。"),
        QuizItem(question: "挟まれた際にスマホが手元にある場合の有効な発信内容は？", options: ["自分の名前だけ", "家族への遺言を書く", "場所・氏名・人数・現状を具体的に発信する", "天気情報を確認する"], correctAnswerIndex: 2, description: "正解は「場所・氏名・人数・現状を具体的に発信する」です。"),
        QuizItem(question: "SNSで救助を求める際に有効なハッシュタグは？", options: ["#救助", "#SOS", "#緊急", "#助けて"], correctAnswerIndex: 0, description: "正解は「#救助」です。"),
        QuizItem(question: "挟まれた時に体力温存のために避けるべき行動は？", options: ["大声で叫び続ける", "ホイッスルを鳴らす", "硬い物を叩く", "スマホで連絡する"], correctAnswerIndex: 0, description: "正解は「大声で叫び続ける」です。"),
        QuizItem(question: "挟まれた人を発見した時、むやみに助け出してはいけない目安時間は？", options: ["30分以上", "1時間以上", "2時間以上", "6時間以上"], correctAnswerIndex: 2, description: "正解は「2時間以上」です。"),
        QuizItem(question: "むやみに助け出してはいけない理由は何か？", options: ["骨折が悪化するから", "クラッシュ症候群で心停止や腎不全を引き起こすから", "傷口が開くから", "低体温症になるから"], correctAnswerIndex: 1, description: "正解は「クラッシュ症候群で心停止や腎不全を引き起こすから」です。"),
        QuizItem(question: "クラッシュ症候群（挫滅症候群）の発症の仕組みは？", options: ["圧迫解除で筋肉の毒素が全身に回る", "長時間脱水による臓器障害", "骨折による大量出血", "低体温による心停止"], correctAnswerIndex: 0, description: "正解は「圧迫解除で筋肉の毒素が全身に回る」です。"),
        QuizItem(question: "挟まれた人を発見した際、最初にすべきことは？", options: ["すぐ引き出して安全な場所へ移動させる", "患部を強く押さえる", "意識を確認してから判断する", "レスキュー隊と救急隊を呼ぶ"], correctAnswerIndex: 3, description: "正解は「レスキュー隊と救急隊を呼ぶ」です。"),
        QuizItem(question: "挟まれたままの状態で行う応急処置として正しいのは？", options: ["患部を強く揉みほぐす", "患部を温めて血流を促す", "大量（1ℓ以上）の水を飲ませる", "患部を冷やして毒素を抑える"], correctAnswerIndex: 2, description: "正解は「大量（1ℓ以上）の水を飲ませる」です。"),
        QuizItem(question: "挟まれた人に水を飲ませる目的は何か？", options: ["脱水症状を防ぐため", "血中の毒素濃度を下げるため", "体温を下げるため", "意識を回復させるため"], correctAnswerIndex: 1, description: "正解は「血中の毒素濃度を下げるため」です。"),
        QuizItem(question: "救助が遅れる場合に挟まれた部位の処置として正しいのは？", options: ["挟まれた部位を直接縛る", "患部全体をきつく縛り続ける", "挟まれた部位より心臓に近い側を幅広の布で縛る", "何もせず待つ"], correctAnswerIndex: 2, description: "正解は「挟まれた部位より心臓に近い側を幅広の布で縛る」です。"),
        QuizItem(question: "止血帯（布縛り）を30分に一度緩める理由は？", options: ["組織の壊死を防ぐため", "痛みを和らげるため", "患部の確認のため", "毒素を排出させるため"], correctAnswerIndex: 0, description: "正解は「組織の壊死を防ぐため」です。"),
        QuizItem(question: "救急隊到着時に正確に伝えるべき情報は？", options: ["本人の氏名だけ", "家族の連絡先だけ", "挟まれていた時間・処置の内容", "地震の規模"], correctAnswerIndex: 2, description: "正解は「挟まれていた時間・処置の内容」です。"),
        QuizItem(question: "救出直後に直ちに医療機関へ行くべき尿の異常サインは？", options: ["尿の色が少し薄い", "茶色（暗赤色）や血が混じった尿・尿量の減少", "尿の臭いが強い", "頻尿になる"], correctAnswerIndex: 1, description: "正解は「茶色（暗赤色）や血が混じった尿・尿量の減少」です。"),
        QuizItem(question: "クラッシュ症候群の受診先として適切なのは？", options: ["血液透析ができる災害拠点病院", "一般の外科病院", "整形外科", "救護所"], correctAnswerIndex: 0, description: "正解は「血液透析ができる災害拠点病院」です。"),
        QuizItem(question: "圧迫されていた部位が腫れている・感覚がない場合の判断は？", options: ["安静にして様子を見る", "マッサージで血流を促す", "直ちに医療機関を受診する", "冷やして安静にする"], correctAnswerIndex: 2, description: "正解は「直ちに医療機関を受診する」です。"),
        QuizItem(question: "枕元やカバンにホイッスルを備えておく目的は？", options: ["防犯のため", "スポーツのため", "閉じ込め・挟まれ時に救助を呼ぶため", "笛として楽しむため"], correctAnswerIndex: 2, description: "正解は「閉じ込め・挟まれ時に救助を呼ぶため」です。"),
        QuizItem(question: "「避難スイッチ」として正しい説明はどれか？", options: ["避難指示が出てから動き出すルール", "緊急速報メールが届いた時に押すボタン", "避難経路の出発点を決めること", "いつ逃げるかを事前に決めておく具体的な判断材料"], correctAnswerIndex: 3, description: "正解は「いつ逃げるかを事前に決めておく具体的な判断材料」です。"),
        QuizItem(question: "避難スイッチの具体例として正しいのはどれか？", options: ["避難指示のメールが来たら", "川の特定の岩が隠れたら・顔見知りに強く言われたら", "テレビで速報が流れたら", "警察が来たら"], correctAnswerIndex: 1, description: "正解は「川の特定の岩が隠れたら・顔見知りに強く言われたら」です。"),
        QuizItem(question: "正常性バイアスへの対策として正しいのは？", options: ["周囲が逃げるまで待つ", "情報を集めてから判断する", "身近な異変や人の呼びかけをスイッチに即座に行動する", "経験と勘を頼りにする"], correctAnswerIndex: 2, description: "正解は「身近な異変や人の呼びかけをスイッチに即座に行動する」です。"),
        QuizItem(question: "1981年以降の建物で震度6以上が複数回続く場合の判断は？", options: ["揺れが収まった時点で屋外への避難を検討する", "新耐震基準なので安全", "最上階へ移動する", "ベッドの下に隠れ続ける"], correctAnswerIndex: 0, description: "正解は「揺れが収まった時点で屋外への避難を検討する」です。"),
        QuizItem(question: "「集団同調性バイアス」を打破するために大切なことは？", options: ["周囲に合わせず自分の判断で行動する", "多数決で行動を決める", "リーダーの指示に従う", "最新の情報を待つ"], correctAnswerIndex: 0, description: "正解は「周囲に合わせず自分の判断で行動する」です。"),
        QuizItem(question: "緊急時に「一呼吸置く」ことの目的は何か？", options: ["体力を温存するため", "周囲が落ち着くのを待つため", "意識的に周囲を見渡して情報の見落としを防ぐため", "呼吸を整えるため"], correctAnswerIndex: 2, description: "正解は「意識的に周囲を見渡して情報の見落としを防ぐため」です。"),
        QuizItem(question: "挟まれた際に懐中電灯を使う方法として正しいのは？", options: ["連続点灯で周囲を照らす", "点滅させて存在を知らせる", "地面に置いて位置を示す", "人に向けて照らす"], correctAnswerIndex: 1, description: "正解は「点滅させて存在を知らせる」です。"),
        QuizItem(question: "挟まれた人が救出後に「元気そうに見える」場合の注意点は？", options: ["症状が出ていなくてもクラッシュ症候群の危険がある", "元気なら受診不要", "翌日に病院へ行けばよい", "水を飲んで安静にすれば問題ない"], correctAnswerIndex: 0, description: "正解は「症状が出ていなくてもクラッシュ症候群の危険がある」です。"),
        QuizItem(question: "挟まれ救助で止血帯をかける位置として正しいのは？", options: ["挟まれた部位の直下", "挟まれた部位の真上", "どこでも同じ", "挟まれた部位より心臓に近い側（体幹に近い側）"], correctAnswerIndex: 3, description: "正解は「挟まれた部位より心臓に近い側（体幹に近い側）」です。"),
        QuizItem(question: "挟まれた際の暗闇でスマホのライトを活用する目的は？", options: ["暖を取るため", "周囲の状況を確認するため", "光で存在を知らせるため", "電池を消費しないため"], correctAnswerIndex: 2, description: "正解は「光で存在を知らせるため」です。"),
        QuizItem(question: "「家具が倒れてこない安全なスペース」を確保する目的は？", options: ["収納スペースを作るため", "挟まれ事故を未然に防ぐため", "避難訓練の場所にするため", "家具を保護するため"], correctAnswerIndex: 1, description: "正解は「挟まれ事故を未然に防ぐため」です。"),
        QuizItem(question: "72時間ルールで発災後3日間待機すべき主な理由は？", options: ["交通機関が再開するまで待つ", "自宅の安全確認のため", "救命・救助活動を優先し道路を塞がないため", "支援物資を受け取るため"], correctAnswerIndex: 2, description: "正解は「救命・救助活動を優先し道路を塞がないため」です。"),
        QuizItem(question: "クラッシュ症候群の筋肉・感覚の異常サインとして正しいのは？", options: ["患部が腫れている・感覚がない・しびれや脱力感", "患部が赤くなっている", "患部に傷がある", "患部が冷たい"], correctAnswerIndex: 0, description: "正解は「患部が腫れている・感覚がない・しびれや脱力感」です。"),
        QuizItem(question: "挟まれた際に人間が大声を出し続けられる限界はどのくらいか？", options: ["1〜2分程度", "5分程度", "10〜15分程度", "30分程度"], correctAnswerIndex: 2, description: "正解は「10〜15分程度」です。"),
    ]
    
}
//クイズ機能
struct QuizItem {
    let question: String
    let options: [String] // 選択肢は3つ
    let correctAnswerIndex: Int
    let description: String
}

enum QuizTypes: String, CaseIterable, Identifiable, QuizTypesDisplayable {
    case earthquakequiz
    case tsunamiquiz
    case waterquiz
    case firequiz
    
    case preparationquiz
    case shelterLifequiz
    case medicalquiz
    
    var id: String { rawValue }
    
    var name: String {
        switch self {
            case .earthquakequiz: return "地震"
            case .tsunamiquiz: return "津波"
            case .firequiz: return "火災"
            case .waterquiz: return "水害"
            case .preparationquiz: return "事前防災"
            case .shelterLifequiz: return "避難生活"
            case .medicalquiz: return "応急処置・救助"
    
        }
    }
    
    var subtitle: String {
        switch self {
        
        case .earthquakequiz:
            return "地震発生時に取るべき基本的な行動"
        case .tsunamiquiz:
            return "津波発生時の避難行動と注意点"
        case .firequiz:
            return "火災時の初期対応と避難行動"
        case .waterquiz:
            return "大雨や洪水による災害への備えと対応"
        case .preparationquiz:
            return "災害に備えて、今からできる準備を学ぶ"
        case .shelterLifequiz:
            return "避難所での生活を安全・快適に過ごす"
        case .medicalquiz:
            return "命を守るための応急処置と救助の基本"
        }
    }
        
        // MARK: - アイコン（SF Symbols）
    var icon: String {
        switch self {
        case .earthquakequiz:
            return "waveform.path.ecg"
        case .tsunamiquiz:
            return "water.waves"
        case .firequiz:
            return "flame.fill"
        case .waterquiz:
            return "cloud.heavyrain.fill"
        case .preparationquiz:
            return "checklist"
        case .shelterLifequiz:
            return "house.fill"
        case .medicalquiz:
            return "cross.case.fill"
        }
    }
        
        // MARK: - テーマカラー
    var color: Color {
        switch self {
        case .earthquakequiz:
            return .red
        case .tsunamiquiz:
            return .cyan
        case .firequiz:
            return .orange
        case .waterquiz:
            return .blue.opacity(0.8)
        case .preparationquiz:
            return .mint
        case .shelterLifequiz:
            return .indigo
        case .medicalquiz:
            return .red.opacity(0.7)
        }
    }
        
        // MARK: - 背景画像名（Assets）
    var imageName: String {
        switch self {
        case .earthquakequiz:
            return "地震"
        case .tsunamiquiz:
            return "津波"
        case .firequiz:
            return "火災"
        case .waterquiz:
            return "水害"
        case .preparationquiz:
            return "事前防災"
        case .shelterLifequiz:
            return "避難生活"
        case .medicalquiz:
            return "応急手当"
        }
    }
}

protocol QuizDisplayable {
    var id: String { get }
    var name: String { get }
    var subtitle: String { get }
    var imageName: String { get }
    var icon: String { get }
    var color: Color { get }
}
protocol QuizTypesDisplayable {
    var id: String { get }
    var name: String { get }
    var imageName: String { get }
    var icon: String { get }
    var color: Color { get }
}

extension KidsQuizTypes: QuizDisplayable {}
extension DisasterTypeQuizTypes: QuizDisplayable {}
extension DisasterKnowledgeQuizTypes: QuizDisplayable {}
extension QuizTypes: QuizDisplayable {}
extension EarthquakeQuizTypes: QuizDisplayable {}
extension FireQuizTypes: QuizDisplayable {}
extension WaterQuizTypes: QuizDisplayable {}
extension TsunamiQuizTypes: QuizDisplayable {}
extension PreparationQuizTypes: QuizDisplayable {}
extension MedicalQuizTypes: QuizDisplayable {}
extension ShelterLifeQuizTypes: QuizDisplayable {}




enum NaturalDisasterQuizContent {

    // MARK: - れべる1

    static let ndbasic: [QuizItem] = [
        QuizItem(
            question: "地震のとき、キッチンではどうする？",
            options: ["火を消しに行く", "すぐ逃げる", "冷蔵庫の下に隠れる", "窓を開ける"],
            correctAnswerIndex: 1,
            description: "キッチンは家の中で最も危険な場所。まず逃げることが最優先。火を消しに行くのはNG行動。"
        ),
        QuizItem(
            question: "地震でトイレに閉じ込められたとき、使えるものは？",
            options: ["消火器", "ドアを蹴る", "トイレットペーパーの芯", "窓を割る"],
            correctAnswerIndex: 2,
            description: "芯をつぶして隙間に差し込み押すとロックが解除される。"
        ),
        QuizItem(
            question: "浴室で地震が起きたら、最初に何をする？",
            options: ["ドアを開ける", "すぐ飛び出す", "浴槽に潜る", "鏡から離れる"],
            correctAnswerIndex: 0,
            description: "床が滑りやすいため慌てて飛び出すのは危険。まずドア開放が鉄則。"
        ),
        QuizItem(
            question: "オフィスで地震のとき、NG行動は？",
            options: ["窓際から離れる", "安全な場所へ移動", "壁際から離れる", "机の下に隠れる"],
            correctAnswerIndex: 3,
            description: "オフィスでは「落ちてくる・倒れてくる・移動してくる」物に注意。机の下はNGとされている。"
        ),
        QuizItem(
            question: "地震時にエレベーター内なら最初に何をする？",
            options: ["ドアをこじ開ける", "叫ぶ", "全部の階のボタンを押す", "非常ボタンを押す"],
            correctAnswerIndex: 2,
            description: "全ての階のボタンを押し、最初に止まった階で降りて階段で避難する。"
        ),
        QuizItem(
            question: "電車で立っているとき地震が起きたら？",
            options: ["手すりやつり革につかまる", "窓から飛び出す", "非常用ドアコックを使う", "床に座る"],
            correctAnswerIndex: 0,
            description: "転倒・将棋倒しを防ぐため、しっかりつかまることが重要。"
        ),
        QuizItem(
            question: "スーパーで地震のとき、頭を守るのに使えるものは？",
            options: ["段ボール箱", "買い物カゴ", "ショッピングカート", "陳列棚"],
            correctAnswerIndex: 1,
            description: "買い物カゴで頭を守る。商品棚が倒れる危険がある。"
        ),
        QuizItem(
            question: "運転中に地震が起きたら最初に何をする？",
            options: ["急ブレーキ", "すぐ車外へ出る", "ハザードで減速", "そのまま走る"],
            correctAnswerIndex: 2,
            description: "まずハザードで周囲に知らせ、徐々に左端へ寄せる。急ブレーキ・急ハンドルは厳禁。"
        ),
        QuizItem(
            question: "火災時のエレベーターはどうする？",
            options: ["絶対に使わない", "最上階なら使う", "煙が少なければ使う", "許可があれば使う"],
            correctAnswerIndex: 0,
            description: "火災時はエレベーターを絶対に使わない。停電・熱・煙で閉じ込められる危険がある。"
        ),
        QuizItem(
            question: "火災の煙は最初にどう広がる？",
            options: ["床をはう", "下へ落ちる", "四方に広がる", "天井に広がって下がる"],
            correctAnswerIndex: 3,
            description: "煙は上昇スピードが速く天井→床の順に広がる。階段では約3〜5m/秒で上昇する。"
        ),
        QuizItem(
            question: "火災で逃げられないとき、正しい行動は？",
            options: ["隙間をふさぎ窓から助けを求める", "窓から飛び降りる", "水で消火する", "押し入れに隠れる"],
            correctAnswerIndex: 0,
            description: "煙の侵入を防ぎ、目立つものを振って外に知らせる。不用意に飛び降りない。"
        ),
        QuizItem(
            question: "水害で警戒レベル4ならどうする？",
            options: ["高齢者だけ避難", "様子を見る", "全員避難", "家にいてよい"],
            correctAnswerIndex: 2,
            description: "レベル4は全員避難。ためらわずすぐに行動する。"
        ),
        QuizItem(
            question: "水害時に長靴の欠点は？",
            options: ["転びやすい", "水が入ると重い", "滑りやすい", "足が冷える"],
            correctAnswerIndex: 1,
            description: "長靴は水が入ると重くなり歩行困難になる。スニーカーが推奨。"
        ),
        QuizItem(
            question: "挟まれて動けないときのNG行動は？",
            options: ["笛を吹く", "物を叩く", "叫び続ける", "ライトを点滅させる"],
            correctAnswerIndex: 2,
            description: "体力を消耗する大声はNG。笛・ライト・叩く音など体力を使わない方法が正解。"
        ),
        QuizItem(
            question: "繁華街で地震のとき、安全な避難先は？",
            options: ["アーケードの下", "軒先", "飲食店の中", "広い空間"],
            correctAnswerIndex: 3,
            description: "看板・アーケードの落下危険あり。広い空間へ逃げることが基本。"
        ),
        QuizItem(
            question: "津波は何cmを超えると立てなくなる？",
            options: ["10cm", "30cm", "20cm", "50cm"],
            correctAnswerIndex: 1,
            description: "30cmを超えると立てなくなり、1〜2秒で流される。"
        ),
        QuizItem(
            question: "大津波警報が出たら何をする？",
            options: ["高台や避難ビルへ逃げる", "自宅2階へ行く", "車で遠くへ逃げる", "海を見に行く"],
            correctAnswerIndex: 0,
            description: "大津波警報が出たら即座に高台・避難ビルへ。2階避難や車移動はNG。"
        ),
        QuizItem(
            question: "地下街で火災のとき、正しい避難姿勢は？",
            options: ["背筋を伸ばす", "低い姿勢", "壁に沿って走る", "上へ向かう"],
            correctAnswerIndex: 1,
            description: "煙は上へ流れるため低い姿勢を保ち、口・鼻をハンカチなどで覆う。"
        ),
        QuizItem(
            question: "第一波が小さい津波のとき、どうする？",
            options: ["家に戻る", "海を見に行く", "警報解除まで高台にいる", "車で移動する"],
            correctAnswerIndex: 2,
            description: "津波は繰り返し来る。第二波・第三波の方が強い場合もある。"
        ),
        QuizItem(
            question: "運転中の地震で、止めてはいけない場所は？",
            options: ["橋の上", "路肩", "駐車場", "サービスエリア"],
            correctAnswerIndex: 0,
            description: "橋の上・トンネル内・交差点付近は崩壊の危険があり停車は避ける。"
        ),
        QuizItem(
            question: "水害時の傘の正しい使い方は？",
            options: ["雨よけに使う", "頭を守る", "浮き具にする", "地面確認の杖にする"],
            correctAnswerIndex: 3,
            description: "冠水で地面が見えないため、傘は杖として地面の状態確認に使う。"
        ),
        QuizItem(
            question: "地下鉄でのNG行動は？",
            options: ["指示に従う", "手すりにつかまる", "線路に降りる", "低い姿勢を取る"],
            correctAnswerIndex: 2,
            description: "線路脇には高圧電流設備があり、感電死の危険がある。"
        ),
        QuizItem(
            question: "津波注意報が出たら、海の中の人はどうする？",
            options: ["すぐ海から上がる", "深い所へ行く", "様子を見る", "沖へ出る"],
            correctAnswerIndex: 0,
            description: "注意報レベルでも海から上がり、海岸から離れることが必須。"
        ),
        QuizItem(
            question: "浸水が何cm以上で避難自体が危険になる？",
            options: ["10cm", "50cm", "30cm", "1m"],
            correctAnswerIndex: 1,
            description: "50cm以上の浸水では避難自体が危険。流れが速い場合は20cm程度でも危ない。"
        ),
        QuizItem(
            question: "洪水に巻き込まれたらどうする？",
            options: ["岸へ泳ぐ", "川底に潜る", "足を下流に向けて浮く", "流れに逆らって泳ぐ"],
            correctAnswerIndex: 2,
            description: "洪水の勢いには抗えない。浮いて身を任せ救助を待つのが正しい。"
        ),
        QuizItem(
            question: "公園で地震のとき、どこへ逃げる？",
            options: ["木の下", "街灯の下", "公衆トイレ", "広場やグラウンド"],
            correctAnswerIndex: 3,
            description: "倒木や街灯の倒壊に注意し、広い場所へ避難する。"
        ),
        QuizItem(
            question: "飲食店で地震のとき、正しい行動は？",
            options: ["火を消して逃げる", "食べ終えてから逃げる", "厨房で消火する", "すぐ離れて揺れ後に非常口へ"],
            correctAnswerIndex: 3,
            description: "飲食店では火を消さずにすぐその場を離れる。揺れ後に非常口を確認する。"
        ),
        QuizItem(
            question: "水害時に浮き輪の代わりになるものは？",
            options: ["空のペットボトル", "木の板", "革のバッグ", "傘"],
            correctAnswerIndex: 0,
            description: "空のペットボトル・クーラーボックス・ランドセル・給水タンク・空気入りビニール袋などが代用になる。"
        ),
        QuizItem(
            question: "車内で水害時、正しい脱出方法は？",
            options: ["ドアを開ける", "クラクションを鳴らす", "そのまま待つ", "窓を割って脱出する"],
            correctAnswerIndex: 3,
            description: "冠水時は水圧でドアが開かない。ウインドパンチで窓を割り脱出する。"
        ),
        QuizItem(
            question: "津波後に家族と待ち合わせがNGな理由は？",
            options: ["混雑するから", "逃げ遅れるから", "安全確認が先だから", "連絡できないから"],
            correctAnswerIndex: 1,
            description: "津波からはそれぞれ逃げることが大切。待ち合わせは逃げ遅れの原因になる。"
        ),
        QuizItem(
            question: "窓の飛散防止に養生テープがよい理由は？",
            options: ["はがしやすいから", "強度が高いから", "防水性が高いから", "安いから"],
            correctAnswerIndex: 0,
            description: "ガムテープは剥がすのが大変。養生テープを窓の内側に貼って飛散防止する。"
        ),
        QuizItem(
            question: "バスで立っているとき地震が起きたら？",
            options: ["窓から飛び降りる", "手すりを握ってしゃがむ", "運転手に叫ぶ", "荷物棚につかまる"],
            correctAnswerIndex: 1,
            description: "立っている場合は手すりをしっかり握り、しゃがんで前屈みになる。"
        ),
        QuizItem(
            question: "斜面で危険の前兆はどれ？",
            options: ["気温が下がる", "風が止む", "ひび割れや地鳴り", "川の色が澄む"],
            correctAnswerIndex: 2,
            description: "ひび割れ・小石落下・土の匂い・水の湧き出し・地鳴りが前兆サイン。すぐに離れる。"
        ),
        QuizItem(
            question: "海岸近くの津波の速さは？",
            options: ["約10km", "約20km", "約80km", "約40km"],
            correctAnswerIndex: 3,
            description: "海岸近くで時速約40km。オリンピック短距離選手と同等の速さ。"
        ),
        QuizItem(
            question: "地震後、津波避難を始める目安は？",
            options: ["30分以内", "警報が出てから", "揺れが完全に止まってから", "5分以内"],
            correctAnswerIndex: 3,
            description: "地震発生後5分以内に避難を始めると生存率が大幅に上がる。"
        ),
        QuizItem(
            question: "地震後の避難で推奨される方法は？",
            options: ["徒歩", "バイク", "車", "自転車"],
            correctAnswerIndex: 0,
            description: "大地震後は道路が大渋滞。車での避難はやめ、基本は徒歩での避難が推奨される。"
        ),
        QuizItem(
            question: "高速道路で地震のとき、トンネル付近ではどうする？",
            options: ["トンネル内で停車", "トンネル内に入る", "出口で停車", "付近やのり面下で止まらない"],
            correctAnswerIndex: 3,
            description: "トンネル付近やのり面の下は崩壊危険あり。停車は避ける。"
        ),
        QuizItem(
            question: "火災で一度避難したらどうする？",
            options: ["忘れ物を取りに戻る", "ペットを助けに戻る", "絶対に戻らない", "隣人のために戻る"],
            correctAnswerIndex: 2,
            description: "一度逃げたら絶対に戻らない。命の危険を感じても逃げることを最優先とする。"
        ),
        QuizItem(
            question: "水のうを置くと効果的な場所は？",
            options: ["ドア前・窓側・排水口", "押し入れ", "屋根の上", "玄関の棚"],
            correctAnswerIndex: 0,
            description: "水のうはドア前・窓側・排水口に置くことで浸水と逆流を防ぐ。"
        ),
        QuizItem(
            question: "オフィス街で地震のとき、どこへ逃げる？",
            options: ["街路樹の下", "電柱の近く", "頑丈な建物のエントランス", "道路の中央"],
            correctAnswerIndex: 2,
            description: "窓ガラスや外壁の落下に注意し、頑丈な建物のエントランスへ避難する。"
        )
    ]

    // MARK: - れべる2

    static let ndconfirm: [QuizItem] = [
        QuizItem(
            question: "蓄圧式消火器の特徴は？",
            options: ["止められない", "レバーが軽い", "メーターがない", "ボンベ式"],
            correctAnswerIndex: 1,
            description: "蓄圧式は指示圧力計（メーター）がついており、レバーが軽く女性や高齢者に向いている。"
        ),
        QuizItem(
            question: "消火器は火からどれくらいで使う？",
            options: ["1m以内", "8〜10m", "3〜5m", "15m以上"],
            correctAnswerIndex: 2,
            description: "出口を背にし3〜5mまで近づき、火元（炎でなく根元）を狙う。"
        ),
        QuizItem(
            question: "消火器はどこを狙う？",
            options: ["火元", "炎の先", "天井", "煙"],
            correctAnswerIndex: 0,
            description: "炎ではなく火元を狙い、ホースを左右に動かしながら消火する。"
        ),
        QuizItem(
            question: "1号消火栓に必要な人数は？",
            options: ["1人", "3人", "4人以上", "2人以上"],
            correctAnswerIndex: 3,
            description: "1号消火栓は放水量が多く必ず2人以上で操作する。1人で使えるのは2号。"
        ),
        QuizItem(
            question: "油火災に屋内消火栓がだめな理由は？",
            options: ["滑るから", "弱いから", "燃え広がるから", "詰まるから"],
            correctAnswerIndex: 2,
            description: "油に水をかけると一瞬にして爆発的燃焼が起こる。油火災には絶対に水をかけない。"
        ),
        QuizItem(
            question: "天ぷら油の発火点は？",
            options: ["370〜400℃", "180℃", "250℃", "316℃"],
            correctAnswerIndex: 0,
            description: "発火点は370〜400℃。火を近づけなくても自然発火する温度。火をつけてから約21分後に到達する。"
        ),
        QuizItem(
            question: "電気コード火災で最も多い原因は？",
            options: ["トラッキング", "電線の短絡", "金属部の過熱", "漏電"],
            correctAnswerIndex: 1,
            description: "電線の短絡が680件で最多。次いで金属接触部過熱（391件）・トラッキング（244件）。"
        ),
        QuizItem(
            question: "トラッキング現象とは？",
            options: ["コードの折れ", "漏電", "ほこりと湿気で発火", "断線出火"],
            correctAnswerIndex: 2,
            description: "差したままのプラグ周りのほこりが湿気を帯び、放電を繰り返して発火する。コンセント周りの定期清掃が有効。"
        ),
        QuizItem(
            question: "感震ブレーカーの役割は？",
            options: ["地震で自動遮断", "大雨で遮断", "停電で自動復旧", "漏電警報"],
            correctAnswerIndex: 0,
            description: "感震ブレーカーは地震感知で自動的にブレーカーを落とす。外出中や避難後にも有効。"
        ),
        QuizItem(
            question: "在宅避難できる条件は？",
            options: ["色付き区域", "2階建て", "新しい家", "安全区域・高い居室・備蓄あり"],
            correctAnswerIndex: 3,
            description: "在宅避難には①氾濫想定区域外②浸水深より居室が高い③水・食料が十分、の3条件が必要。"
        ),
        QuizItem(
            question: "加圧式消火器の特徴は？",
            options: ["止められない", "圧力計あり", "レバーが軽い", "扱いやすい"],
            correctAnswerIndex: 0,
            description: "加圧式は内部に炭酸ガスのボンベがあり、一度噴射すると止められない。反動も大きい。"
        ),
        QuizItem(
            question: "薬剤を最後まで出す理由は？",
            options: ["早く消える", "強くなる", "再燃防止", "冷やすため"],
            correctAnswerIndex: 2,
            description: "火が消えたように見えても中止せず薬剤がなくなるまで噴射することで再燃を防ぐ。"
        ),
        QuizItem(
            question: "1号消火栓の放水時間は？",
            options: ["約5分", "約20分", "約10分", "約40分"],
            correctAnswerIndex: 1,
            description: "1号・2号消火栓とも放水可能時間は約20分。"
        ),
        QuizItem(
            question: "2号消火栓の特徴は？",
            options: ["2人必要", "放水量が多い", "1人で使える", "訓練必須"],
            correctAnswerIndex: 2,
            description: "2号消火栓はホースがリールに収納されており1人で操作できる。"
        ),
        QuizItem(
            question: "電気火災に屋内消火栓がだめな理由は？",
            options: ["火が強い", "水で消えない", "届かない", "感電の危険"],
            correctAnswerIndex: 3,
            description: "電気火災では通電中に水をかけると感電の危険がある。まず電源を遮断する。"
        ),
        QuizItem(
            question: "油火災の正しい初期消火は？",
            options: ["水をかける", "濡れタオルで酸素を遮る", "窓を開ける", "扇風機で冷やす"],
            correctAnswerIndex: 1,
            description: "油火災は酸素遮断が有効。濡れタオル・鍋の蓋・消火器（住宅用強化液）が正しい対処法。"
        ),
        QuizItem(
            question: "漏電火災の主な予防策は？",
            options: ["漏電ブレーカー・アース・点検", "機器を多く使う", "延長コード多用", "こまめにブレーカーを落とす"],
            correctAnswerIndex: 0,
            description: "漏電ブレーカーの設置、アース線の設置、電気コードの定期的な点検・清掃が有効な予防策。"
        ),
        QuizItem(
            question: "停電復旧後、ブレーカー前に何をする？",
            options: ["すぐ上げる", "コードとコンセント確認", "電力会社に連絡", "家電を全部入れる"],
            correctAnswerIndex: 1,
            description: "復旧後はまずコードとコンセントの安全を確認してからブレーカーを上げる。"
        ),
        QuizItem(
            question: "火災最盛期の室温は？",
            options: ["約300℃", "約500℃", "1000℃以上", "約800℃"],
            correctAnswerIndex: 2,
            description: "火災最盛期の室内温度は1,000℃を超えることもある。熱気を吸い込むと肺にやけどを負う。"
        ),
        QuizItem(
            question: "警戒レベル3で先に避難すべき人は？",
            options: ["高齢者など", "全員", "健康な成人", "外出中の人"],
            correctAnswerIndex: 0,
            description: "レベル3（赤色）は高齢者等避難。避難に時間を要する人が先に行動を始める。"
        ),
        QuizItem(
            question: "警戒レベル5の意味は？",
            options: ["避難準備", "高齢者避難", "避難完了", "災害発生・切迫"],
            correctAnswerIndex: 3,
            description: "レベル5は『命を守る最善の行動を』の段階。この時点で既に何らかの災害が起きている可能性が高い。"
        ),
        QuizItem(
            question: "蓄圧式消火器の交換目安は？",
            options: ["1年", "3年", "5年", "10年"],
            correctAnswerIndex: 2,
            description: "蓄圧式消火器は5年を目安に交換する。錆びや損傷がある消火器は使わない。"
        ),
        QuizItem(
            question: "屋外で消火器を使うとき立つ位置は？",
            options: ["風上", "風下", "どちらでもよい", "煙の方向"],
            correctAnswerIndex: 0,
            description: "屋外では風上に立って消火器を使う。風下では薬剤が自分に向かってくる危険がある。"
        ),
        QuizItem(
            question: "漏電とは何か？",
            options: ["電流急増", "電気が外へ漏れる", "ブレーカーが落ちる", "コンセント過熱"],
            correctAnswerIndex: 1,
            description: "漏電はケーブル内の電気が絶縁部分の劣化などで外部に漏れる現象。感電や火災につながる。"
        ),
        QuizItem(
            question: "電気コードの正しい使い方は？",
            options: ["束ねる", "家具の下に敷く", "折れ曲がりに注意する", "剥がれても使う"],
            correctAnswerIndex: 2,
            description: "コードを束ねたり家具の下に敷いたり折り曲げると発熱・発火の原因になる。"
        ),
        QuizItem(
            question: "ほこりがたまりやすいコンセントの対策は？",
            options: ["使わないプラグを抜いて清掃", "濡れ布で拭く", "差したまま乾かす", "絶縁テープを貼る"],
            correctAnswerIndex: 0,
            description: "トラッキング予防のため使用しないプラグは抜き、コンセント周りを定期清掃することが重要。"
        ),
        QuizItem(
            question: "油火災で水蒸気爆発が起きる理由は？",
            options: ["油が溶けるから", "酸素を送るから", "水が熱いから", "水が急沸騰して油を飛ばすから"],
            correctAnswerIndex: 3,
            description: "水は高温の油に触れると瞬時に沸騰。体積が約1700倍になり周囲の油を撒き散らして爆発的燃焼を起こす。"
        ),
        QuizItem(
            question: "大雨特別警報はどんなときに出る？",
            options: ["数十年に一度の大雨予想", "1時間100mm超", "台風接近", "土砂崩れ発生"],
            correctAnswerIndex: 0,
            description: "数十年に一度の大雨が予想される場合に発令。既にレベル5の状況を示している。"
        ),
        QuizItem(
            question: "天ぷら油の発煙点は？",
            options: ["180℃", "316℃", "250℃", "340℃"],
            correctAnswerIndex: 2,
            description: "火をつけてから約12分後に油温が250℃に達し、発煙がひどくなる（発煙点）。"
        ),
        QuizItem(
            question: "線状降水帯情報はどの警戒レベル相当以上？",
            options: ["レベル1以上", "レベル2以上", "レベル4以上", "レベル5のみ"],
            correctAnswerIndex: 2,
            description: "線状降水帯情報は警戒レベル4相当以上の状況で発表される。即座に避難行動の検討が必要。"
        ),
        QuizItem(
            question: "底がさびた消火器を使ってはいけない理由は？",
            options: ["薬剤が変質", "破裂の危険", "圧力低下", "ノズル詰まり"],
            correctAnswerIndex: 1,
            description: "底がさびている消火器は使用中に破裂する危険がある。ピン部のシールが剥がれているものも点検未実施のため使わない。"
        ),
        QuizItem(
            question: "水害時、窓を割った後にすることは？",
            options: ["すぐ出る", "ベルトを外す", "他の窓も割る", "残ったガラスを落とす"],
            correctAnswerIndex: 3,
            description: "ガラスを割ったら窓枠に残ったガラスを全て落としてから脱出する。残ったガラスでケガをするため。"
        ),
        QuizItem(
            question: "地震後に顕著な大雨情報が出たらどうする？",
            options: ["特別警報を待つ", "待たずに避難する", "在宅でよい", "情報収集後に判断"],
            correctAnswerIndex: 1,
            description: "『特別警報を待つことなく避難を優先』が原則。既に危険な状況が迫っている可能性がある。"
        ),
        QuizItem(
            question: "1号消火栓の復旧で最初にすることは？",
            options: ["開閉バルブを閉める", "起動ボタン復旧", "ポンプ停止", "受信機を復旧"],
            correctAnswerIndex: 0,
            description: "まず開閉バルブを右回転で閉める→起動ボタン復旧→火災報知設備復旧→ポンプ停止の順。"
        ),
        QuizItem(
            question: "油火災に最も効果的な消火器は？",
            options: ["粉末", "加圧式", "住宅用強化液", "二酸化炭素"],
            correctAnswerIndex: 2,
            description: "住宅用強化液消火器は冷却効果と再燃防止効果が高く、後片付けも粉末タイプより簡単。"
        ),
        QuizItem(
            question: "在宅避難中の物資について正しいのは？",
            options: ["自分で全部準備", "購入のみ", "避難所でも受け取れる", "支援なし"],
            correctAnswerIndex: 2,
            description: "在宅避難でも避難所で食料等の物資を受け取ることができる。自治体のウェブサイトで情報確認を。"
        ),
        QuizItem(
            question: "停電時に通電火災を防ぐには？",
            options: ["ブレーカーを落とす", "コンセントを抜く", "電力会社に連絡", "延長コードを使う"],
            correctAnswerIndex: 0,
            description: "停電時は通電火災を防ぐためにブレーカーを落としておく。復旧時に安全確認してから上げる。"
        ),
        QuizItem(
            question: "土砂災害時の避難原則は？",
            options: ["立ち退き避難", "在宅避難も可", "2階に留まる", "場合による"],
            correctAnswerIndex: 0,
            description: "土砂災害では家屋の耐久性に関わらず原則として立ち退き避難が必要。"
        ),
        QuizItem(
            question: "消火栓ホースが折れ曲がるとどうなる？",
            options: ["圧力が上がる", "長く使える", "薬剤が変質", "消火力が下がる"],
            correctAnswerIndex: 3,
            description: "特に1号消火栓はホースが折れ曲がっていると消火能力が大幅に低下する。まっすぐ伸ばして使う。"
        ),
        QuizItem(
            question: "断水への備えで正しいのは？",
            options: ["充電・水ため・飲料水準備", "水だけ備える", "断水後に買う", "浄水器だけでよい"],
            correctAnswerIndex: 0,
            description: "台風前に充電確保・湯船満タン（生活用水）・飲料水確保・保冷剤の準備が重要。"
        )
    ]


    // MARK: - れべる3

    static let ndapplied: [QuizItem] = [
        QuizItem(
            question: "地震時のクラッシュシンドロームとは？",
            options: ["頭のけが", "圧迫後に毒素が全身に回る", "煙による肺炎", "強いストレス発作"],
            correctAnswerIndex: 1,
            description: "30分以上圧迫された人を急に救出するとクラッシュシンドロームが起きる。救出は慎重に行う。"
        ),
        QuizItem(
            question: "パンダグラフジャッキを右に回すと？",
            options: ["下がる", "固定される", "上がる", "回るだけ"],
            correctAnswerIndex: 2,
            description: "ハンドルを右回転で上昇、左回転で下降。持ち上げた隙間には必ずあて木を差し込む。"
        ),
        QuizItem(
            question: "手布と棒の応急担架に必要なものは？",
            options: ["丈夫な棒2本と手布1枚", "棒1本と布2枚", "棒3本と布1枚", "ロープと段ボール"],
            correctAnswerIndex: 0,
            description: "丈夫な棒2本（約2m）と手布1枚が基本材料。最も理想的な応急担架とされている。"
        ),
        QuizItem(
            question: "担架で階段を運ぶときの向きは？",
            options: ["頭を下にする", "横向き", "どちらでもよい", "頭を上にする"],
            correctAnswerIndex: 3,
            description: "階段・坂道では負傷者の頭が上になるよう搬送する。担架はなるべく水平に保つ。"
        ),
        QuizItem(
            question: "押し穴タイプのトイレの鍵はどう開ける？",
            options: ["10円玉を使う", "非常レバーを回す", "細い物で押す", "ドアを蹴る"],
            correctAnswerIndex: 2,
            description: "押し穴タイプはドアノブ付近の小さな穴にクリップなど細いものを差し込んで押すと解錠できる。"
        ),
        QuizItem(
            question: "U字ロックを外す最初の手順は？",
            options: ["ヒモを通して結ぶ", "強く引く", "枠をこじる", "鍵穴に工具を入れる"],
            correctAnswerIndex: 0,
            description: "U字ロックにヒモを通して結び、先端に寄せ、ドアの上にかけてドアを閉めながら引っ張ると開く。"
        ),
        QuizItem(
            question: "パーテーションを蹴破る正しい方法は？",
            options: ["手で押す", "かかとで蹴る", "肩でぶつかる", "体当たりする"],
            correctAnswerIndex: 1,
            description: "靴底がしっかりしたものを履き、かかとで一点に力を集中させて蹴る。破れない場合は後ろ向きに蹴る。"
        ),
        QuizItem(
            question: "大出血で最初にすることは？",
            options: ["ロープで縛る", "水で洗う", "手を袋で覆う", "高く上げる"],
            correctAnswerIndex: 2,
            description: "直接圧迫止血法では感染対策として手をビニール袋で覆い、タオルやハンカチで傷口を強く圧迫する。"
        ),
        QuizItem(
            question: "体に刺さった物の正しい処置は？",
            options: ["抜かずに固定して救急車", "すぐ抜く", "回して抜く", "水を当てながら抜く"],
            correctAnswerIndex: 0,
            description: "刺さったものを抜くとフタが外れた状態になり大出血を招く。固定して救急（119番）に通報する。"
        ),
        QuizItem(
            question: "手布CSR法とは？",
            options: ["心肺蘇生法", "骨折固定法", "溺水救助法", "狭い空間での救助法"],
            correctAnswerIndex: 3,
            description: "手布CSR法は倒壊した建物やがれきが散乱する狭い空間で、手布を使って安全に要救助者を引き出す方法。"
        ),
        QuizItem(
            question: "腕の骨折の正しい応急処置は？",
            options: ["添え木で固定し腕を吊る", "ロープで強く縛る", "そのまま動かさない", "冷水に浸す"],
            correctAnswerIndex: 0,
            description: "添え木で固定し（骨折部の両側の関節を含む）、切ったレジ袋で腕を吊るして安定させる。"
        ),
        QuizItem(
            question: "心臓マッサージの正しい位置は？",
            options: ["左胸", "みぞおち", "胸の真ん中", "肋骨の横"],
            correctAnswerIndex: 2,
            description: "両手を重ね胸の真ん中・乳首の真ん中のやや下を、体重を乗せて押す。"
        ),
        QuizItem(
            question: "心臓マッサージの速さは？",
            options: ["30〜50回/分", "100〜120回/分", "60〜80回/分", "150回以上/分"],
            correctAnswerIndex: 1,
            description: "1分間100〜120回のペースで絶え間なく押し続ける。疲れるため周りの人と1〜2分で交代する。"
        ),
        QuizItem(
            question: "小学生未満にAEDを使う設定は？",
            options: ["成人モード", "どちらでもよい", "小児モード", "使わない"],
            correctAnswerIndex: 2,
            description: "小学生以上は成人モード、小学生未満は小児モード。体格的に判断できない場合は成人モードを使用。"
        ),
        QuizItem(
            question: "添え木の代用品で不適切なのは？",
            options: ["傘", "新聞紙", "段ボール", "ゴムひも"],
            correctAnswerIndex: 3,
            description: "添え木代用品は傘・新聞・雑誌・段ボール・毛布など。ゴムひもは弾力があり固定に不適切。"
        ),
        QuizItem(
            question: "回復体位の目的は？",
            options: ["体温保持", "気道閉塞を防ぐ", "骨折保護", "出血を抑える"],
            correctAnswerIndex: 1,
            description: "回復体位（横向き）は嘔吐物による気道閉塞を防ぐ。下あごを軽く前に出して呼吸しやすくする。"
        ),
        QuizItem(
            question: "AED使用時に外す物は？",
            options: ["湿布やネックレス", "指輪", "眼鏡", "靴下"],
            correctAnswerIndex: 0,
            description: "AED使用時は湿布やネックレスを外すかずらす。金属や湿布が電気の通り道を妨げる可能性がある。"
        ),
        QuizItem(
            question: "心肺蘇生法でNGなのは？",
            options: ["119番を頼む", "詳しい人を探してから始める", "交代で行う", "AEDをすぐ使う"],
            correctAnswerIndex: 1,
            description: "心臓マッサージは『すぐ始める』が鉄則。専門家を探している時間はない。"
        ),
        QuizItem(
            question: "衣服と棒の担架に必要な衣服枚数は？",
            options: ["2枚以上", "3枚以上", "5枚以上", "10枚以上"],
            correctAnswerIndex: 2,
            description: "『衣服と棒』式では5枚以上の衣服が必要。隙間がないよう重ねて強度を確保する。"
        ),
        QuizItem(
            question: "救助前に物を置いて安定化する理由は？",
            options: ["荷重が増えるのを防ぐ", "スペース確保", "余震防止", "声を通しやすくする"],
            correctAnswerIndex: 0,
            description: "倒れた家具等を動かす前に、物を置いて荷重を安定させ、要救助者に追加の圧力がかからないようにする。"
        ),
        QuizItem(
            question: "半座位・座位が向く人は？",
            options: ["腹痛が強い人", "骨折の人", "意識のない人", "呼吸困難や頭部外傷の人"],
            correctAnswerIndex: 3,
            description: "呼吸困難や頭部損傷では半座位または座位が楽。意識のない人は回復体位が基本。"
        ),
        QuizItem(
            question: "手布のみ担架の条件は？",
            options: ["1人でも可", "2人で十分", "4人以上で搬送", "骨折には使えない"],
            correctAnswerIndex: 2,
            description: "『手布のみ』式は強度が低いため、必ず4人以上で搬送する。"
        ),
        QuizItem(
            question: "コイン溝タイプの鍵の開け方は？",
            options: ["10円玉で90度回す", "クリップを入れる", "非常レバーを押す", "強く引く"],
            correctAnswerIndex: 0,
            description: "ドアの外側に横一直線の溝がある場合、10円玉を差し込んでゆっくり90度回すと解錠できる。"
        ),
        QuizItem(
            question: "三角巾の代用品は？",
            options: ["ビニールテープ", "ゴムバンド", "タオルやレジ袋など", "新聞紙"],
            correctAnswerIndex: 2,
            description: "三角巾の代用品はタオル・バンダナ・風呂敷・食品用ラップ・レジ袋・スカーフ・ストッキングなど。"
        ),
        QuizItem(
            question: "挟まれた人を急いで引き出すのがNGな理由は？",
            options: ["余震が来る", "建物が崩れる", "クラッシュシンドロームの危険", "救助者がけがする"],
            correctAnswerIndex: 2,
            description: "30分以上圧迫された場合、急激な解放で筋細胞崩壊物質が血流に乗り全身に回り死亡に至ることがある。"
        ),
        QuizItem(
            question: "水害時に車避難がNGな主な理由は？",
            options: ["燃費が悪い", "道路が傷む", "渋滞や巻き込まれの危険", "保険が使えない"],
            correctAnswerIndex: 2,
            description: "水害時の車避難は交通事故・渋滞・土砂災害・緊急車両妨害など複合的な危険がある。"
        ),
        QuizItem(
            question: "ハザードマップに色がない地域の避難判断は？",
            options: ["在宅避難も可能", "必ず立ち退き", "2階へ行く", "必ず避難所へ行く"],
            correctAnswerIndex: 0,
            description: "ハザードマップで色がついていない地域は在宅避難も可能。ただし家屋の状態や食料備蓄も確認する。"
        ),
        QuizItem(
            question: "脚の骨折の正しい固定は？",
            options: ["傘などを結んで固定", "骨折部だけ縛る", "足首だけ固定", "テーピングだけで対応"],
            correctAnswerIndex: 0,
            description: "脚の骨折は傘など長い棒をタオルなどで結んで固定する。"
        ),
        QuizItem(
            question: "心肺蘇生で複数人いるときは？",
            options: ["一番力のある人が続ける", "5分続ける", "交代しない", "1〜2分で交代する"],
            correctAnswerIndex: 3,
            description: "心臓マッサージは非常に体力を消耗する。中断を最小にしながら1〜2分で交代する。"
        ),
        QuizItem(
            question: "山・崖・川の近くで逃げ遅れたらどこへ避難する？",
            options: ["地下室", "玄関前", "屋上のみ", "一番離れた最上階の部屋"],
            correctAnswerIndex: 3,
            description: "そばに山・崖・川がある場合、そこから最も離れた最上階の部屋に避難し、最低限の備蓄を持ち込む。"
        ),
        QuizItem(
            question: "津波時に近くのマンション避難が有効なのは？",
            options: ["若くて体力がある人", "高台避難が難しい人", "車を持つ人", "泳げない人"],
            correctAnswerIndex: 1,
            description: "体の不自由な方は高台への避難が困難なため、近くのマンションへの避難が有効。"
        ),
        QuizItem(
            question: "火災の煙に含まれない有毒ガスは？",
            options: ["一酸化炭素", "塩化水素", "シアン化水素", "二酸化炭素のみ"],
            correctAnswerIndex: 3,
            description: "火災の煙には一酸化炭素・塩化水素・シアン化水素など、一度吸い込むだけで体が動かなくなる有毒ガスが多く含まれる。"
        ),
        QuizItem(
            question: "iPhoneのSOS自動通報はどこで設定する？",
            options: ["設定→緊急SOS", "カメラ設定", "マップ設定", "連絡先設定"],
            correctAnswerIndex: 0,
            description: "『設定』→『緊急SOS』→『自動通報』と『カウントダウンで音を出す』を事前に設定しておく。"
        ),
        QuizItem(
            question: "水害時に集団行動が勧められる理由は？",
            options: ["警戒レベルが下がる", "荷物を分担できる", "転落や孤立の危険を減らす", "報告しやすい"],
            correctAnswerIndex: 2,
            description: "水害時の避難では集団行動で用水路への転落など孤立した危険を減らす。"
        ),
        QuizItem(
            question: "足首骨折の正しい応急処置は？",
            options: ["強く縛る", "包帯で巻く", "氷で冷やす", "テープで固定する"],
            correctAnswerIndex: 3,
            description: "養生テープなどを内くるぶし上から踵を通って外くるぶし上まで貼り、足首に密着させて固定する。"
        ),
        QuizItem(
            question: "桜マーク付きライフジャケットを準備する理由は？",
            options: ["国の安全基準を満たす", "デザインがよい", "安い", "軽い"],
            correctAnswerIndex: 0,
            description: "桜マークは国が認定した品質基準をクリアした証。水害時の備えとして事前に準備しておく。"
        ),
        QuizItem(
            question: "車が冠水しシートベルトが外れないときは？",
            options: ["カッターで切る", "力でちぎる", "窓を割ってから外す", "後部座席へ移る"],
            correctAnswerIndex: 0,
            description: "まずベルトを切り、その後窓を割って脱出。"
        ),
        QuizItem(
            question: "炎が目線より高いとき逃げる理由は？",
            options: ["薬剤が足りない", "煙で見えない", "初期消火できない", "消防車が来る"],
            correctAnswerIndex: 2,
            description: "炎が天井まで達した『本格火災』では消火器での初期消火はできない。すぐに避難を優先する。"
        ),
        QuizItem(
            question: "逆流防止の水のうはどこに置く？",
            options: ["窓の上", "押し入れ", "玄関棚", "排水口の上"],
            correctAnswerIndex: 3,
            description: "水のうをトイレや洗面所の排水口の上に置くことで、下水の逆流による室内浸水を防ぐことができる。"
        ),
        QuizItem(
            question: "重傷者を担架なしで長距離運ぶのがNGな理由は？",
            options: ["状態悪化の危険", "時間がかかる", "人手が要る", "法律で禁止"],
            correctAnswerIndex: 0,
            description: "担架なしの長距離搬送は骨折部位の悪化・出血増加など状態を悪化させる危険がある。"
        )
    ]

    
    static let ndprofessional: [QuizItem] = [
        QuizItem(
            question: "クラッシュシンドロームで圧迫解除後に起こることは？",
            options: ["低体温症", "筋細胞の内容物が血流に回る", "血圧急上昇", "脳血流増加"],
            correctAnswerIndex: 1,
            description: "長時間の圧迫で壊死した筋細胞が血流に乗り、腎不全・心停止など重篤な合併症を引き起こす。"
        ),
        QuizItem(
            question: "ジャッキ使用時にあて木を入れる理由は？",
            options: ["見た目のため", "固定のため", "落下防止のため", "床を守るため"],
            correctAnswerIndex: 2,
            description: "ジャッキで持ち上げた隙間にあて木を差し込み落下防止措置をしてから、要救助者を安全に引き出す。"
        ),
        QuizItem(
            question: "1号消火栓で起動ボタンを押すのはいつ？",
            options: ["ホース前", "バルブ開放後", "火元へ行く前", "姿勢を取る前"],
            correctAnswerIndex: 0,
            description: "放水姿勢をとってから開閉バルブを開け、その後に起動ボタンを押して表示を確認する。"
        ),
        QuizItem(
            question: "感震ブレーカーのコンセントタイプの特徴は？",
            options: ["バネと重り式", "地震計連動", "分電盤内蔵型", "コンセントで自動遮断"],
            correctAnswerIndex: 3,
            description: "コンセントタイプはコンセント内蔵センサーが揺れを感知して電気を遮断する。"
        ),
        QuizItem(
            question: "鍋の蓋で油火災を消すときの注意は？",
            options: ["強くたたきつける", "蓋は使わない", "隙間を作らない", "金属蓋だけ使う"],
            correctAnswerIndex: 2,
            description: "鍋にぴったり合う蓋を使う。隙間があると空気が入り再燃の危険がある。"
        ),
        QuizItem(
            question: "電線ショートの主な原因は？",
            options: ["劣化や被覆損傷", "電圧低下", "電球切れ", "保護装置の誤作動"],
            correctAnswerIndex: 0,
            description: "コードの被覆損傷・経年劣化・半断線による接触がショートの主因。"
        ),
        QuizItem(
            question: "水蒸気爆発で水の体積はどれくらいになる？",
            options: ["約10倍", "約1700倍", "約100倍", "約500倍"],
            correctAnswerIndex: 1,
            description: "水は高温の油に触れると瞬時に沸騰し、体積が約1700倍の水蒸気になる。"
        ),
        QuizItem(
            question: "漏電火災の主な仕組みは？",
            options: ["電圧上昇", "誤作動", "可燃物が炭化し発火", "静電気放電"],
            correctAnswerIndex: 2,
            description: "漏電電流が周囲可燃物を炭化させ、蓄熱し発火する。"
        ),
        QuizItem(
            question: "AED解析中に絶対してはいけないことは？",
            options: ["患者に触れる", "119番する", "交代する", "AED操作"],
            correctAnswerIndex: 0,
            description: "解析中に患者に触れると正確な解析ができない。"
        ),
        QuizItem(
            question: "回復体位で下あごを前に出す理由は？",
            options: ["見た目のため", "血流改善", "嘔吐を促す", "気道確保"],
            correctAnswerIndex: 3,
            description: "意識のない状態では舌が落ち込み気道を塞ぐ危険があるため。"
        ),
        QuizItem(
            question: "1号消火栓でBさんの最後の役割は？",
            options: ["ホース補助で火元へ接近", "バルブを閉める", "起動ボタン復旧", "ポンプ停止"],
            correctAnswerIndex: 0,
            description: "Bさんはホースを補助しながら火元へ接近する。"
        ),
        QuizItem(
            question: "手布CSR法の最後の手順は？",
            options: ["手布を広げる", "体を手布に乗せる", "包んで頭を守り引き出す", "左側に置く"],
            correctAnswerIndex: 2,
            description: "最後に体を包み、頭部を保護しながら引き出す。"
        ),
        QuizItem(
            question: "火災煙の階段での上昇速度は？",
            options: ["約0.5〜1m/秒", "約3〜5m/秒", "約1〜2m/秒", "約8〜10m/秒"],
            correctAnswerIndex: 1,
            description: "火災煙は階段で非常に速く上昇する。"
        ),
        QuizItem(
            question: "大津波で基盤の弱い建物はどうなる危険がある？",
            options: ["火災", "停電", "全壊・流失", "地盤沈下"],
            correctAnswerIndex: 2,
            description: "大津波では基盤が弱い建物は全壊・流失の危険がある。"
        ),
        QuizItem(
            question: "直接圧迫止血で全体重をかけることがある理由は？",
            options: ["止血帯が必要", "感染防止", "凝固促進", "強い圧迫が必要だから"],
            correctAnswerIndex: 3,
            description: "大出血では非常に強い持続的圧迫が必要になる場合がある。"
        ),
        QuizItem(
            question: "テープで仮止めして完全固定する処置は？",
            options: ["骨折固定", "刺さった物の固定", "止血", "やけど処置"],
            correctAnswerIndex: 1,
            description: "刺さったものは抜かずに固定するのが原則。"
        ),
        QuizItem(
            question: "高齢者の立ち退き避難が難しいときの移送法は？",
            options: ["車などで安全な場所へ移送", "リヤカー", "徒歩誘導", "ヘリ要請"],
            correctAnswerIndex: 0,
            description: "要援護者は警戒レベル3の段階で乗り物を使って安全な場所へ移送する。"
        ),
        QuizItem(
            question: "2号消火栓復旧で最初にすることは？",
            options: ["ノズルバルブを閉める", "開閉バルブを閉める", "受信機復旧", "ポンプ停止"],
            correctAnswerIndex: 0,
            description: "2号消火栓の復旧はまずノズルのバルブを閉める。"
        ),
        QuizItem(
            question: "電気コードの半断線とは？",
            options: ["被覆だけ傷つく", "プラグ故障", "内部の線が一部切れる", "完全断線"],
            correctAnswerIndex: 2,
            description: "半断線は内部の線が一部断線し、発熱の原因になる。"
        ),
        QuizItem(
            question: "応急担架を駆け足で運んではいけない理由は？",
            options: ["状態悪化の危険", "壊れる", "疲れる", "法律違反"],
            correctAnswerIndex: 0,
            description: "担架搬送は水平を保ちゆっくり安定して運ぶのが原則。"
        ),
        QuizItem(
            question: "火災時に窓から助けを求める正しい方法は？",
            options: ["飛び降りる", "窓を割る", "白煙を出す", "目立つ物を振る"],
            correctAnswerIndex: 3,
            description: "目立つものを振って外に知らせる。不用意に飛び降りない。"
        ),
        QuizItem(
            question: "大雨特別警報は警戒レベルいくつ相当？",
            options: ["レベル3", "レベル4", "レベル5", "4と5の中間"],
            correctAnswerIndex: 2,
            description: "大雨特別警報はレベル5相当で、すでに極めて危険な状況を示す。"
        ),
        QuizItem(
            question: "漏電ブレーカーの役割は？",
            options: ["過電流保護", "停電時遮断", "雷対策", "漏電で回路遮断"],
            correctAnswerIndex: 3,
            description: "漏電ブレーカーは漏電を検知すると回路を遮断する。"
        ),
        QuizItem(
            question: "地下鉄の線路に降りてはいけない最も重大な理由は？",
            options: ["高圧電流で感電死の危険", "暗い", "落下の危険", "列車が来る"],
            correctAnswerIndex: 0,
            description: "最も重大なのは高圧電流による即死リスク。"
        ),
        QuizItem(
            question: "車から脱出する正しい順序は？",
            options: ["窓→ベルト→脱出", "ドア→ベルト→脱出", "ベルト→窓→ガラス除去→脱出", "クラクション→待機→脱出"],
            correctAnswerIndex: 2,
            description: "先にシートベルトを外し、その後窓を割り、残ったガラスを落として脱出する。"
        ),
        QuizItem(
            question: "避難誘導灯とは？",
            options: ["非常口への緑の標識", "消火器の赤い標識", "避難禁止の黄色標識", "救護室の白い標識"],
            correctAnswerIndex: 0,
            description: "緑色の避難口誘導灯は非常口への方向を示す。"
        ),
        QuizItem(
            question: "津波の波長が危険な理由は？",
            options: ["高さが高い", "速度が速い", "海全体が大きく動く", "何度も来る"],
            correctAnswerIndex: 2,
            description: "津波は海全体が動くような現象で、普通の波とはエネルギーが大きく異なる。"
        ),
        QuizItem(
            question: "アース線をつける目的は？",
            options: ["漏電を逃がして感電防止", "節電", "電磁波対策", "過電流防止"],
            correctAnswerIndex: 0,
            description: "アース線は漏電した電気を安全に逃がす重要な安全装置。"
        ),
        QuizItem(
            question: "AEDパッドの正しい位置は？",
            options: ["左胸に2枚", "どこでもよい", "右鎖骨下と左脇腹下", "胸と背中"],
            correctAnswerIndex: 2,
            description: "AED本体の図示に従い、右鎖骨下と左脇腹下が基本位置。"
        ),
        QuizItem(
            question: "オフィスで最も危険な場所は？",
            options: ["廊下", "コピー機の近く", "受付", "窓際と壁際"],
            correctAnswerIndex: 3,
            description: "窓際と壁際は落下・転倒・移動する物が集中しやすく危険。"
        ),
        QuizItem(
            question: "AndroidのSOS機能はどこで設定する？",
            options: ["設定→緊急情報と緊急通報", "設定→カメラ→SOS", "設定→プライバシー→緊急連絡", "設定→補助機能→SOS"],
            correctAnswerIndex: 0,
            description: "Androidでは『設定→緊急情報と緊急通報』から設定できる。"
        ),
        QuizItem(
            question: "停電時の冷蔵庫の食品はどうする？",
            options: ["全部捨てる", "開けない", "全部外に出す", "傷みやすい物から食べる"],
            correctAnswerIndex: 3,
            description: "停電時は傷みやすい食品から優先して食べる。"
        ),
        QuizItem(
            question: "蓄圧式消火器が使えるか確認する方法は？",
            options: ["圧力計が緑ゾーンか見る", "少し出してみる", "重さを見る", "ノズルを押す"],
            correctAnswerIndex: 0,
            description: "圧力計の指針が緑色ゾーンにあれば使用可能。"
        ),
        QuizItem(
            question: "応急担架搬送の基本は？",
            options: ["速く運ぶ", "一人で運ぶ", "水平に保ち安定重視", "頭を下にする"],
            correctAnswerIndex: 2,
            description: "担架搬送の基本は水平に保ち、安定性を重視すること。"
        ),
        QuizItem(
            question: "地下街で煙がたまりやすい理由は？",
            options: ["温度が低い", "換気がない", "湿度が高い", "出口が少なく滞留しやすい"],
            correctAnswerIndex: 3,
            description: "地下街は煙が滞留しやすく、一酸化炭素中毒の危険が高い。"
        ),
        QuizItem(
            question: "スマホSOSで音を鳴らす目的は？",
            options: ["居場所を知らせる", "記録するため", "電池節約", "通報記録"],
            correctAnswerIndex: 0,
            description: "大声を出さずに自分の存在を知らせられる。"
        ),
        QuizItem(
            question: "加圧式消火器のホースの外し方のコツは？",
            options: ["根元を引く", "回す", "先端を引き上げる", "中央を持ち上げる"],
            correctAnswerIndex: 2,
            description: "加圧式のホースは先端を引き上げると外しやすい。"
        ),
        QuizItem(
            question: "1号消火栓の開閉バルブはどちらに回して開く？",
            options: ["右", "どちらでも", "引き上げる", "左"],
            correctAnswerIndex: 3,
            description: "1号消火栓の開閉バルブは左回転で開く。"
        ),
        QuizItem(
            question: "津波の発生メカニズムは？",
            options: ["海底変動で海水全体が動く", "高潮", "温度差対流", "潮汐増大"],
            correctAnswerIndex: 0,
            description: "津波は海底変動により海水全体が大きく動く現象。"
        ),
        QuizItem(
            question: "被覆がはがれた電気コードの正しい対処は？",
            options: ["すぐ使用中止", "テープで使う", "使用を減らす", "水場を避ける"],
            correctAnswerIndex: 0,
            description: "被覆がはがれたコードはショート・火災・感電の危険が高い。"
        )
    ]

}

enum DisasterKnowledgeQuizContent {

    static let dkbasic: [QuizItem] = [
        QuizItem(
            question: "ローリングストックとは？",
            options: ["非常食を大量に買う", "普段の食品を使って補充する", "長期保存品だけ備える", "毎年まとめ買いする"],
            correctAnswerIndex: 1,
            description: "ローリングストックは普段の食品を多めに買い、食べた分を補充することで常に一定量の備蓄を維持する方法。"
        ),
        QuizItem(
            question: "飲料水の備蓄の目安は？",
            options: ["1L/日", "5L/日", "3L/日を3日分以上", "家族で1L/日"],
            correctAnswerIndex: 2,
            description: "飲料水は1人1日3リットルが目安。家族の人数分を最低3日分、できれば1週間分を備蓄する。"
        ),
        QuizItem(
            question: "非常袋で小銭が重要な理由は？",
            options: ["高額紙幣が使えないことがある", "ATM停止や自販機対応のため", "両替が面倒だから", "偽札対策"],
            correctAnswerIndex: 0,
            description: "災害時はATMが停止する可能性があり、自動販売機・公衆電話・スーパー等での支払いに小銭と千円札が重要。"
        ),
        QuizItem(
            question: "枕元の必需品は？",
            options: ["食料・水・毛布", "消火器・懐中電灯・ロープ", "スマホ・財布・メガネ", "ヘルメット・手袋・マスク"],
            correctAnswerIndex: 3,
            description: "行動を助ける必需品はスマートフォン・財布・メガネ。すべり止めシートや固定収納に置く。"
        ),
        QuizItem(
            question: "家具固定で正しくないのは？",
            options: ["高い棚に重い物を置く", "L字金具で固定", "ポールで突っ張る", "ストッパーを置く"],
            correctAnswerIndex: 0,
            description: "重い物は下・軽い物は上が基本。高い棚の上に重い物は落下して人に当たる危険がある。"
        ),
        QuizItem(
            question: "重い物を下に置く理由は？",
            options: ["見た目が良い", "取り出しやすい", "落下時の危険を減らす", "棚が壊れにくい"],
            correctAnswerIndex: 2,
            description: "上から落ちて当たっても痛くない軽いものを上に置く。重い物や割れやすい物は下に収納する。"
        ),
        QuizItem(
            question: "足元灯の用途は？",
            options: ["常時照明", "夜の避難を助ける", "インテリア", "防犯"],
            correctAnswerIndex: 1,
            description: "就寝中の地震・停電でも自動点灯する足元灯があれば暗闇の中でも安全に避難路を確認できる。"
        ),
        QuizItem(
            question: "ハザードマップの目的は？",
            options: ["食料確認", "訓練予定確認", "地域の災害危険を知る", "気象確認"],
            correctAnswerIndex: 2,
            description: "ハザードマップは地域の洪水・土砂災害等の危険エリアを示す地図。事前に自宅付近の危険を確認する。"
        ),
        QuizItem(
            question: "171で伝言を送る操作は？",
            options: ["171のみ", "171+2+番号", "171+0+自分の番号", "171+1+相手の番号"],
            correctAnswerIndex: 3,
            description: "送る側は171＋1＋被災地の人の電話番号。受け取る側は171＋2＋被災地の人の電話番号。1伝言30秒以内。"
        ),
        QuizItem(
            question: "非常袋の衣類で重要なのは？",
            options: ["動きやすい服・下着・防寒具", "礼服", "水着", "作業服だけ"],
            correctAnswerIndex: 2,
            description: "動きやすい服・下着・タオル・毛布・雨具・季節によって防寒具を準備する。"
        ),
        QuizItem(
            question: "LEDランタンの利点は？",
            options: ["照明と充電に使える", "軽いだけ", "水中で使える", "永久に使える"],
            correctAnswerIndex: 0,
            description: "モバイルバッテリー機能付きLEDランタンは照明としてもスマホ充電にも使え、避難生活で非常に有用。"
        ),
        QuizItem(
            question: "非常用トイレが重要な理由は？",
            options: ["普通のトイレが使えるから", "断水時の逆流防止", "衛生的だから", "節水のため"],
            correctAnswerIndex: 1,
            description: "災害時は断水や下水管損傷が起きる。流すと逆流や二次被害につながる。非常用トイレは「災害関連死」防止に重要。"
        ),
        QuizItem(
            question: "ポータブル電源とは？",
            options: ["車から電力を取る機器", "充電式の持ち運び電源", "太陽光パネル", "発電機"],
            correctAnswerIndex: 0,
            description: "ポータブル電源はバッテリーを内蔵した充電式の電源。停電時に照明・冷蔵庫・スマホ充電など様々な家電を動かせる。"
        ),
        QuizItem(
            question: "Yahoo!防災速報の主な機能は？",
            options: ["SNS共有", "天気だけ", "緊急速報・災害情報・避難場所検索", "ニュース閲覧"],
            correctAnswerIndex: 2,
            description: "Yahoo!防災速報は緊急地震速報・災害情報通知・災害に応じた避難場所検索ができる防災アプリ。"
        ),
        QuizItem(
            question: "LINE既読が役立つ場面は？",
            options: ["情報拡散", "生存確認", "グループ作成", "位置共有"],
            correctAnswerIndex: 0,
            description: "LINEは既読機能でメッセージを見たことが確認でき、生存確認に活用できる。位置情報送信機能も役立つ。"
        ),
        QuizItem(
            question: "飲料・調理用の水の目安は？",
            options: ["1L", "3L", "5L", "10L"],
            correctAnswerIndex: 1,
            description: "飲料・調理用は1人1日3L、生活用水は1人10〜20Lが目安。最低3日分（できれば1週間）を備える。"
        ),
        QuizItem(
            question: "ガスメーター復旧で最初に見るのは？",
            options: ["ガス臭", "赤ランプ", "電源", "圧力"],
            correctAnswerIndex: 1,
            description: "キャップを外して赤のランプがついていることを確認（ガス停止中）→ボタンを奥まで押してゆっくり離す→3〜4分後ランプが消えれば復旧完了。"
        ),
        QuizItem(
            question: "カセットコンロの基本ルールは？",
            options: ["別メーカーでも可", "同じメーカーで使う", "古いボンベ優先", "室内不可"],
            correctAnswerIndex: 2,
            description: "安全性確保のため、カセットコンロとガスボンベは必ず同じメーカーのものを使用する。"
        ),
        QuizItem(
            question: "車中泊の一酸化炭素中毒の原因は？",
            options: ["燃料不足", "排気口がふさがる", "エアコン不使用", "窓の開けすぎ"],
            correctAnswerIndex: 2,
            description: "積雪などで排気口（マフラー）が塞がれると排ガスが車内に逆流し一酸化炭素中毒が起きる。エンジンをかけたまま就寝してはいけない。"
        ),
        QuizItem(
            question: "車中泊でエコノミークラス症候群が危険な理由は？",
            options: ["熱中症", "血栓ができる", "騒音", "低体温"],
            correctAnswerIndex: 1,
            description: "長時間同じ姿勢で血行が悪化→血栓形成→肺塞栓→呼吸困難・死亡。定期的に体を動かし換気することが重要。"
        ),
        QuizItem(
            question: "停電時にブレーカーを落とす最大の理由は？",
            options: ["節約", "機器保護", "通電火災防止", "電力会社のため"],
            correctAnswerIndex: 2,
            description: "停電中に電源が入ったまま放置されたコードやコンセントは、通電再開時に火災の原因になる。ブレーカーを落としておくことで通電火災を防ぐ。"
        ),
        QuizItem(
            question: "簡易トイレで凝固剤を使う理由は？",
            options: ["消臭", "衛生的に保管", "分解促進", "体積を減らす"],
            correctAnswerIndex: 2,
            description: "凝固剤で固めることで臭いを抑え、衛生的に密封保管できる。使用後はビニール袋の空気を抜いて口を縛る。"
        ),
        QuizItem(
            question: "災害無料WIFIとは？",
            options: ["通常時の無料WIFI", "登録不要で使える災害時WIFI", "公共施設だけ", "避難所限定"],
            correctAnswerIndex: 1,
            description: "災害無料WIFIは携帯大手キャリアが提供し、パスワードなどの利用登録不要で接続できる。"
        ),
        QuizItem(
            question: "インフレーターマットが役立つ理由は？",
            options: ["保温袋だから", "自動でふくらむマット", "防水性が高い", "折りたためない"],
            correctAnswerIndex: 1,
            description: "インフレーターマットはウレタンフォーム入りでバルブを開けると自動膨張。避難所の固い床での睡眠を助ける。"
        ),
        QuizItem(
            question: "ツナ缶が優れている理由は？",
            options: ["軽い", "油やふたも活用できる", "長期保存できる", "栄養価が高い"],
            correctAnswerIndex: 2,
            description: "ツナ缶の油は調理・着火剤に使え、蓋を包丁代わりに使えるなど多用途。"
        ),
        QuizItem(
            question: "避難生活用食料の目安は？",
            options: ["1日分", "3〜7日分", "1か月分", "24時間分"],
            correctAnswerIndex: 3,
            description: "避難生活用の食料は支援物資が届くまでの3〜7日分を備蓄する。食べ慣れたものを選ぶ方が体調不良を防げる。"
        ),
        QuizItem(
            question: "生活用水の確保方法で有効なのは？",
            options: ["飲料水を使う", "風呂や空ボトルにためる", "雨水だけ使う", "川の水をそのまま使う"],
            correctAnswerIndex: 1,
            description: "飲料水と生活用水は別に確保する。風呂・空ペットボトル・トイレのタンクの水などを生活用水に活用する。"
        ),
        QuizItem(
            question: "ガスボンベの正しい保管は？",
            options: ["直射日光下", "冷蔵庫", "外して涼しい場所へ", "器具につけたまま"],
            correctAnswerIndex: 2,
            description: "ガスボンベは40℃以上になると爆発危険あり。使用後は外してキャップし、涼しく乾燥した場所に保管。"
        ),
        QuizItem(
            question: "食器の落下防止で正しいのは？",
            options: ["上に積む", "大中小で重ね紙を挟む", "全部プラ製に変える", "全部引き出しに入れる"],
            correctAnswerIndex: 2,
            description: "下から中・大・小の順に重ねると安定する。食器間にキッチンペーパーを挟むだけでもすべり防止になる。"
        ),
        QuizItem(
            question: "コンロから離すべき物は？",
            options: ["調理器具", "燃えやすい物", "食器", "食品"],
            correctAnswerIndex: 1,
            description: "ふきん・キッチンペーパー・レシピ本・ポリ袋などの燃えやすい物はコンロから離れた場所に置く。"
        ),
        QuizItem(
            question: "避難所の物資受け取りで正しいのは？",
            options: ["避難所にいる人だけ", "在宅避難者も受け取れる", "事前申請が必要", "有料"],
            correctAnswerIndex: 0,
            description: "在宅避難を選んでも避難所で食料等の物資を受け取れる。自治体のウェブサイトや区市町村職員に相談する。"
        ),
        QuizItem(
            question: "水道水の常温保存の目安は？",
            options: ["1日", "3日", "1週間", "1か月"],
            correctAnswerIndex: 2,
            description: "水道水は常温で約3日間飲料水として利用可能。冷蔵庫では約1週間保存できる。"
        ),
        QuizItem(
            question: "穴を開けたペットボトルの水を止めるには？",
            options: ["テープでふさぐ", "キャップを閉める", "横に倒す", "指で押さえる"],
            correctAnswerIndex: 2,
            description: "キャップを緩めると穴から水が出る。キャップを閉めると止まる。"
        ),
        QuizItem(
            question: "乳児家庭で追加すべき備えは？",
            options: ["離乳食だけ", "ミルク・おむつ・哺乳瓶", "おもちゃ", "ベビーカー"],
            correctAnswerIndex: 1,
            description: "乳児がいる場合はミルク・紙おむつ・哺乳瓶を追加する。女性は生理用品も必須。"
        ),
        QuizItem(
            question: "リビングの防災で最重要なのは？",
            options: ["見た目", "動線確保", "家具を多く置く", "窓際に大型家具"],
            correctAnswerIndex: 1,
            description: "廊下までスムーズに動けるよう出入口周りには大きな物を置かない。"
        ),
        QuizItem(
            question: "ローリングストックに不向きなのは？",
            options: ["缶詰", "レトルト", "生鮮野菜", "アルファ米"],
            correctAnswerIndex: 2,
            description: "生鮮野菜は日持ちしないためローリングストックに不向き。"
        ),
        QuizItem(
            question: "寝室の窓対策で正しいのは？",
            options: ["カーテンを開けて寝る", "フィルムを貼りカーテンを閉める", "全部交換する", "窓際に家具を置かない"],
            correctAnswerIndex: 2,
            description: "飛散防止フィルム・カーテンを閉めて寝ることで足のケガを防ぐ。"
        ),
        QuizItem(
            question: "ボランティアセンターに相談できることは？",
            options: ["保険請求", "清掃や片付け", "医療行為", "法的手続き"],
            correctAnswerIndex: 1,
            description: "自治体やボランティアセンターは家の清掃・片付け・家財の運び出しなど様々な支援を行う。"
        ),
        QuizItem(
            question: "子どもの急病時の番号は？",
            options: ["110", "119", "#8000", "#7119"],
            correctAnswerIndex: 1,
            description: "子供の急病時は#8000。救急車を呼ぶか迷った時は#7119。"
        ),
        QuizItem(
            question: "COBライトが勧められる理由は？",
            options: ["安い", "明るく広く照らせる", "水中で使える", "電池不要"],
            correctAnswerIndex: 2,
            description: "充電式COBライトは通常のLEDより輝度が高く照射範囲が広い。"
        )
    ]

    static let dkconfirm: [QuizItem] = [
        QuizItem(
            question: "ポリ袋炊きに使う袋は？",
            options: ["薄手の袋", "HDPE・120℃対応", "ジッパー袋", "スーパー袋"],
            correctAnswerIndex: 1,
            description: "ポリ袋炊きには120℃まで対応できる高密度ポリエチレン製ポリ袋を使用する。耐熱性のないものは溶ける危険がある。"
        ),
        QuizItem(
            question: "米1合の水の量は？",
            options: ["100ml", "300ml", "200ml", "500ml"],
            correctAnswerIndex: 2,
            description: "米1合に対して水約200ml。30分ほど浸水させてから加熱する。"
        ),
        QuizItem(
            question: "ポリ袋炊飯の浸水時間は？",
            options: ["30分", "5分", "15分", "1時間"],
            correctAnswerIndex: 0,
            description: "米と水をポリ袋に入れ30分浸水させてから湯煎する。"
        ),
        QuizItem(
            question: "鍋底に皿を置く理由は？",
            options: ["火が通りやすい", "温度保持", "均一加熱", "袋が直接熱に触れないため"],
            correctAnswerIndex: 3,
            description: "鍋の底に平たい皿を置き、ポリ袋が直接熱源に触れないようにする。"
        ),
        QuizItem(
            question: "無酸素で米を保存する方法は？",
            options: ["冷凍する", "塩を混ぜる", "脱酸素剤と密封する", "乾燥剤だけ入れる"],
            correctAnswerIndex: 2,
            description: "米と脱酸素剤を対応袋に入れて密封する。"
        ),
        QuizItem(
            question: "吸水シートの別用途は？",
            options: ["食器代わり", "クッション", "暖房", "調理器具"],
            correctAnswerIndex: 0,
            description: "吸水シートはトイレ以外にクッションとしても使える多用途アイテム。"
        ),
        QuizItem(
            question: "在宅避難チェックの最初は？",
            options: ["食料確認", "建物の安全確認", "近所確認", "充電確認"],
            correctAnswerIndex: 1,
            description: "まず建物の安全性を確認してから在宅避難を判断する。"
        ),
        QuizItem(
            question: "避難情報がなくてもどうする？",
            options: ["家で待つ", "周囲に合わせる", "自分で情報を見て判断する", "警察を待つ"],
            correctAnswerIndex: 2,
            description: "防災気象情報を見て自分で判断することが大切。"
        ),
        QuizItem(
            question: "在宅避難向きのポータブル電源は？",
            options: ["小型軽量", "手回し式", "乾電池式", "大容量タイプ"],
            correctAnswerIndex: 3,
            description: "在宅避難が可能な人は高スペック・大容量のタイプが向いている。"
        ),
        QuizItem(
            question: "ガスメーター復旧後にガス臭がしたら？",
            options: ["使用中止して連絡", "すぐ復旧する", "窓を閉める", "ブレーカー確認"],
            correctAnswerIndex: 2,
            description: "ガス臭がある場合はガス漏れの危険があるため使用を中止しガス会社に連絡する。"
        ),
        QuizItem(
            question: "炊き込みご飯の湯煎時間は？",
            options: ["40分", "10分", "20分", "30分"],
            correctAnswerIndex: 0,
            description: "炊き込みご飯系の湯煎時間は40分が目安。"
        ),
        QuizItem(
            question: "物資の困りごとは誰に相談する？",
            options: ["自衛隊", "電力会社", "区市町村職員や支援団体", "保険会社"],
            correctAnswerIndex: 1,
            description: "区市町村職員・自治体・ボランティアセンターなど様々な団体が支援する。"
        ),
        QuizItem(
            question: "車内でコンロがNGな理由は？",
            options: ["固定できない", "中毒や換気不足の危険", "ガス漏れ", "警報器が鳴る"],
            correctAnswerIndex: 0,
            description: "車内でのガス器具使用は一酸化炭素中毒・換気不足の危険がある。"
        ),
        QuizItem(
            question: "緊急避難用食料で適切なのは？",
            options: ["生野菜", "牛乳", "すぐ食べられる高カロリー食品", "冷凍食品"],
            correctAnswerIndex: 2,
            description: "プロテインバー・栄養ゼリー・あめ・クラッカーなどが適している。"
        ),
        QuizItem(
            question: "買い占められやすい物は？",
            options: ["洗剤", "ラップとポリ袋", "フライパン", "保存容器"],
            correctAnswerIndex: 0,
            description: "食品用ラップとポリ袋は災害後すぐ不足しやすい。"
        ),
        QuizItem(
            question: "食欲を促す備蓄菓子は？",
            options: ["生クリームケーキ", "せんべい・ようかんなど", "アイス", "生和菓子"],
            correctAnswerIndex: 1,
            description: "長期保存できる菓子類は避難生活の食欲不振対策に有効。"
        ),
        QuizItem(
            question: "給水所はどう確認する？",
            options: ["消防署に電話", "自治体HPで事前確認", "テレビで見る", "近所に聞く"],
            correctAnswerIndex: 1,
            description: "近くの給水所は自治体のホームページなどで事前に確認しておく。"
        ),
        QuizItem(
            question: "キャビネットストッパーの用途は？",
            options: ["引き出し固定", "扉の飛び出し防止", "食器整理", "滑り止め"],
            correctAnswerIndex: 2,
            description: "食器棚等の扉が開いて中身が飛び出すのを防ぐ。"
        ),
        QuizItem(
            question: "避難生活でキャンプ用品を選ぶ理由は？",
            options: ["見た目", "電気ガス水なしを想定", "安い", "買いやすい"],
            correctAnswerIndex: 2,
            description: "キャンプ用品は電気・ガス・水がない環境を想定して作られている。"
        ),
        QuizItem(
            question: "ブレーカー前に見る点は？",
            options: ["コードの長さ", "焦げや損傷", "色", "数"],
            correctAnswerIndex: 1,
            description: "コードの損傷やコンセントの焦げ・変形がないか確認する。"
        ),
        QuizItem(
            question: "乾うどんを袋に入れる前にすることは？",
            options: ["半分に折る", "先にゆでる", "そのまま入れる", "水で戻す"],
            correctAnswerIndex: 2,
            description: "乾うどんは半分に折って袋に入れてから調理する。"
        ),
        QuizItem(
            question: "飛散防止フィルムが防犯にもよい理由は？",
            options: ["外から見えない", "割れにくく侵入しにくい", "鍵が増える", "警報が鳴る"],
            correctAnswerIndex: 0,
            description: "窓ガラスを割れにくくし、防犯対策にもなる。"
        ),
        QuizItem(
            question: "炊飯後に残ったお湯は？",
            options: ["捨てる", "再利用する", "冷蔵保存", "消毒用にする"],
            correctAnswerIndex: 1,
            description: "他の調理や食器洗いなどに再利用する。"
        ),
        QuizItem(
            question: "車中泊で正しい行動は？",
            options: ["エンジンをかけて寝る", "コンロを使う", "定期換気と体を動かす", "窓を完全に閉める"],
            correctAnswerIndex: 1,
            description: "エンジンをかけたまま就寝せず、定期的に体を動かし換気する。"
        ),
        QuizItem(
            question: "浸水情報を見られる機関は？",
            options: ["気象庁", "国土交通省", "消防庁", "内閣府"],
            correctAnswerIndex: 2,
            description: "国土交通省の地点別浸水シミュレーション検索システムから確認できる。"
        ),
        QuizItem(
            question: "モバイル機能付きランタンの利点は？",
            options: ["明るさ2倍", "充電もできる", "軽い", "防水が高い"],
            correctAnswerIndex: 2,
            description: "照明だけでなくスマートフォン充電にも使える。"
        ),
        QuizItem(
            question: "空き缶炊飯のふた代わりは？",
            options: ["別の缶ふた", "アルミホイル", "耐熱ガラス", "ラップ"],
            correctAnswerIndex: 1,
            description: "空き缶を利用する場合はアルミホイルでふたをする。"
        ),
        QuizItem(
            question: "玄関やベランダに物を置かない理由は？",
            options: ["見た目", "避難路だから", "宅配を受けやすい", "防犯"],
            correctAnswerIndex: 1,
            description: "玄関・ベランダは避難路であり、救助隊の出入口でもあるため。"
        ),
        QuizItem(
            question: "簡易トイレの最後の手順は？",
            options: ["ポンチョを着る", "黒袋をかぶせる", "空気を抜いて口を縛る", "吸水シートを入れる"],
            correctAnswerIndex: 2,
            description: "使用後はビニール袋の空気を抜いて口を縛り、衛生的に密封して保管する。"
        ),
        QuizItem(
            question: "ローリングストックの正しい流れは？",
            options: ["大量購入→長期保存", "多めに買う→使う→補充", "非常食を買う→確認", "まとめ買い→年1回確認"],
            correctAnswerIndex: 2,
            description: "多めに購入→普段の食事で消費→減った分を買い足す、の循環。"
        ),
        QuizItem(
            question: "ウェザーニュースの防災機能は？",
            options: ["ニュース閲覧", "雨雲や警戒レベル確認", "地図検索", "避難所検索"],
            correctAnswerIndex: 1,
            description: "雨雲レーダーや警報・警戒レベルが分かり、水害の避難判断に役立つ。"
        ),
        QuizItem(
            question: "171に録音すべき内容は？",
            options: ["被害の詳細", "安否と居場所", "口座番号", "保険証番号"],
            correctAnswerIndex: 1,
            description: "自分の安否と今いる場所、待ち合わせ場所と時間を伝える。"
        ),
        QuizItem(
            question: "Xで防災情報を見るときの注意は？",
            options: ["公式だけ見る", "デマに注意", "フォロワー数重視", "古い情報優先"],
            correctAnswerIndex: 2,
            description: "デマや不正確な情報が混在する可能性があるため信頼性の確認が必要。"
        ),
        QuizItem(
            question: "LINEで位置情報送信の最初の操作は？",
            options: ["マップをタップ", "トーク左下の＋", "設定を開く", "プロフィールを開く"],
            correctAnswerIndex: 2,
            description: "トーク画面左下の＋→位置情報→地図から現在地を選んで送信する。"
        ),
        QuizItem(
            question: "賃貸で窓ガラスがガタつく場合は？",
            options: ["テープで固定", "大家さんに相談", "自分で交換", "様子を見る"],
            correctAnswerIndex: 1,
            description: "賃貸の場合は速やかに大家さんへ連絡して対応してもらう。"
        ),
        QuizItem(
            question: "カレーリゾットの浸水時間は？",
            options: ["10分", "20分", "30分", "60分"],
            correctAnswerIndex: 1,
            description: "米・牛乳・水をポリ袋に入れ30分浸水させてから湯煎する。"
        ),
        QuizItem(
            question: "ガスボンベを40℃以下で保管する理由は？",
            options: ["臭い対策", "爆発防止", "変質防止", "さび防止"],
            correctAnswerIndex: 2,
            description: "高温になると内部圧力が上昇し爆発・破裂の危険がある。"
        ),
        QuizItem(
            question: "在宅避難支援情報の確認方法は？",
            options: ["新聞", "自治体サイトや防災メール", "口コミ", "近所に聞く"],
            correctAnswerIndex: 2,
            description: "最新の支援情報は自治体のウェブサイト・防災メールで確認する。"
        ),
        QuizItem(
            question: "鍋底の皿で注意することは？",
            options: ["金属を使う", "やけどに注意", "皿は不要", "木製を使う"],
            correctAnswerIndex: 1,
            description: "湯煎中はお湯が非常に熱いので、取り出し時などやけどに注意する。"
        ),
        QuizItem(
            question: "避難所の困りごとを職員に相談する意義は？",
            options: ["特にない", "適切な支援につながる", "義務だから", "記録のため"],
            correctAnswerIndex: 1,
            description: "困りごとを相談することで、適切な支援や対応策の意見交換ができる。"
        )
    ]

    static let dkapplied: [QuizItem] = [
        QuizItem(
            question: "ローリングストックの誤りは？",
            options: ["期限切れ防止", "調理で迷わない", "特別な保管設備が必要", "停電時にも使える"],
            correctAnswerIndex: 2,
            description: "ローリングストックのメリットは「普段の食品を使うため特別な保管設備が不要」な点も含まれる。特別な設備は必要ない。"
        ),
        QuizItem(
            question: "備蓄米の真空保存手順は？",
            options: ["乾燥後に真空", "穴あき袋を圧縮袋に入れ空気を抜く", "洗ってから真空", "脱酸素剤と真空"],
            correctAnswerIndex: 1,
            description: "薄いポリ袋に米を入れてフォークで穴を開け、圧縮袋に入れて掃除機で空気を抜く。"
        ),
        QuizItem(
            question: "洋風炊き込みご飯の順序は？",
            options: ["浸水→具材準備→調味して湯煎", "湯煎→浸水→切る", "切る→浸水→湯煎", "湯煎→冷ます→具材追加"],
            correctAnswerIndex: 0,
            description: "牛乳と米を入れて30分浸水し、その間に具材を切り、具材と調味料を加えて湯煎する。"
        ),
        QuizItem(
            question: "飯ごう炊飯の正しい流れは？",
            options: ["すぐ強火", "最初から弱火", "沸騰後ふたを開ける", "浸水→中火→弱火→蒸らす"],
            correctAnswerIndex: 3,
            description: "米と水を入れ30分浸水→中火→吹きこぼれたら弱火→火を止めて蒸らす。"
        ),
        QuizItem(
            question: "LINE位置情報送信の手順は？",
            options: ["設定→位置情報", "＋→位置情報→地図→送信", "プロフィール→位置情報", "マップ→共有"],
            correctAnswerIndex: 1,
            description: "トーク左下の＋→位置情報→地図確認→送信の順。"
        ),
        QuizItem(
            question: "トマトスープパスタに無塩トマトジュースを使う理由は？",
            options: ["保存性が高い", "ビタミン補給と風味安定", "安い", "水の代わり"],
            correctAnswerIndex: 2,
            description: "避難生活で不足しがちなビタミン・野菜を補給でき、さっぱりした栄養のある食事になる。"
        ),
        QuizItem(
            question: "春雨スープが短時間でできる理由は？",
            options: ["春雨が早く戻る", "火を使わない", "材料が少ない", "準備不要"],
            correctAnswerIndex: 0,
            description: "春雨は乾麺やうどんより戻りが早く、湯煎15分で完成する。"
        ),
        QuizItem(
            question: "避難所安全チェックのステップ2は？",
            options: ["食料が十分か", "自力生活できるか", "Wi-Fiがあるか", "近所が在宅か"],
            correctAnswerIndex: 1,
            description: "他人のサポートなしで暮らせるかを判断する。難しければ避難所へ。"
        ),
        QuizItem(
            question: "折りたたみ椅子トイレの加工は？",
            options: ["全部外す", "2cm残して切る", "穴だけ開ける", "スライドさせる"],
            correctAnswerIndex: 1,
            description: "座面を少し残して四角く切り抜き、黒い袋をかぶせて使う。"
        ),
        QuizItem(
            question: "味噌ラーメン風で粉末スープを半量にする理由は？",
            options: ["コスト削減", "塩分調整", "薄味がよい", "多すぎるから"],
            correctAnswerIndex: 2,
            description: "味噌を加えるため、粉末スープは半量にして塩分過多を防ぐ。"
        ),
        QuizItem(
            question: "寝室でドア周りの家具を確認する理由は？",
            options: ["美観", "避難路がふさがる危険", "傷防止", "湿気対策"],
            correctAnswerIndex: 0,
            description: "ドア周辺の家具が転倒すると避難路を完全にふさいでしまう。"
        ),
        QuizItem(
            question: "焼きそば風蒸し麺でソースを入れるのは？",
            options: ["最初", "浸水後に具材と一緒", "湯煎後", "食べる直前"],
            correctAnswerIndex: 1,
            description: "麺をほぐし、水を加えて少し置いた後に具材とソースを入れて湯煎する。"
        ),
        QuizItem(
            question: "ポータブル電源のシガー充電確認が大切な理由は？",
            options: ["安くなる", "移動中も充電できる", "速い", "寿命が延びる"],
            correctAnswerIndex: 0,
            description: "避難途中の車内で充電が可能になり、より実用的に使える。"
        ),
        QuizItem(
            question: "非常食ミックス炊き込みご飯で乾燥ひじき等を使う理由は？",
            options: ["安い", "保存性が高く水燃料を抑えられる", "低カロリー", "子ども向け"],
            correctAnswerIndex: 2,
            description: "戻し不要の食材で水と火を最小限に抑えられ、栄養バランスも良い。"
        ),
        QuizItem(
            question: "枕元を固定収納にする利点は？",
            options: ["防犯性", "揺れでも飛ばず手が届く", "見栄え", "収納増"],
            correctAnswerIndex: 0,
            description: "固定収納なら暗闇の中でも確実に手が届き、行動を助ける。"
        ),
        QuizItem(
            question: "ポリ袋炊きで空気を抜く理由は？",
            options: ["風味向上", "熱が均一に伝わる", "破れ防止", "保存性向上"],
            correctAnswerIndex: 1,
            description: "空気をしっかり抜くことで熱が均一に伝わり、むらなく火が通る。"
        ),
        QuizItem(
            question: "Xの公式アカウント活用の利点は？",
            options: ["全情報が正確", "タイムリーで信頼性が高い", "限定情報", "自動通報"],
            correctAnswerIndex: 1,
            description: "気象庁・自治体・NHKなどの公式からは信頼できる情報が得られる。"
        ),
        QuizItem(
            question: "ガスメーター復旧でNGなのは？",
            options: ["赤ランプ確認", "ボタンをゆっくり押す", "ガス臭後に復旧する", "機器停止を確認"],
            correctAnswerIndex: 2,
            description: "ガス臭がある場合はガス漏れの危険あり。復旧は厳禁。"
        ),
        QuizItem(
            question: "即席カレーうどんでルウを入れるのは？",
            options: ["最初", "浸水後", "湯煎後", "食べる直前"],
            correctAnswerIndex: 2,
            description: "乾うどんを水とめんつゆで少し置いた後にカレールウを入れて湯煎する。"
        ),
        QuizItem(
            question: "物を減らす暮らしが防災に良い理由は？",
            options: ["節約", "転倒・落下リスク減", "引っ越しが楽", "掃除が楽"],
            correctAnswerIndex: 1,
            description: "固定されていない物が減ると、地震時の危険も減る。"
        ),
        QuizItem(
            question: "和風だしリゾットでめんつゆを使う理由は？",
            options: ["保存性", "少量で味が決まりやすい", "安価", "高カロリー"],
            correctAnswerIndex: 1,
            description: "だし・しょうゆ・みりんが一体化していて失敗しにくい。"
        ),
        QuizItem(
            question: "サバ缶カレーご飯でスパイスを使う利点は？",
            options: ["食欲を落としにくい", "香りで食欲を刺激する", "高カロリー", "保存性向上"],
            correctAnswerIndex: 2,
            description: "スパイスの香りは避難生活での食欲低下に対応できる。"
        ),
        QuizItem(
            question: "ミルクチーズリゾットが子ども向きな理由は？",
            options: ["味が薄い", "やさしい味で食べやすい", "準備が簡単", "安い"],
            correctAnswerIndex: 2,
            description: "辛さがなく、牛乳とチーズのコクで食べやすく、少量でもエネルギーを確保できる。"
        ),
        QuizItem(
            question: "物資受け取りの確認方法で正しいのは？",
            options: ["うわさ", "自治体サイトと職員相談", "SNSだけ", "放送待ち"],
            correctAnswerIndex: 1,
            description: "物資情報は自治体ウェブサイトが最も確実。困りごとは職員にも相談する。"
        ),
        QuizItem(
            question: "プレーンリゾットが土台として優れる理由は？",
            options: ["無調味", "淡白で合わせやすい", "米が多い", "最も簡単"],
            correctAnswerIndex: 1,
            description: "シンプルな味付けで、缶詰・レトルト・野菜などを加えてアレンジしやすい。"
        ),
        QuizItem(
            question: "在宅避難者が物資受け取り情報を見る代替手段は？",
            options: ["新聞社へ聞く", "避難所や公共施設でネット接続", "警察署へ行く", "電話だけで確認"],
            correctAnswerIndex: 2,
            description: "避難所・公共施設・コンビニなどネット接続できる場所を利用する。"
        ),
        QuizItem(
            question: "非常用トイレでポンチョを使う理由は？",
            options: ["防水", "プライバシー保護", "防寒", "目立つため"],
            correctAnswerIndex: 2,
            description: "避難所や屋外で体を隠し、プライバシーを守ることができる。"
        ),
        QuizItem(
            question: "和風だしうどんで乾燥わかめを入れるのは？",
            options: ["最初", "浸水後", "湯煎後", "直前"],
            correctAnswerIndex: 1,
            description: "うどんと水・めんつゆを入れて少し置いた後に乾燥わかめを加える。"
        ),
        QuizItem(
            question: "照明をチェーン固定する理由は？",
            options: ["見た目", "落下防止", "配線安全", "明るくなる"],
            correctAnswerIndex: 1,
            description: "地震時の落下によるけがを防ぐため。"
        ),
        QuizItem(
            question: "カセットコンロを並べてはいけない理由は？",
            options: ["ガス消費増", "ボンベ過熱の危険", "火力低下", "一酸化炭素増加"],
            correctAnswerIndex: 2,
            description: "隣の熱でガスボンベが過熱し、爆発・破裂の危険がある。"
        ),
        QuizItem(
            question: "レトルトカレーご飯が最初の1食に向く理由は？",
            options: ["高カロリー", "主食とおかずを簡単に確保", "長期保存", "安い"],
            correctAnswerIndex: 2,
            description: "炊飯不要で湯煎のみ。最も失敗しにくい防災飯の定番。"
        ),
        QuizItem(
            question: "袋のまま湯煎する最大の利点は？",
            options: ["早い", "鍋が汚れず節水", "栄養保持", "味が良い"],
            correctAnswerIndex: 1,
            description: "鍋が汚れず、食器洗いの水も減らせる。"
        ),
        QuizItem(
            question: "乾燥野菜ミックスを使う理由は？",
            options: ["安い", "少ない水で使えビタミン補給できる", "保存性が低い", "調理が複雑"],
            correctAnswerIndex: 1,
            description: "戻し不要で少ない水で使え、ビタミンも補給できる。"
        ),
        QuizItem(
            question: "ミルク入りカレーリゾットにバターを入れる目的は？",
            options: ["カロリー増", "コクと食べやすさを出す", "保存性向上", "塩分調整"],
            correctAnswerIndex: 2,
            description: "コクとまろやかさが増し、辛さが苦手な人でも食べやすくなる。"
        ),
        QuizItem(
            question: "天井のたわみが危険な理由は？",
            options: ["雨漏り", "崩落のサイン", "カビ", "保温低下"],
            correctAnswerIndex: 2,
            description: "構造的な損傷のサインであり、崩落の危険がある。"
        ),
        QuizItem(
            question: "トマトリゾットの浸水工程は？",
            options: ["水だけで浸水", "米とトマトジュース等を一緒に浸水", "後から加える", "浸水不要"],
            correctAnswerIndex: 1,
            description: "米・トマトジュース・水を一緒に入れて30分浸水させる。"
        ),
        QuizItem(
            question: "避難生活向けキャンプ用品の基準は？",
            options: ["見た目", "電気ガス水なし対応", "最安", "ブランド"],
            correctAnswerIndex: 1,
            description: "電気・ガス・水がない環境で使えるか、軽量か、普段から使えるかが重要。"
        ),
        QuizItem(
            question: "春雨スープでごま油を後入れする理由は？",
            options: ["保存性向上", "香りを生かす", "袋が溶けるから", "栄養低下防止"],
            correctAnswerIndex: 2,
            description: "ごま油は加熱で香りが飛びやすいため、仕上げに加える。"
        ),
        QuizItem(
            question: "卵を使わない防災飯が多い理由は？",
            options: ["高い", "保存しにくく割れやすい", "低カロリー", "アレルギー対策"],
            correctAnswerIndex: 2,
            description: "生卵は常温保存が難しく、割れやすいため備蓄に不向き。"
        ),
        QuizItem(
            question: "米60gを使う主な理由は？",
            options: ["早く炊ける", "1人分で袋調理にちょうどよい", "水が少なくて済む", "保存性が高い"],
            correctAnswerIndex: 1,
            description: "1人分の主食量として適量で、ポリ袋調理にちょうどよい。"
        )
    ]

    static let dkprofessional: [QuizItem] = [
        QuizItem(
            question: "ローリングストックが子どもや高齢者向きな理由は？",
            options: ["栄養価が高い", "食べ慣れていて負担が少ない", "安い", "保存期間が長い"],
            correctAnswerIndex: 1,
            description: "食べ慣れた食品は災害時の心理的ストレスを軽減し、体調不良を防ぐ。"
        ),
        QuizItem(
            question: "脱酸素剤対応袋の特徴は？",
            options: ["密封性が高い", "二酸化炭素にも対応する", "安価", "透明度が高い"],
            correctAnswerIndex: 2,
            description: "脱酸素剤が発生させる二酸化炭素で膨張しないよう設計されている。"
        ),
        QuizItem(
            question: "袋の口を上で閉じる理由は？",
            options: ["密封性向上", "熱が均一に伝わる", "破れにくい", "見た目が良い"],
            correctAnswerIndex: 0,
            description: "米全体に熱が伝わりやすくなり、万一でもお湯が入りにくい。"
        ),
        QuizItem(
            question: "ポリ袋炊飯で弱火を使う理由は？",
            options: ["早く炊ける", "袋破れを防ぎ均一加熱できる", "ガス節約", "安全のため"],
            correctAnswerIndex: 3,
            description: "強火だと激しく沸騰して袋が動き、破れる危険がある。"
        ),
        QuizItem(
            question: "賞味期限管理の具体的方法は？",
            options: ["期限が近い物を奥に置く", "古い物を前に新しい物を後ろに置く", "全部同じ期限にする", "毎月点検する"],
            correctAnswerIndex: 0,
            description: "先入れ先出し法で、自然に古い物から消費できる。"
        ),
        QuizItem(
            question: "プレーンリゾットにオリーブオイルを入れる理由は？",
            options: ["香り付け", "カロリー補給と付着防止", "保存性向上", "水を減らせる"],
            correctAnswerIndex: 2,
            description: "脂質によるエネルギー補給と、米が袋に張り付くのを防ぐ役割がある。"
        ),
        QuizItem(
            question: "通電火災の仕組みは？",
            options: ["ブレーカーが自動で上がる", "損傷コードに再通電して発火", "停電中に過熱する", "変電所が爆発する"],
            correctAnswerIndex: 1,
            description: "損傷したコードに通電が再開されると発熱・発火する危険がある。"
        ),
        QuizItem(
            question: "具材を事前に切る利点は？",
            options: ["味が良くなる", "衛生的", "均一に加熱できる", "水の節約"],
            correctAnswerIndex: 2,
            description: "同じくらいのサイズにすることで、米と一緒に均一に火が通る。"
        ),
        QuizItem(
            question: "エコノミークラス症候群予防で正しい行動は？",
            options: ["エンジンで暖をとる", "足首運動・歩行・換気", "水分を取らない", "長く寝る"],
            correctAnswerIndex: 3,
            description: "定期的に体を動かし、水分補給と換気をすることが重要。"
        ),
        QuizItem(
            question: "ガスメーターが止まる条件は？",
            options: ["ガス圧低下", "異常を感知したとき", "タイマー作動", "停電時"],
            correctAnswerIndex: 2,
            description: "地震・ガス漏れ・異常な圧力変動・長時間使用などを感知すると自動停止する。"
        ),
        QuizItem(
            question: "浸水不足の米に起こることは？",
            options: ["味が薄い", "芯が残る", "袋が膨らむ", "色が変わる"],
            correctAnswerIndex: 0,
            description: "浸水が不十分だと中心まで水が入らず、固く炊き上がる。"
        ),
        QuizItem(
            question: "乾うどんを半分に折る理由は？",
            options: ["食べやすい", "袋に収めるため", "早く戻る", "食感向上"],
            correctAnswerIndex: 1,
            description: "ポリ袋のサイズに合わせて入れやすくし、均一に浸水・加熱するため。"
        ),
        QuizItem(
            question: "湯煎後に袋をもむ理由は？",
            options: ["冷ます", "味と具材を均一にする", "ガスを抜く", "固さ確認"],
            correctAnswerIndex: 1,
            description: "具材や調味料の偏りをならし、全体の味を整える。"
        ),
        QuizItem(
            question: "サバをほぐす工程の意味は？",
            options: ["量を増やす", "全体に風味を行き渡らせる", "消化を助ける", "火を通しやすい"],
            correctAnswerIndex: 2,
            description: "サバの風味と旨味が米全体に均一に広がりやすくなる。"
        ),
        QuizItem(
            question: "家屋倒壊等氾濫想定区域とは？",
            options: ["必ず浸水する区域", "建物倒壊級の洪水流が想定される区域", "津波到達区域", "土砂災害区域"],
            correctAnswerIndex: 3,
            description: "洪水時に激しい流れで建物が倒壊する危険がある区域。在宅避難は不可。"
        ),
        QuizItem(
            question: "プレーンリゾットが回復食向きな理由は？",
            options: ["脂質が少ない", "消化しやすく刺激が少ない", "温かい", "低カロリー"],
            correctAnswerIndex: 1,
            description: "柔らかく炊かれた米は消化しやすく、シンプルな味付けで胃腸への負担が少ない。"
        ),
        QuizItem(
            question: "HDPE袋が推奨される化学的理由は？",
            options: ["安い", "高温でも溶けにくい構造", "透明度が高い", "柔らかい"],
            correctAnswerIndex: 0,
            description: "高密度ポリエチレンは分子が密で、耐熱性が高い。"
        ),
        QuizItem(
            question: "支援を受ける心構えとして正しいのは？",
            options: ["断るのが美徳", "積極的に相談する", "重被害者だけ相談", "費用を払う"],
            correctAnswerIndex: 1,
            description: "ひとりで抱え込まず積極的に相談し、地域の助け合いも求めることが大切。"
        ),
        QuizItem(
            question: "蒸し焼きそば麺を使う利点は？",
            options: ["保存性", "少ない水と短時間で調理できる", "安い", "高栄養"],
            correctAnswerIndex: 1,
            description: "すでに加熱済みで水分を含んでいるため、乾麺より手早く調理できる。"
        ),
        QuizItem(
            question: "コンソメ顆粒を使う理由は？",
            options: ["甘みが出る", "少量で味が決まり保存しやすい", "安い", "色がつく"],
            correctAnswerIndex: 2,
            description: "だし・塩分・旨味が一体化していて、少量で失敗しにくい。"
        ),
        QuizItem(
            question: "早ゆでパスタを使う理由は？",
            options: ["安い", "加熱時間が短く水と燃料を節約できる", "高栄養", "保存性が高い"],
            correctAnswerIndex: 1,
            description: "通常のパスタより短時間で調理できるため、避難生活向き。"
        ),
        QuizItem(
            question: "かつお節を仕上げに乗せる意味は？",
            options: ["見た目", "うま味と香りを生かす", "カロリー増", "衛生対策"],
            correctAnswerIndex: 1,
            description: "加熱せずにのせることで、風味とうま味をしっかり感じやすい。"
        ),
        QuizItem(
            question: "残ったお湯の再利用で正しいのは？",
            options: ["飲料水にする", "次の調理や簡易洗浄に使う", "冷蔵庫冷却", "消火用"],
            correctAnswerIndex: 2,
            description: "次の調理・食器の簡易洗浄・手足を温めるなどに活用できる。"
        ),
        QuizItem(
            question: "春雨スープで水300ml使う理由は？",
            options: ["春雨が大量に吸う", "汁ごと食べて水分補給もする", "加熱しやすい", "袋が破れない"],
            correctAnswerIndex: 2,
            description: "スープとして食べることで温かい水分補給も同時に行える。"
        ),
        QuizItem(
            question: "炊き込みご飯の湯煎が40分と長い理由は？",
            options: ["肉入りだから", "米のデンプン糊化に時間が要る", "具が多い", "調味料が多い"],
            correctAnswerIndex: 1,
            description: "ポリ袋内の間接加熱では、米のデンプンを十分に糊化させるのに時間がかかる。"
        ),
        QuizItem(
            question: "ツナ缶の油を軽く切る意図は？",
            options: ["安くする", "油っぽさを抑えて食べやすくする", "栄養調整", "保存性向上"],
            correctAnswerIndex: 1,
            description: "コンソメの風味を生かしつつ、やさしい味に整えられる。"
        ),
        QuizItem(
            question: "非常食を長期保存品だけに限定するのがNGな理由は？",
            options: ["高価", "費用増・食べ慣れない・管理しにくい", "場所が必要", "おいしくない"],
            correctAnswerIndex: 2,
            description: "ローリングストックの本質は、普段の食品を活用することにある。"
        ),
        QuizItem(
            question: "自動点灯足元灯が最も役立つ場面は？",
            options: ["節電", "夜間地震＋停電時の避難開始", "装飾", "子どもの夜間トイレ"],
            correctAnswerIndex: 2,
            description: "夜間の停電下でも足元を照らし、すぐ安全に動き出せる。"
        ),
        QuizItem(
            question: "鶏ガラスープの素の効果は？",
            options: ["甘みが出る", "少量で中華風の深い味になる", "色がつく", "保存性が上がる"],
            correctAnswerIndex: 1,
            description: "コラーゲン由来のコクとうま味で、少量でも本格的な味にできる。"
        ),
        QuizItem(
            question: "買い占めを防ぐことが大切な理由は？",
            options: ["法律だから", "流通維持と共助につながる", "収納が少ない", "管理が難しい"],
            correctAnswerIndex: 1,
            description: "必要な分だけ備えることは、自分だけでなく社会全体の支えにもなる。"
        ),
        QuizItem(
            question: "粉チーズを入れるタイミングは？",
            options: ["浸水中", "浸水後にコンソメと一緒", "湯煎後", "食べる直前"],
            correctAnswerIndex: 2,
            description: "湯煎前に入れることで米全体に溶け込み、コクのある仕上がりになる。"
        ),
        QuizItem(
            question: "麺類の水が多い理由は？",
            options: ["麺が多い", "戻す水と汁の両方が必要", "時間がかかる", "保存性のため"],
            correctAnswerIndex: 2,
            description: "麺が水を吸って戻るうえ、スープとしても食べるため十分な水が必要。"
        ),
        QuizItem(
            question: "しょうゆに砂糖を合わせる理由は？",
            options: ["甘い方が好まれる", "塩辛さを和らげ風味を整える", "保存性向上", "色が良い"],
            correctAnswerIndex: 1,
            description: "甘辛のバランスがつき、ひじきや大豆の味と相性が良くなる。"
        ),
        QuizItem(
            question: "米60g設定の理由は？",
            options: ["袋に入らないから", "1人分にちょうどよく効率的", "早い", "計算しやすい"],
            correctAnswerIndex: 1,
            description: "1人分の主食量として適切で、水・袋・加熱時間のバランスが良い。"
        ),
        QuizItem(
            question: "乾うどんの利点は？",
            options: ["安い", "常温長期保存できる", "簡単", "高カロリー"],
            correctAnswerIndex: 2,
            description: "冷蔵不要で長期保存でき、ローリングストックに組み込みやすい。"
        ),
        QuizItem(
            question: "固形ルウを使う利点は？",
            options: ["安い", "とろみと風味が簡単に出る", "保存期間が長い", "栄養価が高い"],
            correctAnswerIndex: 2,
            description: "小分けで使いやすく、少量でもしっかり味が決まりやすい。"
        ),
        QuizItem(
            question: "炊き込みご飯で空気を抜く最大の理由は？",
            options: ["見た目", "熱伝達を妨げるから", "調味料が混ざる", "袋が膨らむから"],
            correctAnswerIndex: 1,
            description: "空気は熱を伝えにくいため、残ると加熱ムラや生煮えの原因になる。"
        ),
        QuizItem(
            question: "ポリ袋炊飯で重視される3価値は？",
            options: ["低コスト・高カロリー・長期保存", "節水・燃料節約・精神安定", "早い・高栄養・安価", "特別な食材・技術・器具"],
            correctAnswerIndex: 1,
            description: "洗い物ゼロ、燃料最小化、食べ慣れた食事による安心感が大きな価値。"
        ),
        QuizItem(
            question: "キャンプ用品が役立つ本質的理由は？",
            options: ["安い", "被災生活と同じ条件を想定している", "軽い", "おしゃれ"],
            correctAnswerIndex: 2,
            description: "電気・ガス・水がない環境向けに設計されており、避難生活と相性が良い。"
        ),
        QuizItem(
            question: "食べ慣れた物が重要な最も深い理由は？",
            options: ["廃棄が減る", "心身の負担を減らし体調悪化を防ぐ", "安い", "回しやすい"],
            correctAnswerIndex: 2,
            description: "被災時のストレスや消化機能低下の中でも、食べ慣れた食品は安心感と消化のしやすさにつながる。"
        )
    ]

}

//クイ

enum FireQC{
    static let fireEvacuation: [QuizItem] = [
        QuizItem(question: "火災避難の三大原則に含まれないものはどれか？", options: ["早く逃げ始める", "煙を吸わない", "荷物を持って逃げる", "逃げたら絶対に戻らない"], correctAnswerIndex: 2, description: "正解は「荷物を持って逃げる」です。"),
        QuizItem(question: "住宅火災で避難に使える時間はどのくらいか？", options: ["約30秒〜1分", "約10〜15分", "約30分", "約3〜5分"], correctAnswerIndex: 3, description: "正解は「約3〜5分」です。"),
        QuizItem(question: "火災で炎より恐ろしいとされるものは何か？", options: ["高温の床", "煙（一酸化炭素などの有毒ガス）", "落下物", "停電による暗闇"], correctAnswerIndex: 1, description: "正解は「煙（一酸化炭素などの有毒ガス）」です。"),
        QuizItem(question: "火災時に姿勢を低くして移動する理由は？", options: ["炎が低い場所を狙うから", "速く走れるから", "煙は天井から溜まるため床付近の空気を吸うため", "周囲が見えやすいから"], correctAnswerIndex: 2, description: "正解は「煙は天井から溜まるため床付近の空気を吸うため」です。"),
        QuizItem(question: "火災時にタオルを濡らすことにこだわってはいけない理由は？", options: ["水を探す時間が避難を遅らせ濡れタオルは目詰まりするから", "濡れたタオルは重いから", "乾いた方が消毒効果があるから", "タオルが燃えるから"], correctAnswerIndex: 0, description: "正解は「水を探す時間が避難を遅らせ濡れタオルは目詰まりするから」です。"),
        QuizItem(question: "火災時にエレベーターを使ってはいけない理由は？", options: ["電力を消費するから", "重量オーバーで落下するから", "炎が直接入るから", "閉じ込めリスクがありシャフトが煙の通り道になるから"], correctAnswerIndex: 3, description: "正解は「閉じ込めリスクがありシャフトが煙の通り道になるから」です。"),
        QuizItem(question: "火災時に煙が速く広がる方向はどちらか？", options: ["水平方向（横）", "斜め下", "垂直方向（縦）", "建物の外側"], correctAnswerIndex: 2, description: "正解は「垂直方向（縦）」です。"),
        QuizItem(question: "火災避難でドアや窓を閉めて逃げる理由は？", options: ["空気の供給を遮断し煙の拡散を遅らせるため", "延焼を早めるため", "消防士が入りやすくするため", "外から見えないようにするため"], correctAnswerIndex: 0, description: "正解は「空気の供給を遮断し煙の拡散を遅らせるため」です。"),
        QuizItem(question: "部屋から出る前にドアノブを確認する方法として正しいのは？", options: ["手の甲でそっと触り温度を確認する", "手のひらで強く握る", "足で蹴って確かめる", "タオル越しに握る"], correctAnswerIndex: 0, description: "正解は「手の甲でそっと触り温度を確認する」です。"),
        QuizItem(question: "ドアノブが熱かった場合にすべき行動は？", options: ["そのままドアを開ける", "水をかけて冷やしてから開ける", "外に出るのを避けて別の対応をとる", "勢いよくドアを蹴破る"], correctAnswerIndex: 2, description: "正解は「外に出るのを避けて別の対応をとる」です。"),
        QuizItem(question: "避難経路が断たれた場合の煙への対処法は？", options: ["ドアを開け放って煙を追い払う", "窓を全開にして換気する", "布団で全身を覆って待つ", "ドアの隙間に衣類やティッシュを詰めて目張りする"], correctAnswerIndex: 3, description: "正解は「ドアの隙間に衣類やティッシュを詰めて目張りする」です。"),
        QuizItem(question: "避難経路が断たれた際に外部へ知らせる方法は？", options: ["部屋の中で叫び続ける", "窓から目立つものを振ったり大声を出したりする", "携帯電話のみで連絡する", "ドアを叩き続ける"], correctAnswerIndex: 1, description: "正解は「窓から目立つものを振ったり大声を出したりする」です。"),
        QuizItem(question: "2階から逃げる際に「ぶら下がり」が推奨される理由は？", options: ["格好いいから", "助けを呼びやすいから", "落下距離を2〜3m短縮しケガのリスクを下げられるから", "炎から遠ざかれるから"], correctAnswerIndex: 2, description: "正解は「落下距離を2〜3m短縮しケガのリスクを下げられるから」です。"),
        QuizItem(question: "2階からぶら下がって降りる際の正しい向きは？", options: ["後ろ向き（建物側を向く形）", "前向き（外を向く形）", "横向き", "向きはどちらでもよい"], correctAnswerIndex: 0, description: "正解は「後ろ向き（建物側を向く形）」です。"),
        QuizItem(question: "服に火がついた時の「ぴたっ・ばたっ・ごろごろん」の意味は？", options: ["止まる・叫ぶ・転がる", "走る・倒れる・転がる", "止まる・倒れる・転がって火を消す", "止まる・水をかける・転がる"], correctAnswerIndex: 2, description: "正解は「止まる・倒れる・転がって火を消す」です。"),
        QuizItem(question: "服に火がついた時に走ってはいけない理由は？", options: ["転ぶ危険があるから", "走ると火の勢いが増すから", "周囲に迷惑がかかるから", "脱出が遅れるから"], correctAnswerIndex: 1, description: "正解は「走ると火の勢いが増すから」です。"),
        QuizItem(question: "地下街火災でパニックを避ける際にすべきことは？", options: ["すぐに走って出口を探す", "落ち着き館内放送・係員の指示・誘導灯に従う", "大声で助けを呼ぶ", "その場に寝転んで待つ"], correctAnswerIndex: 1, description: "正解は「落ち着き館内放送・係員の指示・誘導灯に従う」です。"),
        QuizItem(question: "地下街で視界が悪い時の正しい移動方法は？", options: ["中央を走る", "他の人の後ろをついて行く", "姿勢を低くし壁に手を当てて伝い歩きをする", "スマホで照らしながら走る"], correctAnswerIndex: 2, description: "正解は「姿勢を低くし壁に手を当てて伝い歩きをする」です。"),
        QuizItem(question: "高層マンションで一斉避難が危険な理由は？", options: ["階段でパニックや将棋倒しが起きるから", "上の階から順に逃げるルールがあるから", "全員が同時に動くと建物が傾くから", "避難所のスペースがなくなるから"], correctAnswerIndex: 0, description: "正解は「階段でパニックや将棋倒しが起きるから」です。"),
        QuizItem(question: "高層マンションで廊下に煙が充満している時の正しい判断は？", options: ["無理に外へ出ずベランダ側などで救助を待つ", "口を覆って走って階段へ", "ベランダから飛び降りる", "エレベーターで逃げる"], correctAnswerIndex: 0, description: "正解は「無理に外へ出ずベランダ側などで救助を待つ」です。"),
        QuizItem(question: "高層マンションの避難ハッチが設置されていない可能性がある階は？", options: ["5階以上", "15階以上", "11階以上", "8階以上"], correctAnswerIndex: 2, description: "正解は「11階以上」です。"),
        QuizItem(question: "小規模ビルで階段が煙で使えない場合の対応は？", options: ["そのまま階段を降りる", "屋上へ向かう", "エレベーターで脱出する", "避難はしごがあるバルコニーへ移動する"], correctAnswerIndex: 3, description: "正解は「避難はしごがあるバルコニーへ移動する」です。"),
        QuizItem(question: "退避区画に入った後に必ずすべきことは？", options: ["窓を全開にして換気する", "扉を閉めガムテープで隙間を目張りし消防機関へ通報", "廊下の様子を確認し続ける", "扉を開けて人を呼ぶ"], correctAnswerIndex: 1, description: "正解は「扉を閉めガムテープで隙間を目張りし消防機関へ通報」です。"),
        QuizItem(question: "消防機関への通報で「退避中」と伝えるべき情報は？", options: ["名前と連絡先だけ", "出火原因", "どの部屋に何人が退避しているか", "建物の築年数"], correctAnswerIndex: 2, description: "正解は「どの部屋に何人が退避しているか」です。"),
        QuizItem(question: "2階から脱出する際に最初に探すべきものは？", options: ["避難用ロープや雨どいなどの降りるための道具", "窓から飛び降りる場所", "助けを呼べる人", "安全に飛び降りられる場所"], correctAnswerIndex: 0, description: "正解は「避難用ロープや雨どいなどの降りるための道具」です。"),
        QuizItem(question: "専用ロープがない場合に代用できるものはどれか？", options: ["電源コード", "延長コード", "シーツやカーテンを結び合わせたもの", "ビニール紐"], correctAnswerIndex: 2, description: "正解は「シーツやカーテンを結び合わせたもの」です。"),
        QuizItem(question: "初期消火をあきらめて避難すべきタイミングはいつか？", options: ["煙が出始めた時", "炎が天井に届いた時", "消火器を1本使い切った時", "3分が経過した時"], correctAnswerIndex: 1, description: "正解は「炎が天井に届いた時」です。"),
        QuizItem(question: "炎が天井に達するまでの目安時間はどのくらいか？", options: ["出火後約3分前後", "出火後約1分以内", "出火後約10分", "出火後約30分"], correctAnswerIndex: 0, description: "正解は「出火後約3分前後」です。"),
        QuizItem(question: "段階的避難（フェーズドエバキュエーション）で最初に避難を開始するのはどこか？", options: ["最上階から順に", "1階から順に", "火災発生階とその周辺階から", "全員一斉に"], correctAnswerIndex: 2, description: "正解は「火災発生階とその周辺階から」です。"),
        QuizItem(question: "火災時に「逃げたら絶対に戻らない」理由は？", options: ["火災保険が適用されなくなるから", "荷物を取りに戻って犠牲になるケースが多いから", "消防士の作業の邪魔になるから", "法律で禁止されているから"], correctAnswerIndex: 1, description: "正解は「荷物を取りに戻って犠牲になるケースが多いから」です。"),
        QuizItem(question: "高層マンション火災でベランダの避難ハッチを使う場面は？", options: ["火が1階で発生した時", "階段での避難が困難な時", "エレベーターが動いている時", "隣の部屋が安全な時"], correctAnswerIndex: 1, description: "正解は「階段での避難が困難な時」です。"),
        QuizItem(question: "火災時に鼻と口を覆う素材として正しいのは？", options: ["必ず濡れたタオル", "何もないより待った方がよい", "ハンカチ・タオル・衣服の袖など手元にあるもの", "ビニール袋"], correctAnswerIndex: 2, description: "正解は「ハンカチ・タオル・衣服の袖など手元にあるもの」です。"),
        QuizItem(question: "火災時の避難で「下の階へ逃げる」基本がある理由は？", options: ["煙は垂直方向に速く広がるため上階が危険だから", "下の階の方が広いから", "出口が下にしかないから", "下の階の方が涼しいから"], correctAnswerIndex: 0, description: "正解は「煙は垂直方向に速く広がるため上階が危険だから」です。"),
        QuizItem(question: "地下街で出口が見つからない時の対処法は？", options: ["その場で助けを待つ", "天井の配管を伝って移動する", "壁づたいに歩いて出口を探す", "人の流れについていく"], correctAnswerIndex: 2, description: "正解は「壁づたいに歩いて出口を探す」です。"),
        QuizItem(question: "火災時に「一度逃げ出したら戻らない」以外で特に重要な原則は？", options: ["大声で叫びながら逃げる", "早く逃げ始めること（時間が命を左右する）", "荷物をまとめてから逃げる", "隣の人を必ず連れていく"], correctAnswerIndex: 1, description: "正解は「早く逃げ始めること（時間が命を左右する）」です。"),
    ]
    
    static let fireExtinguisher: [QuizItem] = [
        QuizItem(question: "粉末（ABC）消火器が対応できる火災の組み合わせは？", options: ["A火災のみ", "AとB火災のみ", "A・B・C火災すべて", "BとC火災のみ"], correctAnswerIndex: 2, description: "正解は「A・B・C火災すべて」です。"),
        QuizItem(question: "粉末消火器の消火の仕組みは何か？", options: ["冷却効果で炎を消す", "水分で炎を抑える", "化学反応で燃料を分解する", "粉末で燃焼面を覆い酸素を遮断する窒息効果"], correctAnswerIndex: 3, description: "正解は「粉末で燃焼面を覆い酸素を遮断する窒息効果」です。"),
        QuizItem(question: "粉末消火器が最も得意なシチュエーションはどれか？", options: ["床にこぼれた油が燃え広がる広範囲の消火", "精密機器の火災", "木材の深部火災", "電気設備の火災"], correctAnswerIndex: 0, description: "正解は「床にこぼれた油が燃え広がる広範囲の消火」です。"),
        QuizItem(question: "粉末消火器のデメリットとして正しいのはどれか？", options: ["価格が非常に高い", "電気火災に使えない", "粉が飛散し精密機器を汚損・使用後の掃除が大変", "油火災に使えない"], correctAnswerIndex: 2, description: "正解は「粉が飛散し精密機器を汚損・使用後の掃除が大変」です。"),
        QuizItem(question: "粉末消火器で木材などの深部火災で注意すべきことは？", options: ["薬剤が内部まで浸透しにくく再燃するリスクがある", "効果がなく使えない", "木材が爆発するから", "煙が増えるから"], correctAnswerIndex: 0, description: "正解は「薬剤が内部まで浸透しにくく再燃するリスクがある」です。"),
        QuizItem(question: "家庭用消火器の薬剤放射時間はどのくらいか？", options: ["約5秒程度", "約15〜20秒程度", "約1分程度", "約3分程度"], correctAnswerIndex: 1, description: "正解は「約15〜20秒程度」です。"),
        QuizItem(question: "消火器使用時の火元との適切な距離は？", options: ["1m以内", "10m以上", "3〜5m程度", "距離は関係ない"], correctAnswerIndex: 2, description: "正解は「3〜5m程度」です。"),
        QuizItem(question: "消火器のノズルを向けるべき正しい場所はどこか？", options: ["燃えている物の根元", "炎の先端部分", "煙が出ている場所", "炎の上部"], correctAnswerIndex: 0, description: "正解は「燃えている物の根元」です。"),
        QuizItem(question: "消火器のノズルの正しい動かし方はどれか？", options: ["上から下へ一方向に放射", "円を描くように回す", "ほうきで掃くように左右に振る", "一点集中で当て続ける"], correctAnswerIndex: 2, description: "正解は「ほうきで掃くように左右に振る」です。"),
        QuizItem(question: "消火器使用前に必ずすべき「2点確認」はどれか？", options: ["周囲への呼びかけと逃げ道の確保", "風向きと出火場所の確認", "消火器の種類と残圧の確認", "119番通報と安全ピンの確認"], correctAnswerIndex: 0, description: "正解は「周囲への呼びかけと逃げ道の確保」です。"),
        QuizItem(question: "消火器操作手順「ピノキオ」の「ピ」が意味することは？", options: ["ピンを抜く", "ノズルを向ける", "距離をとる", "押す"], correctAnswerIndex: 0, description: "正解は「ピンを抜く」です。"),
        QuizItem(question: "消火器操作手順「ピノキオ」の「ノ」が意味することは？", options: ["ノズルに触らない", "濡れタオルで鼻を覆う", "ノズルを火の根元に向ける", "念のため119番通報する"], correctAnswerIndex: 2, description: "正解は「ノズルを火の根元に向ける」です。"),
        QuizItem(question: "消火器操作手順「ピノキオ」の「キ」が意味することは？", options: ["消火を諦めて逃げる", "距離（3〜5m）をとる", "気道を確保する", "機器の電源を切る"], correctAnswerIndex: 1, description: "正解は「距離（3〜5m）をとる」です。"),
        QuizItem(question: "握力が弱い人が消火器を操作する際の工夫は？", options: ["諦めて逃げる", "消火器を地面に置きレバーに体重をかけて押す", "2人でレバーを握る", "ノズルを外して使う"], correctAnswerIndex: 1, description: "正解は「消火器を地面に置きレバーに体重をかけて押す」です。"),
        QuizItem(question: "一度火が消えたように見えた後も薬剤を使い切る理由は？", options: ["残った薬剤が爆発するから", "消火器を空にしないと廃棄できないから", "規則で決まっているから", "再燃を防ぐため"], correctAnswerIndex: 3, description: "正解は「再燃を防ぐため」です。"),
        QuizItem(question: "消火後に無事であっても必ずすべきことは？", options: ["すぐに換気して終了", "近所に事情を説明する", "消防署へ連絡し安全確認・原因調査を受ける", "保険会社に連絡する"], correctAnswerIndex: 2, description: "正解は「消防署へ連絡し安全確認・原因調査を受ける」です。"),
        QuizItem(question: "家庭用消火器の交換の目安はどのくらいか？", options: ["約5年", "約2年", "約10年", "約20年"], correctAnswerIndex: 0, description: "正解は「約5年」です。"),
        QuizItem(question: "業務用消火器の交換の目安はどのくらいか？", options: ["約2年", "約10年", "約5年", "約15年"], correctAnswerIndex: 1, description: "正解は「約10年」です。"),
        QuizItem(question: "蓄圧式消火器の圧力計の正常な状態はどれか？", options: ["指針が赤色の範囲にある", "指針が黄色の範囲にある", "指針が緑色の範囲（0.7〜0.98MPa）にある", "指針がゼロを指している"], correctAnswerIndex: 2, description: "正解は「指針が緑色の範囲（0.7〜0.98MPa）にある」です。"),
        QuizItem(question: "期限切れの消火器の廃棄方法として正しいのは？", options: ["消火器リサイクル推進センターの特定窓口へ依頼", "不燃ゴミとして出す", "可燃ゴミとして出す", "自分で中身を出して捨てる"], correctAnswerIndex: 0, description: "正解は「消火器リサイクル推進センターの特定窓口へ依頼」です。"),
        QuizItem(question: "消火器の設置場所として適切なのはどれか？", options: ["湿気の多い場所", "直射日光が当たる窓際", "誰もが見やすく使いやすい玄関やキッチンなど", "押し入れの奥"], correctAnswerIndex: 2, description: "正解は「誰もが見やすく使いやすい玄関やキッチンなど」です。"),
        QuizItem(question: "強化液消火器が天ぷら油火災に最も適している理由は？", options: ["油をケン化反応で不燃化し冷却効果も高いから", "水分が多く冷却できるから", "粉末で窒息効果があるから", "二酸化炭素で酸素を遮断するから"], correctAnswerIndex: 0, description: "正解は「油をケン化反応で不燃化し冷却効果も高いから」です。"),
        QuizItem(question: "二酸化炭素消火器が精密機器やサーバー室に最適な理由は？", options: ["水で冷却できるから", "強力な窒息効果があるから", "汚損がなく不導電性で使用後に跡が残らないから", "安価で入手しやすいから"], correctAnswerIndex: 2, description: "正解は「汚損がなく不導電性で使用後に跡が残らないから」です。"),
        QuizItem(question: "二酸化炭素消火器を密閉空間で使う際の危険は？", options: ["爆発する危険がある", "窒息や二酸化炭素中毒の危険がある", "感電する危険がある", "火が広がる危険がある"], correctAnswerIndex: 1, description: "正解は「窒息や二酸化炭素中毒の危険がある」です。"),
        QuizItem(question: "リチウムイオン電池火災に粉末消火器を使った場合の限界は？", options: ["一切効果がない", "延焼は抑えられるが内部の熱暴走は止められない", "完全に消火できる", "爆発する危険がある"], correctAnswerIndex: 1, description: "正解は「延焼は抑えられるが内部の熱暴走は止められない」です。"),
        QuizItem(question: "エアゾール式簡易消火具の特徴として正しいのは？", options: ["業務用消火器と同等の能力がある", "スプレー缶のように扱えるが消火能力は限定的", "電気火災には使えない", "5年で自動廃棄される"], correctAnswerIndex: 1, description: "正解は「スプレー缶のように扱えるが消火能力は限定的」です。"),
        QuizItem(question: "粉末消火器使用中に視界が悪くなる原因は？", options: ["放射中の粉末で周囲が白くなるから", "炎の熱で空気が歪むから", "煙が増えるから", "目が痛くなるから"], correctAnswerIndex: 0, description: "正解は「放射中の粉末で周囲が白くなるから」です。"),
        QuizItem(question: "消火器で初期消火できる限界はいつまでか？", options: ["煙が出始めた時まで", "消火器1本を使い切るまで", "炎が天井に届くまで", "5分が経過するまで"], correctAnswerIndex: 2, description: "正解は「炎が天井に届くまで」です。"),
        QuizItem(question: "消火器の操作でレバーを握る前に行う手順として正しいのは？", options: ["ピンを抜いてからノズルを向け距離をとる", "ノズルを持ちながらピンを抜く", "距離をとってからピンを抜く", "ノズルを向けてからピンを抜く"], correctAnswerIndex: 0, description: "正解は「ピンを抜いてからノズルを向け距離をとる」です。"),
        QuizItem(question: "消火器で逃げ道を確保してから消火する理由は？", options: ["法律で義務付けられているから", "消防署の指導だから", "消火に失敗した場合に安全に避難するため", "消火器が重いから"], correctAnswerIndex: 2, description: "正解は「消火に失敗した場合に安全に避難するため」です。"),
        QuizItem(question: "「放射時間はわずか」という知識で初期消火時に最も重要なことは？", options: ["狙いを定めてから放射を開始する", "消火器を複数本用意する", "早く押す", "できるだけ近づいて放射する"], correctAnswerIndex: 0, description: "正解は「狙いを定めてから放射を開始する」です。"),
        QuizItem(question: "粉末消火器の放射時間が短い中で効果を最大化する方法は？", options: ["炎に向けてランダムに放射する", "上から下へ一方向に放射する", "根元を狙い左右に掃くように手前から奥へ放射", "できるだけ遠くから放射する"], correctAnswerIndex: 2, description: "正解は「根元を狙い左右に掃くように手前から奥へ放射」です。"),
        QuizItem(question: "消火器を使う前に「火事だ！」と叫ぶ目的は？", options: ["周囲に知らせ119番通報を依頼し協力を求めるため", "自分を落ち着かせるため", "法律で定められているから", "声を出すと酸素が増えるから"], correctAnswerIndex: 0, description: "正解は「周囲に知らせ119番通報を依頼し協力を求めるため」です。"),
        QuizItem(question: "消火器の設置で「湿気・直射日光・転倒」を避ける理由は？", options: ["外観を保つため", "法律で定められているから", "いざという時に確実に作動させるため", "交換コストを抑えるため"], correctAnswerIndex: 2, description: "正解は「いざという時に確実に作動させるため」です。"),
        QuizItem(question: "消火器の圧力計を定期的に確認する目的は？", options: ["見た目の点検のため", "正常な圧力が保たれているかを確認するため", "薬剤量を確認するため", "期限を確認するため"], correctAnswerIndex: 1, description: "正解は「正常な圧力が保たれているかを確認するため」です。"),
    ]
    
    static let fireHydrant: [QuizItem] = [
        QuizItem(question: "1号消火栓の操作に原則として何人以上が必要か？", options: ["1人", "3人以上", "2人以上", "4人以上"], correctAnswerIndex: 2, description: "正解は「2人以上」です。"),
        QuizItem(question: "1号消火栓が主に設置されている場所はどこか？", options: ["病院やマンション", "コンビニや小売店", "住宅街の路地", "工場や大規模な建物"], correctAnswerIndex: 3, description: "正解は「工場や大規模な建物」です。"),
        QuizItem(question: "2号消火栓の特徴として正しいのはどれか？", options: ["ホースが細く軽量で1人で操作できる", "ホースが太く重く2人必要", "放水量が最も多い", "工場専用の設備"], correctAnswerIndex: 0, description: "正解は「ホースが細く軽量で1人で操作できる」です。"),
        QuizItem(question: "易操作性1号消火栓の特徴として正しいのはどれか？", options: ["2人以上が必要", "小型で持ち運べる", "1号の高い放水量と2号の1人操作性を両立した主流タイプ", "油火災専用"], correctAnswerIndex: 2, description: "正解は「1号の高い放水量と2号の1人操作性を両立した主流タイプ」です。"),
        QuizItem(question: "消火栓を使ってはいけない火災はどれか？", options: ["木材が燃えている火災", "電気火災や油火災", "紙が燃えている火災", "衣類が燃えている火災"], correctAnswerIndex: 1, description: "正解は「電気火災や油火災」です。"),
        QuizItem(question: "消火栓を電気火災に使ってはいけない理由は？", options: ["感電する危険があるから", "水が電気を消してしまうから", "水が無駄になるから", "消火器より効果が低いから"], correctAnswerIndex: 0, description: "正解は「感電する危険があるから」です。"),
        QuizItem(question: "消火栓から5m以内が駐車禁止の理由は？", options: ["歩行者の通行を妨げるから", "消防隊が水を汲み上げる際の障害になるから", "消火栓の開閉作業の邪魔になるから", "火が車に燃え移るから"], correctAnswerIndex: 1, description: "正解は「消防隊が水を汲み上げる際の障害になるから」です。"),
        QuizItem(question: "1号消火栓でホースを引き出す前にバルブを開けてはいけない理由は？", options: ["ホースが水圧で膨らみ箱から取り出せなくなるから", "水が無駄になるから", "ホースが折れるから", "水漏れで床が滑るから"], correctAnswerIndex: 0, description: "正解は「ホースが水圧で膨らみ箱から取り出せなくなるから」です。"),
        QuizItem(question: "1号消火栓の起動ボタンを押した後に起きることとして正しいのは？", options: ["ポンプが止まる", "消火ポンプが始動し表示灯が点滅して非常ベルが鳴る", "自動で放水が始まる", "警報だけが鳴る"], correctAnswerIndex: 1, description: "正解は「消火ポンプが始動し表示灯が点滅して非常ベルが鳴る」です。"),
        QuizItem(question: "1号消火栓で放水開始の合図として正しいのは？", options: ["ホースを引き出したら自動で始まる", "バルブを開けたら自動で始まる", "ノズル担当が「放水はじめ！」と大声で合図する", "時間で自動的に切り替わる"], correctAnswerIndex: 2, description: "正解は「ノズル担当が「放水はじめ！」と大声で合図する」です。"),
        QuizItem(question: "1号消火栓のバルブを開ける正しい方向は？", options: ["反時計回り", "時計回り", "どちらでもよい", "上に引き上げる"], correctAnswerIndex: 0, description: "正解は「反時計回り」です。"),
        QuizItem(question: "2号消火栓でバルブを全開にすると何が起きるか？", options: ["ポンプが停止する", "ポンプが自動的に起動する", "警報だけが鳴る", "ホースが自動で伸びる"], correctAnswerIndex: 1, description: "正解は「ポンプが自動的に起動する」です。"),
        QuizItem(question: "消火栓放水時の正しい姿勢はどれか？", options: ["両手でノズルを持ち足を広げ腰を落とした前傾姿勢", "片手でノズルを持ち直立する", "膝をついた姿勢", "しゃがんでノズルを持つ"], correctAnswerIndex: 0, description: "正解は「両手でノズルを持ち足を広げ腰を落とした前傾姿勢」です。"),
        QuizItem(question: "消火栓のノズルを絶対にしてはいけないことは？", options: ["根元を狙う", "ノズルを手から離す", "左右に振る", "前傾姿勢で持つ"], correctAnswerIndex: 1, description: "正解は「ノズルを手から離す」です。"),
        QuizItem(question: "消火栓を使った消火活動でも避難すべき判断基準は？", options: ["炎が天井に届いたり身の危険を感じた時", "水圧が弱まった時", "ホースが30m以上伸びた時", "消火に10分かかった時"], correctAnswerIndex: 0, description: "正解は「炎が天井に届いたり身の危険を感じた時」です。"),
        QuizItem(question: "消火栓が消火器より優れている点はどれか？", options: ["電気火災にも使える", "長時間放水でき初期より進行した火災まで対応できる", "1人で必ず操作できる", "油火災にも使える"], correctAnswerIndex: 1, description: "正解は「長時間放水でき初期より進行した火災まで対応できる」です。"),
        QuizItem(question: "消火栓のホース延長時に注意すべきことは？", options: ["できるだけ短く引き出す", "バルブを開けながら引き出す", "ねじれや折れがないように確認しながら伸ばす", "2人で持ちながら引き出す"], correctAnswerIndex: 2, description: "正解は「ねじれや折れがないように確認しながら伸ばす」です。"),
        QuizItem(question: "屋外消火栓の起動方法として正しいのはどれか？", options: ["付近の発信機ボタンを押しポンプを始動させる", "ホースを繋いだら自動で起動する", "バルブを開けたら自動で起動する", "119番通報で遠隔起動する"], correctAnswerIndex: 0, description: "正解は「付近の発信機ボタンを押しポンプを始動させる」です。"),
        QuizItem(question: "消火栓の設置場所を日頃から確認しておく目的は？", options: ["いざという時にすぐ使えるように備えるため", "設置基準を満たすため", "消防署への報告のため", "駐車禁止区域を把握するため"], correctAnswerIndex: 0, description: "正解は「いざという時にすぐ使えるように備えるため」です。"),
        QuizItem(question: "1号消火栓でホースを引き出す人数と役割分担は？", options: ["1人でホースもバルブも担当する", "全員でホースを持つ", "1人がノズルで火元へ向かい1人がバルブを担当する", "1人が見張り2人が操作する"], correctAnswerIndex: 2, description: "正解は「1人がノズルで火元へ向かい1人がバルブを担当する」です。"),
        QuizItem(question: "屋内消火栓で「水を放出する」ため絶対に使えない火災は？", options: ["油火災（B火災）と電気火災（C火災）", "普通火災（A火災）", "木材の火災のみ", "紙の火災のみ"], correctAnswerIndex: 0, description: "正解は「油火災（B火災）と電気火災（C火災）」です。"),
        QuizItem(question: "消火栓の放水の反動が強い理由は何か？", options: ["ポンプの出力が弱いから", "消火に必要な水圧が非常に強いから", "ホースが長いから", "ノズルが細いから"], correctAnswerIndex: 1, description: "正解は「消火に必要な水圧が非常に強いから」です。"),
        QuizItem(question: "2号消火栓と易操作性1号消火栓の共通の利点はどれか？", options: ["1人でも操作できる設計になっている", "放水量が最も多い", "電気火災にも対応できる", "自動で消火できる"], correctAnswerIndex: 0, description: "正解は「1人でも操作できる設計になっている」です。"),
        QuizItem(question: "消火栓のホース（保形ホース・ドラム巻き）の利点はどれか？", options: ["軽くて携帯できる", "ホースを伸ばしながら同時に水を流せる直感的な設計", "折りたたんで収納できない", "バルブを開ける前に全て引き出せる"], correctAnswerIndex: 1, description: "正解は「ホースを伸ばしながら同時に水を流せる直感的な設計」です。"),
        QuizItem(question: "屋外消火栓で地下式の場合に使用が必要な器具はどれか？", options: ["ホースのみ", "延長ノズル", "スタンドパイプ", "専用ポンプ"], correctAnswerIndex: 2, description: "正解は「スタンドパイプ」です。"),
        QuizItem(question: "消火栓の「初期消火から少し進行した火災まで対応できる」強みは何によるか？", options: ["消火器より長い時間放水できるから", "消火器より薬剤が強力だから", "自動で起動するから", "1人で使えるから"], correctAnswerIndex: 0, description: "正解は「消火器より長い時間放水できるから」です。"),
        QuizItem(question: "消火栓を使う前に確認すべき「適応火災」の確認が重要な理由は？", options: ["感電・油の飛散など二次被害を防ぐため", "消火効果を高めるため", "水の使用量を抑えるため", "消防署への報告義務があるから"], correctAnswerIndex: 0, description: "正解は「感電・油の飛散など二次被害を防ぐため」です。"),
        QuizItem(question: "放水時に「足を広げる」姿勢が必要な理由は？", options: ["素早く逃げられるように", "規則で決まっているから", "強い水圧の反動で倒れないよう踏ん張るため", "ノズルを正確に向けるため"], correctAnswerIndex: 2, description: "正解は「強い水圧の反動で倒れないよう踏ん張るため」です。"),
        QuizItem(question: "消火栓で炎の根元を狙って放水する理由は？", options: ["燃焼の源を断つことで最も効果的に消火できるから", "炎の先端が最も熱いから", "煙を抑えるため", "炎を上から押さえ込むため"], correctAnswerIndex: 0, description: "正解は「燃焼の源を断つことで最も効果的に消火できるから」です。"),
        QuizItem(question: "消火栓の設置場所や種類の把握を日頃から推奨する理由は？", options: ["管理の義務があるから", "緊急時に迷わずすぐ使えるようにするため", "消防点検の準備のため", "近隣住民への周知義務があるから"], correctAnswerIndex: 1, description: "正解は「緊急時に迷わずすぐ使えるようにするため」です。"),
    ]
    
    static let fireOilAndElectric: [QuizItem] = [
        QuizItem(question: "天ぷら油の発火点（自然発火する温度）はおよそ何度か？", options: ["約100〜150℃", "約200〜250℃", "約360〜380℃", "約500℃以上"], correctAnswerIndex: 2, description: "正解は「約360〜380℃」です。"),
        QuizItem(question: "家庭用コンロで天ぷら油が発火点に達するまでの目安時間は？", options: ["約1〜2分", "約5〜10分", "約1時間以上", "約20〜30分"], correctAnswerIndex: 3, description: "正解は「約20〜30分」です。"),
        QuizItem(question: "少量の油が早く発火する理由は？", options: ["量が少ないと温度が上がりやすいから", "少ない方が安全だから", "少ない方が空気に触れにくいから", "少量は燃えにくいから"], correctAnswerIndex: 0, description: "正解は「量が少ないと温度が上がりやすいから」です。"),
        QuizItem(question: "IHコンロでも油火災が発生する理由は？", options: ["電磁波が油に引火するから", "IH専用の油は発火点が低いから", "直火がなくても油が高温になれば発火するから", "IHは温度が急上昇するから"], correctAnswerIndex: 2, description: "正解は「直火がなくても油が高温になれば発火するから」です。"),
        QuizItem(question: "燃えている天ぷら油に水をかけると何が起きるか？", options: ["水蒸気爆発が起き燃える油が飛散する", "急冷されて火が消える", "水と油が混ざって燃えにくくなる", "炎が小さくなる"], correctAnswerIndex: 0, description: "正解は「水蒸気爆発が起き燃える油が飛散する」です。"),
        QuizItem(question: "油火災で水をかけると体積が何倍に膨張するか？", options: ["約10倍", "約100倍", "約10,000倍", "約1,700倍"], correctAnswerIndex: 3, description: "正解は「約1,700倍」です。"),
        QuizItem(question: "「マヨネーズを投入すると油火災が消える」という俗説への正しい見解は？", options: ["非常に有効な方法", "科学的に証明された方法", "火傷リスクが高く不確実なため推奨されない", "少量であれば有効"], correctAnswerIndex: 2, description: "正解は「火傷リスクが高く不確実なため推奨されない」です。"),
        QuizItem(question: "天ぷら油火災に最も適した消火器はどれか？", options: ["強化液消火器", "二酸化炭素消火器", "粉末ABC消火器", "水消火器"], correctAnswerIndex: 0, description: "正解は「強化液消火器」です。"),
        QuizItem(question: "強化液消火器が油火災に効果的な理由は？", options: ["水分が多く冷却できるから", "ケン化作用で油を不燃化し冷却効果も高いから", "粉末で窒息させるから", "二酸化炭素で酸素を遮断するから"], correctAnswerIndex: 1, description: "正解は「ケン化作用で油を不燃化し冷却効果も高いから」です。"),
        QuizItem(question: "油火災に消火器を使う際の正しい距離は？", options: ["1m以内", "2m以内", "4〜5m離れてから放射し徐々に近づく", "できるだけ近い方がよい"], correctAnswerIndex: 2, description: "正解は「4〜5m離れてから放射し徐々に近づく」です。"),
        QuizItem(question: "油火災の最初のステップとして正しいのは？", options: ["ガスの元栓を閉めるかIHの電源を切る", "すぐに水をかける", "消火器を取りに行く", "窓を開けて換気する"], correctAnswerIndex: 0, description: "正解は「ガスの元栓を閉めるかIHの電源を切る」です。"),
        QuizItem(question: "119番通報で最初に伝えるべきことは？", options: ["何が燃えているか", "住所", "自分の名前", "建物の構造"], correctAnswerIndex: 1, description: "正解は「住所」です。"),
        QuizItem(question: "濡れタオルで油火災を消火する際の水分量の注意点は？", options: ["水滴が垂れない程度に固く絞る", "たっぷり濡らすほど効果的", "乾いたままでよい", "水分量は関係ない"], correctAnswerIndex: 0, description: "正解は「水滴が垂れない程度に固く絞る」です。"),
        QuizItem(question: "濡れタオルを鍋にかぶせる際の正しい方向は？", options: ["奥から手前へ被せる", "上から落とすように被せる", "手前から鍋全体を覆うように被せる", "横から滑らせて被せる"], correctAnswerIndex: 2, description: "正解は「手前から鍋全体を覆うように被せる」です。"),
        QuizItem(question: "鍋の蓋で油火災を消火した後の注意点は？", options: ["油が完全に冷めるまで蓋を取らない", "すぐに蓋を外して確認する", "水で鍋ごと冷やす", "蓋を少し傾けて換気する"], correctAnswerIndex: 0, description: "正解は「油が完全に冷めるまで蓋を取らない」です。"),
        QuizItem(question: "蓋を外した瞬間に再燃する理由は？", options: ["油の温度が発火点以上のまま保たれているから", "空気が入るから", "蓋の熱で再着火するから", "蓋の金属が反応するから"], correctAnswerIndex: 0, description: "正解は「油の温度が発火点以上のまま保たれているから」です。"),
        QuizItem(question: "天ぷら油火災の最大の原因として正しいのは？", options: ["古い油を使うこと", "調理中に「ちょっとした油断」でその場を離れること", "大量の油を使うこと", "IHコンロを使うこと"], correctAnswerIndex: 1, description: "正解は「調理中に「ちょっとした油断」でその場を離れること」です。"),
        QuizItem(question: "Siセンサー（過熱防止装置）が作動しない場合があるのはなぜか？", options: ["センサーが古いから", "電池が切れているから", "油の量が少なすぎたり鍋底が変形していたりするから", "ガスの圧力が低いから"], correctAnswerIndex: 2, description: "正解は「油の量が少なすぎたり鍋底が変形していたりするから」です。"),
        QuizItem(question: "天ぷら油が付着した布を廃棄する正しい方法は？", options: ["水に十分に浸してから捨てる", "そのまま可燃ゴミに出す", "乾燥機にかけてから捨てる", "天日干しして乾かしてから捨てる"], correctAnswerIndex: 0, description: "正解は「水に十分に浸してから捨てる」です。"),
        QuizItem(question: "油が付着した衣類を乾燥機に入れてはいけない理由は？", options: ["衣類が縮むから", "乾燥機が壊れるから", "酸化熱が蓄積して自然発火する危険があるから", "油が落ちないから"], correctAnswerIndex: 2, description: "正解は「酸化熱が蓄積して自然発火する危険があるから」です。"),
        QuizItem(question: "トラッキング現象の説明として正しいのは？", options: ["過電流で電線が溶ける現象", "コンセントのホコリと湿気で火花放電が繰り返され発火する現象", "電池の過充電で熱暴走する現象", "コードの半断線で異常発熱する現象"], correctAnswerIndex: 1, description: "正解は「コンセントのホコリと湿気で火花放電が繰り返され発火する現象」です。"),
        QuizItem(question: "トラッキング現象の特徴として正しいのは？", options: ["スイッチがOFFでも発生する", "電化製品のスイッチをONの時だけ発生する", "新品のコンセントには発生しない", "梅雨時のみ発生する"], correctAnswerIndex: 0, description: "正解は「スイッチがOFFでも発生する」です。"),
        QuizItem(question: "たこ足配線が危険な理由は？", options: ["見た目が悪いから", "コンセントが劣化するから", "定格容量を超えてコードが過熱し発火するから", "電気料金が上がるから"], correctAnswerIndex: 2, description: "正解は「定格容量を超えてコードが過熱し発火するから」です。"),
        QuizItem(question: "延長コードの一般的な寿命の目安はどのくらいか？", options: ["3〜5年", "1〜2年", "8〜10年", "15年以上"], correctAnswerIndex: 0, description: "正解は「3〜5年」です。"),
        QuizItem(question: "半断線が発生する主な原因はどれか？", options: ["過充電", "ホコリの蓄積", "コードを家具の下敷きにしたり無理に折り曲げたりすること", "たこ足配線"], correctAnswerIndex: 2, description: "正解は「コードを家具の下敷きにしたり無理に折り曲げたりすること」です。"),
        QuizItem(question: "コードを束ねたまま使用することが危険な理由は？", options: ["熱がこもりショートや発火の原因になるから", "絡まって取り出しにくいから", "見た目が悪いから", "断線しやすくなるから"], correctAnswerIndex: 0, description: "正解は「熱がこもりショートや発火の原因になるから」です。"),
        QuizItem(question: "「通電火災」が起きやすいタイミングはいつか？", options: ["地震の揺れている最中", "停電が復旧した時に損傷した家電が再作動して発火", "台風が直撃している時", "大雨で浸水した時"], correctAnswerIndex: 1, description: "正解は「停電が復旧した時に損傷した家電が再作動して発火」です。"),
        QuizItem(question: "電気火災（C火災）に対応した消火器のマークの色は？", options: ["赤色の丸マーク", "黄色の丸マーク", "青色の丸マーク", "白色の丸マーク"], correctAnswerIndex: 2, description: "正解は「青色の丸マーク」です。"),
        QuizItem(question: "通電中の電気火災に水をかけてはいけない理由は？", options: ["感電する危険があるから", "炎が広がるから", "水蒸気爆発が起きるから", "機器が壊れるから"], correctAnswerIndex: 0, description: "正解は「感電する危険があるから」です。"),
        QuizItem(question: "電気火災の消火前に最初にすべきことは？", options: ["すぐに水をかける", "窓を開けて換気する", "プラグを抜くかブレーカーを落として電源を遮断する", "消火器を選ぶ"], correctAnswerIndex: 2, description: "正解は「プラグを抜くかブレーカーを落として電源を遮断する」です。"),
        QuizItem(question: "トラッキング対策として正しいのはどれか？", options: ["コンセントカバーをつける", "差しっぱなしのプラグのホコリを乾いた布で定期的に掃除する", "年1回コンセントを交換する", "プラグを毎日抜き差しする"], correctAnswerIndex: 1, description: "正解は「差しっぱなしのプラグのホコリを乾いた布で定期的に掃除する」です。"),
        QuizItem(question: "リチウムイオン電池の熱暴走が起きる原因はどれか？", options: ["正しく充電した場合", "衝撃や過充電などにより内部で急激な発熱が起きる", "使用回数が多くなった場合", "古くなった場合のみ"], correctAnswerIndex: 1, description: "正解は「衝撃や過充電などにより内部で急激な発熱が起きる」です。"),
        QuizItem(question: "消費電力の大きい家電を繋ぐべき場所として正しいのは？", options: ["壁のコンセントに直接繋ぐ", "延長コードにまとめて繋ぐ", "たこ足配線の端に繋ぐ", "OAタップに複数繋ぐ"], correctAnswerIndex: 0, description: "正解は「壁のコンセントに直接繋ぐ」です。"),
        QuizItem(question: "電気火災の特徴として「スイッチがOFFでも発生する」に当てはまる原因は？", options: ["半断線のみ", "リチウムイオン電池のみ", "トラッキング現象や半断線・コードの束ね使い", "たこ足配線のみ"], correctAnswerIndex: 2, description: "正解は「トラッキング現象や半断線・コードの束ね使い」です。"),
        QuizItem(question: "油火災発生時に「空気を遮断する」消火方法として誤っているのはどれか？", options: ["燃えている油に水をかける", "鍋に蓋をする", "濡れタオルを鍋に被せる", "強化液消火器を使う"], correctAnswerIndex: 0, description: "正解は「燃えている油に水をかける」です。"),
    ]
}

enum WaterQC{
    static let floodHomeResponse: [QuizItem] = [
        QuizItem(question: "マイ・タイムライン作成の最初のステップとして正しいのは？", options: ["非常用持ち出し袋を購入する", "避難所に連絡して登録する", "ハザードマップで自宅の浸水リスクを確認する", "近所の人と避難グループを作る"], correctAnswerIndex: 2, description: "正解は「ハザードマップで自宅の浸水リスクを確認する」です。"),
        QuizItem(question: "ハザードマップで確認すべき「家屋倒壊等氾濫想定区域」とは何か？", options: ["火災が発生しやすい区域", "土砂崩れが起きやすい区域", "液状化が発生しやすい区域", "洪水時に家屋が倒壊・流失する危険がある区域"], correctAnswerIndex: 3, description: "正解は「洪水時に家屋が倒壊・流失する危険がある区域」です。"),
        QuizItem(question: "避難ルートを事前に歩いて確認する目的として正しいのは？", options: ["足元の悪い場所や冠水しやすい危険箇所を把握するため", "体力を鍛えるため", "距離を計測するため", "近所の人に顔を覚えてもらうため"], correctAnswerIndex: 0, description: "正解は「足元の悪い場所や冠水しやすい危険箇所を把握するため」です。"),
        QuizItem(question: "マイ・タイムラインを保管する最適な場所はどこか？", options: ["銀行の貸金庫", "スマートフォンのメモアプリのみ", "冷蔵庫など家族全員が目に触れやすい場所", "自治体の防災センター"], correctAnswerIndex: 2, description: "正解は「冷蔵庫など家族全員が目に触れやすい場所」です。"),
        QuizItem(question: "豪雨前に移動させるべきものとして正しいのは？", options: ["カーステップ（段差解消ブロック）やプランター", "室外機", "自転車", "ゴミ箱"], correctAnswerIndex: 0, description: "正解は「カーステップ（段差解消ブロック）やプランター」です。"),
        QuizItem(question: "水のうの正しい作り方はどれか？", options: ["ゴミ袋に砂を詰めて口を縛る", "ゴミ袋に土を詰めて密封する", "ゴミ袋を水に浸してから絞る", "ゴミ袋を二重にして半分ほど水を入れ口を縛る"], correctAnswerIndex: 3, description: "正解は「ゴミ袋を二重にして半分ほど水を入れ口を縛る」です。"),
        QuizItem(question: "水のうを排水口に置く目的として正しいのは？", options: ["排水管を保護するため", "臭いを防ぐため", "浸水を吸収するため", "下水の逆流を防ぐため"], correctAnswerIndex: 3, description: "正解は「下水の逆流を防ぐため」です。"),
        QuizItem(question: "簡易防水壁をより強固にする方法として正しいのは？", options: ["水のうを積み重ねるだけ", "板を立てかけるだけ", "段ボール箱に水のうを入れブルーシートで包む", "ゴミ袋を玄関に並べるだけ"], correctAnswerIndex: 2, description: "正解は「段ボール箱に水のうを入れブルーシートで包む」です。"),
        QuizItem(question: "水害時に加入している保険で確認すべき補償はどれか？", options: ["地震補償", "水災補償", "風災補償", "盗難補償"], correctAnswerIndex: 1, description: "正解は「水災補償」です。"),
        QuizItem(question: "浸水が迫っている時にブレーカーを落とす理由は？", options: ["電力会社への連絡が必要だから", "停電復旧を早めるため", "漏電による火災や感電を防ぐため", "電気代を節約するため"], correctAnswerIndex: 2, description: "正解は「漏電による火災や感電を防ぐため」です。"),
        QuizItem(question: "浸水前に高い場所へ移動させるべきものはどれか？", options: ["大型家具", "ソファ", "食器棚", "貴重品・重要書類・家電製品"], correctAnswerIndex: 3, description: "正解は「貴重品・重要書類・家電製品」です。"),
        QuizItem(question: "浸水が予想される時の正しい避難の考え方は？", options: ["必ず指定避難所に行くこと", "「難」を「避」けることで安全な場所ならどこでもよい", "自宅の2階にいれば必ず安全", "車で遠くに逃げること"], correctAnswerIndex: 1, description: "正解は「「難」を「避」けることで安全な場所ならどこでもよい」です。"),
        QuizItem(question: "垂直避難（屋内安全確保）を選択してよい条件として正しいのは？", options: ["家屋倒壊等氾濫想定区域外で浸水深より居室が高く備蓄が十分な場合", "外が雨で濡れる場合", "避難所が満員の場合", "ペットがいる場合"], correctAnswerIndex: 0, description: "正解は「家屋倒壊等氾濫想定区域外で浸水深より居室が高く備蓄が十分な場合」です。"),
        QuizItem(question: "垂直避難（自宅2階）が選択できない場合はどれか？", options: ["夜間で屋外移動が危険な場合", "備蓄が1週間分ある場合", "家屋倒壊等氾濫想定区域に入っている場合", "浸水深より2階の床が高い場合"], correctAnswerIndex: 2, description: "正解は「家屋倒壊等氾濫想定区域に入っている場合」です。"),
        QuizItem(question: "「正常性バイアス」として危険な考えはどれか？", options: ["早めに避難しようと決断する", "「自分だけは大丈夫」「これくらいは普通」と思い込む", "ハザードマップを確認する", "警戒レベルをこまめに確認する"], correctAnswerIndex: 1, description: "正解は「「自分だけは大丈夫」「これくらいは普通」と思い込む」です。"),
        QuizItem(question: "浸水後の車に対して絶対にしてはいけないことは？", options: ["外観を確認する", "エンジンをかける", "保険会社に連絡する", "写真を撮って記録する"], correctAnswerIndex: 1, description: "正解は「エンジンをかける」です。"),
        QuizItem(question: "被災後に片付けを始める前に必ずすべきことは？", options: ["建物・被害箇所を写真で記録する", "すぐに修繕業者に連絡する", "近所に報告する", "保険会社に電話してから対応する"], correctAnswerIndex: 0, description: "正解は「建物・被害箇所を写真で記録する」です。"),
        QuizItem(question: "浸水家屋の清掃の正しい手順はどれか？", options: ["消毒→乾燥→水洗い", "水洗い→乾燥→消毒", "乾燥→消毒→水洗い", "消毒→水洗い→乾燥"], correctAnswerIndex: 1, description: "正解は「水洗い→乾燥→消毒」です。"),
        QuizItem(question: "浸水家屋の消毒に使うべきものとして正しいのは？", options: ["アルコール消毒液のみ", "水洗いだけで十分", "逆性石けんや塩素系漂白剤", "台所用洗剤"], correctAnswerIndex: 2, description: "正解は「逆性石けんや塩素系漂白剤」です。"),
        QuizItem(question: "罹災証明書の主な用途として正しいのは？", options: ["被災者生活再建支援金や応急修理などの支援制度の活用", "避難所に入所するため", "保険の新規加入のため", "警察への届け出のため"], correctAnswerIndex: 0, description: "正解は「被災者生活再建支援金や応急修理などの支援制度の活用」です。"),
        QuizItem(question: "キキクル（危険度分布）でリスクが更新される頻度はどのくらいか？", options: ["1時間ごと", "10分ごと", "30分ごと", "3時間ごと"], correctAnswerIndex: 1, description: "正解は「10分ごと」です。"),
        QuizItem(question: "浸水が予想される時に1階の畳をどう対処すべきか？", options: ["食卓などの上に載せるだけでも被害を免れることがある", "そのままにしておく", "屋外に出す", "廃棄する"], correctAnswerIndex: 0, description: "正解は「食卓などの上に載せるだけでも被害を免れることがある」です。"),
        QuizItem(question: "通信障害や停電に備えたアナログ手段として推奨されるのは？", options: ["スマートフォンの予備", "ポータブルテレビ", "乾電池式ラジオ", "衛星電話"], correctAnswerIndex: 2, description: "正解は「乾電池式ラジオ」です。"),
        QuizItem(question: "水害時の履物として推奨されるのはどれか？", options: ["底の厚いひも付きの運動靴", "長靴", "サンダル", "厚底の革靴"], correctAnswerIndex: 0, description: "正解は「底の厚いひも付きの運動靴」です。"),
        QuizItem(question: "長靴が水害避難に推奨されない理由は？", options: ["足首が固定されて歩きにくいから", "水が入ると重くなり歩行困難になるから", "底が薄くケガをするから", "水が入らず足が蒸れるから"], correctAnswerIndex: 1, description: "正解は「水が入ると重くなり歩行困難になるから」です。"),
        QuizItem(question: "夜間避難の照明として使ってはいけないものは？", options: ["LEDヘッドライト", "ネックライト", "ろうそく", "LEDランタン"], correctAnswerIndex: 2, description: "正解は「ろうそく」です。"),
        QuizItem(question: "浸水対策でコンセントを高い位置に設置するリフォームの目的は？", options: ["浸水時の漏電・火災リスクを軽減するため", "掃除がしやすいから", "家電が使いやすくなるから", "見た目がきれいになるから"], correctAnswerIndex: 0, description: "正解は「浸水時の漏電・火災リスクを軽減するため」です。"),
        QuizItem(question: "浄化槽がある家庭で浸水前に確認すべきことは？", options: ["水量を確認する", "消毒剤を入れる", "フタがしっかり閉まっているかを確認し可能ならポンプの電源を切る", "専門業者に連絡する"], correctAnswerIndex: 2, description: "正解は「フタがしっかり閉まっているかを確認し可能ならポンプの電源を切る」です。"),
        QuizItem(question: "リュックにものを詰める際の重量バランスとして正しいのは？", options: ["重いものを上部に軽いものを下部に", "重いものを下部に軽いものを上部に", "左右均等になるよう詰める", "取り出しやすいものを上部に"], correctAnswerIndex: 0, description: "正解は「重いものを上部に軽いものを下部に」です。"),
        QuizItem(question: "断水時のトイレを1人1日何回分備蓄するのが目安か？", options: ["1回分", "5回分", "3回分", "10回分"], correctAnswerIndex: 1, description: "正解は「5回分」です。"),
        QuizItem(question: "飲料水の備蓄として1人1日の目安はどのくらいか？", options: ["0.5リットル", "3リットル", "1リットル", "5リットル"], correctAnswerIndex: 1, description: "正解は「3リットル」です。"),
        QuizItem(question: "ガスの元栓を閉める理由として正しいのは？", options: ["浸水によるガス漏れ・爆発リスクを防ぐため", "ガスが漏れているから", "ガス代を節約するため", "消防署の指示だから"], correctAnswerIndex: 0, description: "正解は「浸水によるガス漏れ・爆発リスクを防ぐため」です。"),
        QuizItem(question: "防災アプリを発災後にダウンロードしてはいけない理由は？", options: ["料金が高くなるから", "アプリが古くなっているから", "通信負荷が高く困難だから", "バッテリーを消耗するから"], correctAnswerIndex: 2, description: "正解は「通信負荷が高く困難だから」です。"),
        QuizItem(question: "「避難」の正しい意味はどれか？", options: ["「難」を「避」けること。安全な場所に身を置くこと", "指定避難所（小中学校など）へ行くこと", "市町村の指示に従って行動すること", "自宅から離れること"], correctAnswerIndex: 0, description: "正解は「「難」を「避」けること。安全な場所に身を置くこと」です。"),
        QuizItem(question: "安全な親戚・知人宅やホテルへの移動は避難として正しいか？", options: ["指定避難所以外は認められない", "安全が確保できれば有効な避難の選択肢", "役所への届け出が必要", "保険が適用されない"], correctAnswerIndex: 1, description: "正解は「安全が確保できれば有効な避難の選択肢」です。"),
    ]
    
    static let floodStreetEvacuation: [QuizItem] = [
        QuizItem(question: "夜間に水害避難する際の鉄則として正しいのは？", options: ["素早く一人で移動する", "車を使って素早く移動する", "隣近所に声をかけ必ず2人以上で行動する", "懐中電灯を持てば一人でよい"], correctAnswerIndex: 2, description: "正解は「隣近所に声をかけ必ず2人以上で行動する」です。"),
        QuizItem(question: "夜間の単独避難が危険な理由は？", options: ["暗くて道路標識が見えないから", "緊急車両が増えるから", "犯罪リスクが高まるから", "浸水箇所の深さや足元の危険が判断しにくいから"], correctAnswerIndex: 3, description: "正解は「浸水箇所の深さや足元の危険が判断しにくいから」です。"),
        QuizItem(question: "アンダーパスを通行してはいけない理由は？", options: ["短時間で急激に水位が上昇するから", "電気設備が多く感電の危険があるから", "緊急車両専用道路だから", "地盤が弱く陥没の危険があるから"], correctAnswerIndex: 0, description: "正解は「短時間で急激に水位が上昇するから」です。"),
        QuizItem(question: "道路冠水時に水路と道路の境目が見えない危険への対処法は？", options: ["道路中央を歩く", "早足で通過する", "傘や杖などの棒で地面を突いて確認しながら歩く", "水面を蹴りながら歩く"], correctAnswerIndex: 2, description: "正解は「傘や杖などの棒で地面を突いて確認しながら歩く」です。"),
        QuizItem(question: "濁った水でマンホールの蓋が外れていても見えない場合の対応は？", options: ["棒で地面を突いて安全を確認しながら移動する", "道路中央を歩く", "走って一気に通過する", "水の流れに逆らって歩く"], correctAnswerIndex: 0, description: "正解は「棒で地面を突いて安全を確認しながら移動する」です。"),
        QuizItem(question: "夜間避難の照明として最適なものはどれか？", options: ["懐中電灯のみ", "スマートフォンのライト", "ろうそく", "両手が空くLEDヘッドライトやネックライト"], correctAnswerIndex: 3, description: "正解は「両手が空くLEDヘッドライトやネックライト」です。"),
        QuizItem(question: "夜間避難の服装で推奨される組み合わせはどれか？", options: ["半袖・短パン・サンダル", "雨合羽・長靴", "動きやすいジャージ・長靴", "長袖・長ズボン・紐付き運動靴・帽子やヘルメット"], correctAnswerIndex: 3, description: "正解は「長袖・長ズボン・紐付き運動靴・帽子やヘルメット」です。"),
        QuizItem(question: "夜間の水害避難で車での移動を控える理由は？", options: ["燃料が不足するから", "緊急車両の妨げになるから", "路面の冠水が確認しにくく閉じ込めリスクが高いから", "渋滞で遅くなるから"], correctAnswerIndex: 2, description: "正解は「路面の冠水が確認しにくく閉じ込めリスクが高いから」です。"),
        QuizItem(question: "水害の避難先として有効な選択肢として誤っているのはどれか？", options: ["指定緊急避難場所", "自宅から遠く離れた場所で安全確認のできない場所", "安全な親戚・知人宅", "安全なホテル"], correctAnswerIndex: 1, description: "正解は「自宅から遠く離れた場所で安全確認のできない場所」です。"),
        QuizItem(question: "マイ・タイムライン作成の「3ステップ」の正しい順序は？", options: ["避難場所決定→ハザードマップ確認→行動計画", "行動計画→ハザードマップ確認→避難場所決定", "ハザードマップ確認→避難場所・タイミング決定→各自の行動決定", "持ち出し袋準備→ハザードマップ確認→避難場所決定"], correctAnswerIndex: 2, description: "正解は「ハザードマップ確認→避難場所・タイミング決定→各自の行動決定」です。"),
        QuizItem(question: "避難経路上のアンダーパスを事前に把握する目的は？", options: ["通行しやすいルートを知るため", "距離を計算するため", "緊急時に隠れる場所を知るため", "危険箇所として避けるルートを決めるため"], correctAnswerIndex: 3, description: "正解は「危険箇所として避けるルートを決めるため」です。"),
        QuizItem(question: "水害避難で長靴を履いてはいけない理由は？", options: ["足首が固定されて走れないから", "水が入ると重くなり泥に足を取られて歩行困難になるから", "底が薄くて危険だから", "雨水を通してしまうから"], correctAnswerIndex: 1, description: "正解は「水が入ると重くなり泥に足を取られて歩行困難になるから」です。"),
        QuizItem(question: "夜間避難の際に頭部を守る装備として適切なのは？", options: ["ヘルメットや帽子", "傘のみ", "フードを被るだけで十分", "タオルを巻く"], correctAnswerIndex: 0, description: "正解は「ヘルメットや帽子」です。"),
        QuizItem(question: "水害の避難で肌の露出を抑える目的として正しいのは？", options: ["日焼けを防ぐため", "見た目を整えるため", "濁った水や飛んでくる物からケガを防ぐため", "体温を保つため"], correctAnswerIndex: 2, description: "正解は「濁った水や飛んでくる物からケガを防ぐため」です。"),
        QuizItem(question: "避難ルートを晴れた日に実際に歩く理由として正しいのは？", options: ["体力づくりのため", "危険箇所・冠水しやすい場所を事前に把握するため", "距離を正確に測るため", "近所に顔を売るため"], correctAnswerIndex: 1, description: "正解は「危険箇所・冠水しやすい場所を事前に把握するため」です。"),
        QuizItem(question: "警戒レベル4の「避難指示」が出た時の正しい行動は？", options: ["高齢者だけが避難を開始する", "対象地域の全員が速やかに安全な場所へ移動する", "様子を見て自分で判断する", "テレビを見てから決める"], correctAnswerIndex: 1, description: "正解は「対象地域の全員が速やかに安全な場所へ移動する」です。"),
        QuizItem(question: "夜間よりも明るいうちに避難を完了させることが理想な理由は？", options: ["暗闇では危険の発見が遅れるから", "日中の方が避難所が空いているから", "夜は冷えるから", "交通量が少ないから"], correctAnswerIndex: 0, description: "正解は「暗闇では危険の発見が遅れる」です。"),
        QuizItem(question: "「正常性バイアス」に対抗するための最も重要な行動は？", options: ["周囲の動向を見て判断する", "警戒レベル4が出た段階で迷わず全員避難を開始する", "「これくらいは大丈夫」と判断する", "経験と勘を頼りにする"], correctAnswerIndex: 1, description: "正解は「警戒レベル4が出た段階で迷わず全員避難を開始する」です。"),
        QuizItem(question: "キキクルの「紫色」が示す危険レベルはどれか？", options: ["注意報級（避難準備段階）", "情報なし（安全な状態）", "災害切迫（直ちに安全確保が必要）", "警報級（自主避難段階）"], correctAnswerIndex: 2, description: "正解は「災害切迫（直ちに安全確保が必要）」です。"),
        QuizItem(question: "キキクルの「黄色」が示す状況として正しいのは？", options: ["注意報級で避難準備を始める段階", "災害切迫で直ちに安全確保", "警報級で自主避難開始", "安全な状態"], correctAnswerIndex: 0, description: "正解は「注意報級で避難準備を始める段階」です。"),
        QuizItem(question: "路上で水没した車を置いて避難する時の正しい対応は？", options: ["キーを抜いてドアをロックする", "キーをつけたままドアロックせず避難する", "ドアを開けたまま置いていく", "エンジンをかけたまま離れる"], correctAnswerIndex: 1, description: "正解は「キーをつけたままドアロックせず避難する」です。"),
        QuizItem(question: "浸水した路上で狭い道を避けるべき理由は？", options: ["転落の危険や視界不良で危険が把握しにくいから", "人が多くて歩きにくいから", "救助隊が通れないから", "浸水深が深いから"], correctAnswerIndex: 0, description: "正解は「転落の危険や視界不良で危険が把握しにくいから」です。"),
        QuizItem(question: "側溝・雨どい・雨水ますを定期的に掃除する目的は？", options: ["見た目をきれいにするため", "害虫を防ぐため", "落ち葉やゴミを除いて水の通り道を確保するため", "乾燥を防ぐため"], correctAnswerIndex: 2, description: "正解は「落ち葉やゴミを除いて水の通り道を確保するため」です。"),
        QuizItem(question: "2026年5月から新設される「危険警報」は警戒レベル何に対応するか？", options: ["レベル4", "レベル3", "レベル5", "レベル2"], correctAnswerIndex: 0, description: "正解は「レベル4」です。"),
        QuizItem(question: "2026年5月からの名称変更で、情報名に追加されるのは何か？", options: ["発令地域の名前", "警戒レベルの数字", "発令時刻", "担当気象台名"], correctAnswerIndex: 1, description: "正解は「警戒レベルの数字」です。"),
        QuizItem(question: "停電時に「ろうそく」を使ってはいけない理由は？", options: ["暗くて見えにくいから", "水害では火が消えるから", "火災のリスクがあるから", "持ち運びが不便だから"], correctAnswerIndex: 2, description: "正解は「火災のリスクがある」です。"),
        QuizItem(question: "SNSで防災情報を入手する際の注意点として正しいのは？", options: ["誤情報も含まれるため選別が必要", "SNSの情報は常に正確", "フォロワーが多いアカウントは信頼できる", "リツイートされた情報は確認済み"], correctAnswerIndex: 0, description: "正解は「誤情報も含まれるため選別が必要」です。"),
        QuizItem(question: "自治体の防災メールやLINEに登録しておく目的は？", options: ["行政サービスの割引を受けるため", "避難所の空き情報を把握するため", "警戒レベルや避難指示をリアルタイムで受け取るため", "補助金を申請するため"], correctAnswerIndex: 2, description: "正解は「警戒レベルや避難指示をリアルタイムで受け取るため」です。"),
        QuizItem(question: "水害で複数の避難ルートを事前に検討しておく理由は？", options: ["一部のルートが浸水・通行不能になる可能性があるから", "気分で選べるようにするため", "体力に合わせて選べるようにするため", "距離を比較するため"], correctAnswerIndex: 0, description: "正解は「一部のルートが浸水・通行不能になる可能性がある」です。"),
        QuizItem(question: "避難時に傘を使わず「セパレートタイプの上下レインウェア」が推奨される理由は？", options: ["傘は重いから", "傘は手がふさがり安全確認が困難になるから", "レインウェアの方が安いから", "傘は折れやすいから"], correctAnswerIndex: 1, description: "正解は「傘は手がふさがり安全確認が困難になる」です。"),
        QuizItem(question: "夜間避難で「ネックライト」が有用な理由は？", options: ["首にかけるだけで両手が空いて安全確認に使えるから", "明るさが最も強いから", "防水性が高いから", "バッテリーが長持ちするから"], correctAnswerIndex: 0, description: "正解は「首にかけるだけで両手が空いて安全確認に使えるから」です。"),
        QuizItem(question: "水害の自主避難開始のタイミングとして推奨されるのは？", options: ["警報が解除されてから", "床上浸水が始まってから", "警戒レベル3で避難に時間がかかる人から開始", "避難指示が出てから全員"], correctAnswerIndex: 2, description: "正解は「警戒レベル3で避難に時間がかかる人から開始」です。"),
        QuizItem(question: "高齢者・乳幼児連れ・障害のある方が警戒レベル3で避難を開始すべき理由は？", options: ["避難に時間を要するため余裕を持って行動が必要だから", "避難所に早く入れるため", "特別な避難所があるから", "支援物資を先に受け取れるから"], correctAnswerIndex: 0, description: "正解は「避難に時間を要するため余裕を持って行動が必要だから」です。"),
        QuizItem(question: "路上での水害避難で「水の流れに逆らって移動しない」理由は？", options: ["疲れるから", "水流に足を取られて転倒・流される危険があるから", "下流の方が安全だから", "流れの方向に向かって逃げるルールがあるから"], correctAnswerIndex: 1, description: "正解は「水流に足を取られて転倒・流される危険がある」です。"),
        QuizItem(question: "路上で膝以上まで浸水している場合の正しい判断は？", options: ["そのまま移動を続ける", "無理な移動を中止し建物の上階や高台に避難する", "車を探して乗り込む", "水が引くまでその場で待つ"], correctAnswerIndex: 1, description: "正解は「無理な移動を中止し建物の上階や高台に避難する」です。"),
    ]
    
    static let floodCarEvacuation: [QuizItem] = [
        QuizItem(question: "水害時の避難に車を使ってはいけない主な理由は？", options: ["燃料が無駄になるから", "車が水没するから", "渋滞や冠水で命を落とす危険があるから", "緊急車両の妨げになるから"], correctAnswerIndex: 2, description: "正解は「渋滞や冠水で命を落とす危険がある」です。"),
        QuizItem(question: "浸水深10〜30cm（タイヤ半分未満）で起きる危険は？", options: ["エンジンが停止する", "車が浮き始める", "ドアが開かなくなる", "ブレーキの性能が低下する"], correctAnswerIndex: 3, description: "正解は「ブレーキの性能が低下する」です。"),
        QuizItem(question: "浸水深30〜50cm（ドアの下部付近）で起きる危険は？", options: ["エンジンが停止し走行不能になる恐れがある", "ブレーキが効かない", "車が浮き始める", "タイヤがパンクする"], correctAnswerIndex: 0, description: "正解は「エンジンが停止し走行不能になる恐れがある」です。"),
        QuizItem(question: "浸水深50cm以上になった場合に起きることとして正しいのは？", options: ["タイヤがパンクする", "エンジンが停止する", "車が浮き水圧でドアやパワーウィンドウが開かなくなる", "ブレーキが効かなくなる"], correctAnswerIndex: 2, description: "正解は「車が浮き水圧でドアやパワーウィンドウが開かなくなる」です。"),
        QuizItem(question: "車内に閉じ込められた際の最初の行動として正しいのは？", options: ["落ち着いてシートベルトを外す", "すぐにドアを強く押す", "クラクションを鳴らし続ける", "窓ガラスをすぐに割る"], correctAnswerIndex: 0, description: "正解は「落ち着いてシートベルトを外す」です。"),
        QuizItem(question: "シートベルトがロックされている場合の対処法は？", options: ["諦めて待つ", "水が入るのを待つ", "バックルを強く引っ張る", "カッター付き脱出ハンマーで切断する"], correctAnswerIndex: 3, description: "正解は「カッター付き脱出ハンマーで切断する」です。"),
        QuizItem(question: "電気系統が生きているうちに最初にすべき脱出行動は？", options: ["ドアを強く押す", "水位が上がるのを待つ", "ハンマーでガラスを割る", "パワーウィンドウで窓を下げて脱出する"], correctAnswerIndex: 3, description: "正解は「パワーウィンドウで窓を下げて脱出する」です。"),
        QuizItem(question: "窓ガラスを割る際に叩くべき正しい場所はどこか？", options: ["フロントガラスの中央", "リアガラスの中央", "サイドガラスの四隅", "どのガラスでも中央"], correctAnswerIndex: 2, description: "正解は「サイドガラスの四隅」です。"),
        QuizItem(question: "フロントガラスをハンマーで割れない理由は？", options: ["厚みがあるから", "合わせガラスのため壊れにくいから", "鉄板で補強されているから", "窓枠が頑丈だから"], correctAnswerIndex: 1, description: "正解は「合わせガラスのため壊れにくい」です。"),
        QuizItem(question: "脱出ツールがなく窓も開かない場合の最終手段として正しいのは？", options: ["天窓から脱出する", "エンジンをかけて水圧に対抗する", "車内に水が入るのを待ち水位差が縮まったらドアを押し開ける", "笛を吹いて救助を待つ"], correctAnswerIndex: 2, description: "正解は「車内に水が入るのを待ち水位差が縮まったらドアを押し開ける」です。"),
        QuizItem(question: "車内外の水位差が小さくなると脱出しやすくなる理由は？", options: ["水の温度が下がるから", "車体が軽くなるから", "水の流れが止まるから", "水圧が弱まりドアを押し開けられる可能性が高まるから"], correctAnswerIndex: 3, description: "正解は「水圧が弱まりドアを押し開けられる可能性が高まる」です。"),
        QuizItem(question: "脱出用ハンマーを常備すべき正しい場所はどこか？", options: ["トランクの中", "シートベルトがロックされても手が届く位置", "グローブボックスの中", "後部座席のポケット"], correctAnswerIndex: 1, description: "正解は「シートベルトがロックされても手が届く位置」です。"),
        QuizItem(question: "ヘッドレストや傘で窓を割れない可能性が高い理由は？", options: ["水没時の水の抵抗もあり極めて困難だから", "力が足りないから", "角度が合わないから", "窓ガラスが強化されているから"], correctAnswerIndex: 0, description: "正解は「水没時の水の抵抗もあり極めて困難だから」です。"),
        QuizItem(question: "サイドガラスにも「合わせガラス」が採用されている場合の対処法は？", options: ["力強く叩く", "フロントガラスを割る", "事前に自車のガラス仕様を確認しておく", "諦める"], correctAnswerIndex: 2, description: "正解は「事前に自車のガラス仕様を確認しておく」です。"),
        QuizItem(question: "アンダーパスを車で絶対に通行してはいけない理由は？", options: ["緊急車両専用道路だから", "雨水が集中し短時間で急激に水位が上昇するから", "地盤が弱いから", "電気設備があるから"], correctAnswerIndex: 1, description: "正解は「雨水が集中し短時間で急激に水位が上昇する」です。"),
        QuizItem(question: "浸水した車を置いて避難する際の正しい対応は？", options: ["キーを抜いてドアをロック", "キーをつけたままドアロックせず避難する", "エンジンをかけたまま離れる", "荷物を全て取り出してから離れる"], correctAnswerIndex: 1, description: "正解は「キーをつけたままドアロックせず避難する」です。"),
        QuizItem(question: "浸水した車のキーを抜かない理由は？", options: ["緊急車両の通行のため車の移動が必要になるから", "盗難のリスクが低いから", "エンジンが止まるから", "保険適用のため"], correctAnswerIndex: 0, description: "正解は「緊急車両の通行のため車の移動が必要になる」です。"),
        QuizItem(question: "一度浸水した車で絶対にしてはいけないことは？", options: ["外観の確認", "エンジンをかける", "保険会社へ連絡", "ロードサービスへ連絡"], correctAnswerIndex: 1, description: "正解は「エンジンをかける」です。"),
        QuizItem(question: "浸水後の車でエンジンをかけてはいけない理由は？", options: ["エンジンが壊れるから", "排気ガスが出るから", "電気系統のショートにより火災が発生する恐れがあるから", "燃料が漏れるから"], correctAnswerIndex: 2, description: "正解は「電気系統のショートにより火災が発生する恐れがある」です。"),
        QuizItem(question: "ガソリン車が浸水した後の正しい処置は？", options: ["バッテリーのマイナス端子を外しロードサービスに連絡", "すぐにエンジンをかけて確認する", "そのまま走行して乾かす", "洗車してから様子を見る"], correctAnswerIndex: 0, description: "正解は「バッテリーのマイナス端子を外しロードサービスに連絡」です。"),
        QuizItem(question: "ハイブリッド車（HV）・電気自動車（EV）が浸水した場合の対応は？", options: ["バッテリーのマイナス端子を外す", "むやみに触らず専門家に相談する", "バッテリーを取り外す", "普通の車と同様に対処する"], correctAnswerIndex: 1, description: "正解は「むやみに触らず専門家に相談する」です。"),
        QuizItem(question: "HV・EVが浸水しても設計上「感電の危険はない」とされる理由は？", options: ["設計上は外側に漏電しないようになっているとされているから", "電圧が低いから", "水が電気を遮断するから", "バッテリーが防水だから"], correctAnswerIndex: 0, description: "正解は「設計上は外側に漏電しないようになっているとされている」です。"),
        QuizItem(question: "走行中に冠水に遭遇した場合、浸水深30〜50cmで直ちにすべき行動は？", options: ["ゆっくり走り続ける", "アクセルを強く踏む", "直ちに車を捨てて脱出を図る", "バックして戻る"], correctAnswerIndex: 2, description: "正解は「直ちに車を捨てて脱出を図る」です。"),
        QuizItem(question: "浸水深10〜30cmでブレーキ性能が低下した場合の行動は？", options: ["速やかに安全な高台へ車を移動させる", "そのまま走り続ける", "ハザードを出して停車する", "Uターンして引き返す"], correctAnswerIndex: 0, description: "正解は「速やかに安全な高台へ車を移動させる」です。"),
        QuizItem(question: "水没時にドアを押し開けるタイミングはいつか？", options: ["最初に水が入り始めた瞬間", "車内外の水位差が縮まったタイミング", "水が全て入った後", "水が入り始めてから5分後"], correctAnswerIndex: 1, description: "正解は「車内外の水位差が縮まったタイミング」です。"),
        QuizItem(question: "車が水没する前にパワーウィンドウを下げる理由は？", options: ["換気のため", "体が窓に挟まれるのを防ぐため", "電気系統が生きているうちに脱出口を確保するため", "水圧を逃がすため"], correctAnswerIndex: 2, description: "正解は「電気系統が生きているうちに脱出口を確保する」です。"),
        QuizItem(question: "水害で車を使う避難を控えるべき状況として特に危険なのはどれか？", options: ["夜間の冠水道路の走行", "晴れている場合", "渋滞がない場合", "高台への移動"], correctAnswerIndex: 0, description: "正解は「夜間の冠水道路の走行」です。"),
        QuizItem(question: "走行中に冠水が始まった道路で正しい判断はどれか？", options: ["勢いよく走り抜ける", "早期に車を引き返す・高台へ移動する判断をする", "ゆっくり進む", "ハザードを出して停車する"], correctAnswerIndex: 1, description: "正解は「早期に車を引き返す・高台へ移動する判断をする」です。"),
        QuizItem(question: "脱出用ハンマーを車に常備しておく理由として最も重要なことは？", options: ["安価だから", "多目的に使えるから", "水没時に窓を割って脱出する唯一の確実な手段だから", "法律で義務付けられているから"], correctAnswerIndex: 2, description: "正解は「水没時に窓を割って脱出する唯一の確実な手段だから」です。"),
        QuizItem(question: "水害で車が動けなくなった時、最優先すべき行動はどれか？", options: ["直ちに車を捨てて高台へ脱出する", "車を守るために留まる", "救助を待ち続ける", "トランクに移動する"], correctAnswerIndex: 0, description: "正解は「直ちに車を捨てて高台へ脱出する」です。"),
    ]
    
    static let floodWarningLevels: [QuizItem] = [
        QuizItem(question: "警戒レベル1が示す状況として正しいのは？", options: ["すでに災害が発生", "高齢者が避難を開始する段階", "今後気象状況が悪化する可能性がある", "全員が避難する段階"], correctAnswerIndex: 2, description: "正解は「今後気象状況が悪化する可能性がある」です。"),
        QuizItem(question: "警戒レベル1で取るべき行動として正しいのは？", options: ["直ちに避難所へ移動", "垂直避難を実施", "非常用持ち出し袋を持って待機", "災害への心構えを高め最新の気象情報をこまめに確認"], correctAnswerIndex: 3, description: "正解は「災害への心構えを高め最新の気象情報をこまめに確認」です。"),
        QuizItem(question: "警戒レベル2の名称（新名称）として正しいのは？", options: ["レベル2大雨・洪水・高潮注意報", "レベル2大雨警報", "レベル2大雨危険警報", "レベル2大雨特別警報"], correctAnswerIndex: 0, description: "正解は「レベル2大雨・洪水・高潮注意報」です。"),
        QuizItem(question: "警戒レベル2で取るべき行動として正しいのは？", options: ["全員が直ちに避難", "高齢者だけが避難", "避難行動を再確認しハザードマップを確認・持ち出し袋を準備", "垂直避難の準備のみ"], correctAnswerIndex: 2, description: "正解は「避難行動を再確認しハザードマップを確認・持ち出し袋を準備」です。"),
        QuizItem(question: "警戒レベル3の名称（新名称）として正しいのは？", options: ["レベル3大雨警報", "レベル3大雨特別警報", "レベル3大雨危険警報", "レベル3大雨注意報"], correctAnswerIndex: 0, description: "正解は「レベル3大雨警報」です。"),
        QuizItem(question: "警戒レベル3で避難を開始すべき人はどれか？", options: ["全住民", "浸水想定区域の住民のみ", "1階に住んでいる人のみ", "高齢者・乳幼児連れ・障害のある方・妊婦など避難に時間を要する人"], correctAnswerIndex: 3, description: "正解は「高齢者・乳幼児連れ・障害のある方・妊婦など避難に時間を要する人」です。"),
        QuizItem(question: "警戒レベル3の発令を受けた一般の人が取るべき行動は？", options: ["何もしない", "すぐ避難所へ向かう", "2階に移動する", "避難の準備を整え自主的な避難を検討する"], correctAnswerIndex: 3, description: "正解は「避難の準備を整え自主的な避難を検討する」です。"),
        QuizItem(question: "警戒レベル4の名称（2026年5月新設）として正しいのは？", options: ["レベル4大雨特別警報", "レベル4大雨警報", "レベル4大雨危険警報", "レベル4大雨注意報"], correctAnswerIndex: 2, description: "正解は「レベル4大雨危険警報」です。"),
        QuizItem(question: "警戒レベル4で取るべき行動として正しいのは？", options: ["高齢者だけが避難", "危険な場所から全員が速やかに安全な場所へ移動する", "様子を見て判断する", "屋内安全確保のみ実施する"], correctAnswerIndex: 1, description: "正解は「危険な場所から全員が速やかに安全な場所へ移動する」です。"),
        QuizItem(question: "警戒レベル4が「避難の期限」と言われる理由は？", options: ["警戒レベル4で災害が終わるから", "法律で定められているから", "レベル5はすでに災害発生段階で安全に移動できないから", "避難所が満員になるから"], correctAnswerIndex: 2, description: "正解は「レベル5はすでに災害発生段階で安全に移動できないから」です。"),
        QuizItem(question: "警戒レベル5で取るべき行動として正しいのは？", options: ["速やかに避難所へ移動する", "警報が解除されるまで待機する", "車で遠くへ避難する", "屋内上層階など少しでも生存可能性が高い行動をとる"], correctAnswerIndex: 3, description: "正解は「屋内上層階など少しでも生存可能性が高い行動をとる」です。"),
        QuizItem(question: "警戒レベル5の名称として正しいのは？", options: ["レベル5大雨危険警報", "レベル5大雨特別警報", "レベル5大雨警報", "レベル5大雨注意報"], correctAnswerIndex: 1, description: "正解は「レベル5大雨特別警報」です。"),
        QuizItem(question: "警戒レベル5で外出が「極めて危険」な理由は？", options: ["すでに災害が発生・切迫しており安全な移動が困難だから", "警察が外出を禁止するから", "緊急車両が多く危険だから", "避難所が閉鎖されるから"], correctAnswerIndex: 0, description: "正解は「すでに災害が発生・切迫しており安全な移動が困難だから」です。"),
        QuizItem(question: "キキクル（危険度分布）の「赤色」が示す状況は？", options: ["安全な状態", "警戒レベル3〜4相当で自主避難を開始すべき危険な状態", "注意報級で準備段階", "災害切迫で直ちに安全確保"], correctAnswerIndex: 1, description: "正解は「警戒レベル3〜4相当で自主避難を開始すべき危険な状態」です。"),
        QuizItem(question: "キキクルの「紫色」が示す状況は？", options: ["注意報級", "警報級", "警戒レベル4〜5相当・災害切迫で直ちに安全確保が必要", "安全な状態"], correctAnswerIndex: 2, description: "正解は「警戒レベル4〜5相当・災害切迫で直ちに安全確保が必要」です。"),
        QuizItem(question: "キキクルで危険度が更新されるメッシュの大きさはどのくらいか？", options: ["1kmメッシュ", "10mメッシュ", "100mメッシュ", "10kmメッシュ"], correctAnswerIndex: 0, description: "正解は「1kmメッシュ」です。"),
        QuizItem(question: "2026年5月から情報名に「レベルの数字」が付与される目的は？", options: ["気象庁の規模を示すため", "情報を聞くだけで警戒レベルが直感的に分かるようにするため", "国際基準に合わせるため", "発令回数を管理するため"], correctAnswerIndex: 1, description: "正解は「情報を聞くだけで警戒レベルが直感的に分かるようにするため」です。"),
        QuizItem(question: "2026年5月以前に「レベル4相当の大雨情報」が存在しなかった問題とは？", options: ["情報が多すぎて混乱した", "気象庁のシステムが対応していなかった", "避難指示の発令目安となる情報がなく判断が難しかった", "地域によって異なる基準があった"], correctAnswerIndex: 2, description: "正解は「避難指示の発令目安となる情報がなく判断が難しかった」です。"),
        QuizItem(question: "2026年5月から始まる「時系列情報の提供」の内容として正しいのは？", options: ["明日までに警報基準を超える時間帯を3時間単位で示す", "過去の災害履歴を提供する", "5日先の天気予報を提供する", "時間ごとの降水量を提供する"], correctAnswerIndex: 0, description: "正解は「明日までに警報基準を超える時間帯を3時間単位で示す」です。"),
        QuizItem(question: "警戒レベルと「避難」の関係として正しい考え方は？", options: ["避難所に行くことだけが避難", "難を避けることが目的で安全な場所ならどこでもよい", "行政の指示が出てから初めて動く", "自宅2階への移動は避難ではない"], correctAnswerIndex: 1, description: "正解は「難を避けることが目的で安全な場所ならどこでもよい」です。"),
        QuizItem(question: "垂直避難（屋内安全確保）が認められる「3つの条件」に含まれないのはどれか？", options: ["家屋倒壊等氾濫想定区域外であること", "浸水深より居室が高いこと", "隣近所に声をかけていること", "水・食糧・薬の備えが十分にあること"], correctAnswerIndex: 2, description: "正解は「隣近所に声をかけていること」です。"),
        QuizItem(question: "「家屋倒壊等氾濫想定区域」に入っている場合に必要な判断は？", options: ["自宅2階への垂直避難で安全", "備蓄があれば自宅待機可能", "警戒レベル5まで待てばよい", "立ち退き避難（水平避難）が必要"], correctAnswerIndex: 3, description: "正解は「立ち退き避難（水平避難）が必要」です。"),
        QuizItem(question: "気象庁のキキクルを活用する際に最初に設定すべきことは？", options: ["ブックマークし使い方（土砂・浸水・洪水のリスク確認）に慣れる", "有料プランに登録する", "位置情報をオフにする", "通知設定をオフにする"], correctAnswerIndex: 0, description: "正解は「ブックマークし使い方（土砂・浸水・洪水のリスク確認）に慣れる」です。"),
        QuizItem(question: "スマートフォンの緊急速報メールをオンにする理由は？", options: ["データ通信を節約するため", "警戒レベルや緊急情報を見逃さずに受け取るため", "バッテリーの節約のため", "SNSと連携するため"], correctAnswerIndex: 1, description: "正解は「警戒レベルや緊急情報を見逃さずに受け取るため」です。"),
        QuizItem(question: "警戒レベル4「避難指示」対象地域でも「垂直避難」が選択肢になる理由は？", options: ["避難所が遠いから", "法律で許可されているから", "屋外がすでに危険で安全な立ち退きが困難な場合があるから", "全員が避難所に入れないから"], correctAnswerIndex: 2, description: "正解は「屋外がすでに危険で安全な立ち退きが困難な場合があるから」です。"),
        QuizItem(question: "警戒レベルの情報を複数の手段で確認すべき理由は？", options: ["通信障害や停電で一部の手段が使えない可能性があるから", "一つの情報を信じてはいけないから", "情報の矛盾を見つけるため", "自治体ごとに異なる情報が出るから"], correctAnswerIndex: 0, description: "正解は「通信障害や停電で一部の手段が使えない可能性があるから」です。"),
        QuizItem(question: "「早期注意情報」が発表された段階（レベル1）で行うべき最も重要なことは？", options: ["直ちに避難する", "最新の気象情報をこまめに確認し心構えを高める", "非常食を食べ始める", "隣近所に連絡する"], correctAnswerIndex: 1, description: "正解は「最新の気象情報をこまめに確認し心構えを高める」です。"),
        QuizItem(question: "夜間に警戒レベル4が発令された場合に理想的な行動は？", options: ["夜が明けてから避難する", "可能な限り明るいうちに避難を完了させておくことが望ましかった段階", "夜は避難しなくてよい", "垂直避難のみ選択する"], correctAnswerIndex: 1, description: "正解は「可能な限り明るいうちに避難を完了させておくことが望ましかった段階」です。"),
        QuizItem(question: "キキクルで「黄色（注意報級）」を確認したら取るべき行動は？", options: ["直ちに避難所へ移動する", "垂直避難を実施する", "避難準備を始める（警戒レベル2相当）", "何もしない"], correctAnswerIndex: 2, description: "正解は「避難準備を始める（警戒レベル2相当）」です。"),
        QuizItem(question: "警戒レベルが上がる前に「マイ・タイムライン」が役立つ理由は？", options: ["事前に行動を決めることで緊急時に迷わず即座に動けるから", "いつでも変更できるから", "自治体に提出できるから", "保険請求に使えるから"], correctAnswerIndex: 0, description: "正解は「事前に行動を決めることで緊急時に迷わず即座に動けるから」です。"),
        QuizItem(question: "2026年5月以降の「レベル3大雨警報」発令で取るべき行動は？", options: ["全員が直ちに避難", "高齢者等が避難を開始し他の人も準備・自主避難を検討する", "避難準備のみ", "警報が解除されるまで待機"], correctAnswerIndex: 1, description: "正解は「高齢者等が避難を開始し他の人も準備・自主避難を検討する」です。"),
        QuizItem(question: "警戒レベル5で「屋内の上層階へ移動」を選ぶ理由は？", options: ["1階より快適だから", "外出が極めて危険で少しでも生存可能性を高めるため", "法律で定められているから", "救助隊が上から来るから"], correctAnswerIndex: 1, description: "正解は「外出が極めて危険で少しでも生存可能性を高めるため」です。"),
        QuizItem(question: "警戒レベルと気象情報の対応で「レベル5」に対応する情報はどれか？", options: ["大雨危険警報", "大雨特別警報", "大雨警報", "大雨注意報"], correctAnswerIndex: 1, description: "正解は「大雨特別警報」です。"),
        QuizItem(question: "警戒レベル2で「非常用持ち出し袋を準備する」理由は？", options: ["レベル2で避難が始まるから", "状況が悪化した時に迅速に行動できるよう備えるため", "法律で定められているから", "レベル2で避難指示が出るから"], correctAnswerIndex: 1, description: "正解は「状況が悪化した時に迅速に行動できるよう備えるため」です。"),
        QuizItem(question: "キキクルを使う際に「土砂・浸水・洪水」の3種類を確認する理由は？", options: ["同時に全てのリスクが見えるから", "それぞれ異なる災害リスクで自宅への影響を総合的に判断するため", "法律で確認が義務付けられているから", "3つを比較して一番低い情報を採用するため"], correctAnswerIndex: 1, description: "正解は「それぞれ異なる災害リスクで自宅への影響を総合的に判断するため」です。")
    ]
}

enum TsunamiQC{
    static let tsunamiCoastalEvacuation: [QuizItem] = [
        QuizItem(question: "津波避難を開始すべき揺れのサインとして正しいのは？", options: ["震度4以上の強い揺れ", "津波警報が発令された後", "強い揺れ、または弱くても長い揺れ", "テレビで情報が流れた後"], correctAnswerIndex: 2, description: "正解は「強い揺れ、または弱くても長い揺れ」です。"),
        QuizItem(question: "弱い揺れでも津波を想定すべきケースはどれか？", options: ["震度4以上の場合のみ", "震度6以上の場合のみ", "警報が出た場合のみ", "弱くてもゆっくりと長く続く揺れの場合"], correctAnswerIndex: 3, description: "正解は「弱くてもゆっくりと長く続く揺れの場合」です。"),
        QuizItem(question: "津波避難の基本として「遠く」より優先すべきことは？", options: ["1歩でも高い場所へ移動する", "広い場所へ移動する", "頑丈な建物に入る", "川の近くに留まる"], correctAnswerIndex: 0, description: "正解は「1歩でも高い場所へ移動する」です。"),
        QuizItem(question: "指定避難場所に間に合わない場合に向かうべき建物は？", options: ["木造2階建て住宅の2階", "古いコンクリートブロック造", "RC造またはSRC造のビルの3階以上", "鉄骨造の1階建て倉庫"], correctAnswerIndex: 2, description: "正解は「RC造またはSRC造のビルの3階以上」です。"),
        QuizItem(question: "海岸の最前列の建物を避けるべき理由は？", options: ["流出した船舶などが衝突する危険があるから", "倒壊する危険が高いから", "波しぶきで視界が悪くなるから", "津波が最初に到達するから"], correctAnswerIndex: 0, description: "正解は「流出した船舶などが衝突する危険があるから」です。"),
        QuizItem(question: "津波避難の場所として具体的な目標を決める利点は？", options: ["地図が不要になる", "速く走れるようになるから", "地形を覚えなくてよいから", "曖昧な「高台」では逃げ遅れの原因になるから"], correctAnswerIndex: 3, description: "正解は「曖昧な「高台」では逃げ遅れの原因になるから」です。"),
        QuizItem(question: "川沿いを避難経路にしてはいけない理由は？", options: ["川沿いは人が多く逃げにくいから", "道路が狭いから", "川に落ちる危険があるから", "津波が河川を遡上し堤防を越えて氾濫するから"], correctAnswerIndex: 3, description: "正解は「津波が河川を遡上し堤防を越えて氾濫するから」です。"),
        QuizItem(question: "津波避難で車を使ってはいけない主な理由は？", options: ["燃料が無駄になるから", "緊急車両の妨げになるから", "渋滞に巻き込まれ避難が致命的に遅れるから", "免許なしで乗る人が出るから"], correctAnswerIndex: 2, description: "正解は「渋滞に巻き込まれ避難が致命的に遅れるから」です。"),
        QuizItem(question: "車を置いて徒歩避難する際の正しい対応は？", options: ["キーを抜いてドアをロックする", "キーをつけたままドアロックせず離れる", "ドアを全開のまま置く", "ハンドルをロックして離れる"], correctAnswerIndex: 1, description: "正解は「キーをつけたままドアロックせず離れる」です。"),
        QuizItem(question: "「津波てんでんこ」が意味することは？", options: ["全員まとまって逃げること", "高い建物に全員で逃げること", "各自がばらばらに素早く逃げることで多くの命を救う教訓", "家族全員で同じ場所へ避難すること"], correctAnswerIndex: 2, description: "正解は「各自がばらばらに素早く逃げることで多くの命を救う教訓」です。"),
        QuizItem(question: "津波避難で「寄り道」が厳禁な理由は？", options: ["交通渋滞が発生するから", "避難所のスペースがなくなるから", "泥棒に狙われるから", "避難を遅らせ命を落とす大きな要因になるから"], correctAnswerIndex: 3, description: "正解は「避難を遅らせ命を落とす大きな要因になるから」です。"),
        QuizItem(question: "一度波が引いた後の正しい行動は？", options: ["安全が確認できたので戻る", "警報解除まで絶対に戻らない", "様子を見てから判断する", "自宅の2階に移動する"], correctAnswerIndex: 1, description: "正解は「警報解除まで絶対に戻らない」です。"),
        QuizItem(question: "第2波・第3波に注意が必要な理由は？", options: ["第2波・第3波が最大になることも珍しくないから", "第1波より小さくなるから", "第1波が一番大きいから", "警報が解除されるから"], correctAnswerIndex: 0, description: "正解は「第2波・第3波が最大になることも珍しくないから」です。"),
        QuizItem(question: "避難先でも継続すべき行動は？", options: ["体力を温存するため情報収集をしない", "SNSで情報発信のみを続ける", "テレビ・ラジオ・防災アプリで最新情報を収集し続ける", "第一波が来るまで待機する"], correctAnswerIndex: 2, description: "正解は「テレビ・ラジオ・防災アプリで最新情報を収集し続ける」です。"),
        QuizItem(question: "海水浴場で「津波が来るので直ちに避難せよ」という視覚的合図は？", options: ["赤一色の旗", "赤と白の格子模様の旗（U旗）またはオレンジ色の旗", "黄色と黒の縞模様の旗", "青と白の波模様の旗"], correctAnswerIndex: 1, description: "正解は「赤と白の格子模様の旗（U旗）またはオレンジ色の旗」です。"),
        QuizItem(question: "地域によっては「警報」の際に使われる発炎筒の色は？", options: ["黄色", "青色", "赤色", "白色"], correctAnswerIndex: 2, description: "正解は「赤色」です。"),
        QuizItem(question: "巨大地震の場合、最初の警報の数値が低く見える理由は？", options: ["正確な規模算出に時間がかかり不確定要素が多いから", "機器の故障で測れないから", "津波が小さいことが多いから", "震源が遠いから"], correctAnswerIndex: 0, description: "正解は「正確な規模算出に時間がかかり不確定要素が多いから」です。"),
        QuizItem(question: "「巨大」という定性的表現が使われた場合に取るべき行動は？", options: ["数値が低いので様子を見る", "最悪のケースの予測と認識し一切躊躇なく避難する", "警報が更新されるまで待つ", "自宅の2階で待機する"], correctAnswerIndex: 1, description: "正解は「最悪のケースの予測と認識し一切躊躇なく避難する」です。"),
        QuizItem(question: "「潮が引く」現象を目撃した場合の正しい行動は？", options: ["珍しいので近くで観察する", "建物の2階へ避難する", "直ちに高台へ避難しラジオで情報確認する", "警報が出るまで待機する"], correctAnswerIndex: 2, description: "正解は「直ちに高台へ避難しラジオで情報確認する」です。"),
        QuizItem(question: "家の2階に避難することがNGな理由は？", options: ["2階は火災の危険があるから", "警報解除を待って逃げる", "巨大津波の場合家ごと流失する危険があるから", "2階は避難スペースが狭いから"], correctAnswerIndex: 2, description: "正解は「巨大津波の場合家ごと流失する危険があるから」です。"),
        QuizItem(question: "体の不自由な人が津波避難の際に有効な選択肢は？", options: ["自家用車で逃げる", "近くのマンションの上階に避難する", "自宅の2階にとどまる", "家族が迎えに来るまで待機する"], correctAnswerIndex: 1, description: "正解は「近くのマンションの上階に避難する」です。"),
        QuizItem(question: "震源が陸地に近い場合の特別な注意点は？", options: ["警報が間に合わないことがあるため揺れを感じたら即避難", "揺れが小さいので安全", "テレビで確認してから行動する", "近所の人の動向を見て判断する"], correctAnswerIndex: 0, description: "正解は「警報が間に合わないことがあるため揺れを感じたら即避難」です。"),
        QuizItem(question: "津波警報が更新される仕組みとして正しいのは？", options: ["一度発令されたら変わらない", "気象庁の判断のみで変わらない", "最新の観測データに基づき随時更新される", "1時間ごとに定期更新される"], correctAnswerIndex: 2, description: "正解は「最新の観測データに基づき随時更新される」です。"),
        QuizItem(question: "地震発生後5分以内に避難を始める効果は？", options: ["生存率が一気にアップする", "津波が来る前に必ず逃げられる", "渋滞に巻き込まれずに済む", "避難所のベッドを確保できる"], correctAnswerIndex: 0, description: "正解は「生存率が一気にアップする」です。"),
        QuizItem(question: "家族と待ち合わせる行動がNGな理由は？", options: ["待ち合わせ場所が混雑するから", "避難が遅れ各自の命を危険にさらすから", "連絡が取れなくなるから", "余震が来るから"], correctAnswerIndex: 1, description: "正解は「避難が遅れ各自の命を危険にさらすから」です。"),
        QuizItem(question: "「津波注意報」が出た際に海の中にいる人がすべき行動は？", options: ["波の状況を見て判断する", "沖へ向かって泳ぐ", "直ちに海から上がり海岸から離れる", "海岸沿いの建物に避難する"], correctAnswerIndex: 2, description: "正解は「直ちに海から上がり海岸から離れる」です。"),
        QuizItem(question: "津波避難ビルの条件として適切なのはどれか？", options: ["適切な高さと耐震性のあるビル", "木造2階建て以上であれば可", "国が指定した建物のみ", "避難指定を受けた建物のみ"], correctAnswerIndex: 0, description: "正解は「適切な高さと耐震性のあるビル」です。"),
        QuizItem(question: "避難先で有効な情報収集手段を複数使う理由は？", options: ["SNSの情報は常に正確だから", "誤情報も含まれるため複数手段で選別が必要だから", "一つのアプリで全て完結するから", "ラジオは不要だから"], correctAnswerIndex: 1, description: "正解は「誤情報も含まれるため複数手段で選別が必要だから」です。"),
        QuizItem(question: "河川からの避難時に正しい移動方向は？", options: ["川沿いを下流に向かって逃げる", "橋を渡って対岸に逃げる", "川の流れに対して直角方向に離れる", "川の上流に向かって逃げる"], correctAnswerIndex: 2, description: "正解は「川の流れに対して直角方向に離れる」です。"),
        QuizItem(question: "津波警報を早く伝えるJアラートの仕組みは？", options: ["スマホアプリで個人に通知", "消防署から電話で通知する", "通信衛星で防災行政無線を自動起動させる", "テレビの緊急放送システム"], correctAnswerIndex: 2, description: "正解は「通信衛星で防災行政無線を自動起動させる」です。"),
        QuizItem(question: "避難ルートを事前に徒歩確認しておく目的は？", options: ["運動のため", "足元の悪い場所や危険箇所を事前に把握するため", "距離を測るため", "周辺の店を確認するため"], correctAnswerIndex: 1, description: "正解は「足元の悪い場所や危険箇所を事前に把握するため」です。"),
        QuizItem(question: "沿岸部での具体的な避難目標の決め方として正しいのは？", options: ["「○○号線より山側」など具体的な目標を事前に決める", "「なるべく高い場所」という認識だけでよい", "避難当日に周りの人と相談して決める", "ハザードマップを見て当日判断する"], correctAnswerIndex: 0, description: "正解は「「○○号線より山側」など具体的な目標を事前に決める」です。"),
        QuizItem(question: "緊急速報メールの特徴として正しいのは？", options: ["登録した人だけに届く", "スマホアプリの通知として届く", "登録不要で対象地域のスマートフォンに一斉配信される", "Wi-Fiがあれば届く"], correctAnswerIndex: 2, description: "正解は「登録不要で対象地域のスマートフォンに一斉配信される」です。"),
        QuizItem(question: "車での逃げることが命取りになる具体的な理由は？", options: ["信号が機能しなくなり渋滞が発生するから", "道路が狭いから", "燃料が不足するから", "運転中は情報収集できないから"], correctAnswerIndex: 0, description: "正解は「信号が機能しなくなり渋滞が発生するから」です。"),
        QuizItem(question: "津波から逃げる際の最優先事項として正しいのは？", options: ["貴重品を持ち出す", "警報を待たず揺れを感じたら直ちに高い場所へ逃げる", "家族と連絡を取ってから逃げる", "テレビで状況確認してから逃げる"], correctAnswerIndex: 1, description: "正解は「警報を待たず揺れを感じたら直ちに高い場所へ逃げる」です。"),
    ]
    
    static let tsunamiWarningsAndInfo: [QuizItem] = [
        QuizItem(question: "大津波警報が発令される津波の予想高さは？", options: ["0.2m以上1m以下", "1m超〜3m以下", "3mを超える", "5mを超える"], correctAnswerIndex: 2, description: "正解は「3mを超える」です。"),
        QuizItem(question: "津波警報が発令される津波の予想高さは？", options: ["0.2m以上1m以下", "3m超〜5m以下", "5m超〜10m以下", "1m超〜3m以下"], correctAnswerIndex: 3, description: "正解は「1m超〜3m以下」です。"),
        QuizItem(question: "津波注意報が発令される津波の予想高さは？", options: ["0.2m以上1m以下", "0.2m未満", "1m超〜3m以下", "3m超"], correctAnswerIndex: 0, description: "正解は「0.2m以上1m以下」です。"),
        QuizItem(question: "津波注意報で特に危険な状況はどれか？", options: ["木造家屋が全壊する", "沿岸部が全面浸水する", "海の中で速い流れに巻き込まれ小型船舶が転覆する", "河川が氾濫する"], correctAnswerIndex: 2, description: "正解は「海の中で速い流れに巻き込まれ小型船舶が転覆する」です。"),
        QuizItem(question: "気象庁が津波警報を発表する目標時間は？", options: ["約3分（早ければ2分）", "約1分", "約10分", "約30分"], correctAnswerIndex: 0, description: "正解は「約3分（早ければ2分）」です。"),
        QuizItem(question: "大津波警報に対応する定性的表現はどれか？", options: ["大きい", "最大級", "激甚", "巨大"], correctAnswerIndex: 3, description: "正解は「巨大」です。"),
        QuizItem(question: "津波警報に対応する定性的表現はどれか？", options: ["巨大", "強い", "高い", "大きい"], correctAnswerIndex: 2, description: "正解は「高い」です。"),
        QuizItem(question: "定性的表現（「巨大」など）が使われる場面はいつか？", options: ["マグニチュード8超で正確な数値算出に時間がかかる場合", "地震規模が小さい場合", "観測された津波が小さい場合", "震源が遠い場合"], correctAnswerIndex: 0, description: "正解は「マグニチュード8超で正確な数値算出に時間がかかる場合」です。"),
        QuizItem(question: "Jアラートの正式名称は何か？", options: ["緊急連絡システム", "全国瞬時警報システム", "全国津波情報網", "災害速報配信システム"], correctAnswerIndex: 1, description: "正解は「全国瞬時警報システム」です。"),
        QuizItem(question: "Jアラートで自動起動するものはどれか？", options: ["スマートフォンのアラーム", "テレビの緊急放送", "市区町村の防災行政無線", "消防署の警告灯"], correctAnswerIndex: 2, description: "正解は「市区町村の防災行政無線」です。"),
        QuizItem(question: "津波フラッグ（U旗）はどのような人に特に重要か？", options: ["外国人観光客", "高齢者", "子ども", "聴覚に障害がある方"], correctAnswerIndex: 3, description: "正解は「聴覚に障害がある方」です。"),
        QuizItem(question: "緊急速報メールで津波警報を受け取るために必要な手続きは？", options: ["アプリをインストールする", "特別な登録は不要", "携帯会社への申込みが必要", "有料契約が必要"], correctAnswerIndex: 1, description: "正解は「特別な登録は不要」です。"),
        QuizItem(question: "「解除まで戻らない」が重要な理由として正しいのは？", options: ["第2波・第3波の方が高くなることがあるから", "道路が危険だから", "警察の許可が必要だから", "避難所の片付けがあるから"], correctAnswerIndex: 0, description: "正解は「第2波・第3波の方が高くなることがあるから」です。"),
        QuizItem(question: "津波警報が「随時更新」される根拠となる情報は？", options: ["気象庁職員の判断", "衛星画像の分析", "最新の観測データ（沖合津波計など）", "自治体からの報告"], correctAnswerIndex: 2, description: "正解は「最新の観測データ（沖合津波計など）」です。"),
        QuizItem(question: "避難先でもテレビ・ラジオを継続して確認すべき理由は？", options: ["娯楽のため", "津波警報が随時更新されるため最新情報を追うため", "避難所の案内が流れるから", "地震速報が出るから"], correctAnswerIndex: 1, description: "正解は「津波警報が随時更新されるため最新情報を追うため」です。"),
        QuizItem(question: "大津波警報の際に起こる被害として正しいのは？", options: ["小型船舶が転覆する", "木造家屋が全壊・流失する", "標高の低い場所で軽微な浸水", "堤防の一部が損傷する"], correctAnswerIndex: 1, description: "正解は「木造家屋が全壊・流失する」です。"),
        QuizItem(question: "津波警報の3種類として正しい組み合わせはどれか？", options: ["大津波警報・津波警報・津波注意報", "大・中・小津波警報", "特別・一般・注意津波警報", "緊急・一般・補助津波警報"], correctAnswerIndex: 0, description: "正解は「大津波警報・津波警報・津波注意報」です。"),
        QuizItem(question: "「安全サイドに立った予測」という意味で警報を受け取る心得は？", options: ["数値が低いから安心する", "最悪のケースと認識し躊躇なく避難する", "更新を待ってから動く", "前回の経験を参考にする"], correctAnswerIndex: 1, description: "正解は「最悪のケースと認識し躊躇なく避難する」です。"),
        QuizItem(question: "津波注意報でも海岸から離れるべき理由は？", options: ["津波が来るから", "建物が倒壊するから", "海の中では速い流れに巻き込まれる危険があるから", "浸水するから"], correctAnswerIndex: 2, description: "正解は「海の中では速い流れに巻き込まれる危険があるから」です。"),
        QuizItem(question: "防災アプリを事前に設定しておくべき主な理由は？", options: ["発災後は通信負荷が高く設定が困難なため", "発災後にダウンロードは楽だから", "普段は不要だから", "電池を節約できるから"], correctAnswerIndex: 0, description: "正解は「発災後は通信負荷が高く設定が困難なため」です。"),
        QuizItem(question: "防災アプリで通知設定と位置情報をオンにする目的は？", options: ["バッテリーを長持ちさせるため", "現在地に基づいた緊急情報を受け取れるようにするため", "地図が使えるようにするため", "通話を優先するため"], correctAnswerIndex: 1, description: "正解は「現在地に基づいた緊急情報を受け取れるようにするため」です。"),
        QuizItem(question: "発炎筒による津波警報で「黄色」が示すものは？", options: ["津波注意報", "大津波警報", "津波警報", "警報解除"], correctAnswerIndex: 0, description: "正解は「津波注意報」です。"),
        QuizItem(question: "沿岸部に住む人が「強い揺れ」でなくても即避難すべき理由は？", options: ["揺れが強くなる可能性があるから", "火災が発生するから", "弱い揺れでも長く続く場合は津波発生の可能性があるから", "地盤沈下が起きるから"], correctAnswerIndex: 2, description: "正解は「弱い揺れでも長く続く場合は津波発生の可能性があるから」です。"),
        QuizItem(question: "複数の情報収集手段を持つことが重要な理由は？", options: ["通信障害や停電など一手段が機能しない場合に備えるため", "1つのアプリが全てのデータを持つから", "情報が多い方が落ち着くから", "気象庁の情報だけでは不十分だから"], correctAnswerIndex: 0, description: "正解は「通信障害や停電など一手段が機能しない場合に備えるため」です。"),
        QuizItem(question: "津波警報解除の判断を自分でしてはいけない理由は？", options: ["面倒だから", "繰り返し来る津波を見逃して命を落とす危険があるから", "専門家しか判断できないから", "法律で禁止されているから"], correctAnswerIndex: 1, description: "正解は「繰り返し来る津波を見逃して命を落とす危険があるから」です。"),
        QuizItem(question: "津波の場合「遠くより高い場所へ」が優先される理由は？", options: ["遠い場所は渋滞するから", "津波は陸上でも速く、高さこそが命を守る要素だから", "近くの方が安全だから", "歩いて遠くに行く時間がないから"], correctAnswerIndex: 1, description: "正解は「津波は陸上でも速く、高さこそが命を守る要素だから」です。"),
        QuizItem(question: "Jアラートが通信衛星を使う理由は？", options: ["全国に瞬時かつ一斉に情報を伝達するため", "コストが安いから", "電話より確実だから", "停電時でも電波が届くから"], correctAnswerIndex: 0, description: "正解は「全国に瞬時かつ一斉に情報を伝達するため」です。"),
        QuizItem(question: "最初の津波警報の数値より実際の津波が高くなることがある理由は？", options: ["気象庁がわざと低く発表するから", "観測機器が壊れるから", "巨大地震では初期の算出精度に限界があるから", "津波が成長するから"], correctAnswerIndex: 2, description: "正解は「巨大地震では初期の算出精度に限界があるから」です。"),
        QuizItem(question: "「正確な情報の継続収集」が津波時に特に重要な理由は？", options: ["警報が更新され避難の継続・解除の判断が変わるから", "情報がないと退屈だから", "家族に連絡するため", "避難所を予約するため"], correctAnswerIndex: 0, description: "正解は「警報が更新され避難の継続・解除の判断が変わるから」です。"),
        QuizItem(question: "津波注意報の段階で「海から上がる」行動が正しい理由は？", options: ["津波注意報は過剰反応だから", "海中の速い流れで人が流される危険があるから", "船が来るから", "水が冷たいから"], correctAnswerIndex: 1, description: "正解は「海中の速い流れで人が流される危険があるから」です。"),
    ]
}

enum PreparationQC{
    // MARK: - 事前防災① 非常用持ち出しチェックリスト（35問）
    static let emergencyBagChecklist: [QuizItem] = [
        QuizItem(question: "非常用持ち出し袋の形として最も推奨されるのは？", options: ["トートバッグ", "リュック型", "ショルダーバッグ", "キャリーケース"], correctAnswerIndex: 2, description: "正解は「ショルダーバッグ」です。"),
        QuizItem(question: "成人の持ち出し袋の重さの目安は？", options: ["3kg程度", "5kg程度", "10kg程度", "20kg程度"], correctAnswerIndex: 3, description: "正解は「20kg程度」です。"),
        QuizItem(question: "女性の持ち出し袋の重さの目安は？", options: ["3kg程度", "6kg程度", "10kg程度", "15kg程度"], correctAnswerIndex: 0, description: "正解は「3kg程度」です。"),
        QuizItem(question: "持ち出し袋に水を入れる目的として正しいのは？", options: ["3日分を確保する", "つなぎとして最低限持つ", "7日分すべて入れる", "重量を増やす"], correctAnswerIndex: 2, description: "正解は「7日分すべて入れる」です。"),
        QuizItem(question: "懐中電灯よりヘッドライトが推奨される理由は？", options: ["明るいから", "両手が空いて作業できるから", "防水性が高いから", "軽いから"], correctAnswerIndex: 3, description: "正解は「軽いから」です。"),
        QuizItem(question: "携帯ラジオを持ち出す主な理由は？", options: ["娯楽として使うため", "スマホ不通時も情報を得られる", "充電が不要だから", "軽いから"], correctAnswerIndex: 0, description: "正解は「娯楽として使うため」です。"),
        QuizItem(question: "推奨されるモバイルバッテリーの容量は？", options: ["3,000mAh以上", "5,000mAh以上", "10,000mAh以上", "50,000mAh以上"], correctAnswerIndex: 1, description: "正解は「5,000mAh以上」です。"),
        QuizItem(question: "現金で特に小銭が必要な理由は？", options: ["両替が難しいから", "停電時に電子決済が使えない", "小銭が安全だから", "自販機専用だから"], correctAnswerIndex: 0, description: "正解は「両替が難しいから」です。"),
        QuizItem(question: "ホイッスルを持ち出す理由として正しいのは？", options: ["防犯のため", "声が出せない時に助けを呼ぶ", "スポーツのため", "遊ぶため"], correctAnswerIndex: 2, description: "正解は「スポーツのため」です。"),
        QuizItem(question: "アルミ保温シートの主な用途として正しいのは？", options: ["雨よけシェルター", "防寒・床の冷え対策", "傷口の保護", "荷物の保護"], correctAnswerIndex: 2, description: "正解は「傷口の保護」です。"),
        QuizItem(question: "軍手で推奨される素材はどれか？", options: ["薄手のゴム製", "綿100%や防刃タイプ", "薄手のナイロン製", "使い捨てビニール"], correctAnswerIndex: 1, description: "正解は「綿100%や防刃タイプ」です。"),
        QuizItem(question: "傘でなくレインウェアが推奨される理由は？", options: ["安いから", "傘は手がふさがり危険", "傘は重いから", "傘は折れやすい"], correctAnswerIndex: 2, description: "正解は「傘は重いから」です。"),
        QuizItem(question: "常備薬と一緒に用意すべきものは？", options: ["薬のパッケージ全部", "お薬手帳のコピー", "診察券のみ", "薬の領収書"], correctAnswerIndex: 3, description: "正解は「薬の領収書」です。"),
        QuizItem(question: "除菌シートを持ち出す主な目的は？", options: ["食器を洗うため", "水なしで手指の衛生を保つ", "傷口の消毒のみ", "床掃除のため"], correctAnswerIndex: 2, description: "正解は「傷口の消毒のみ」です。"),
        QuizItem(question: "身分証明書のコピーの正しい保管方法は？", options: ["そのまま袋に入れる", "防水の袋に入れる", "ラミネートする", "スマホのみに保存"], correctAnswerIndex: 3, description: "正解は「スマホのみに保存」です。"),
        QuizItem(question: "眼鏡・補聴器の予備を入れる理由は？", options: ["壊れた時の保険", "ないと避難後の生活に支障がでる", "避難所で交換できない", "保険適用のため"], correctAnswerIndex: 3, description: "正解は「保険適用のため」です。"),
        QuizItem(question: "ポリ袋が「多用途」と言われる理由は？", options: ["丈夫で何でも入るから", "ゴミ・止血・防水など多目的に使える", "安くて大量に入る", "軽くてかさばらない"], correctAnswerIndex: 2, description: "正解は「安くて大量に入る」です。"),
        QuizItem(question: "「油性マジック」が特に推奨される理由は？", options: ["細かい字が書けるから", "濡れても消えず伝言に役立つ", "消せるから", "子どもが使いやすい"], correctAnswerIndex: 0, description: "正解は「細かい字が書けるから」です。"),
        QuizItem(question: "携帯トイレの最低備蓄数の目安は？", options: ["1回分", "2回分", "3〜5回分", "10回分"], correctAnswerIndex: 0, description: "正解は「1回分」です。"),
        QuizItem(question: "非常食の選び方として正しいのはどれか？", options: ["加熱が必要な食品", "調理不要・高カロリーなもの", "生ものを冷蔵で", "賞味期限が短いもの"], correctAnswerIndex: 1, description: "正解は「調理不要・高カロリーなもの」です。"),
        QuizItem(question: "乳幼児がいる場合に追加すべき持ち出し品は？", options: ["大人用携帯トイレ", "粉ミルク・おむつ・おしり拭き", "ペットフード", "入れ歯洗浄剤"], correctAnswerIndex: 0, description: "正解は「大人用携帯トイレ」です。"),
        QuizItem(question: "高齢者がいる場合に追加すべき持ち出し品は？", options: ["粉ミルクと哺乳瓶", "入れ歯・介護ケア用品", "ペットフードとリード", "紙おむつ"], correctAnswerIndex: 3, description: "正解は「紙おむつ」です。"),
        QuizItem(question: "ペットがいる場合に追加すべき持ち出し品は？", options: ["粉ミルクと哺乳瓶", "首輪・フード・キャリーケース", "入れ歯洗浄剤", "補聴器の予備"], correctAnswerIndex: 2, description: "正解は「入れ歯洗浄剤」です。"),
        QuizItem(question: "予備電池を選ぶ際の最も賢明な基準は？", options: ["単4で統一する", "単3電池で使える機器を優先", "充電式のみにする", "単1で統一する"], correctAnswerIndex: 0, description: "正解は「単4で統一する」です。"),
        QuizItem(question: "持ち出し袋を点検する頻度の目安は？", options: ["毎月1回", "半年に1回程度", "1年に1回", "3年に1回"], correctAnswerIndex: 2, description: "正解は「1年に1回」です。"),
        QuizItem(question: "持ち出し袋の点検で確認すべき内容は？", options: ["袋の重さだけ", "賞味期限・電池残量・季節の衣類", "袋のデザイン", "家族の名前"], correctAnswerIndex: 2, description: "正解は「袋のデザイン」です。"),
        QuizItem(question: "リュックに詰める際の正しい重量バランスは？", options: ["重いものを下に", "重いものを上・軽いものを下", "左右均等に詰める", "取り出しやすいものを上に"], correctAnswerIndex: 3, description: "正解は「取り出しやすいものを上に」です。"),
        QuizItem(question: "ライターを持ち出す目的として正しいのは？", options: ["調理のため", "いざという時の火種として", "消毒のため", "荷物を燃やすため"], correctAnswerIndex: 0, description: "正解は「調理のため」です。"),
        QuizItem(question: "救急セットに入れる基本的なものはどれか？", options: ["注射器と点滴セット", "絆創膏・消毒液・包帯", "手術用器具", "体温計だけ"], correctAnswerIndex: 2, description: "正解は「手術用器具」です。"),
        QuizItem(question: "筆記用具を持ち出す目的として正しいのは？", options: ["読書のため", "伝言や避難所での情報収集", "勉強のため", "子どもの遊び用"], correctAnswerIndex: 3, description: "正解は「子どもの遊び用」です。"),
        QuizItem(question: "20,000mAhのバッテリーでスマホを何回フル充電できるか？", options: ["約1〜2回", "約3〜4回", "約10回", "約20回"], correctAnswerIndex: 0, description: "正解は「約1〜2回」です。"),
        QuizItem(question: "マスクを多めに用意する目的として正しいのは？", options: ["顔を隠すため", "粉塵対策・感染症予防", "防寒のため", "匂い対策のため"], correctAnswerIndex: 1, description: "正解は「粉塵対策・感染症予防」です。"),
        QuizItem(question: "「一度作って終わり」ではない理由として正しいのは？", options: ["法律で義務付けられている", "食品期限や電池が劣化するから", "毎年新製品に替える", "自治体に提出するから"], correctAnswerIndex: 0, description: "正解は「法律で義務付けられている」です。"),
        QuizItem(question: "季節ごとの点検で特に確認すべきことは？", options: ["袋の耐久性", "季節に合った衣類の入れ替え", "袋のデザイン", "持ち手の長さ"], correctAnswerIndex: 2, description: "正解は「袋のデザイン」です。"),
        QuizItem(question: "身分証明書コピーに含めるべき内容は？", options: ["パスポート番号のみ", "免許証・保険証・通帳番号", "家族の誕生日", "会社の名刺"], correctAnswerIndex: 2, description: "正解は「家族の誕生日」です。"),
    ]

    // MARK: - 事前防災② 日常備蓄（ローリングストック）（35問）
    static let dailyStockpileQuiz: [QuizItem] = [
        QuizItem(question: "ローリングストックの「ローリング」の意味は？", options: ["備蓄品を転がして収納", "使った分を買い足し量を維持", "月ごとに入れ替える", "防災倉庫に積む"], correctAnswerIndex: 1, description: "正解は「使った分を買い足し量を維持」です。"),
        QuizItem(question: "ローリングストックの最大のメリットはどれか？", options: ["大量購入で安くなる", "普段の買い物の延長でできる", "保管場所が不要", "期限管理が不要"], correctAnswerIndex: 2, description: "正解は「保管場所が不要」です。"),
        QuizItem(question: "備蓄量の最低目安として正しいのは？", options: ["家族の人数×1日分", "家族の人数×3日分", "家族の人数×1カ月分", "1家族10kgのみ"], correctAnswerIndex: 3, description: "正解は「1家族10kgのみ」です。"),
        QuizItem(question: "備蓄する食品を選ぶ基準として正しいのは？", options: ["一番安いもの", "普段食べ慣れているもの", "珍しい食品", "賞味期限が最長のもの"], correctAnswerIndex: 2, description: "正解は「珍しい食品」です。"),
        QuizItem(question: "「手前出し・奥補充」が意味することは？", options: ["新しいものを手前に置く", "古いものを手前・新しいものを奥", "重いものを手前に置く", "頻繁に使うものを手前"], correctAnswerIndex: 3, description: "正解は「頻繁に使うものを手前」です。"),
        QuizItem(question: "備蓄品を「分散収納」する目的として正しいのは？", options: ["収納スペースの節約", "扉が開かない時のリスクに備える", "取り出しやすくするため", "期限管理をしやすく"], correctAnswerIndex: 3, description: "正解は「期限管理をしやすく」です。"),
        QuizItem(question: "分散収納で「玄関」に置くものとして正しいのは？", options: ["水・食料のメインストック", "避難時すぐ掴める持ち出し袋", "懐中電灯や常備薬", "全ての備蓄品"], correctAnswerIndex: 2, description: "正解は「懐中電灯や常備薬」です。"),
        QuizItem(question: "分散収納で「寝室・枕元」に置くものとして正しいのは？", options: ["全ての食料", "懐中電灯・履物・常備薬・スマホ", "水のメインストック", "非常食のみ"], correctAnswerIndex: 0, description: "正解は「全ての食料」です。"),
        QuizItem(question: "備蓄品の重量配置として正しいのはどれか？", options: ["軽いものを下段", "重いものを下段・軽いものを上段", "頻繁に使うものを下段", "大きいものを下段"], correctAnswerIndex: 0, description: "正解は「軽いものを下段」です。"),
        QuizItem(question: "備蓄の「見える化」として効果的な方法はどれか？", options: ["全部同じ箱に入れる", "透明ボックスに賞味期限ラベルを貼る", "使う時に確認する", "写真だけ撮る"], correctAnswerIndex: 1, description: "正解は「透明ボックスに賞味期限ラベルを貼る」です。"),
        QuizItem(question: "段ボール箱で管理する時の「見える化」方法は？", options: ["箱に日付だけ書く", "品目と賞味期限を側面にリスト貼付", "色を塗り分ける", "毎月中身を確認"], correctAnswerIndex: 0, description: "正解は「箱に日付だけ書く」です。"),
        QuizItem(question: "ローリングストックの見直し頻度の目安は？", options: ["毎週", "毎月", "3カ月に1回程度", "1年に1回"], correctAnswerIndex: 3, description: "正解は「1年に1回」です。"),
        QuizItem(question: "飲料水の備蓄で1人1日の目安は？", options: ["0.5リットル", "1リットル", "3リットル", "5リットル"], correctAnswerIndex: 2, description: "正解は「3リットル」です。"),
        QuizItem(question: "1人1週間分の飲料水は何リットルか？", options: ["7リットル", "14リットル", "21リットル", "35リットル"], correctAnswerIndex: 0, description: "正解は「7リットル」です。"),
        QuizItem(question: "非常用トイレの1人1日の基準回数は？", options: ["1回分", "3回分", "5回分", "10回分"], correctAnswerIndex: 2, description: "正解は「5回分」です。"),
        QuizItem(question: "4人家族の1週間分のトイレ必要数は？", options: ["約20回分", "約70回分", "約140回分", "約200回分"], correctAnswerIndex: 2, description: "正解は「約140回分」です。"),
        QuizItem(question: "トイレを算出量より2〜3割上乗せする理由は？", options: ["法律で決められている", "不安や寒さで回数が増えるから", "多いほどよいから", "他の人に分けるため"], correctAnswerIndex: 3, description: "正解は「他の人に分けるため」です。"),
        QuizItem(question: "4人家族の1週間分のカセットボンベの目安は？", options: ["約4本", "約12本", "約24本", "約48本"], correctAnswerIndex: 0, description: "正解は「約4本」です。"),
        QuizItem(question: "トイレットペーパーの1人3日分の目安は？", options: ["0.5ロール", "1ロール", "3ロール", "5ロール"], correctAnswerIndex: 2, description: "正解は「3ロール」です。"),
        QuizItem(question: "ペットの食料で特に重要なことは？", options: ["支援物資を信頼する", "慣れたフードを1カ月分備蓄", "人間用で代用できる", "1週間分で十分"], correctAnswerIndex: 3, description: "正解は「1週間分で十分」です。"),
        QuizItem(question: "ペットの食料を複数種類備える理由は？", options: ["飽きないように", "物資が変わっても対応できるため", "栄養バランスのため", "コスト削減のため"], correctAnswerIndex: 0, description: "正解は「飽きないように」です。"),
        QuizItem(question: "期限切れの備蓄水の活用法として正しいのは？", options: ["飲用として使える", "トイレ・掃除・水やりに活用する", "そのまま捨てる", "消毒液を混ぜれば飲める"], correctAnswerIndex: 1, description: "正解は「トイレ・掃除・水やりに活用する」です。"),
        QuizItem(question: "備蓄を自然に消費するルールの例として正しいのは？", options: ["月1回まとめて確認", "週末の料理に備蓄水を使う", "毎月まとめて消費", "期限1カ月前に一斉消費"], correctAnswerIndex: 0, description: "正解は「月1回まとめて確認」です。"),
        QuizItem(question: "「買い物リストの更新」が重要な理由は？", options: ["食費を管理するため", "消費した分を補充し量を保つ", "栄養バランスのため", "セールを把握するため"], correctAnswerIndex: 2, description: "正解は「栄養バランスのため」です。"),
        QuizItem(question: "オール電化の家庭でボンベを多めに備蓄する理由は？", options: ["電気代が高いから", "停電時に調理が全てできなくなる", "ガスコンロがないから", "法律で義務付け"], correctAnswerIndex: 2, description: "正解は「ガスコンロがないから」です。"),
        QuizItem(question: "「普段食べ慣れているもの」にする心理的なメリットは？", options: ["安くなるから", "避難時のストレス緩和になる", "長持ちするから", "子どもが喜ぶから"], correctAnswerIndex: 1, description: "正解は「避難時のストレス緩和になる」です。"),
        QuizItem(question: "「備蓄は特別な準備ではない」とされる理由は？", options: ["自治体が補助するから", "普段の買い物の延長でできる", "お金がかからないから", "短時間でできる"], correctAnswerIndex: 2, description: "正解は「お金がかからないから」です。"),
        QuizItem(question: "重い備蓄品を下段に置く目的はどれか？", options: ["取り出しやすいから", "重心を低くし家具転倒防止にもなる", "スペースが広いから", "子どもが取れないよう"], correctAnswerIndex: 3, description: "正解は「子どもが取れないよう」です。"),
        QuizItem(question: "備蓄の目標が「最低3日分・推奨1週間分」の根拠は？", options: ["法律で定められている", "公助が届くまで最低3日かかる", "食料の賞味期限が3日", "避難所生活が3日で終わる"], correctAnswerIndex: 2, description: "正解は「食料の賞味期限が3日」です。"),
        QuizItem(question: "「味見を兼ねる」ことの目的はどれか？", options: ["節約のため", "家族の好みを把握しストレスを減らす", "食欲を増進する", "栄養管理のため"], correctAnswerIndex: 3, description: "正解は「栄養管理のため」です。"),
        QuizItem(question: "ローリングストック導入の最初のステップは？", options: ["すぐ大量に購入", "量と内容（何を何日分）を決める", "保管場所を作る", "家族に宣言する"], correctAnswerIndex: 3, description: "正解は「家族に宣言する」です。"),
        QuizItem(question: "缶詰パンが備蓄に推奨される理由は？", options: ["安いから", "普段使いもしやすく長期保存も可能", "軽くてかさばらない", "子どもが好きだから"], correctAnswerIndex: 2, description: "正解は「軽くてかさばらない」です。"),
        QuizItem(question: "分散収納に向かない場所はどれか？", options: ["キッチン・パントリー", "車のトランク（長期保管）", "玄関", "リビング"], correctAnswerIndex: 0, description: "正解は「キッチン・パントリー」です。"),
        QuizItem(question: "「消費した分をすぐ補充する」が重要な理由は？", options: ["賞味期限を延ばすため", "常に一定量の備蓄を維持するため", "買い物習慣のため", "在庫管理のため"], correctAnswerIndex: 0, description: "正解は「賞味期限を延ばすため」です。"),
        QuizItem(question: "備蓄食品として「缶詰」が適している理由は？", options: ["安いから", "長期保存可能で調理不要なものが多い", "軽くてかさばらない", "子どもが好きだから"], correctAnswerIndex: 1, description: "正解は「長期保存可能で調理不要なものが多い」です。"),
    ]

    // MARK: - 事前防災③ 自宅の備え（家具・家電の固定）（35問）
    static let homeSafetyPreparation: [QuizItem] = [
        QuizItem(question: "地震で家具転倒による負傷が占める割合はどのくらいか？", options: ["約5〜10%", "約15〜20%", "約30〜50%", "約70〜80%"], correctAnswerIndex: 0, description: "正解は「約5〜10%」です。"),
        QuizItem(question: "家具固定で最も効果的な方法はどれか？", options: ["突っ張り棒のみ", "耐震ジェルのみ", "L字金具で壁の柱に固定", "壁に密着させるだけ"], correctAnswerIndex: 3, description: "正解は「壁に密着させるだけ」です。"),
        QuizItem(question: "L字金具を取り付ける正しい場所はどこか？", options: ["石膏ボードのみの部分", "壁の柱・間柱などの下地がある場所", "天井に近い部分", "家具の下部"], correctAnswerIndex: 2, description: "正解は「天井に近い部分」です。"),
        QuizItem(question: "賃貸で最も効果的な「合わせ技」はどれか？", options: ["突っ張り棒のみ", "突っ張り棒＋耐震ジェルの組み合わせ", "耐震ジェルのみ", "ストッパーのみ"], correctAnswerIndex: 0, description: "正解は「突っ張り棒のみ」です。"),
        QuizItem(question: "「合わせ技」がL字金具と同等の効果を出せる理由は？", options: ["同じ素材だから", "上下で異なる器具を組み合わせるから", "接着力が同じだから", "設計が同じだから"], correctAnswerIndex: 2, description: "正解は「接着力が同じだから」です。"),
        QuizItem(question: "寝室に家具を置く場合の正しい配置は？", options: ["窓の近くに置く", "布団を直撃しない向きに置く", "壁から離して置く", "ドアの真横に置く"], correctAnswerIndex: 2, description: "正解は「壁から離して置く」です。"),
        QuizItem(question: "寝室に家具をできるだけ置かない理由は？", options: ["部屋が狭くなるから", "就寝中は対応が遅れるため", "家具が汚れるから", "移動が大変だから"], correctAnswerIndex: 3, description: "正解は「移動が大変だから」です。"),
        QuizItem(question: "廊下・出入口に背の高い家具を置かない理由は？", options: ["通行の邪魔になるから", "倒れて避難を妨げる可能性があるから", "見た目が悪いから", "湿気がたまるから"], correctAnswerIndex: 0, description: "正解は「通行の邪魔になるから」です。"),
        QuizItem(question: "窓際に重量物を置いてはいけない理由は？", options: ["日光で傷むから", "倒れて窓ガラスを割り落下するから", "窓を開けにくくなる", "日当たりが悪くなる"], correctAnswerIndex: 2, description: "正解は「窓を開けにくくなる」です。"),
        QuizItem(question: "「安全エリア」を家の中に作る目的は？", options: ["防犯のため", "揺れが収まるまで身を守る空間のため", "収納スペースのため", "避難訓練の場所のため"], correctAnswerIndex: 3, description: "正解は「避難訓練の場所のため」です。"),
        QuizItem(question: "安全エリアに用意しておくものとして正しいのは？", options: ["非常食と水", "厚手の手袋と底の厚い履物", "消火器と救急箱", "ラジオと懐中電灯"], correctAnswerIndex: 0, description: "正解は「非常食と水」です。"),
        QuizItem(question: "安全エリアの候補場所として正しいのはどれか？", options: ["リビングの中央", "廊下・共用廊下・エレベーターホール", "バルコニー", "キッチン"], correctAnswerIndex: 1, description: "正解は「廊下・共用廊下・エレベーターホール」です。"),
        QuizItem(question: "テレビの耐震対策として最も確実な方法は？", options: ["テレビだけを固定する", "テレビ台ともに壁に固定する", "テレビ台の下に耐震ジェル", "低い位置に置くだけ"], correctAnswerIndex: 0, description: "正解は「テレビだけを固定する」です。"),
        QuizItem(question: "冷蔵庫の耐震固定で推奨される方法は？", options: ["前にストッパーを置く", "背面上部のベルトを壁と連結", "下に耐震ジェルを貼る", "コーナーに押し込む"], correctAnswerIndex: 2, description: "正解は「下に耐震ジェルを貼る」です。"),
        QuizItem(question: "つり下げ照明器具の耐震対策として正しいのは？", options: ["そのままでよい", "ワイヤーで天井と複数箇所固定する", "テープで壁に固定する", "LED電球に交換のみ"], correctAnswerIndex: 2, description: "正解は「テープで壁に固定する」です。"),
        QuizItem(question: "収納の「低重心の原則」として正しいのは？", options: ["軽いものを下段に", "重いものを下段・軽いものを上段に", "頻繁に使うものを下段", "大きいものを下段"], correctAnswerIndex: 1, description: "正解は「重いものを下段・軽いものを上段に」です。"),
        QuizItem(question: "「耐震ラッチ」の役割として正しいのは？", options: ["棚が倒れないようにする", "揺れを感知し扉を自動ロックする", "ガラスの飛散を防ぐ", "棚の重心を低くする"], correctAnswerIndex: 2, description: "正解は「ガラスの飛散を防ぐ」です。"),
        QuizItem(question: "食器棚のガラス面に飛散防止フィルムを貼る理由は？", options: ["汚れないようにするため", "破片を踏んでケガしないため", "見えないようにするため", "紫外線を遮断するため"], correctAnswerIndex: 3, description: "正解は「紫外線を遮断するため」です。"),
        QuizItem(question: "棚板に「滑り止めシート」を敷く目的は？", options: ["棚板の傷を防ぐ", "落下時の散乱を防ぐため", "掃除をしやすくする", "収納量を増やす"], correctAnswerIndex: 2, description: "正解は「掃除をしやすくする」です。"),
        QuizItem(question: "突っ張り棒を単体で使う時の弱点は？", options: ["取り付けが難しい", "強い揺れで外れる場合がある", "壁を傷める", "全く効果がない"], correctAnswerIndex: 3, description: "正解は「全く効果がない」です。"),
        QuizItem(question: "「突っ張り棒＋耐震ジェル」が効果的な理由は？", options: ["安価だから", "上下を別の器具で固定し多方向に対応", "同じ効果があるから", "見た目がきれいだから"], correctAnswerIndex: 3, description: "正解は「見た目がきれいだから」です。"),
        QuizItem(question: "家具固定で最優先の場所はどこか？", options: ["物置", "寝室と避難経路（廊下・出入口）", "庭", "玄関の外"], correctAnswerIndex: 2, description: "正解は「庭」です。"),
        QuizItem(question: "「配置の見直し」だけで安全性が向上する理由は？", options: ["家具が軽くなるから", "倒れても下敷きにならない位置にできるから", "家具が見えにくくなるから", "家具が使いやすくなるから"], correctAnswerIndex: 0, description: "正解は「家具が軽くなるから」です。"),
        QuizItem(question: "「一度対策すれば長く効果が持続する」理由は？", options: ["毎年交換するものがない", "固定器具は適切に付ければ持続するから", "家具が古くならないから", "法律で保証されているから"], correctAnswerIndex: 0, description: "正解は「毎年交換するものがない」です。"),
        QuizItem(question: "テレビ台自体も壁に固定する理由はどれか？", options: ["テレビ台が高価だから", "テレビ台ごと倒れる危険があるから", "見た目がよくなるから", "設置業者の指示"], correctAnswerIndex: 1, description: "正解は「テレビ台ごと倒れる危険があるから」です。"),
        QuizItem(question: "重量物が下段にあると転倒防止に有効な理由は？", options: ["上の物が軽くなるから", "重心が低くなり揺れに安定するから", "収納量が増えるから", "取り出しやすいから"], correctAnswerIndex: 0, description: "正解は「上の物が軽くなるから」です。"),
        QuizItem(question: "「家具は必ず倒れるもの」という前提が重要な理由は？", options: ["家具メーカーの説明書にある", "甘い想定を排除し確実な対策を促す", "法律で定義されている", "昔からの教訓だから"], correctAnswerIndex: 3, description: "正解は「昔からの教訓だから」です。"),
        QuizItem(question: "「引き出し式の家具」を出入口付近に置かない理由は？", options: ["見た目が悪いから", "揺れで引き出しが飛び出し通路を塞ぐ", "引き出しが壊れるから", "湿気がたまるから"], correctAnswerIndex: 2, description: "正解は「引き出しが壊れるから」です。"),
        QuizItem(question: "冷蔵庫固定で「背面上部にベルトを通す」理由は？", options: ["見た目がよいから", "上部を固定することで転倒を防ぐから", "下部は固定しやすいから", "設計上そこしかない"], correctAnswerIndex: 0, description: "正解は「見た目がよいから」です。"),
        QuizItem(question: "安全エリアに「底の厚い履物」を置く理由は？", options: ["外出時に使うため", "ガラス片や散乱物でケガしないため", "運動のため", "避難所で使うため"], correctAnswerIndex: 2, description: "正解は「運動のため」です。"),
        QuizItem(question: "突っ張り棒＋ストッパー式の組み合わせの効果はどれか？", options: ["床の傷を防ぐ", "上下から家具を固定し転倒を防ぐ", "家具を高くする", "接触面を増やす"], correctAnswerIndex: 2, description: "正解は「家具を高くする」です。"),
        QuizItem(question: "食器棚の飛び出し防止に「耐震ラッチ＋滑り止めシート」を使う理由は？", options: ["価格が安いから", "扉開きと内容物の散乱を同時に防ぐから", "見た目がよいから", "掃除がしやすいから"], correctAnswerIndex: 3, description: "正解は「掃除がしやすいから」です。"),
        QuizItem(question: "「出入口・避難経路を塞がない」配置の重要性は？", options: ["通行しやすいから", "地震後すぐに安全に脱出できるようにするため", "見た目がよいから", "消防法で定められているから"], correctAnswerIndex: 0, description: "正解は「通行しやすいから」です。"),
        QuizItem(question: "窓際に大型家具を置いてはいけないチェックリストの項目に含まれる理由は？", options: ["日光で傷むから", "ガラスを割り外へ落下する危険があるから", "窓を開けにくいから", "結露がつくから"], correctAnswerIndex: 2, description: "正解は「窓を開けにくいから」です。"),
        QuizItem(question: "「突っ張り棒を使う場合マットやストッパーを併用する」理由は？", options: ["コストが安くなるから", "単体では強い揺れに耐えられない場合があるから", "見た目がよくなるから", "法律で義務付けられているから"], correctAnswerIndex: 3, description: "正解は「法律で義務付けられているから」です。"),
    ]

    // MARK: - 事前防災④ 情報収集・連絡手段（35問）
    static let infoAndCommunicationQuiz: [QuizItem] = [
        QuizItem(question: "防災アプリを発災後にDLしてはいけない理由は？", options: ["料金が高くなるから", "通信負荷が高く困難だから", "アプリが古いから", "電池を消耗するから"], correctAnswerIndex: 0, description: "正解は「料金が高くなるから」です。"),
        QuizItem(question: "防災アプリで事前に設定すべきことは？", options: ["通知をオフにする", "通知・位置情報をオンにする", "Wi-Fiのみに設定", "自動更新をオフ"], correctAnswerIndex: 1, description: "正解は「通知・位置情報をオンにする」です。"),
        QuizItem(question: "「全国避難所ガイド」の特徴として正しいのは？", options: ["地震速報のみ", "近い避難所を検索しルート案内する", "気象警報のみ", "備蓄品管理のみ"], correctAnswerIndex: 0, description: "正解は「地震速報のみ」です。"),
        QuizItem(question: "停電時にNHK防災アプリが特に有効な理由は？", options: ["電池が不要だから", "テレビが見られない時も放送を視聴できる", "地図機能があるから", "無料だから"], correctAnswerIndex: 2, description: "正解は「地図機能があるから」です。"),
        QuizItem(question: "自治体の公式防災アプリが特に役立つ情報はどれか？", options: ["全国の天気予報", "地域特有の避難指示・避難所情報", "株価情報", "交通渋滞情報"], correctAnswerIndex: 2, description: "正解は「株価情報」です。"),
        QuizItem(question: "キキクルをブックマークしておく目的は？", options: ["デザインがよいから", "土砂・浸水・洪水リスクをリアルタイムで確認", "気温情報を見るため", "観光情報のため"], correctAnswerIndex: 1, description: "正解は「土砂・浸水・洪水リスクをリアルタイムで確認」です。"),
        QuizItem(question: "「災害用伝言板（Web171）」の特徴として正しいのは？", options: ["NTT契約者のみ使える", "どの通信会社からでも利用可能", "音声のみで文字不可", "有料サービス"], correctAnswerIndex: 2, description: "正解は「音声のみで文字不可」です。"),
        QuizItem(question: "通信が使えない時に最も確実な情報収集手段は？", options: ["SNSのみ", "乾電池式ラジオ", "ポータブルテレビ", "衛星電話"], correctAnswerIndex: 3, description: "正解は「衛星電話」です。"),
        QuizItem(question: "乾電池式ラジオが災害時に確実な理由は？", options: ["画面が大きいから", "電池さえあれば通信障害・停電でも使える", "Wi-Fiで使えるから", "映像が見られるから"], correctAnswerIndex: 2, description: "正解は「Wi-Fiで使えるから」です。"),
        QuizItem(question: "緊急速報メールの特徴として正しいのは？", options: ["登録した人だけに届く", "登録不要で対象地域に一斉配信される", "Wi-Fiがあれば届く", "アプリの通知として届く"], correctAnswerIndex: 3, description: "正解は「アプリの通知として届く」です。"),
        QuizItem(question: "災害用伝言ダイヤルでメッセージを送る番号は？", options: ["171＋2＋電話番号", "171＋1＋電話番号", "110＋1＋電話番号", "119＋1＋電話番号"], correctAnswerIndex: 3, description: "正解は「119＋1＋電話番号」です。"),
        QuizItem(question: "災害用伝言ダイヤルでメッセージを受け取る番号は？", options: ["171＋1＋電話番号", "171＋2＋電話番号", "110＋2＋電話番号", "119＋2＋電話番号"], correctAnswerIndex: 2, description: "正解は「110＋2＋電話番号」です。"),
        QuizItem(question: "伝言ダイヤルの1伝言の時間制限は？", options: ["10秒以内", "30秒以内", "1分以内", "3分以内"], correctAnswerIndex: 0, description: "正解は「10秒以内」です。"),
        QuizItem(question: "伝言ダイヤル録音で伝えるべき内容はどれか？", options: ["天気と気温", "安否・今いる場所・待ち合わせ場所と時間", "家の鍵の場所", "食料の残量"], correctAnswerIndex: 0, description: "正解は「天気と気温」です。"),
        QuizItem(question: "SNSで防災情報を入手する際の注意点は？", options: ["常に正確な情報", "誤情報も含まれ選別が必要", "フォロワーが多いと信頼できる", "リツイートは確認済み"], correctAnswerIndex: 1, description: "正解は「誤情報も含まれ選別が必要」です。"),
        QuizItem(question: "LINEの安否確認機能の説明として正しいのは？", options: ["位置情報を自動送信する", "ボタンから「無事」をワンタップで報告できる", "有料サービス", "電話が不通時のみ使える"], correctAnswerIndex: 0, description: "正解は「位置情報を自動送信する」です。"),
        QuizItem(question: "防災行政無線・広報車の役割として正しいのは？", options: ["全国に一斉放送する", "屋外スピーカー・車両で地域の避難指示を伝える", "個人の携帯に届く", "テレビで放送する"], correctAnswerIndex: 3, description: "正解は「テレビで放送する」です。"),
        QuizItem(question: "「子供の急病時」の緊急電話番号はどれか？", options: ["#7119", "#8000", "#9910", "#110"], correctAnswerIndex: 2, description: "正解は「#9910」です。"),
        QuizItem(question: "「救急車を呼ぶか迷った時」の電話番号はどれか？", options: ["#8000", "#7119", "#9910", "#119"], correctAnswerIndex: 0, description: "正解は「#8000」です。"),
        QuizItem(question: "「道路での落下物発見時」の電話番号はどれか？", options: ["#8000", "#7119", "#9910", "#119"], correctAnswerIndex: 2, description: "正解は「#9910」です。"),
        QuizItem(question: "モバイルバッテリーを防災アプリとセットで備える理由は？", options: ["充電が早いから", "情報収集はスマホの電池を消耗するから", "軽くてかさばらないから", "安いから"], correctAnswerIndex: 2, description: "正解は「軽くてかさばらないから」です。"),
        QuizItem(question: "「クロスゼロ」アプリの主な特徴として正しいのは？", options: ["地震速報のみ対応", "備蓄管理・ハザードマップ・安否確認をワンストップで行える", "避難所検索のみ", "気象警報のみ"], correctAnswerIndex: 3, description: "正解は「気象警報のみ」です。"),
        QuizItem(question: "「ococd(ココダヨ)」アプリの主な機能として正しいのは？", options: ["気象警報の受信", "家族の位置情報を自動共有し安否確認できる", "備蓄品管理のみ", "ハザードマップの閲覧のみ"], correctAnswerIndex: 0, description: "正解は「気象警報の受信」です。"),
        QuizItem(question: "自治体の防災ポータルサイトで特に役立つ情報は？", options: ["全国の気象情報", "避難所の混雑状況や給水所の場所", "株価情報", "観光情報"], correctAnswerIndex: 2, description: "正解は「株価情報」です。"),
        QuizItem(question: "「東京備蓄ナビ」の特徴として正しいのは？", options: ["東京の観光案内サイト", "質問に答えると家庭に合った備蓄リストを作れる", "ハザードマップサイト", "避難所検索サイト"], correctAnswerIndex: 3, description: "正解は「避難所検索サイト」です。"),
        QuizItem(question: "複数の情報収集手段を確保すべき理由は？", options: ["一つの情報を信じてはいけない", "通信障害で一部の手段が使えない可能性があるから", "情報の矛盾を見つけるため", "自治体ごとに異なる情報が出るから"], correctAnswerIndex: 0, description: "正解は「一つの情報を信じてはいけない」です。"),
        QuizItem(question: "気象庁公式サイトで確認できる防災情報はどれか？", options: ["株価と経済情報", "緊急地震速報・津波警報の詳細・推計震度分布図", "交通渋滞情報", "観光情報"], correctAnswerIndex: 1, description: "正解は「緊急地震速報・津波警報の詳細・推計震度分布図」です。"),
        QuizItem(question: "緊急速報メールを事前にオンにしておく理由は？", options: ["データ通信を節約するため", "警戒レベルや緊急情報を見逃さずに受け取るため", "電池の節約のため", "SNSと連携するため"], correctAnswerIndex: 0, description: "正解は「データ通信を節約するため」です。"),
        QuizItem(question: "伝言ダイヤル（171）を公衆電話から使う意味は？", options: ["無料だから", "携帯の通信が混雑しても公衆電話は繋がりやすいから", "音質がよいから", "スマホより使いやすいから"], correctAnswerIndex: 2, description: "正解は「音質がよいから」です。"),
        QuizItem(question: "「防災速報（Yahoo!）」の主な機能として正しいのは？", options: ["株価情報を配信", "地震速報・津波警報・気象警報をプッシュ通知で受け取れる", "避難所の混雑情報のみ", "備蓄管理のみ"], correctAnswerIndex: 2, description: "正解は「避難所の混雑情報のみ」です。"),
        QuizItem(question: "「緊急時に使う電話番号リストを携帯する」理由は？", options: ["カッコいいから", "スマホが使えない時も番号を確認できるから", "法律で定められているから", "家族に見せるため"], correctAnswerIndex: 1, description: "正解は「スマホが使えない時も番号を確認できるから」です。"),
        QuizItem(question: "「位置情報の許可をオンにする」設定が重要な理由は？", options: ["バッテリーが長持ちするから", "現在地に基づいた緊急情報を受け取れるから", "アプリの動作が速くなるから", "地図が見やすくなるから"], correctAnswerIndex: 2, description: "正解は「アプリの動作が速くなるから」です。"),
        QuizItem(question: "オフライン対応の避難所ガイドが特に有効な理由は？", options: ["動作が速いから", "通信が不安定な被災時でも避難所を検索できるから", "デザインがよいから", "無料だから"], correctAnswerIndex: 3, description: "正解は「無料だから」です。"),
        QuizItem(question: "防災アプリの「プッシュ通知」設定が重要な理由は？", options: ["電池が長持ちするから", "アプリを起動しなくても緊急情報を受け取れるから", "通信量が減るから", "アプリが自動更新されるから"], correctAnswerIndex: 2, description: "正解は「通信量が減るから」です。"),
        QuizItem(question: "「緊急速報メール」と「自治体防災アプリ」を併用する理由は？", options: ["どちらか一方があれば十分だから", "緊急速報メールは広域・アプリは地域特有の詳細情報を補完するから", "コストを抑えるため", "見た目が異なるため"], correctAnswerIndex: 3, description: "正解は「見た目が異なるため」です。"),
    ]
}

enum MedicalQC{
    // MARK: - 応急処置・救助① 心肺蘇生法（35問）
    static let firstAidCPRQuiz: [QuizItem] = [
        QuizItem(question: "倒れている人を発見した際、最初にすべきことは？", options: ["すぐに胸骨圧迫を始める", "周囲の安全を確認してから近づく", "AEDを取りに走る", "すぐに人工呼吸を行う"], correctAnswerIndex: 2, description: "正解は「AEDを取りに走る」です。"),
        QuizItem(question: "意識確認の正しい方法はどれか？", options: ["足を叩いて呼びかける", "肩を叩きながら耳元で大声で呼びかける", "水をかけて刺激する", "鼻に触れて確認する"], correctAnswerIndex: 3, description: "正解は「鼻に触れて確認する」です。"),
        QuizItem(question: "判断に迷う場合や反応がない場合の正しい考え方は？", options: ["様子を見てから判断する", "「心停止」の可能性を考えて行動する", "専門家が来るまで待つ", "反応があると判断する"], correctAnswerIndex: 0, description: "正解は「様子を見てから判断する」です。"),
        QuizItem(question: "心停止直後に見られる「けいれん」への正しい対応は？", options: ["反応があると判断して処置を止める", "反応ではないため心停止として行動する", "安静にさせて様子を見る", "揺さぶって意識を確認する"], correctAnswerIndex: 2, description: "正解は「安静にさせて様子を見る」です。"),
        QuizItem(question: "協力者がいる時の119番通報の正しい指示方法は？", options: ["「誰か通報してください」と叫ぶ", "「あなた、119番通報をお願いします」と具体的に指名する", "自分で通報しながら処置を続ける", "通報より処置を優先する"], correctAnswerIndex: 3, description: "正解は「通報より処置を優先する」です。"),
        QuizItem(question: "呼吸確認で観察する部位と時間として正しいのは？", options: ["顔色を30秒以内で観察", "胸と腹部の動きを10秒以内で観察", "手首の脈を10秒以内で観察", "鼻の下を5秒確認する"], correctAnswerIndex: 0, description: "正解は「顔色を30秒以内で観察」です。"),
        QuizItem(question: "「死戦期呼吸」の説明として正しいのは？", options: ["通常の浅い呼吸", "心停止直後のしゃくりあげるような途切れ途切れの呼吸", "深くゆっくりした呼吸", "規則正しい呼吸"], correctAnswerIndex: 1, description: "正解は「心停止直後のしゃくりあげるような途切れ途切れの呼吸」です。"),
        QuizItem(question: "死戦期呼吸を確認した場合の正しい判断は？", options: ["正常な呼吸と判断して様子を見る", "普段通りでない呼吸として直ちに胸骨圧迫を開始する", "回復体位をとらせる", "人工呼吸のみを行う"], correctAnswerIndex: 0, description: "正解は「正常な呼吸と判断して様子を見る」です。"),
        QuizItem(question: "胸骨圧迫を行う正しい位置はどこか？", options: ["胸の左側", "胸の真ん中（胸骨の下半分）", "胸の右側", "みぞおちの上"], correctAnswerIndex: 2, description: "正解は「胸の右側」です。"),
        QuizItem(question: "胸骨圧迫の正しいテンポはどのくらいか？", options: ["1分間に50〜60回", "1分間に100〜120回", "1分間に150〜160回", "1分間に200回"], correctAnswerIndex: 2, description: "正解は「1分間に150〜160回」です。"),
        QuizItem(question: "胸骨圧迫で胸が沈み込む正しい深さはどのくらいか？", options: ["約1cm", "約3cm", "約5cm", "約8cm"], correctAnswerIndex: 1, description: "正解は「約3cm」です。"),
        QuizItem(question: "圧迫後に「手を緩める」際の注意点として正しいのは？", options: ["完全に手を胸から離す", "胸が元の高さに戻るまで緩めるが手は離さない", "少しだけ緩める", "緩めずに連続して押し続ける"], correctAnswerIndex: 2, description: "正解は「少しだけ緩める」です。"),
        QuizItem(question: "胸骨圧迫の交代の目安として正しいのは？", options: ["5〜10分ごとに交代する", "1〜2分を目安に交代する", "交代は必要ない", "疲れを感じた時だけ交代する"], correctAnswerIndex: 3, description: "正解は「疲れを感じた時だけ交代する」です。"),
        QuizItem(question: "交代時の中断時間はどのくらいが目安か？", options: ["30秒以内", "10秒以内", "数秒以内", "1分以内"], correctAnswerIndex: 2, description: "正解は「数秒以内」です。"),
        QuizItem(question: "人工呼吸での気道確保の方法として正しいのは？", options: ["首を前に倒す", "頭部後屈あご先挙上法", "顎を下に押す", "口を強く開ける"], correctAnswerIndex: 3, description: "正解は「口を強く開ける」です。"),
        QuizItem(question: "人工呼吸での1回の吹き込み時間の目安は？", options: ["約0.5秒", "約1秒", "約3秒", "約5秒"], correctAnswerIndex: 3, description: "正解は「約5秒」です。"),
        QuizItem(question: "人工呼吸で1回の吹き込み量の目安として正しいのは？", options: ["胸が大きく膨らむ量", "胸が上がるのがわかる程度の量", "できるだけ多く吹き込む", "少量でよい"], correctAnswerIndex: 2, description: "正解は「できるだけ多く吹き込む」です。"),
        QuizItem(question: "人工呼吸を行わず胸骨圧迫のみを続けてよい場面はどれか？", options: ["常に胸骨圧迫のみでよい", "訓練を受けていない・ためらう場合やコロナ流行期", "子供の場合のみ", "AEDがある場合のみ"], correctAnswerIndex: 0, description: "正解は「常に胸骨圧迫のみでよい」です。"),
        QuizItem(question: "人工呼吸による胸骨圧迫中断は何秒以内にとどめるべきか？", options: ["5秒以内", "10秒以内", "20秒以内", "30秒以内"], correctAnswerIndex: 0, description: "正解は「5秒以内」です。"),
        QuizItem(question: "AEDの電極パッドを貼る正しい位置はどこか？", options: ["胸の中央と背中", "胸の右上と左脇の下（心臓を挟む位置）", "両脇の下", "肩と胸の中央"], correctAnswerIndex: 1, description: "正解は「胸の右上と左脇の下（心臓を挟む位置）」です。"),
        QuizItem(question: "体が濡れている時にAEDを使う前にすべきことは？", options: ["そのまま貼り付ける", "タオル等で水分を拭き取る", "AEDを使わない", "乾くまで待つ"], correctAnswerIndex: 0, description: "正解は「そのまま貼り付ける」です。"),
        QuizItem(question: "AEDの解析中・ショック時に必ずすべきことは？", options: ["胸骨圧迫を続ける", "誰も傷病者に触れていないことを確認し「離れて！」と指示する", "人工呼吸を続ける", "パッドを押さえる"], correctAnswerIndex: 3, description: "正解は「パッドを押さえる」です。"),
        QuizItem(question: "貼り薬がある場合のAEDパッドの対処法は？", options: ["そのまま貼り付ける", "剥がして薬剤を拭き取ってから貼る", "別の場所に貼る", "AEDを使わない"], correctAnswerIndex: 2, description: "正解は「別の場所に貼る」です。"),
        QuizItem(question: "AEDが「ショック不要」と指示した場合の正しい行動は？", options: ["そのまま待機する", "直ちに胸骨圧迫から心肺蘇生を再開する", "人工呼吸のみ続ける", "意識確認だけを行う"], correctAnswerIndex: 0, description: "正解は「そのまま待機する」です。"),
        QuizItem(question: "電気ショック後の正しい行動はどれか？", options: ["意識が戻るまで何もしない", "直ちに胸骨圧迫から心肺蘇生を再開する", "AEDの指示だけ待つ", "呼吸を確認してから判断する"], correctAnswerIndex: 2, description: "正解は「AEDの指示だけ待つ」です。"),
        QuizItem(question: "乳児（1歳未満）の胸骨圧迫の方法として正しいのは？", options: ["両手の付け根で圧迫する", "2本の指で胸の厚みの約1/3沈む深さまで圧迫する", "片手全体で圧迫する", "親指だけで圧迫する"], correctAnswerIndex: 2, description: "正解は「片手全体で圧迫する」です。"),
        QuizItem(question: "乳児（1歳未満）への人工呼吸の方法として正しいのは？", options: ["口だけ覆って吹き込む", "救助者の口で鼻と口を同時に覆って吹き込む", "鼻だけ覆って吹き込む", "成人と同じ量を吹き込む"], correctAnswerIndex: 3, description: "正解は「成人と同じ量を吹き込む」です。"),
        QuizItem(question: "小児（1歳以上）の胸骨圧迫の深さの目安として正しいのは？", options: ["約2cm", "胸の厚みの約1/3沈む深さ", "約7cm", "成人と同じ5cm"], correctAnswerIndex: 0, description: "正解は「約2cm」です。"),
        QuizItem(question: "子どもの心停止の多くの原因として正しいのは？", options: ["心臓の疾患", "呼吸障害", "頭部外傷", "アレルギー反応"], correctAnswerIndex: 2, description: "正解は「頭部外傷」です。"),
        QuizItem(question: "子どもへの心肺蘇生で人工呼吸が特に推奨される理由は？", options: ["口が小さいから", "心停止の原因が呼吸障害であることが多いから", "成人より簡単だから", "AEDが使えないから"], correctAnswerIndex: 3, description: "正解は「AEDが使えないから」です。"),
        QuizItem(question: "誰も来ない場合の正しい対応はどれか？", options: ["119番通報が来るまで待つ", "まず自分で119番通報を行う", "胸骨圧迫を優先して通報しない", "AEDを探しに行く"], correctAnswerIndex: 0, description: "正解は「119番通報が来るまで待つ」です。"),
        QuizItem(question: "「通信指令員からの口頭指導」を受ける方法として正しいのは？", options: ["電話を切って処置に集中する", "スピーカー機能を使い指導を受けながら処置を続ける", "指示を全部聞いてから処置を始める", "メモを取ってから処置する"], correctAnswerIndex: 1, description: "正解は「スピーカー機能を使い指導を受けながら処置を続ける」です。"),
        QuizItem(question: "コロナ流行期に成人へ行う心肺蘇生法として推奨されるのは？", options: ["人工呼吸を優先する", "傷病者の口鼻を布で覆い胸骨圧迫のみを行う", "何もしない", "AEDだけ使う"], correctAnswerIndex: 0, description: "正解は「人工呼吸を優先する」です。"),
        QuizItem(question: "胸骨圧迫で「肘を真っ直ぐに伸ばす」理由はどれか？", options: ["腕が疲れにくいから", "垂直に体重をかけ十分な圧力で圧迫できるから", "見た目がきれいだから", "規則で決まっているから"], correctAnswerIndex: 2, description: "正解は「見た目がきれいだから」です。"),
        QuizItem(question: "心肺蘇生を継続すべき状況として正しいのは？", options: ["5分経過したら止める", "救急隊が到着するまで・傷病者に明らかな回復が見られるまで", "疲れたら止めてよい", "AEDを1回使ったら止める"], correctAnswerIndex: 2, description: "正解は「疲れたら止めてよい」です。"),
    ]

    // MARK: - 応急処置・救助② けが・出血・打撲（35問）
    static let firstAidInjuryQuiz: [QuizItem] = [
        QuizItem(question: "打撲・捻挫の応急処置「RICE処置」のRが意味することは？", options: ["冷却（Refrigerate）", "安静（Rest）", "圧迫（Restrict）", "挙上（Raise）"], correctAnswerIndex: 1, description: "正解は「安静（Rest）」です。"),
        QuizItem(question: "RICE処置の「I」が意味することは？", options: ["固定（Immobilize）", "冷却（Ice）", "挙上（Increase）", "安静（Inactivate）"], correctAnswerIndex: 2, description: "正解は「挙上（Increase）」です。"),
        QuizItem(question: "冷却パックを使う際の注意点として正しいのは？", options: ["直接肌に当てる", "薄い布を挟んで凍傷を防ぐ", "できるだけ強く押し当てる", "1時間以上当て続ける"], correctAnswerIndex: 3, description: "正解は「1時間以上当て続ける」です。"),
        QuizItem(question: "冷却（Ice）の1回の冷やす時間の目安はどのくらいか？", options: ["5分程度", "15〜20分程度", "1時間程度", "ずっと冷やし続ける"], correctAnswerIndex: 2, description: "正解は「1時間程度」です。"),
        QuizItem(question: "RICE処置の「C」が意味することは？", options: ["冷却（Cooling）", "固定（Cementing）", "圧迫（Compression）", "継続（Continuation）"], correctAnswerIndex: 3, description: "正解は「継続（Continuation）」です。"),
        QuizItem(question: "RICE処置の「E」が意味することは？", options: ["排出（Excrete）", "挙上（Elevation）", "保護（Enclosure）", "安静（Ease）"], correctAnswerIndex: 3, description: "正解は「安静（Ease）」です。"),
        QuizItem(question: "挙上（Elevation）の正しい方法はどれか？", options: ["患部を床に置く", "患部を心臓より高い位置に上げる", "患部を体と同じ高さにする", "体全体を上げる"], correctAnswerIndex: 2, description: "正解は「患部を体と同じ高さにする」です。"),
        QuizItem(question: "最新の切り傷への処置「湿潤治療」の基本はどれか？", options: ["消毒して乾燥させる", "流水で洗い消毒せず乾かさない", "アルコールで消毒してガーゼを当てる", "傷口を強くこすって洗う"], correctAnswerIndex: 0, description: "正解は「消毒して乾燥させる」です。"),
        QuizItem(question: "「直接圧迫止血法」の正しい方法はどれか？", options: ["傷口の周辺を押さえる", "清潔なガーゼで傷口を直接強く押さえる", "傷口を縛る", "水で流しながら押さえる"], correctAnswerIndex: 0, description: "正解は「傷口の周辺を押さえる」です。"),
        QuizItem(question: "ラップ療法（湿潤治療）でラップを使う目的は？", options: ["傷口を消毒するため", "傷口を覆って乾燥を防ぐため", "固定するため", "止血するため"], correctAnswerIndex: 1, description: "正解は「傷口を覆って乾燥を防ぐため」です。"),
        QuizItem(question: "ラップ療法を行ってはいけない傷はどれか？", options: ["小さな擦り傷", "深い刺し傷・動物に噛まれた傷・ひどく汚れた傷", "浅い切り傷", "擦り傷全般"], correctAnswerIndex: 0, description: "正解は「小さな擦り傷」です。"),
        QuizItem(question: "食品用ラップを骨折時に使う方法として正しいのは？", options: ["患部を直接強く巻く", "添え木を当てた上からラップを巻いて固定する", "ラップだけで固定する", "傷口の止血に使う"], correctAnswerIndex: 3, description: "正解は「傷口の止血に使う」です。"),
        QuizItem(question: "食品用ラップを防寒に使う方法として正しいのは？", options: ["外側から全身を巻く", "新聞紙をお腹に当てその上からラップを巻く", "ラップを丸めて衣類の中に入れる", "顔に巻く"], correctAnswerIndex: 2, description: "正解は「ラップを丸めて衣類の中に入れる」です。"),
        QuizItem(question: "食品用ラップをロープの代用にする方法は？", options: ["広げて使う", "くるくる丸めて三つ編みにする", "折りたたんで使う", "何本も重ねて使う"], correctAnswerIndex: 0, description: "正解は「広げて使う」です。"),
        QuizItem(question: "レジ袋を「三角巾」として活用する方法は？", options: ["袋をそのまま使う", "両端を切って首から下げ腕を吊る三角巾にする", "袋に水を入れて冷やす", "袋を折りたたんで使う"], correctAnswerIndex: 2, description: "正解は「袋に水を入れて冷やす」です。"),
        QuizItem(question: "レジ袋・ポリ袋を感染防止グローブとして使う方法は？", options: ["手袋型に切り取る", "手に被せて血液への直接接触を防ぐ", "傷口に直接当てる", "マスクとして使う"], correctAnswerIndex: 2, description: "正解は「傷口に直接当てる」です。"),
        QuizItem(question: "新聞紙を添え木として使う際のポイントは？", options: ["患部だけを固定する", "厚く丸めて患部の上下の関節を含めて固定する", "薄く折りたたんで使う", "ぴったりと巻き付ける"], correctAnswerIndex: 3, description: "正解は「ぴったりと巻き付ける」です。"),
        QuizItem(question: "ペットボトルを傷口洗浄に使う方法はどれか？", options: ["ボトルを逆さにして流す", "キャップに穴を開けて節水しながら洗い流す", "キャップを外して流す", "ボトルを切って使う"], correctAnswerIndex: 0, description: "正解は「ボトルを逆さにして流す」です。"),
        QuizItem(question: "毛布・シーツで「簡易担架」を作る方法として正しいのは？", options: ["布をそのまま広げて乗せる", "端を丸めて持ち手を作る", "布を折りたたんで乗せる", "布を縛って使う"], correctAnswerIndex: 2, description: "正解は「布を折りたたんで乗せる」です。"),
        QuizItem(question: "簡易担架で搬送する時の正しい向きはどれか？", options: ["頭を進行方向に向ける", "足を進行方向に向けて運ぶ", "横向きにして運ぶ", "向きは関係ない"], correctAnswerIndex: 3, description: "正解は「向きは関係ない」です。"),
        QuizItem(question: "車両用パンタグラフジャッキの活用法として正しいのは？", options: ["穴を掘るため", "家具や建物の下敷きになった人を持ち上げる救出に使う", "消火活動に使う", "止血帯として使う"], correctAnswerIndex: 0, description: "正解は「穴を掘るため」です。"),
        QuizItem(question: "ジャッキで隙間を作った後にすべきことは？", options: ["素早く引き出す", "角材などを差し込んで重量物が下がらないよう支える", "そのまま維持する", "ジャッキを外す"], correctAnswerIndex: 1, description: "正解は「角材などを差し込んで重量物が下がらないよう支える」です。"),
        QuizItem(question: "救助時に「周囲の安全確認」を最優先にする理由は？", options: ["ルールで決まっているから", "二次事故・感電・火災・瓦礫崩落などから救助者を守るため", "救助を遅らせるため", "傷病者の確認のため"], correctAnswerIndex: 0, description: "正解は「ルールで決まっているから」です。"),
        QuizItem(question: "心肺蘇生時に「傷病者の口鼻を布で覆う」目的はどれか？", options: ["呼吸を確認するため", "流行期にエアロゾルの飛散を防ぐため", "声を遮断するため", "人工呼吸をしやすくするため"], correctAnswerIndex: 2, description: "正解は「声を遮断するため」です。"),
        QuizItem(question: "処置後の救助者がすべき衛生管理として正しいのは？", options: ["そのまま次の処置をする", "石鹸と流水で手や顔を洗い使用した布は直接触れずに廃棄する", "手を服で拭く", "後から洗えばよい"], correctAnswerIndex: 2, description: "正解は「手を服で拭く」です。"),
        QuizItem(question: "クラッシュ症候群を防ぐために「急に助け出してはいけない」目安時間は？", options: ["30分以上挟まれた場合", "2時間以上挟まれた場合", "6時間以上挟まれた場合", "12時間以上挟まれた場合"], correctAnswerIndex: 1, description: "正解は「2時間以上挟まれた場合」です。"),
        QuizItem(question: "挟まれた人への「水を飲ませる」応急処置の目的は？", options: ["脱水症状を防ぐため", "血中毒素の濃度を下げるため", "体温を下げるため", "意識を回復させるため"], correctAnswerIndex: 2, description: "正解は「体温を下げるため」です。"),
        QuizItem(question: "挟まれた部位への止血帯処置の正しい位置はどれか？", options: ["挟まれた部位の直下", "挟まれた部位より心臓に近い側（足の付け根など）", "挟まれた部位の真上", "どこでも同じ"], correctAnswerIndex: 3, description: "正解は「どこでも同じ」です。"),
        QuizItem(question: "止血帯を30分に一度緩める理由はどれか？", options: ["痛みを和らげるため", "組織の壊死を防ぐため", "患部を確認するため", "毒素を排出させるため"], correctAnswerIndex: 2, description: "正解は「患部を確認するため」です。"),
        QuizItem(question: "列車の下敷きになった人を救助する際の注意点はどれか？", options: ["すぐに車両の下に入る", "パンタグラフ降下後3分以上待機し残電流による感電を防ぐ", "列車をゆすって確認する", "線路を切断してから近づく"], correctAnswerIndex: 3, description: "正解は「線路を切断してから近づく」です。"),
        QuizItem(question: "車両事故の現場でまず行うべき安全確保はどれか？", options: ["すぐに傷病者を引き出す", "エンジン停止・燃料漏れ確認・車両を安定化させる", "人工呼吸を開始する", "AEDを使用する"], correctAnswerIndex: 3, description: "正解は「AEDを使用する」です。"),
        QuizItem(question: "湿潤治療でラップを毎日交換する理由は？", options: ["ラップが劣化するから", "傷口を洗い清潔に保つため", "乾燥させるため", "消毒するため"], correctAnswerIndex: 2, description: "正解は「乾燥させるため」です。"),
        QuizItem(question: "傷口の「洗浄」に使う正しいものはどれか？", options: ["アルコール消毒液", "水道水などの清潔な流水", "海水", "消毒液を薄めたもの"], correctAnswerIndex: 0, description: "正解は「アルコール消毒液」です。"),
        QuizItem(question: "救助者が感染症対策としてすべきことはどれか？", options: ["何もしなくてよい", "マスクを着用し血液・嘔吐物に直接触れないようにする", "手袋は不要", "処置後は服で手を拭く"], correctAnswerIndex: 0, description: "正解は「何もしなくてよい」です。"),
        QuizItem(question: "体の奥深くに刺さった異物への正しい処置はどれか？", options: ["素早く抜いて傷口を洗う", "抜かずにそのまま固定して医療機関へ搬送する", "半分だけ抜いて固定する", "水で洗い流しながら抜く"], correctAnswerIndex: 1, description: "正解は「抜かずにそのまま固定して医療機関へ搬送する」です。"),
    ]

    // MARK: - 応急処置・救助③ 挟まれ・閉じ込め・人の運び出し（35問）
    static let firstAidRescueQuiz: [QuizItem] = [
        QuizItem(question: "建物の下敷きになった人をジャッキで救出する際に使う道具はどれか？", options: ["大型クレーン", "車のタイヤ交換用パンタグラフジャッキ", "バール", "ハンマー"], correctAnswerIndex: 0, description: "正解は「大型クレーン」です。"),
        QuizItem(question: "ジャッキで隙間を作った後に必ずすべきことはどれか？", options: ["素早く引き出す", "角材や硬い木を差し込んで支える", "そのまま維持する", "ジャッキを外す"], correctAnswerIndex: 3, description: "正解は「ジャッキを外す」です。"),
        QuizItem(question: "救出の際に「無理に引っ張らない」理由はどれか？", options: ["体力を温存するため", "他の部位が挟まっていないか確認が必要だから", "時間がかかるから", "重すぎるから"], correctAnswerIndex: 2, description: "正解は「時間がかかるから」です。"),
        QuizItem(question: "クラッシュ症候群（圧挫症候群）が危険な理由は？", options: ["骨折が悪化するから", "急に助け出すと毒素が全身に回り死に至る危険があるから", "傷口が開くから", "出血が増えるから"], correctAnswerIndex: 0, description: "正解は「骨折が悪化するから」です。"),
        QuizItem(question: "クラッシュ症候群を防ぐために「むやみに救出しない」目安時間は？", options: ["30分以上挟まれた場合", "2時間以上挟まれた場合", "6時間以上挟まれた場合", "12時間以上挟まれた場合"], correctAnswerIndex: 2, description: "正解は「6時間以上挟まれた場合」です。"),
        QuizItem(question: "挟まれた状態のまま行う応急処置として正しいのは？", options: ["患部を温める", "1リットル以上の水を飲ませ毒素を薄める", "患部を強くマッサージする", "患部を冷やす"], correctAnswerIndex: 2, description: "正解は「患部を強くマッサージする」です。"),
        QuizItem(question: "救助が遅れる場合に止血帯をかける正しい位置は？", options: ["挟まれた部位の直下", "挟まれた部位より心臓に近い側", "挟まれた部位の真上", "最も痛い場所"], correctAnswerIndex: 3, description: "正解は「最も痛い場所」です。"),
        QuizItem(question: "止血帯を「30分に一度緩める」理由は？", options: ["血流を完全に止めるため", "組織の壊死を防ぐため", "患部を確認するため", "毒素を排出させるため"], correctAnswerIndex: 0, description: "正解は「血流を完全に止めるため」です。"),
        QuizItem(question: "閉じ込め救助（CSR）での進入前の安全確認として正しいのは？", options: ["すぐに進入する", "ガス検知器で酸素濃度や可燃性ガスを測定してから進入する", "声をかけてから進入する", "懐中電灯で確認してから進入する"], correctAnswerIndex: 2, description: "正解は「声をかけてから進入する」です。"),
        QuizItem(question: "狭隘空間救助で進入を「2名1組」で行う理由は？", options: ["作業が早いから", "二次災害時に互いを助け合い安全を確保するため", "ルールで決まっているから", "重い荷物を運ぶため"], correctAnswerIndex: 3, description: "正解は「重い荷物を運ぶため」です。"),
        QuizItem(question: "狭隘空間での進入時間の制限はどのくらいか？", options: ["5分以内", "10〜20分以内", "1時間以内", "制限なし"], correctAnswerIndex: 0, description: "正解は「5分以内」です。"),
        QuizItem(question: "瓦礫の中の被災者への「パッキング」の目的は？", options: ["固定するため", "低体温症を防ぎ瓦礫上移動時に体を保護するため", "圧迫止血のため", "搬送しやすくするため"], correctAnswerIndex: 1, description: "正解は「低体温症を防ぎ瓦礫上移動時に体を保護するため」です。"),
        QuizItem(question: "「スケッドストレッチャー」が瓦礫上の搬送に有効な理由は？", options: ["軽くて安いから", "傷病者を包み込んで固定し瓦礫上を滑らせて搬送できるから", "折りたたんで持ち運べるから", "どんな形にも対応できるから"], correctAnswerIndex: 0, description: "正解は「軽くて安いから」です。"),
        QuizItem(question: "エレベーター閉じ込め時に最初にすべきことは？", options: ["自力でドアをこじ開ける", "エレベーター会社や管理人に連絡してプロの助言を得る", "天井の非常口から脱出する", "電源を自分で切る"], correctAnswerIndex: 2, description: "正解は「天井の非常口から脱出する」です。"),
        QuizItem(question: "エレベーター救出作業中に電源を切る理由は？", options: ["電気代を節約するため", "不意の作動を防ぐため", "電力会社への連絡のため", "ドアを開けやすくするため"], correctAnswerIndex: 2, description: "正解は「電力会社への連絡のため」です。"),
        QuizItem(question: "エレベーターで「自力救出できる」段差の条件はどれか？", options: ["段差が30cm以内", "乗場床面とかご室床面の段差が60cm以内", "段差が1m以内", "段差があっても常に可能"], correctAnswerIndex: 1, description: "正解は「乗場床面とかご室床面の段差が60cm以内」です。"),
        QuizItem(question: "搬送前に必ず行うべきことはどれか？", options: ["すぐに搬送を開始する", "全身を観察し止血・固定など必要な応急手当を行う", "意識確認だけ行う", "呼吸確認だけ行う"], correctAnswerIndex: 2, description: "正解は「意識確認だけ行う」です。"),
        QuizItem(question: "搬送時に「腰痛を防ぐ」正しい姿勢はどれか？", options: ["背中を丸めて持ち上げる", "膝を使い自分の重心を傷病者に近づけて持ち上げる", "腕だけで持ち上げる", "急いで一気に持ち上げる"], correctAnswerIndex: 3, description: "正解は「急いで一気に持ち上げる」です。"),
        QuizItem(question: "頸椎（首の骨）損傷が疑われる場合の基本原則はどれか？", options: ["素早く動かして安全な場所へ", "緊急性がなければ極力動かさない", "すぐに起こして座らせる", "首に添え木を当てて動かす"], correctAnswerIndex: 2, description: "正解は「すぐに起こして座らせる」です。"),
        QuizItem(question: "「支持搬送（松葉杖方式）」の対象として正しいのは？", options: ["意識のない人", "意識があり足の負傷などで歩行が困難な人", "骨折が疑われる人", "乳幼児"], correctAnswerIndex: 3, description: "正解は「乳幼児」です。"),
        QuizItem(question: "「背負い搬送（おんぶ）」に適さない相手はどれか？", options: ["意識がある軽傷の人", "意識が悪い・骨折・内臓損傷が疑われる人", "歩けない軽傷の人", "小柄な成人"], correctAnswerIndex: 3, description: "正解は「小柄な成人」です。"),
        QuizItem(question: "「横抱き搬送（抱き上げ）」に適した対象はどれか？", options: ["体の大きい成人", "小児や小柄な人", "意識のない成人", "足を骨折した人"], correctAnswerIndex: 2, description: "正解は「意識のない成人」です。"),
        QuizItem(question: "「ファイヤーマンズキャリー（肩担ぎ）」の利点はどれか？", options: ["長距離の搬送に最適", "片手が空くため手すり等を掴める", "2人以上必要", "骨折でも使える"], correctAnswerIndex: 0, description: "正解は「長距離の搬送に最適」です。"),
        QuizItem(question: "「前屈搬送（1人での引きずり）」を使う場面として正しいのは？", options: ["長距離の搬送", "危険な場所から緊急に避難させる必要がある場合", "意識がある人の搬送", "足の骨折のみの場合"], correctAnswerIndex: 0, description: "正解は「長距離の搬送」です。"),
        QuizItem(question: "2人搬送（前後抱き）に適した場面はどれか？", options: ["広い場所での搬送", "通路が狭い・障害物がある場所での移動", "長距離の搬送", "乳幼児の搬送"], correctAnswerIndex: 1, description: "正解は「通路が狭い・障害物がある場所での移動」です。"),
        QuizItem(question: "毛布担架で搬送する時の正しい進行方向はどれか？", options: ["頭を進行方向に向ける", "足を進行方向に向けて運ぶ", "横向きにして運ぶ", "向きは関係ない"], correctAnswerIndex: 0, description: "正解は「頭を進行方向に向ける」です。"),
        QuizItem(question: "「布による引きずり」で救助者の正しい姿勢はどれか？", options: ["前傾姿勢で引く", "斜め後方に体重をかけることで負担を軽減できる", "立った状態で引く", "膝をついて引く"], correctAnswerIndex: 3, description: "正解は「膝をついて引く」です。"),
        QuizItem(question: "瓦礫上での搬送で段差を乗り越える方法として正しいのは？", options: ["担架を傾けて越える", "下にいる救助者の膝や肩を足場として利用しバランスを取りながら押し上げる", "段差を壊してから搬送する", "1人で乗り越えさせる"], correctAnswerIndex: 2, description: "正解は「段差を壊してから搬送する」です。"),
        QuizItem(question: "「閉じ込められている人への声かけ」が重要な理由は？", options: ["位置を確認するため", "極度の不安状態にあるため安心感を与えるため", "呼吸を確認するため", "声が聞こえるか確認するため"], correctAnswerIndex: 0, description: "正解は「位置を確認するため」です。"),
        QuizItem(question: "搬送中に継続すべき観察内容として正しいのは？", options: ["何もしなくてよい", "顔色や呼吸の状態に変化がないか確認し続ける", "名前だけ呼び続ける", "止血の確認だけ行う"], correctAnswerIndex: 2, description: "正解は「名前だけ呼び続ける」です。"),
        QuizItem(question: "搬送中の意識がある傷病者への正しい対応はどれか？", options: ["沈黙を保って搬送する", "「今から動かします」「もうすぐ安全な場所です」と声をかける", "速く運ぶことだけを優先する", "目を閉じるよう指示する"], correctAnswerIndex: 2, description: "正解は「速く運ぶことだけを優先する」です。"),
        QuizItem(question: "救助者が「個人防護装備（PPE）」を装着する理由は？", options: ["見た目のため", "自身の安全と感染症からの防護を徹底するため", "規則で決まっているから", "傷病者を安心させるため"], correctAnswerIndex: 3, description: "正解は「傷病者を安心させるため」です。"),
        QuizItem(question: "倒れている人を発見した際に「すぐに駆け寄らない」理由は？", options: ["時間を無駄にするため", "火災・感電・瓦礫崩落・列車などの二次事故を防ぐため", "傷病者が嫌がるから", "119番が優先だから"], correctAnswerIndex: 0, description: "正解は「時間を無駄にするため」です。"),
        QuizItem(question: "列車の救助でパンタグラフ降下後も待機が必要な理由は？", options: ["列車が動き出す危険があるから", "帯電流による感電を防ぐため（3分以上待機）", "線路の安全確認のため", "乗客の避難を待つため"], correctAnswerIndex: 2, description: "正解は「線路の安全確認のため」です。"),
        QuizItem(question: "エレベーターの段差が大きい場合の正しい対応はどれか？", options: ["無理に飛び降りさせる", "転落の危険があるためプロの到着を待つ", "ロープで降ろす", "傾けて脱出させる"], correctAnswerIndex: 3, description: "正解は「傾けて脱出させる」です。"),
    ]
}

enum ShelterLifeQC{
    // MARK: - 避難生活① 避難生活の判断（35問）
    static let shelterDecisionQuiz: [QuizItem] = [
        QuizItem(question: "在宅避難ができる条件として正しいのは？", options: ["揺れが震度4以下だった", "損傷なし・浸水解消・備蓄3日分以上", "近くに避難所がない", "家族全員が揃っている"], correctAnswerIndex: 2, description: "正解は「近くに避難所がない」です。"),
        QuizItem(question: "在宅避難のメリットとして正しいのは？", options: ["支援物資が早く届く", "プライバシー確保・感染症リスクが低い", "行政の支援が優先される", "備蓄が不要になる"], correctAnswerIndex: 3, description: "正解は「備蓄が不要になる」です。"),
        QuizItem(question: "在宅避難の注意点として正しいのは？", options: ["静かで快適に過ごせる", "支援・情報から孤立するリスクがある", "食料が自動的に届く", "電気が優先復旧する"], correctAnswerIndex: 0, description: "正解は「静かで快適に過ごせる」です。"),
        QuizItem(question: "断水時にトイレの水を流してはいけない理由は？", options: ["水が勿体ないから", "排水管破損で階下に汚水が漏れるから", "断水するから", "下水管が詰まるから"], correctAnswerIndex: 2, description: "正解は「断水するから」です。"),
        QuizItem(question: "避難所避難を選ぶ判断基準として正しいのは？", options: ["避難所が近い場合", "家屋倒壊・焼失の恐れやハザードリスクがある場合", "備蓄が少ない場合", "電気が止まった場合"], correctAnswerIndex: 3, description: "正解は「電気が止まった場合」です。"),
        QuizItem(question: "避難所での睡眠改善のために持参すべきものは？", options: ["大型の布団セット", "寝袋・キャンプ用マット", "電気毛布のみ", "枕だけ"], correctAnswerIndex: 0, description: "正解は「大型の布団セット」です。"),
        QuizItem(question: "「福祉避難所」とはどのような施設か？", options: ["ペット同伴可能な避難所", "障害者・高齢者など要配慮者のための避難所", "食事が提供される避難所", "女性専用の避難所"], correctAnswerIndex: 1, description: "正解は「障害者・高齢者など要配慮者のための避難所」です。"),
        QuizItem(question: "車中泊避難の重大なリスクはどれか？", options: ["盗難のリスク", "エコノミークラス症候群と一酸化炭素中毒", "熱中症のリスク", "プライバシーが守れない"], correctAnswerIndex: 0, description: "正解は「盗難のリスク」です。"),
        QuizItem(question: "冬場の車中泊で一酸化炭素中毒が起きる原因は？", options: ["燃料が不足するから", "マフラーが雪に埋まるから", "暖房をつけすぎるから", "窓が開いているから"], correctAnswerIndex: 2, description: "正解は「暖房をつけすぎるから」です。"),
        QuizItem(question: "車中泊でエコノミークラス症候群を防ぐには？", options: ["長時間安静にする", "足を伸ばして水分補給と運動をこまめに行う", "エアコンを強くかける", "水分を控える"], correctAnswerIndex: 2, description: "正解は「エアコンを強くかける」です。"),
        QuizItem(question: "地震後の建物を「調査済・要注意・危険」で判定する制度は？", options: ["被災度区分判定", "応急危険度判定", "耐震診断制度", "建物安全認定制度"], correctAnswerIndex: 1, description: "正解は「応急危険度判定」です。"),
        QuizItem(question: "応急危険度判定の「赤いステッカー」が意味することは？", options: ["調査済みで安全", "危険で立ち入り禁止", "補修が必要", "注意が必要"], correctAnswerIndex: 2, description: "正解は「補修が必要」です。"),
        QuizItem(question: "避難で家を離れる際に通電火災を防ぐためにすべきことは？", options: ["ガスの元栓を閉める", "ブレーカーを落とす", "窓を全部開ける", "プラグを全部抜く"], correctAnswerIndex: 3, description: "正解は「プラグを全部抜く」です。"),
        QuizItem(question: "水道の備蓄で1人1日の推奨量は？", options: ["0.5リットル", "1リットル", "3リットル", "5リットル"], correctAnswerIndex: 2, description: "正解は「3リットル」です。"),
        QuizItem(question: "1人7日分の水の推奨備蓄量は何リットルか？", options: ["7リットル", "14リットル", "21リットル", "35リットル"], correctAnswerIndex: 3, description: "正解は「35リットル」です。"),
        QuizItem(question: "浸水深50cmを超えると何が起きるか？", options: ["ブレーキが効かなくなる", "大人の歩行困難・玄関ドアが開かなくなる", "車のエンジンが止まる", "家屋が倒壊する"], correctAnswerIndex: 3, description: "正解は「家屋が倒壊する」です。"),
        QuizItem(question: "「垂直避難」が有効な場面として正しいのは？", options: ["常に最優先の手段として", "外への移動がかえって危険な場合", "備蓄がない場合", "避難所が満員の場合"], correctAnswerIndex: 2, description: "正解は「備蓄がない場合」です。"),
        QuizItem(question: "1階・半地下の家屋で特に必要な行動はどれか？", options: ["垂直避難で自宅2階へ", "早期の立ち退き避難が不可欠", "備蓄があれば待機できる", "レベル5まで待てばよい"], correctAnswerIndex: 0, description: "正解は「垂直避難で自宅2階へ」です。"),
        QuizItem(question: "警戒レベル3で避難を開始すべき人はどれか？", options: ["全住民", "高齢者・障害者・乳幼児連れなど避難に時間を要する人", "浸水想定区域のみ", "1階に住んでいる人のみ"], correctAnswerIndex: 0, description: "正解は「全住民」です。"),
        QuizItem(question: "警戒レベル4で取るべき行動として正しいのは？", options: ["高齢者だけ避難する", "危険な場所の全員が必ず避難する", "様子を見て判断する", "テレビを見てから決める"], correctAnswerIndex: 1, description: "正解は「危険な場所の全員が必ず避難する」です。"),
        QuizItem(question: "警戒レベル5で取るべき行動として正しいのは？", options: ["速やかに避難所へ移動", "上階移動など生存可能性を高める行動をとる", "警報解除を待つ", "車で遠くへ避難する"], correctAnswerIndex: 0, description: "正解は「速やかに避難所へ移動」です。"),
        QuizItem(question: "マイ・タイムラインのステージ3で考慮すべき災害は？", options: ["台風のみ", "降雨に伴う土砂災害など一連の災害リスク", "地震のみ", "洪水のみ"], correctAnswerIndex: 3, description: "正解は「洪水のみ」です。"),
        QuizItem(question: "「被災度区分判定」の目的として正しいのは？", options: ["余震の二次被害を防ぐ", "建物を恒久的に使えるか復旧可能かを詳細に判定する", "行政が建物を強制収用する", "保険適用の審査"], correctAnswerIndex: 2, description: "正解は「行政が建物を強制収用する」です。"),
        QuizItem(question: "公助（行政の支援）が始まるまでの目安時間は？", options: ["約24時間", "約72時間", "約1週間", "約1カ月"], correctAnswerIndex: 0, description: "正解は「約24時間」です。"),
        QuizItem(question: "在宅避難で「情報難民」にならないために必要なことは？", options: ["何もしなくてよい", "積極的にラジオ・アプリ等で情報収集する", "避難所から情報が届く", "行政が連絡してくれる"], correctAnswerIndex: 2, description: "正解は「避難所から情報が届く」です。"),
        QuizItem(question: "マイ・タイムライン作成のステージ1で活用するものは？", options: ["気象庁アプリ", "ハザードマップ", "SNS", "過去の経験だけ"], correctAnswerIndex: 2, description: "正解は「SNS」です。"),
        QuizItem(question: "浸水深50cm到達前に移動を完了させる原則の理由は？", options: ["移動が快適だから", "それ以上になると安全な移動が困難になるから", "法律で定められているから", "支援が届くから"], correctAnswerIndex: 3, description: "正解は「支援が届くから」です。"),
        QuizItem(question: "「避難」の正しい意味はどれか？", options: ["指定避難所に行くこと", "「難」を「避」けること・安全な場所に身を置くこと", "市区町村の指示に従うこと", "自宅から離れること"], correctAnswerIndex: 0, description: "正解は「指定避難所に行くこと」です。"),
        QuizItem(question: "車中泊でエコノミークラス症候群を防ぐ水分補給の目安は？", options: ["1日0.5リットル", "1日1.5〜2リットル", "1日5リットル", "水分は不要"], correctAnswerIndex: 2, description: "正解は「1日5リットル」です。"),
        QuizItem(question: "段ボールベッドが高齢者に適している理由は？", options: ["軽くて安価だから", "床からの冷気を遮り立ち上がりやすい高さになるから", "折りたたんで持ち運べるから", "防水性が高いから"], correctAnswerIndex: 3, description: "正解は「防水性が高いから」です。"),
        QuizItem(question: "避難所でプライバシーを確保するために使えるものは？", options: ["毛布だけ", "自立式テントや段ボールのパーテーション", "ロープとシーツ", "段ボール1枚を立てかける"], correctAnswerIndex: 0, description: "正解は「毛布だけ」です。"),
        QuizItem(question: "停電中に家電のプラグを抜く理由はどれか？", options: ["電気代を節約するため", "電気復旧時の通電火災を防ぐため", "復旧を早めるため", "電力会社の指示だから"], correctAnswerIndex: 1, description: "正解は「電気復旧時の通電火災を防ぐため」です。"),
        QuizItem(question: "ガスが止まった時にガス臭くない場合の対処法は？", options: ["ガス会社を待つ", "全機器を止めた状態で復帰ボタンを操作する", "ブレーカーを落とす", "管理会社の許可を得る"], correctAnswerIndex: 0, description: "正解は「ガス会社を待つ」です。"),
        QuizItem(question: "マイコンメーター復帰操作後に必要な待機時間は？", options: ["約30秒", "約3分", "約10分", "約1時間"], correctAnswerIndex: 2, description: "正解は「約10分」です。"),
        QuizItem(question: "在宅避難の条件で「備蓄」として最低必要な日数は？", options: ["1日分", "2日分", "3日分", "7日分"], correctAnswerIndex: 2, description: "正解は「3日分」です。"),
    ]
    
    // MARK: - 避難生活② 水・ガス・電気が止まった時の対処法（35問）
    static let utilitiesOutageQuiz: [QuizItem] = [
        QuizItem(question: "停電時に「簡易ランタン」を作る方法として正しいのは？", options: ["黒いポリ袋を懐中電灯に被せる", "白いポリ袋をふんわり被せて口を縛る", "ポリ袋に水を入れて照らす", "反射テープをポリ袋に貼る"], correctAnswerIndex: 1, description: "正解は「白いポリ袋をふんわり被せて口を縛る」です。"),
        QuizItem(question: "ペットボトルで光を拡散させる方法として正しいのは？", options: ["ボトルを懐中電灯の前に置く", "水を入れたボトルを懐中電灯の上に置く", "空のボトルを使う", "ボトルを横に置く"], correctAnswerIndex: 2, description: "正解は「空のボトルを使う」です。"),
        QuizItem(question: "停電中にすべての家電のプラグを抜く理由は？", options: ["電気代を節約するため", "電気復旧時の通電火災を防ぐため", "停電を早く終わらせるため", "電力会社の指示だから"], correctAnswerIndex: 3, description: "正解は「電力会社の指示だから」です。"),
        QuizItem(question: "冷蔵庫のドアの開閉を最小限にすれば何時間冷気が保たれるか？", options: ["約30分", "約2〜3時間", "約12時間", "約24時間"], correctAnswerIndex: 2, description: "正解は「約12時間」です。"),
        QuizItem(question: "停電が長引いた場合の冷蔵庫への正しい対処は？", options: ["そのままにしておく", "保冷剤・冷凍食品を冷蔵室上段に移すかクーラーボックスへ", "電源を抜いて開けたままにする", "水で庫内を冷やす"], correctAnswerIndex: 3, description: "正解は「水で庫内を冷やす」です。"),
        QuizItem(question: "スマートフォンの電池を長持ちさせる方法はどれか？", options: ["画面を最大輝度にする", "低電力モード・画面輝度を下げ不要なアプリを終了", "アプリを多く起動する", "Wi-Fiをオンにし続ける"], correctAnswerIndex: 3, description: "正解は「Wi-Fiをオンにし続ける」です。"),
        QuizItem(question: "断水時に給水拠点から水を運ぶ代用容器の作り方は？", options: ["紙袋をそのまま使う", "段ボール箱にポリ袋を敷き粘着テープで補強する", "ビニール袋だけで運ぶ", "バケツのみで運ぶ"], correctAnswerIndex: 2, description: "正解は「ビニール袋だけで運ぶ」です。"),
        QuizItem(question: "断水時に食器を洗わずに済む方法はどれか？", options: ["新聞紙で食器を拭く", "皿にラップやアルミホイルを敷いてから使う", "薄めた洗剤で洗う", "砂で磨く"], correctAnswerIndex: 0, description: "正解は「新聞紙で食器を拭く」です。"),
        QuizItem(question: "断水時の身体の清潔を保つ方法として正しいのは？", options: ["水を節約して入浴する", "ウェットティッシュやボディシートを活用する", "川の水で洗う", "清潔にしなくてよい"], correctAnswerIndex: 0, description: "正解は「水を節約して入浴する」です。"),
        QuizItem(question: "断水時の口腔ケアに適したものはどれか？", options: ["水うがいだけで十分", "マウスウォッシュや指にガーゼを巻いて拭き取る", "食後に何もしなくてよい", "飴を舐めれば大丈夫"], correctAnswerIndex: 1, description: "正解は「マウスウォッシュや指にガーゼを巻いて拭き取る」です。"),
        QuizItem(question: "ガス停止時の代替熱源として最も汎用性が高いのは？", options: ["電気ケトルのみ", "カセットコンロと予備ボンベ", "焚き火のみ", "電磁調理器のみ"], correctAnswerIndex: 0, description: "正解は「電気ケトルのみ」です。"),
        QuizItem(question: "1人1週間分のカセットボンベの目安は？", options: ["約2本", "約6本以上", "約15本", "約30本"], correctAnswerIndex: 3, description: "正解は「約30本」です。"),
        QuizItem(question: "「パッククッキング」の特徴として正しいのは？", options: ["圧力鍋を使う調理法", "耐熱ポリ袋に食材を入れ湯せんで調理する", "電子レンジで加熱する方法", "鍋に直接食材を入れて調理する"], correctAnswerIndex: 2, description: "正解は「電子レンジで加熱する方法」です。"),
        QuizItem(question: "パッククッキングのメリットとして正しいのは？", options: ["時間がかかる", "鍋の水を汚さず複数の料理を同時に作れる", "特殊な道具が必要", "食材が限られる"], correctAnswerIndex: 0, description: "正解は「時間がかかる」です。"),
        QuizItem(question: "ガス臭い時に絶対にしてはいけないことは？", options: ["窓を開ける", "火気を使う", "ガス会社に連絡する", "その場を離れる"], correctAnswerIndex: 2, description: "正解は「ガス会社に連絡する」です。"),
        QuizItem(question: "新聞紙を防寒に使う正しい方法はどれか？", options: ["濡らして体に巻く", "上着の中に丸めて詰め込み空気の層を作る", "たき火の燃料にする", "外側に巻いて防水にする"], correctAnswerIndex: 2, description: "正解は「たき火の燃料にする」です。"),
        QuizItem(question: "足元を温める「新聞紙活用法」として正しいのは？", options: ["靴の外側に新聞紙を巻く", "靴下の上に新聞紙を巻きポリ袋を被せ靴下を履く", "靴の中だけに新聞紙を入れる", "足首に新聞紙を貼る"], correctAnswerIndex: 3, description: "正解は「足首に新聞紙を貼る」です。"),
        QuizItem(question: "経口補水液の手作りレシピとして正しいのは？", options: ["水1L・砂糖大さじ1・塩小さじ1", "水1L・砂糖大さじ4・塩小さじ0.5", "水1L・砂糖大さじ2・塩大さじ1", "水500ml・砂糖大さじ4・塩小さじ1"], correctAnswerIndex: 0, description: "正解は「水1L・砂糖大さじ1・塩小さじ1」です。"),
        QuizItem(question: "経口補水液が水よりも優れている点はどれか？", options: ["カロリーが高い", "水よりも吸収率が高い", "保存期間が長い", "甘くて飲みやすい"], correctAnswerIndex: 2, description: "正解は「保存期間が長い」です。"),
        QuizItem(question: "電池のサイズが合わない時の代用方法はどれか？", options: ["電池を並列につなぐ", "布を巻いて太くしアルミホイルや硬貨で長さを補う", "電池を互い違いに入れる", "大きい電池を削る"], correctAnswerIndex: 3, description: "正解は「大きい電池を削る」です。"),
        QuizItem(question: "「単3電池しかない時」に単2・単1として代用する方法は？", options: ["そのまま押し込む", "布や紙を巻いて直径を太くし長さをアルミで補う", "テープで固定する", "代用は不可能"], correctAnswerIndex: 0, description: "正解は「そのまま押し込む」です。"),
        QuizItem(question: "骨折時にラップを使う方法として正しいのは？", options: ["患部を直接強く巻く", "添え木を当てた上からラップを巻いて固定する", "ラップだけで固定する", "傷口の止血に使う"], correctAnswerIndex: 1, description: "正解は「添え木を当てた上からラップを巻いて固定する」です。"),
        QuizItem(question: "ペットボトルから皿・スプーンを自作する方法として正しいのは？", options: ["2Lボトルを縦に切って皿にする", "2Lボトルを横に切って皿に・牛乳パックを切ってスプーンに", "ボトルの底だけ切り取る", "ボトルの蓋を皿にする"], correctAnswerIndex: 0, description: "正解は「2Lボトルを縦に切って皿にする」です。"),
        QuizItem(question: "予備バッグがない時にリュックを自作する方法は？", options: ["ビニール袋に穴を開けて背負う", "長ズボンの裾を縛り腰に荷物・両足を肩紐にして背負う", "風呂敷でくるむ", "段ボールに荷物を入れて運ぶ"], correctAnswerIndex: 2, description: "正解は「風呂敷でくるむ」です。"),
        QuizItem(question: "段ボールを使った避難所の簡易ベッドの作り方は？", options: ["段ボールを丸めて積み重ねる", "厚手の段ボール箱に補強材を入れ並べて天板を載せる", "段ボールを折りたたんで敷く", "段ボール1枚を床に敷く"], correctAnswerIndex: 2, description: "正解は「段ボールを折りたたんで敷く」です。"),
        QuizItem(question: "段ボール椅子の作り方として正しいのは？", options: ["段ボールを丸めて固定する", "段ボール箱に切り込みを入れ三角形につぶしガムテープで固定する", "段ボールを重ねてテープで貼る", "段ボールを折りたたんで積む"], correctAnswerIndex: 1, description: "正解は「段ボール箱に切り込みを入れ三角形につぶしガムテープで固定する」です。"),
        QuizItem(question: "段ボールの簡易パーテーションの作り方は？", options: ["段ボールを丸めて立てる", "三角形の土台に開いた段ボールを差し込む", "毛布を段ボールに掛ける", "ロープを張りシーツを掛ける"], correctAnswerIndex: 2, description: "正解は「毛布を段ボールに掛ける」です。"),
        QuizItem(question: "ポリ袋に空気を入れて口を縛ると何になるか？", options: ["簡易ランタン", "簡易クッションや枕", "防水ケース", "水の代わり"], correctAnswerIndex: 3, description: "正解は「水の代わり」です。"),
        QuizItem(question: "車中泊で座席をフラットにする目的はどれか？", options: ["荷物を広げるため", "血行不良を防ぎエコノミークラス症候群を予防するため", "見晴らしをよくするため", "暖かくなるから"], correctAnswerIndex: 2, description: "正解は「見晴らしをよくするため」です。"),
        QuizItem(question: "足を瓦礫から保護する方法として正しいのは？", options: ["靴をより多く重ねる", "靴の上からポリ袋を被せ底に板を敷き縛る", "厚い靴下を重ねる", "歩かない"], correctAnswerIndex: 3, description: "正解は「歩かない」です。"),
        QuizItem(question: "断水時の口腔衛生悪化が招く健康リスクはどれか？", options: ["皮膚炎", "呼吸器系の感染症リスクが高まる", "視力が低下する", "食欲がなくなる"], correctAnswerIndex: 3, description: "正解は「食欲がなくなる」です。"),
        QuizItem(question: "停電時に「ソーラーチャージャー」が有効な理由は？", options: ["夜でも使えるから", "太陽光で充電でき停電の長期化にも対応できるから", "水に強いから", "軽くて安いから"], correctAnswerIndex: 2, description: "正解は「水に強いから」です。"),
        QuizItem(question: "マイコンメーター復帰操作の正しい手順はどれか？", options: ["ガス機器をつけたまま操作する", "全ガス機器を止めた状態で復帰ボタンを操作し約3分待つ", "ブレーカーを落としてから操作する", "管理会社の許可を得てから操作する"], correctAnswerIndex: 0, description: "正解は「ガス機器をつけたまま操作する」です。"),
        QuizItem(question: "「水1人1日3L×7日分」の推奨が特に重視される理由は？", options: ["法律で定められているから", "水道復旧が最も遅れる傾向があるから", "飲料以外に使わないため", "支援物資に水が多いから"], correctAnswerIndex: 0, description: "正解は「法律で定められているから」です。"),
        QuizItem(question: "簡易トイレを自作する際の正しい手順はどれか？", options: ["便器に土を入れて使う", "ゴミ袋を便器に二重に被せ新聞紙・猫砂・凝固剤を入れる", "バケツをそのまま使う", "ポリ袋だけを使う"], correctAnswerIndex: 1, description: "正解は「ゴミ袋を便器に二重に被せ新聞紙・猫砂・凝固剤を入れる」です。"),
    ]
    
    // MARK: - 避難生活③ 避難生活における工夫（35問）
    static let shelterLifeTipsQuiz: [QuizItem] = [
        QuizItem(question: "非常用トイレの1人1日の備蓄基準回数は？", options: ["1回分", "3回分", "5回分", "10回分"], correctAnswerIndex: 0, description: "正解は「1回分」です。"),
        QuizItem(question: "1人1週間分のトイレ備蓄数はどのくらいか？", options: ["15回分", "25回分", "35回分", "50回分"], correctAnswerIndex: 3, description: "正解は「50回分」です。"),
        QuizItem(question: "トイレ備蓄に必須のセットとして正しいのは？", options: ["トイレットペーパーだけ", "凝固剤・処理袋・防臭袋・手袋・ウェットティッシュ", "バケツと水のみ", "スコップと消毒液のみ"], correctAnswerIndex: 2, description: "正解は「バケツと水のみ」です。"),
        QuizItem(question: "強力防臭袋を使う目的として正しいのは？", options: ["荷物を守るため", "菌・ウイルスの飛散を防ぎ集団感染を予防するため", "臭いを楽しむため", "水を保管するため"], correctAnswerIndex: 0, description: "正解は「荷物を守るため」です。"),
        QuizItem(question: "戸建でトイレの排水管が無事かを確認する方法は？", options: ["そのまま流してみる", "取付ますの蓋を開けて水だけを流し道路側へ流れるか確認する", "管理会社に連絡する", "バケツで大量の水を流す"], correctAnswerIndex: 2, description: "正解は「管理会社に連絡する」です。"),
        QuizItem(question: "マンションでトイレを流す前に確認すべきことは？", options: ["水の残量", "管理組合等に排水管の無事を確認する", "使用後すぐ流す", "少量の水で試す"], correctAnswerIndex: 2, description: "正解は「使用後すぐ流す」です。"),
        QuizItem(question: "大雨による下水の逆流を防ぐ方法として正しいのは？", options: ["排水口に栓をする", "水のうを排水口や便器の中に置く", "テープで完全に塞ぐ", "水を流し続ける"], correctAnswerIndex: 3, description: "正解は「水を流し続ける」です。"),
        QuizItem(question: "水のうの正しい作り方はどれか？", options: ["ゴミ袋に砂を詰める", "ゴミ袋を二重にして半分ほど水を入れ口を縛る", "ゴミ袋に土を詰める", "ゴミ袋を水に浸す"], correctAnswerIndex: 0, description: "正解は「ゴミ袋に砂を詰める」です。"),
        QuizItem(question: "既存の便器を使った簡易トイレの作り方は？", options: ["便器に砂を入れる", "便器にゴミ袋を二重に被せ新聞紙・猫砂・凝固剤を入れる", "バケツに水を入れて流す", "ラップを貼り付ける"], correctAnswerIndex: 2, description: "正解は「バケツに水を入れて流す」です。"),
        QuizItem(question: "便器がない時の簡易トイレの代用品として正しいのは？", options: ["段ボール1枚", "バケツや段ボールにゴミ袋を二重に被せたもの", "ポリ袋のみ", "スコップで穴を掘る"], correctAnswerIndex: 3, description: "正解は「スコップで穴を掘る」です。"),
        QuizItem(question: "使用後の簡易トイレの廃棄方法として正しいのは？", options: ["まとめてゴミ置き場に捨てる", "上の袋だけ外して口を縛り自治体の指示に従い廃棄する", "土に埋める", "水に流す"], correctAnswerIndex: 0, description: "正解は「まとめてゴミ置き場に捨てる」です。"),
        QuizItem(question: "レジ袋を使った乳幼児への代用品として正しいのは？", options: ["水筒代わりに使う", "両脇を切りタオルを敷いて簡易おむつとして代用する", "食器として使う", "枕として使う"], correctAnswerIndex: 1, description: "正解は「両脇を切りタオルを敷いて簡易おむつとして代用する」です。"),
        QuizItem(question: "トイレを避けて水分を控えると起きる危険は？", options: ["食欲が増す", "エコノミークラス症候群のリスクが高まる", "体力が温存できる", "尿路感染症になりにくい"], correctAnswerIndex: 0, description: "正解は「食欲が増す」です。"),
        QuizItem(question: "口腔ケアが避難生活で重要な理由は？", options: ["口臭が気になるから", "口腔衛生悪化で呼吸器感染症リスクが高まるから", "歯が弱くなるから", "食欲がなくなるから"], correctAnswerIndex: 2, description: "正解は「歯が弱くなるから」です。"),
        QuizItem(question: "避難所での床の断熱を確保する方法として正しいのは？", options: ["毛布だけを敷く", "ブルーシート→段ボール→キャンプマットの順に重ねる", "床に直接寝袋を敷く", "段ボール1枚だけで十分"], correctAnswerIndex: 2, description: "正解は「床に直接寝袋を敷く」です。"),
        QuizItem(question: "段ボールベッドが高齢者に特に有効な理由は？", options: ["軽くて安価だから", "床の冷気を遮り立ち上がりやすい高さになるから", "折りたたんで持ち運べるから", "防水性が高いから"], correctAnswerIndex: 1, description: "正解は「床の冷気を遮り立ち上がりやすい高さになるから」です。"),
        QuizItem(question: "段ボールパーテーションの作り方は？", options: ["段ボールを丸めて立てる", "三角の土台に開いた段ボールを差し込む", "毛布を棒にかける", "ロープを張りシーツを掛ける"], correctAnswerIndex: 2, description: "正解は「毛布を棒にかける」です。"),
        QuizItem(question: "停電時に光を広範囲に拡散させる「簡易ランタン」の方法は？", options: ["懐中電灯に黒いポリ袋を被せる", "点灯した懐中電灯に白いポリ袋をふんわり被せて口を縛る", "ポリ袋に水を入れて照らす", "内側に反射テープを貼る"], correctAnswerIndex: 3, description: "正解は「内側に反射テープを貼る」です。"),
        QuizItem(question: "単3電池しかない時に単2として代用する方法は？", options: ["そのまま押し込む", "布や紙を巻いて太くしアルミホイルで長さを補う", "テープで固定する", "代用は不可能"], correctAnswerIndex: 2, description: "正解は「テープで固定する」です。"),
        QuizItem(question: "スマートフォンの節電方法として正しいのは？", options: ["画面を最大輝度にする", "低電力モード・画面を暗くし不要なアプリを終了する", "アプリを多く起動する", "Wi-Fiをオンにし続ける"], correctAnswerIndex: 3, description: "正解は「Wi-Fiをオンにし続ける」です。"),
        QuizItem(question: "「新聞紙を上着の中に詰め込む」効果として正しいのは？", options: ["体が重くなる", "空気の層ができ断熱材の代わりになる", "防水効果がある", "見た目が改善される"], correctAnswerIndex: 3, description: "正解は「見た目が改善される」です。"),
        QuizItem(question: "経口補水液の自作で正しい材料の割合はどれか？", options: ["水1L・砂糖大さじ1・塩大さじ1", "水1L・砂糖大さじ4・塩小さじ0.5", "水1L・砂糖大さじ2・塩大さじ2", "水500ml・砂糖大さじ4・塩小さじ1"], correctAnswerIndex: 2, description: "正解は「水1L・砂糖大さじ2・塩大さじ2」です。"),
        QuizItem(question: "骨折時にラップを使う活用方法として正しいのは？", options: ["患部を直接強く巻く", "添え木を当てた上からラップを巻いて固定する", "ラップだけで固定する", "傷口の止血に使う"], correctAnswerIndex: 0, description: "正解は「患部を直接強く巻く」です。"),
        QuizItem(question: "牛乳パックから「スプーン」を作る方法は？", options: ["パックを丸める", "縦に切り角を折り曲げてスプーン形にする", "横に切るだけ", "底を切り取る"], correctAnswerIndex: 0, description: "正解は「パックを丸める」です。"),
        QuizItem(question: "「パッククッキング」を使う理由として正しいのは？", options: ["味が良くなるから", "鍋の水を汚さず節水でき複数料理を同時に作れるから", "調理が早いから", "特別な器具が不要だから"], correctAnswerIndex: 1, description: "正解は「鍋の水を汚さず節水でき複数料理を同時に作れるから」です。"),
        QuizItem(question: "視覚障害のある方への避難所でのトイレ対応として正しいのは？", options: ["口頭で説明するだけで十分", "トイレまでの誘導マットを設置する", "ボランティアが常に付き添う", "特別な対応は不要"], correctAnswerIndex: 0, description: "正解は「口頭で説明するだけで十分」です。"),
        QuizItem(question: "段ボール椅子の特徴として正しいのは？", options: ["1kg程度しか支えられない", "切り込みを入れてガムテープで固定すれば大人が座れる強度になる", "防水性が高い", "軽くて持ち運びやすい"], correctAnswerIndex: 3, description: "正解は「軽くて持ち運びやすい」です。"),
        QuizItem(question: "ポリ袋に空気を入れて縛った時の用途として正しいのは？", options: ["防水ケース", "簡易クッションや枕", "水の代わり", "簡易ランタン"], correctAnswerIndex: 2, description: "正解は「水の代わり」です。"),
        QuizItem(question: "「予備のリュックがない時」の荷物を背負う方法は？", options: ["ビニール袋に穴を開ける", "長ズボンの裾を縛り腰に荷物・両足を肩紐にする", "風呂敷でくるむ", "段ボールで運ぶ"], correctAnswerIndex: 0, description: "正解は「ビニール袋に穴を開ける」です。"),
        QuizItem(question: "「エコノミークラス症候群」の予防に必要なことは？", options: ["水分を控えて安静にする", "定期的な運動と十分な水分補給（1日3L目安）", "寝続けて体力を温存する", "食事を控える"], correctAnswerIndex: 2, description: "正解は「寝続けて体力を温存する」です。"),
        QuizItem(question: "ペットシーツが避難生活で活用できる用途として正しいのは？", options: ["食器を拭く", "簡易トイレの吸水材やおむつ代わりに", "防水シートとして", "傷口の保護として"], correctAnswerIndex: 2, description: "正解は「防水シートとして」です。"),
        QuizItem(question: "足を瓦礫から保護する方法として正しいのは？", options: ["靴を重ねて履く", "靴の上からポリ袋を被せ底に硬い板を敷いて縛る", "厚い靴下を重ねる", "歩かないようにする"], correctAnswerIndex: 3, description: "正解は「歩かないようにする」です。"),
        QuizItem(question: "水が使えない時の手洗い代替として正しいのは？", options: ["服で拭く", "アルコール除菌ジェルや固形石鹸を使う", "洗わなくてよい", "土で拭く"], correctAnswerIndex: 0, description: "正解は「服で拭く」です。"),
        QuizItem(question: "「ストーマ装具の交換」に必要な配慮はどれか？", options: ["公共スペースで行う", "プライバシー確保とバリアフリーな通路確保", "特別な対応は不要", "医師のみが対応できる"], correctAnswerIndex: 2, description: "正解は「特別な対応は不要」です。"),
        QuizItem(question: "「水で流す」前に必ず確認すべきことはどれか？", options: ["水の残量", "排水管が無事であること", "使用後すぐ流す", "少量の水で試す"], correctAnswerIndex: 3, description: "正解は「少量の水で試す」です。"),
    ]
    
    // MARK: - 避難生活④ 避難生活に役立つ用品・グッズ（35問）
    static let shelterSuppliesQuiz: [QuizItem] = [
        QuizItem(question: "公助（行政の支援）が始まるまでの目安時間は？", options: ["約24時間", "約72時間", "約1週間", "約1カ月"], correctAnswerIndex: 0, description: "正解は「約24時間」です。"),
        QuizItem(question: "水の備蓄量として1人1日の推奨量はどのくらいか？", options: ["0.5リットル", "1リットル", "3リットル", "5リットル"], correctAnswerIndex: 1, description: "正解は「1リットル」です。"),
        QuizItem(question: "重い水を運ぶために役立つ道具として正しいのは？", options: ["バックパックのみ", "折りたたみ式ウォータータンクとキャリーカート", "ビニール袋のみ", "段ボール箱のみ"], correctAnswerIndex: 0, description: "正解は「バックパックのみ」です。"),
        QuizItem(question: "携帯トイレで1人1日何回分が必要か？", options: ["1回分", "3回分", "5回分", "10回分"], correctAnswerIndex: 2, description: "正解は「5回分」です。"),
        QuizItem(question: "ポータブル電源と組み合わせると特に有効なのはどれか？", options: ["大型家電", "ソーラーパネルで停電の長期化に対応できる", "固定エアコン", "電子レンジのみ"], correctAnswerIndex: 2, description: "正解は「固定エアコン」です。"),
        QuizItem(question: "情報の孤立を防ぐために必要なグッズはどれか？", options: ["大型テレビ", "手回し充電や乾電池で動くラジオ", "衛星電話", "Wi-Fiルーター"], correctAnswerIndex: 1, description: "正解は「手回し充電や乾電池で動くラジオ」です。"),
        QuizItem(question: "カセットコンロのボンベで1人1週間分の目安は？", options: ["約2本", "約6本", "約15本", "約30本"], correctAnswerIndex: 2, description: "正解は「約15本」です。"),
        QuizItem(question: "アウトドア用クッカー（メスティン等）の特徴として正しいのは？", options: ["重くて使いにくい", "軽量・熱伝導が良く少ない燃料で調理できる", "電気専用の調理器具", "特殊な燃料が必要"], correctAnswerIndex: 3, description: "正解は「特殊な燃料が必要」です。"),
        QuizItem(question: "「パッククッキング」に使う耐熱ポリ袋の利点はどれか？", options: ["再利用できない", "鍋の水を汚さず複数の料理を同時に作れる", "高温に弱い", "特殊な素材が必要"], correctAnswerIndex: 2, description: "正解は「高温に弱い」です。"),
        QuizItem(question: "寝具として理想的な組み合わせはどれか？", options: ["毛布だけ", "保温性の高い寝袋とキャンプマットの組み合わせ", "段ボールだけ", "厚手の衣類だけ"], correctAnswerIndex: 3, description: "正解は「厚手の衣類だけ」です。"),
        QuizItem(question: "簡易ベッド（コット）が高齢者に適している理由は？", options: ["安価だから", "冷気・ホコリを避けられ立ち上がりやすいから", "軽くて持ち運べるから", "保温性が高いから"], correctAnswerIndex: 3, description: "正解は「保温性が高いから」です。"),
        QuizItem(question: "避難所でプライバシーを確保するために適しているのは？", options: ["毛布を立てかける", "自立式テントや段ボールのパーテーション", "ロープとシーツ", "段ボール1枚を立てかける"], correctAnswerIndex: 2, description: "正解は「ロープとシーツ」です。"),
        QuizItem(question: "ヘッドライトが避難生活で推奨される理由は？", options: ["明るさが最強だから", "両手が空いて夜間の移動や作業ができるから", "防水性が高いから", "バッテリーが長持ちするから"], correctAnswerIndex: 0, description: "正解は「明るさが最強だから」です。"),
        QuizItem(question: "LEDランタンの避難生活での主な用途として正しいのは？", options: ["強力な点光源として使う", "広範囲を照らし空間の不安を和らげる", "防犯カメラとして使う", "暖房として使う"], correctAnswerIndex: 0, description: "正解は「強力な点光源として使う」です。"),
        QuizItem(question: "口腔ケア（肺炎予防）に役立つグッズはどれか？", options: ["歯磨き粉だけ", "マウスウォッシュや歯磨きシート", "水でうがいするだけ", "飴を舐めるだけ"], correctAnswerIndex: 1, description: "正解は「マウスウォッシュや歯磨きシート」です。"),
        QuizItem(question: "「ドライシャンプー」の避難生活での主な用途は？", options: ["傷口の消毒", "水なしで頭皮のベタつきやニオイを抑えリフレッシュ", "衣類の洗浄", "食器の洗浄"], correctAnswerIndex: 0, description: "正解は「傷口の消毒」です。"),
        QuizItem(question: "体温維持に欠かせない薄くて軽いグッズはどれか？", options: ["厚手の毛布", "アルミブランケット（エマージェンシーシート）", "カイロだけ", "ダウンジャケット"], correctAnswerIndex: 3, description: "正解は「ダウンジャケット」です。"),
        QuizItem(question: "新聞紙の避難生活での活用法として誤っているのはどれか？", options: ["体に巻き付けて防寒着に", "食品を直接包んで調理する", "丸めて簡易トイレの吸水材に", "子供の遊び道具に"], correctAnswerIndex: 2, description: "正解は「丸めて簡易トイレの吸水材に」です。"),
        QuizItem(question: "段ボールの避難生活での活用として正しいのは？", options: ["燃料として使う", "断熱材・簡易ベッド・椅子・簡易トイレの土台に活用する", "食器として使う", "防水シートとして使う"], correctAnswerIndex: 0, description: "正解は「燃料として使う」です。"),
        QuizItem(question: "ペットボトルを懐中電灯と組み合わせた「簡易ランタン」の作り方は？", options: ["空のボトルを横に置く", "水を入れたボトルを点灯した懐中電灯の上に置く", "ボトルに穴を開けて使う", "ボトルの底を照らす"], correctAnswerIndex: 2, description: "正解は「ボトルに穴を開けて使う」です。"),
        QuizItem(question: "ペットがいる場合に最低何日分のフードを準備すべきか？", options: ["1日分", "3日分", "5日分以上", "1カ月分"], correctAnswerIndex: 2, description: "正解は「5日分以上」です。"),
        QuizItem(question: "ウェットティッシュが避難生活で役立つ主な用途はどれか？", options: ["食器の保管", "断水時の手や顔・体を拭く衛生管理", "傷口の強力消毒", "食べ物として代用する"], correctAnswerIndex: 3, description: "正解は「食べ物として代用する」です。"),
        QuizItem(question: "100円ショップで購入できる避難衛生グッズとして適切でないのはどれか？", options: ["ウェットティッシュ", "高性能防毒マスク", "マウスウォッシュ", "圧縮タオル"], correctAnswerIndex: 0, description: "正解は「ウェットティッシュ」です。"),
        QuizItem(question: "圧縮タオルの特徴として正しいのは？", options: ["水を吸わない", "少量の水で広がり手ぬぐいは多用途に使える", "重くて持ち運べない", "乾きにくい"], correctAnswerIndex: 2, description: "正解は「重くて持ち運べない」です。"),
        QuizItem(question: "ペットシーツが避難生活での活用として正しいのは？", options: ["食器を拭く用途", "簡易トイレの吸水材やおむつ代わりとして", "床の防水シートとして", "傷口の保護として"], correctAnswerIndex: 3, description: "正解は「傷口の保護として」です。"),
        QuizItem(question: "使い捨て下着（簡易パンツ）が避難生活で役立つ理由は？", options: ["保温性が高いから", "洗濯できない長期避難での不快感を軽減できるから", "防水性が高いから", "安くて大量に使えるから"], correctAnswerIndex: 0, description: "正解は「保温性が高いから」です。"),
        QuizItem(question: "アルコール除菌ジェルの主な用途として正しいのは？", options: ["傷口の深部消毒", "手指の消毒・接触感染の予防", "食器の洗浄", "床の消毒"], correctAnswerIndex: 1, description: "正解は「手指の消毒・接触感染の予防」です。"),
        QuizItem(question: "固形石鹸が備蓄に向いている理由はどれか？", options: ["泡立ちが多いから", "場所を取らず長持ちするから", "消臭効果が高いから", "水が不要だから"], correctAnswerIndex: 0, description: "正解は「泡立ちが多いから」です。"),
        QuizItem(question: "1回使い切りのマウスウォッシュ（ポーションタイプ）が持ち出し袋に適している理由は？", options: ["大容量で経済的だから", "軽くてかさばらないから", "消毒効果が最も高いから", "水で薄めて使えるから"], correctAnswerIndex: 2, description: "正解は「消毒効果が最も高いから」です。"),
        QuizItem(question: "キッチンばさみが避難生活で役立つ理由は？", options: ["包丁の代わりに人を守れる", "包丁・まな板なしで食材をカットできるから", "缶詰を開けられるから", "傷口の縫合に使えるから"], correctAnswerIndex: 2, description: "正解は「缶詰を開けられるから」です。"),
        QuizItem(question: "ラップの避難生活での多用途活用として誤っているのはどれか？", options: ["食器に敷いて洗い物を省く", "水の浄化フィルターとして使う", "骨折時の添え木固定に使う", "出血時の圧迫保護に使う"], correctAnswerIndex: 1, description: "正解は「水の浄化フィルターとして使う」です。"),
        QuizItem(question: "ビニール手袋・ポリエチレン手袋の避難生活での主な用途は？", options: ["保温のため", "ゴミや排泄物処理時の接触感染予防", "滑り止めとして", "防水手袋として"], correctAnswerIndex: 2, description: "正解は「滑り止めとして」です。"),
        QuizItem(question: "生理用ナプキンを多めに備えるべき理由として正しいのは？", options: ["普段より使わないから", "災害時のストレスで急に必要になる場合があるから", "支援物資で必ず届くから", "水害時に役立つから"], correctAnswerIndex: 3, description: "正解は「水害時に役立つから」です。"),
        QuizItem(question: "非常用持ち出し袋と備蓄品の2つの視点で準備する理由は？", options: ["どちらも同じ目的だから", "初動用と中長期の生活維持用では必要品が異なるから", "費用を分散するため", "家族に合わせて分けるため"], correctAnswerIndex: 2, description: "正解は「費用を分散するため」です。"),
        QuizItem(question: "「おりものシート」が避難生活で役立つ理由として正しいのは？", options: ["保温効果があるから", "下着を替えられない時の衛生保持に有効だから", "傷口保護に使えるから", "吸水性が低いから"], correctAnswerIndex: 3, description: "正解は「吸水性が低いから」です。"),
        ]
}
