//
//  Earthquake.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/13.
//

import SwiftUI




enum EarthquakeGuideContent {

    // MARK: - Home
    static let earthquakeHome_kitchen: [DescriptionSection] = [
        DescriptionSection(
            title: "台所・リビング",
            color: .red,
            icon: "flame.fill",
            contents: [
                .keyPoint("無理に火を消しに行かない"),
                .point("揺れで調理器具が滑り落ちて火傷の危険がある"),
                .point("コンロから離れ、テーブルの下で揺れが収まるのを待つ"),
                .header1("リビングでの注意"),
                .point("窓を背にしたテレビや家具は揺れでガラスを突き破る恐れがある"),
                .point("キャスター付きの家具や家電が猛スピードで移動してくる"),
                .keyPoint("「落ちてこない・倒れてこない・移動してこない」スペースへ身を隠す")
            ]
        )
    ]

    static let earthquakeHome_bathroom: [DescriptionSection] = [
        DescriptionSection(
            title: "浴室",
            color: .red,
            icon: "drop.fill",
            contents: [
                .keyPoint("裸のままの移動を最小限にする"),
                .header2("揺れの中"),
                .point("浴槽内にいれば体を沈めて頭を守る"),
                .point("洗い場にいるなら壁に背をつけてしゃがむ"),
                .ng("浴槽の縁を掴む"),
                .caption("揺れで手が滑りケガの原因になる"),
                .header2("揺れの後"),
                .keyPoint("裸足で歩かない"),
                .point("床にタオルやマットを敷いて避難ルートを作ってから移動する"),
                .header1("非常事態の判断"),
                .point("ドアが歪んで開かない場合はシャワーホースで窓を叩いて救助を求める"),
                .point("津波警報が出た際は服より「タオルと靴」だけで即避難する")
            ]
        )
    ]

    static let earthquakeHome_toilet: [DescriptionSection] = [
        DescriptionSection(
            title: "トイレ",
            color: .red,
            icon: "toilet.fill",
            contents: [
                .keyPoint("すぐにドアを開けて出口を確保する"),
                .header1("震度5弱以上の場合"),
                .keyPoint("「排水管が壊れている」と仮定して行動する"),
                .ng("水を流す"),
                .caption("マンションでは一軒が流すだけで階下全体が水浸しになるリスクがある"),
                .header1("閉じ込められた時の対処法"),
                .caption("ヒンジが歪んでいない場合"),
                .numberedPoint("トイレットペーパーの芯をつぶす"),
                .numberedPoint("潰した芯をドアの隙間に入れる"),
                .numberedPoint("押すとロックが解除され、ドアが開く")
            ]
        )
    ]

    static let earthquakeHome_bedroom: [DescriptionSection] = [
        DescriptionSection(
            title: "寝室",
            color: .red,
            icon: "bed.double.fill",
            contents: [
                .keyPoint("暗闇と避難経路の確保が最優先"),
                .point("布団や枕で頭を覆い、鏡台やタンスが倒れてこない位置へ移動する"),
                .header1("枕元に備えておくもの"),
                .point("眼鏡（ケース入り）"),
                .point("LEDライト"),
                .point("厚底のスリッパ"),
                .caption("停電で足元が見えないことが多い。割れたガラスを踏まないように動く")
            ]
        )
    ]

    static let earthquakeHome_stairs: [DescriptionSection] = [
        DescriptionSection(
            title: "階段・2階",
            color: .red,
            icon: "arrow.up.circle.fill",
            contents: [
                .keyPoint("慌てて動かない"),
                .header2("階段"),
                .point("途中で揺れに襲われたらその場にしゃがみ込む"),
                .ng("慌てて昇り降りする"),
                .caption("転落する危険があるため揺れが収まるまで待つ"),
                .header2("2階"),
                .keyPoint("あわてて1階に下りない"),
                .caption("耐震基準に不安がある古い建物は1階が押しつぶされる危険がある")
            ]
        )
    ]

