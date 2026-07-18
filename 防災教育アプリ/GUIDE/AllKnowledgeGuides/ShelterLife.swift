//
//  ShelterLife.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.
//
import SwiftUI



// MARK: - Evacuation Life Section Enum
enum EvacuationGuideLifeSection: String, CaseIterable, Identifiable, GuideSectionCase {
    case judgment
    case lifeline
    case tips
    case goods

    var id: String { rawValue }

    var name: String {
        switch self {
        case .judgment: return "避難生活の判断"
        case .lifeline: return "ライフライン"
        case .tips:     return "避難生活の工夫"
        case .goods:    return "役立つ用品・グッズ"
        }
    }

    var subtitle: String {
        switch self {
        case .judgment: return "天井・床・壁をチェックし在宅避難の可否を判断しよう"
        case .lifeline: return "飲料水・生活排水をそれぞれ十分に備えよう"
        case .tips:     return "トイレ・睡眠・道具の代用アイデアをまとめた"
        case .goods:    return "普段使いできる防災グッズを選ぼう"
        }
    }

    var icon: String {
        switch self {
        case .judgment: return "checkmark.shield.fill"
        case .lifeline: return "bolt.slash.fill"
        case .tips:     return "lightbulb.fill"
        case .goods:    return "bag.fill"
        }
    }

    var imageName: String { icon }

    var color: Color {
        switch self {
        case .judgment: return Color(red: 0.28, green: 0.25, blue: 0.62)
        case .lifeline: return Color(red: 0.24, green: 0.20, blue: 0.55)
        case .tips:     return Color(red: 0.20, green: 0.16, blue: 0.48)
        case .goods:    return Color(red: 0.16, green: 0.12, blue: 0.40)
        }
    }

    var content: [DescriptionSection] {
        switch self {
        case .judgment: return EvacuationGuideLifeContent.judgment
        case .lifeline: return EvacuationGuideLifeContent.lifeline
        case .tips:     return EvacuationGuideLifeContent.tips
        case .goods:    return EvacuationGuideLifeContent.goods
        }
    }

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: content
        )
    }
}

extension EvacuationGuideLifeSection: GuideDisplayable {}

// MARK: - Evacuation Life Content with icons
enum EvacuationGuideLifeContent {

    // MARK: - Judgment
    static let judgment: [DescriptionSection] = [
        DescriptionSection(
            title: "避難の意思決定フロー",
            color: .teal,
            icon: "map.fill",
            contents: [
                .keyPoint("ハザードマップで自宅周辺の浸水深や土砂災害リスクを確認する"),
                .header1("警戒レベルに応じた行動"),
                .header2("レベル3（高齢者等避難）"),
                .point("高齢者・障害のある方・乳幼児連れなど避難に時間を要する人は避難を開始する"),
                .header2("レベル4（避難指示）"),
                .point("危険な場所にいる全員が必ず避難するタイミング"),
                .header2("レベル5（緊急安全確保）"),
                .point("すでに災害が発生・切迫しており直ちに命を守るための最善の行動をとる"),
                .header1("浸水深50cmの壁"),
                .keyPoint("浸水深50cmを超えると大人の歩行が困難になる"),
                .point("水圧で玄関ドアが開かなくなるリスクがある"),
                .point("この深さに達する前に移動を完了させるのが原則"),
                .header1("垂直避難"),
                .point("外への移動がかえって危険な場合は頑丈なマンションなどの上層階へ移動する"),
                .caption("1階や半地下の家屋は浸水害のリスクが極めて高いため早期の立ち退き避難が不可欠")
            ]
        ),
        DescriptionSection(
            title: "マイ・タイムライン",
            color: .teal,
            icon: "clock.fill",
            contents: [
                .keyPoint("水害のような進行型災害では事前に避難のタイミングを整理しておく"),
                .header1("ステージ1：基本的な逃げ方の検討"),
                .point("ハザードマップを活用し大河川の氾濫という標準的なシナリオに対して防災行動を整理する"),
                .header1("ステージ2：より実践的な検討"),
                .point("中小河川の氾濫や内水被害も考慮に入れ平日・休日・夜間の時間軸を想定して考える"),
                .header1("ステージ3：他の災害リスクの考慮"),
                .point("土砂災害など降雨に伴って発生する他の一連の災害リスクも含めて逃げ方を考える")
            ]
        ),
        DescriptionSection(
            title: "避難場所の選択肢",
            color: .teal,
            icon: "house.and.flag.fill",
            contents: [
                .header1("在宅避難"),
                .point("建物に大きな損傷や傾きがなく浸水リスクが解消されていること"),
                .point("最低3日分（推奨1週間分）の備蓄（水・食料・簡易トイレ）があること"),
                .lifesaver("支援物資や情報から孤立する「情報難民」のリスクに注意"),
                .caption("断水時は排水管の破損を確認するまでトイレを流してはいけない"),
                .header1("避難所避難"),
                .point("家屋の倒壊・焼失の恐れがある場合や自力での生活が困難な場合に選択"),
                .point("段ボールベッドやキャンプ用マットで床の冷えと硬さを対策する"),
                .point("障害者や高齢者のために「福祉避難所」が設置されることがある"),
                .header1("車中泊避難"),
                .point("プライバシー確保やペット連れを理由に選択されるケースが増加"),
                .ng("長時間狭い座席での滞在"),
                .caption("エコノミークラス症候群のリスクが高まる"),
                .ng("冬場にマフラーが雪で埋まったまま使用する"),
                .caption("一酸化炭素中毒の危険がある"),
                .lifesaver("足を伸ばして寝られるフラットな空間を確保しこまめな水分補給と運動を心がける")
            ]
        ),
        DescriptionSection(
            title: "被災後の建物安全確認",
            color: .teal,
            icon: "building.fill",
            contents: [
                .header1("応急危険度判定"),
                .point("自治体が実施し余震による二次被害防止のためステッカーで判定する"),
                .point("調査済（緑）・要注意（黄）・危険（赤）の3段階"),
                .header1("ライフライン停止への対応"),
                .point("電気：避難で家を離れる際は通電火災を防ぐため必ずブレーカーを落とす"),
                .point("ガス：ガスの臭いがしたら火気厳禁で窓を開け異常がなければマイコンメーターで復帰操作"),
                .point("水：1人あたり1日3リットル×7日分（計21リットル）の備蓄が強く推奨")
            ]
        )
    ]