    static let earthquakeHome_lifeline: [DescriptionSection] = [
        DescriptionSection(
            title: "ライフラインの安全判断",
            color: .red,
            icon: "bolt.fill",
            contents: [
                .header1("ブレーカー"),
                .keyPoint("避難所へ向かう際は必ずブレーカーを落とす"),
                .caption("通電火災（電気が復旧した際に損傷した家電から出火）を防ぐため"),
                .header1("ガス"),
                .point("震度5相当以上の揺れでガスメーターは自動遮断される"),
                .point("ガスの臭いがしなければ正しい手順で復帰操作が可能"),
                .header1("避難の判断基準"),
                .point("津波・火災・土砂災害の危険がある場合は直ちに避難"),
                .point("沿岸部で津波警報が出た際は着替えより避難を優先"),
                .lifesaver("「今いる場所の出口が塞がっていないか」「足元にケガの要因がないか」を常に意識する")
            ]
        )
    ]

    static let earthquakeHome: [DescriptionSection] =
        earthquakeHome_kitchen +
        earthquakeHome_bathroom +
        earthquakeHome_toilet +
        earthquakeHome_bedroom +
        earthquakeHome_stairs +
        earthquakeHome_lifeline

    // MARK: - Outdoors
    static let earthquakeOutdoors_city: [DescriptionSection] = [
        DescriptionSection(
            title: "繁華街・オフィス街",
            color: .red,
            icon: "building.2.fill",
            contents: [
                .keyPoint("建物から離れ、鞄などで頭を保護する"),
                .point("窓ガラスの破片・看板・外壁タイルの落下に注意"),
                .point("耐震性の高い鉄筋コンクリート造のビルへ避難するのも一つの選択肢"),
                .header1("住宅街"),
                .point("ブロック塀・石塀・自動販売機はすぐに離れる"),
                .point("古い住宅の屋根瓦やベランダの落下物に注意")
            ]
        )
    ]

    static let earthquakeOutdoors_facility: [DescriptionSection] = [
        DescriptionSection(
            title: "公共施設・商業施設",
            color: .red,
            icon: "cart.fill",
            contents: [
                .header1("ショッピングセンター・デパート"),
                .keyPoint("買い物カゴで頭を守る"),
                .point("陳列棚からの商品落下・ショーケースのガラス飛散からすぐ離れる"),
                .point("柱や階段の踊り場へ移動して身を守る"),
                .ng("飲食店の油鍋や熱湯に近づく"),
                .header1("地下街"),
                .point("地震に強い構造のため比較的安全"),
                .keyPoint("停電しても非常照明がつくまでむやみに動かない"),
                .point("約60mごとに設置されている非常口を目指し、壁づたいに歩く"),
                .header1("劇場・ホール"),
                .point("鞄などで頭を保護し、座席の間に身を隠す"),
                .ng("非常口や階段に殺到する"),
                .point("係員の指示を待つ")
            ]
        )
    ]

    static let earthquakeOutdoors_transport: [DescriptionSection] = [
        DescriptionSection(
            title: "電車・地下鉄",
            color: .red,
            icon: "tram.fill",
            contents: [
                .keyPoint("つり革や手すりにしっかりつかまる"),
                .ng("勝手に線路に下りる"),
                .point("乗務員や駅員の指示に従うことが大原則"),
                .header1("自動車"),
                .numberedPoint("ハザードランプを点灯して徐々に減速する"),
                .numberedPoint("道路の左側に停車する"),
                .numberedPoint("キーはつけたまま、ドアロックせずに避難する"),
                .caption("緊急車両の通行を妨げないように"),
                .header1("エレベーター"),
                .numberedPoint("揺れを感じたら全ての行先階のボタンを押す"),
                .numberedPoint("最初に止まった階で降りる"),
                .point("閉じ込められたらインターホンで外部と連絡し救助を待つ"),
                .ng("無理に脱出しようとする")
            ]
        )
    ]

    static let earthquakeOutdoors_nature: [DescriptionSection] = [
        DescriptionSection(
            title: "自然環境",
            color: .red,
            icon: "mountain.2.fill",
            contents: [
                .header1("海岸付近"),
                .keyPoint("揺れを感じたら直ちに高台へ移動する"),
                .caption("揺れの強さで判断せず、弱い揺れでも長く続く場合は津波を想定する"),
                .ng("一度波が引いても警報解除前に戻る"),
                .caption("津波は繰り返し来る"),
                .header1("山間部・崖付近"),
                .point("山崩れ・がけ崩れの危険があるため速やかに斜面から離れる"),
                .caption("揺れが収まった後も地盤が緩んで崩れやすくなっている")
            ]
        )
    ]