    // MARK: - Lifeline
    static let lifeline: [DescriptionSection] = [
        DescriptionSection(
            title: "電気が止まった時（停電）",
            color: .teal,
            icon: "bolt.slash.fill",
            contents: [
                .keyPoint("避難で家を離れる際は必ずブレーカーを落とす"),
                .point("停電中はすべての家電のプラグをコンセントから抜いておく"),
                .header1("明かりの確保"),
                .point("懐中電灯やLEDランタンを使用する"),
                .header2("簡易ランタンの作り方"),
                .point("ポリ袋方式：点灯した懐中電灯の上に白いポリ袋をふんわり被せて口を縛る"),
                .point("ペットボトル方式：水を入れたペットボトルの下に懐中電灯を置くと光が拡散する"),
                .header1("電源の確保"),
                .point("スマートフォンの充電にはモバイルバッテリーやポータブル電源・ソーラーチャージャーを活用"),
                .header1("冷蔵庫の管理"),
                .point("ドアの開閉を最小限にすれば2〜3時間は冷気が保たれる"),
                .point("冷凍食品や保冷剤を冷蔵室の一番上の棚に移すか、クーラーボックスへ移動させる")
            ]
        ),
        DescriptionSection(
            title: "水が止まった時（断水）",
            color: .teal,
            icon: "drop.slash.fill",
            contents: [
                .keyPoint("排水管の無事を確認するまで絶対に水を流さない"),
                .point("管が破損していると逆流や階下への漏水の原因になる"),
                .header1("水の運搬と保管"),
                .point("給水拠点からはポリタンクやキャリーカートを使って運ぶ"),
                .point("段ボール箱の中にポリ袋を敷き粘着テープで補強すれば代用可能"),
                .header1("簡易トイレの自作"),
                .numberedPoint("便器にポリ袋を二重に被せる"),
                .numberedPoint("中に細かくちぎった新聞紙・猫砂・凝固剤を入れる"),
                .numberedPoint("使用後は上の袋だけを外し口をしっかり縛って廃棄する"),
                .header1("衛生・洗浄の工夫"),
                .point("食器にラップやアルミホイルを敷いてから使うことで洗い物をなくせる"),
                .point("身体の清潔にはウェットティッシュやボディシートを活用する"),
                .point("口腔ケアにはマウスウォッシュを活用する")
            ]
        ),
        DescriptionSection(
            title: "ガスが止まった時",
            color: .teal,
            icon: "flame.slash",
            contents: [
                .keyPoint("カセットコンロと予備ボンベを確保する"),
                .caption("1人1週間で約6本以上が目安"),
                .header1("パッククッキング（節水調理）"),
                .point("耐熱性のポリ袋に食材を入れて湯せんで加熱する"),
                .point("鍋の水を汚さず再利用できるため非常に効率的"),
                .point("複数の料理を同時に作れる"),
                .header1("安全確認と復帰操作"),
                .ng("ガス臭い時に火気を使う"),
                .point("ガス臭い時は窓を開けガス会社に連絡する"),
                .point("異常がない場合はすべてのガス機器を止めた状態で復帰ボタンを操作（約3分待機）")
            ]
        ),
        DescriptionSection(
            title: "冬場の寒さ対策",
            color: .teal,
            icon: "thermometer.snowflake",
            contents: [
                .header1("新聞紙による保温"),
                .point("新聞紙を数枚重ねて肩から羽織りテープで止めると簡易上着になる"),
                .point("靴下の上に新聞紙を巻きその上からポリ袋を被せてから靴下を履くと足元の冷えを防げる"),
                .header1("足の保護"),
                .point("瓦礫が散乱している場所では靴の上からポリ袋を被せ靴底に板などを敷いて縛る"),
                .header1("経口補水液の自作"),
                .keyPoint("水1L・砂糖大さじ4杯・塩小さじ0.5杯を混ぜる"),
                .point("水よりも吸収率の高い飲み物を作れる")
            ]
        )
    ]

    // MARK: - Tips
    static let tips: [DescriptionSection] = [
        DescriptionSection(
            title: "トイレ対策",
            color: .teal,
            icon: "toilet.fill",
            contents: [
                .keyPoint("1人1日5回 × 7日分（計35回分）の携帯トイレを人数分用意する"),
                .header1("必須セット"),
                .point("携帯トイレ（袋と凝固剤）・トイレットペーパー・防臭袋・ビニール手袋・ウェットティッシュ"),
                .lifesaver("強力な防臭袋は菌やウイルスの飛散を防ぐ防壁としても有効"),
                .header1("排水管の安全確認フロー"),
                .header2("戸建の場合"),
                .point("敷地内の「取付ます（小さなマンホール）」の蓋を開け水だけを流して道路側へ流れているか確認する"),
                .header2("マンションの場合"),
                .point("管理組合等に排水管の無事を確認してから使用ルールを決める"),
                .header1("逆流防止"),
                .point("45Lのゴミ袋を二重にし半分ほど水を入れた「水のう」を排水口や便器の中に置く"),
                .header1("要配慮者への対応"),
                .point("乳幼児：レジ袋の両脇を切りタオルを敷くことで「簡易おむつ」として代用できる"),
                .point("視覚障害：トイレまでの誘導マットの設置"),
                .point("聴覚障害：「使用中」の札を掲げるなどの工夫")
            ]
        ),
        DescriptionSection(
            title: "睡眠と住環境の改善",
            color: .teal,
            icon: "bed.double.fill",
            contents: [
                .keyPoint("硬く冷たい床での生活は体力を奪うため断熱とクッション性の確保が不可欠"),
                .header1("段ボールの活用"),
                .point("床にブルーシートを敷きその上に段ボールや発泡スチロールを重ねて簡易ベッドを作る"),
                .point("厚手の段ボール箱に補強材を入れて並べ天板を載せれば高齢者でも立ち上がりやすいベッドになる"),
                .header1("プライバシーの確保"),
                .point("段ボールを三角に組み立てた土台に開いた段ボールを差し込むだけで簡易パーテーションが作れる"),
                .point("自立式テントも視線を遮る心理的なシェルターになる"),
                .header1("車中泊での工夫"),
                .keyPoint("座席の段差をタオルや衣類で埋めてフラットにする"),
                .caption("エコノミークラス症候群の原因となる血行不良を防ぐ"),
                .header1("枕・椅子の自作"),
                .point("ポリ袋に空気を入れて口を縛れば簡易クッションや枕になる"),
                .point("段ボール箱に切り込みを入れて三角形につぶしガムテープで固定すれば椅子になる")
            ]
        ),
        DescriptionSection(
            title: "道具の代用アイデア",
            color: .teal,
            icon: "lightbulb.fill",
            contents: [
                .header1("明かりと電源"),
                .point("懐中電灯の上に白いポリ袋をふわっと被せるか水を入れたペットボトルを載せると簡易ランタンになる"),
                .point("単三電池しかない場合、布や紙を巻き付けて直径を太くしアルミホイルや10円玉で長さを補う"),
                .header1("食器の自作"),
                .point("2Lのペットボトルを横に切れば皿に、500mlの牛乳パックを縦に切り角を折り曲げればスプーンになる"),
                .header1("リュックの自作"),
                .point("長ズボンの裾を紐で結び腰の部分に荷物を入れ両足の部分を肩紐にして背負う"),
                .header1("ラップの多用途活用"),
                .point("傷口の保護・骨折時の添え木の固定・出血時の圧迫止血の上からの保護にも役立つ"),
                .header1("健康維持"),
                .lifesaver("エコノミークラス症候群予防：1日1.5〜2リットルの水分補給と定期的な足首運動"),
                .point("口腔ケア：マウスウォッシュや指にガーゼを巻いて拭き取るケアが重要")
            ]
        )
    ]