    static let earthquakeOutdoors_return: [DescriptionSection] = [
        DescriptionSection(
            title: "帰宅困難時の判断",
            color: .red,
            icon: "house.fill",
            contents: [
                .keyPoint("むやみに移動を開始しない"),
                .header1("72時間ルール"),
                .point("発災後3日間（72時間）は安全な場所に留まる"),
                .caption("人命救助を優先するため道路を塞がないようにする"),
                .header1("帰宅を開始するタイミング"),
                .point("目的地までの全区間の運行再開を確認してから移動する"),
                .lifesaver("時間をずらす「分散帰宅」で群集事故・転落事故を防ぐ"),
                .header1("心理的な罠"),
                .ng("「周囲が避難していないから」という理由で留まる"),
                .caption("集団同調性バイアスに注意"),
                .point("一呼吸置き、意識的に周囲を見渡して情報の見落としを防ぐ")
            ]
        )
    ]

    static let earthquakeOutdoors: [DescriptionSection] =
        earthquakeOutdoors_city +
        earthquakeOutdoors_facility +
        earthquakeOutdoors_transport +
        earthquakeOutdoors_nature +
        earthquakeOutdoors_return

    // MARK: - Medical
    static let earthquakeMedical_building: [DescriptionSection] = [
        DescriptionSection(
            title: "建物内に留まるかの判断",
            color: .red,
            icon: "building.fill",
            contents: [
                .header1("1981年以降の建物"),
                .point("新耐震基準が適用されているため倒壊の恐れは少ない"),
                .point("震度6以上が複数回続く場合は揺れが収まった時点で屋外へ"),
                .header1("1981年以前の建物"),
                .keyPoint("最初の揺れが収まったら直ちに屋外へ避難する"),
                .caption("耐震性が低く大きな地震では倒壊の危険がある")
            ]
        )
    ]

    static let earthquakeMedical_trapped: [DescriptionSection] = [
        DescriptionSection(
            title: "自分が挟まれてしまった時",
            color: .red,
            icon: "person.fill.xmark",
            contents: [
                .keyPoint("体力を温存しながら周囲に存在を知らせる"),
                .ng("大声で叫び続ける"),
                .caption("10〜15分程度が限界。粉塵を吸い込んで呼吸困難になる恐れがある"),
                .header1("音で存在を知らせる方法"),
                .point("ホイッスル：少ない息で遠くまで届く高周波の音が出る"),
                .point("硬い物でドアや壁を叩いて音を出す"),
                .point("懐中電灯・スマートフォンのライトを点滅させる"),
                .header1("スマートフォンの活用"),
                .point("電話・メッセージ・SNSで場所・氏名・人数・現状を発信する"),
                .lifesaver("Twitter（X）では「#救助」のハッシュタグが有効"),
                .lifesaver("就寝時には笛とライトを枕元に置いておく")
            ]
        )
    ]

    static let earthquakeMedical_rescue: [DescriptionSection] = [
        DescriptionSection(
            title: "挟まっている人を発見した時",
            color: .red,
            icon: "figure.stand",
            contents: [
                .keyPoint("2時間以上挟まれている場合はむやみに助け出さない"),
                .header1("クラッシュ症候群への警戒"),
                .point("重い物に長時間圧迫されると筋肉細胞が壊れて毒素が溜まる"),
                .point("急に圧迫が解かれると毒素が全身に回り心停止・腎不全を引き起こす"),
                .header1("救助前の応急処置"),
                .numberedPoint("すぐにレスキュー隊と救急隊を呼ぶ"),
                .numberedPoint("挟まったままの状態で1ℓ以上の水を飲ませ血中の毒素濃度を下げる"),
                .numberedPoint("救助が遅れる場合は挟まれた部位より心臓に近い側を幅広の布で縛る"),
                .caption("30分に一度は数分緩め、その時間を記録しておく"),
                .header1("救出後の症状確認"),
                .point("茶色・暗赤色の尿、または尿量の減少"),
                .point("圧迫部位の腫れ・感覚がない・しびれ・脱力感"),
                .lifesaver("上記の症状がある場合は直ちに血液透析ができる災害拠点病院へ")
            ]
        )
    ]