    // MARK: - Goods
    static let goods: [DescriptionSection] = [
        DescriptionSection(
            title: "ライフライン停止時に不可欠な三種の神器",
            color: .teal,
            icon: "staroflife.fill",
            contents: [
                .header1("水（飲料・生活用）"),
                .keyPoint("1人1日3リットルを目安に最低7日分（計21リットル）が推奨"),
                .point("給水拠点からの運搬には折りたたみ式ウォータータンクやキャリーカートが役立つ"),
                .header1("トイレ対策"),
                .point("1人1日5回×7日分（35回分）の凝固剤と処理袋を用意する"),
                .point("強力防臭袋（BOSなど）・水のいらないおしり拭き・からだふきも必須"),
                .header1("電源・情報確保"),
                .point("ポータブル電源・ソーラーパネル：スマホの充電や小型家電・電気毛布などに有効"),
                .point("ラジオ：手回し充電や乾電池で動くものが必要")
            ]
        ),
        DescriptionSection(
            title: "食事と調理を支えるグッズ",
            color: .teal,
            icon: "fork.knife",
            contents: [
                .keyPoint("温かい食事は張り詰めた神経を緩め精神的な安定に寄与する"),
                .point("カセットコンロと予備ボンベ（1人1週間で約6本）が最も汎用性が高い"),
                .point("アウトドア用クッカー（メスティン等）は軽量で少ない燃料での調理に適している"),
                .header1("時短・節水アイテム"),
                .point("ラップ・アルミホイル：皿に敷けば洗う手間が省ける"),
                .point("キッチンばさみ：包丁とまな板を使わずに食材をカットできる"),
                .point("ポリ袋：パッククッキング（湯せん調理）で鍋の水を汚さず複数の料理を作れる")
            ]
        ),
        DescriptionSection(
            title: "睡眠と住環境を整えるグッズ",
            color: .teal,
            icon: "moon.fill",
            contents: [
                .keyPoint("硬く冷たい床での雑魚寝は体力を奪い災害関連死のリスクを高める"),
                .point("保温性の高い寝袋（シュラフ）とキャンプマットの組み合わせが理想的"),
                .point("簡易ベッド（コット）：地面から体を離し冷気・ホコリ・アレルギー物質を避けられる"),
                .point("テント（自立式）や段ボールのパーテーションが視線を遮る心理的なシェルターになる")
            ]
        ),
        DescriptionSection(
            title: "100円ショップで揃えられる衛生グッズ",
            color: .teal,
            icon: "cart.fill",
            contents: [
                .header1("身体の清潔を保つケア用品"),
                .point("ウェットティッシュ・おしりふき：水が使えない時に手や顔・体を拭くのに必須"),
                .point("シャンプーシート・水のいらないシャンプー：水なしで頭皮のベタつきやニオイを抑える"),
                .point("マウスウォッシュ：1回使い切りのポーションタイプがおすすめ"),
                .point("圧縮タオル・手ぬぐい：コンパクトに持ち運べ包帯代わりや埃よけなど多用途"),
                .header1("トイレ・排泄関連"),
                .point("簡易トイレ：使用後に尿を固めて密閉でき衛生的に廃棄できる"),
                .point("消臭袋・ポリ袋：排泄物やゴミのニオイ漏れを防ぐ"),
                .point("ペットシーツ：吸水性が高く簡易トイレの吸水材として活用できる"),
                .header1("感染症予防・手当て用品"),
                .point("マスク：災害時の粉塵やウイルス対策に不可欠"),
                .point("ビニール手袋：ゴミや排泄物の処理・調理の際に接触感染を予防"),
                .point("アルコール除菌ジェル・固形石鹸：手指の消毒に役立つ"),
                .header1("女性・乳幼児向けの用品"),
                .point("生理用ナプキン・おりものシート：災害時のストレスで急に必要になる場合がある"),
                .lifesaver("これらのアイテムは普段の買い物ついでに低予算で揃えられる")
            ]
        )
    ]
}

struct EvacuationGuideLifeJudgmentScreen: View {
    var body: some View {
        GuideSectionDestination(section: EvacuationGuideLifeSection.judgment.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct EvacuationGuideLifeLifelineScreen: View {
    var body: some View {
        GuideSectionDestination(section: EvacuationGuideLifeSection.lifeline.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct EvacuationGuideLifeTipsScreen: View {
    var body: some View {
        GuideSectionDestination(section: EvacuationGuideLifeSection.tips.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct EvacuationGuideLifeGoodsScreen: View {
    var body: some View {
        GuideSectionDestination(section: EvacuationGuideLifeSection.goods.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}
// MARK: - Previews
#Preview("避難生活の判断") {
    NavigationStack {
        EvacuationGuideLifeJudgmentScreen()
    }
}