    static let earthquakeMedical_sos: [DescriptionSection] = [
        DescriptionSection(
            title: "スマホでSOSの設定方法",
            color: .red,
            icon: "iphone.radiowaves.left.and.right",
            contents: [
                .numberedPoint("左右のボタンを緊急SOSが表示されるまで同時に長押し"),
                .numberedPoint("緊急SOSスライドを右へスワイプ"),
                .numberedPoint("「警察110」「海上保安庁118」「火事・救急車119」から通報したい番号を選択"),
                .numberedPoint("通報時に「周囲に音を鳴らす」を選択する"),
                .keyPoint("「設定」→「緊急SOS」→「自動通報」＋「カウントダウンで音を出す」を事前に設定する"),
                .caption("Androidの場合は「設定」→「緊急情報と緊急通報」から設定する")
            ]
        )
    ]

    static let earthquakeMedical: [DescriptionSection] =
        earthquakeMedical_building +
        earthquakeMedical_trapped +
        earthquakeMedical_rescue +
        earthquakeMedical_sos
}

// MARK: - Home
struct EarthquakeGuideHomeSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [EarthquakeGuideHomeSection] { [EarthquakeGuideHomeSection()] }

    let id        = "earthquakeHome"
    let name      = "自宅内"
    let subtitle  = "場所別の行動ガイド"
    let icon      = "house.fill"
    let imageName = "house.fill"
    let color     = Color(red: 0.32, green: 0.06, blue: 0.06)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: EarthquakeGuideContent.earthquakeHome
        )
    }
}

// MARK: - Outdoors
struct EarthquakeGuideOutdoorsSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [EarthquakeGuideOutdoorsSection] { [EarthquakeGuideOutdoorsSection()] }

    let id        = "earthquakeOutdoors"
    let name      = "外出先"
    let subtitle  = "落下物・倒壊物に注意"
    let icon      = "building.2.fill"
    let imageName = "building.2.fill"
    let color     = Color(red: 0.58, green: 0.14, blue: 0.14)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: EarthquakeGuideContent.earthquakeOutdoors
        )
    }
}

// MARK: - Medical
struct EarthquakeGuideMedicalSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [EarthquakeGuideMedicalSection] { [EarthquakeGuideMedicalSection()] }

    let id        = "earthquakeMedical"
    let name      = "救助・医療"
    let subtitle  = "挟まれた時・閉じ込められた時"
    let icon      = "cross.case.fill"
    let imageName = "cross.case.fill"
    let color     = Color(red: 0.38, green: 0.08, blue: 0.08)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: EarthquakeGuideContent.earthquakeMedical
        )
    }
}

// MARK: - Screens
struct EarthquakeGuideHomeScreen: View {
    var body: some View {
        GuideSectionDestination(section: EarthquakeGuideHomeSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct EarthquakeGuideOutdoorsScreen: View {
    var body: some View {
        GuideSectionDestination(section: EarthquakeGuideOutdoorsSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct EarthquakeGuideMedicalScreen: View {
    var body: some View {
        GuideSectionDestination(section: EarthquakeGuideMedicalSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}


enum EarthquakeGuideSection: String, CaseIterable, Identifiable, GuideSectionCase {
    case home
    case outdoors
    case medical

    var id: String { rawValue }

    var name: String {
        switch self {
        case .home:     return "自宅内"
        case .outdoors: return "外出先"
        case .medical:  return "救助・医療"
        }
    }

    var subtitle: String {
        switch self {
        case .home:     return "場所別の行動ガイド"
        case .outdoors: return "落下物・倒壊物に注意"
        case .medical:  return "挟まれた時・閉じ込められた時"
        }
    }

    var icon: String {
        switch self {
        case .home:     return "house.fill"
        case .outdoors: return "building.2.fill"
        case .medical:  return "cross.case.fill"
        }
    }

    var imageName: String { icon }

    var color: Color {
        switch self {
        case .home:     return Color(red: 0.80, green: 0.35, blue: 0.20)
        case .outdoors: return Color(red: 0.60, green: 0.20, blue: 0.20)
        case .medical:  return Color(red: 0.25, green: 0.50, blue: 0.45)
        }
    }

    var content: [DescriptionSection] {
        switch self {
        case .home:     return EarthquakeGuideContent.earthquakeHome
        case .outdoors: return EarthquakeGuideContent.earthquakeOutdoors
        case .medical:  return EarthquakeGuideContent.earthquakeMedical
        }
    }

    // MARK: - GuideSectionCase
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

// MARK: - GuideDisplayable
extension EarthquakeGuideSection: GuideDisplayable {}

