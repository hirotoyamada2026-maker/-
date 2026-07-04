//
//  Preparation.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.
//

import SwiftUI


// MARK: - Preparation Section Enum
enum PreparationSection: String, CaseIterable, Identifiable, GuideSectionCase {
    case emergencyBag
    case dailyStockpile
    case homePreparation
    case information

    var id: String { rawValue }

    var name: String {
        switch self {
        case .emergencyBag:   return "非常用持ち出し袋"
        case .dailyStockpile: return "日常備蓄"
        case .homePreparation: return "自宅の備え"
        case .information:    return "情報収集・連絡"
        }
    }

    var subtitle: String {
        switch self {
        case .emergencyBag:    return "何を用意しないといけないかを事前に確認しよう"
        case .dailyStockpile:  return "食料品や生活必需品などを少し多めにストックしておく"
        case .homePreparation: return "災害発生後に慌てないための家庭内の事前対策"
        case .information:     return "正しい情報を集め確実に連絡を取るために"
        }
    }

    var icon: String {
        switch self {
        case .emergencyBag:    return "bag.fill"
        case .dailyStockpile:  return "cart.fill"
        case .homePreparation: return "house.fill"
        case .information:     return "antenna.radiowaves.left.and.right"
        }
    }

    var imageName: String { icon }

    var color: Color {
        switch self {
        case .emergencyBag:    return Color(red: 0.15, green: 0.48, blue: 0.28)
        case .dailyStockpile:  return Color(red: 0.12, green: 0.42, blue: 0.24)
        case .homePreparation: return Color(red: 0.10, green: 0.36, blue: 0.20)
        case .information:     return Color(red: 0.08, green: 0.30, blue: 0.16)
        }
    }

    var content: [DescriptionSection] {
        switch self {
        case .emergencyBag:    return PreparationContent.emergencyBag
        case .dailyStockpile:  return PreparationContent.dailyStockpile
        case .homePreparation: return PreparationContent.homePreparation
        case .information:     return PreparationContent.information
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

extension PreparationSection: GuideDisplayable {}

// MARK: - Preparation Content with icons
enum PreparationContent {

    // MARK: - Emergency Bag
    static let emergencyBag: [DescriptionSection] = [
        DescriptionSection(
            title: "非常用持ち出しチェックリスト",
            color: .blue,
            icon: "checklist",
            contents: [
                .keyPoint("持ち出し袋はリュック型がベスト。重さは成人で10kg程度まで"),
                .header1("必需品20選"),
                .numberedPoint("飲料水（500ml×数本）：避難所にたどり着くまでの最低限"),
                .numberedPoint("非常食（調理不要）：高カロリーでコンパクトな栄養補助食品・ビスケット・チョコ等"),
                .numberedPoint("携帯トイレ・簡易トイレ：最低でも3〜5回分"),
                .numberedPoint("懐中電灯・ヘッドライト：両手が空くヘッドライトが特に推奨"),
                .numberedPoint("携帯ラジオ：スマホが使えない場合の貴重な情報源"),
                .numberedPoint("モバイルバッテリー：10,000mAh以上。充電済みのものを常備"),
                .numberedPoint("現金（硬貨を含む）：10円・100円玉などの小銭を多めに"),
                .numberedPoint("ホイッスル（笛）：身動きが取れなくなった際に助けを呼ぶ"),
                .numberedPoint("アルミ製保温シート：軽量でかさばらず防寒・床の冷え対策に"),
                .numberedPoint("軍手・手袋：がれきやガラスから手を守る。綿100%か防刃タイプが安全"),
                .numberedPoint("雨具（レインウェア）：傘は手がふさがり危険。セパレートタイプが推奨"),
                .numberedPoint("救急セット・応急手当用品：絆創膏・消毒液・包帯など"),
                .numberedPoint("常備薬・持病の薬：お薬手帳のコピーと共に必ず用意"),
                .numberedPoint("除菌シート・ウェットティッシュ：水が使えない状況での衛生維持"),
                .numberedPoint("マスク：避難所の粉塵対策・感染症予防のために多めに"),
                .numberedPoint("身分証明書のコピー：免許証・保険証・通帳番号を防水袋に"),
                .numberedPoint("眼鏡・コンタクトレンズ・補聴器：予備を必ず入れておく"),
                .numberedPoint("ビニール袋・ポリ袋：ゴミ・給水・止血・防水・簡易トイレの代用など多用途"),
                .numberedPoint("筆記用具（油性マジックとメモ帳）：家族への伝言・情報収集に"),
                .numberedPoint("ライター・マッチ：明かりや暖を取る際の火種として")
            ]
        ),
        DescriptionSection(
            title: "家族構成に合わせた追加項目",
            color: .blue,
            icon: "person.3.fill",
            contents: [
                .header1("乳幼児がいる場合"),
                .point("粉ミルク・哺乳瓶・紙おむつ・おしり拭き"),
                .header1("高齢者がいる場合"),
                .point("入れ歯・入れ歯洗浄剤・介護ケア用品"),
                .header1("ペットがいる場合"),
                .point("首輪・リード・ペットフード・水・キャリーケース"),
                .lifesaver("半年に1回程度、食品の賞味期限や電池の残量、季節に合った衣類が入っているかを点検する")
            ]
        )
    ]

    // MARK: - Daily Stockpile
    static let dailyStockpile: [DescriptionSection] = [
        DescriptionSection(
            title: "ローリングストックとは",
            color: .blue,
            icon: "arrow.clockwise.circle.fill",
            contents: [
                .keyPoint("普段の買い物の延長でできる備蓄方法"),
                .point("日常生活で消費する食品や日用品を多めに備蓄し使った分を買い足すことで常に一定量を備える"),
                .header1("備蓄量の目安"),
                .point("最低でも家族の人数×3日分、できれば1週間分"),
                .header2("食品"),
                .point("缶詰（魚・肉・果物）・レトルト食品・乾麺・パックご飯・カップ麺・菓子類"),
                .header2("飲料水"),
                .point("大人1人あたり1日3リットルが目安"),
                .header2("日用品"),
                .point("トイレットペーパー・カセットボンベ・簡易トイレ・常備薬")
            ]
        ),
        DescriptionSection(
            title: "具体的な計算式と目安",
            color: .blue,
            icon: "function",
            contents: [
                .header1("非常用トイレ（1人1日5回基準）"),
                .point("計算式：1日5回 × 日数 × 人数"),
                .point("1週間分：1人なら35回分・2人家族なら70回分・4人家族なら140回分"),
                .caption("不安や寒さで回数が増えるため算出量の2〜3割を上乗せして備蓄するのが理想"),
                .header1("飲料水（1人1日3リットル）"),
                .point("1週間分：1人あたり21リットル（2Lペットボトル10〜11本分）"),
                .header1("カセットボンベ（調理用）"),
                .point("大人1人につき1週間で約6本。4人家族なら1週間で24本程度"),
                .header1("トイレットペーパー"),
                .point("1人につき3日間で1ロール（1週間なら約2.5ロール）が最低限")
            ]
        ),
        DescriptionSection(
            title: "収納・管理の工夫",
            color: .blue,
            icon: "square.stack.3d.up.fill",
            contents: [
                .keyPoint("「手前出し・奥補充」の先入れ先出しを習慣化する"),
                .point("透明なクリアボックスに分類し賞味期限を書いたラベルを貼ると管理が楽"),
                .header1("分散収納の配置場所"),
                .point("玄関：避難時にすぐ掴める非常持ち出し袋"),
                .point("キッチン・パントリー：水や食料のメインストック"),
                .point("寝室・枕元：停電用懐中電灯・厚底履物・常備薬・スマホ"),
                .point("リビング：家族全員が場所を共有しているエリアに"),
                .header1("重量バランスの鉄則"),
                .point("下段：水・缶詰などの重いもの"),
                .point("上段：乾物・インスタント食品・紙類などの軽いもの"),
                .lifesaver("3カ月に1回程度収納棚全体をチェックし期限が近いものを優先的に使う")
            ]
        )
    ]

    // MARK: - Home Preparation
    static let homePreparation: [DescriptionSection] = [
        DescriptionSection(
            title: "家具・家電の配置を見直す",
            color: .blue,
            icon: "arrow.up.and.down.and.arrow.left.and.right",
            contents: [
                .keyPoint("「家具は必ず倒れるもの」という前提で備えること"),
                .point("地震による負傷の原因の約3〜5割は家具類の転倒や落下によるもの"),
                .header1("配置の基本"),
                .point("玄関までの廊下や出入口付近に背の高い家具を置かない"),
                .point("寝室にはなるべく家具を置かない。置く場合は頭の方向に倒れてこない向きに"),
                .point("窓際には重量物や背の高い家具を置かない"),
                .lifesaver("家の中に「転倒・落下の恐れがあるものがない安全エリア」をあらかじめ確保する"),
                .point("安全エリアには厚手の手袋や底の厚い履物を用意しておく")
            ]
        ),
        DescriptionSection(
            title: "家具・家電の固定テクニック",
            color: .blue,
            icon: "wrench.and.screwdriver.fill",
            contents: [
                .keyPoint("複数の器具を組み合わせることでL字金具と同等の効果が得られる"),
                .header1("最強の固定法"),
                .point("L字金具：壁の柱や間柱などの下地がある場所にネジで直接固定"),
                .header1("賃貸でも使える合わせ技"),
                .point("「突っ張り棒（ポール式）＋耐震ジェル（マット式）」"),
                .point("「突っ張り棒＋家具下ストッパー」"),
                .header1("家電別の対策"),
                .point("テレビ：粘着マットや転倒防止ベルトで固定。テレビ台自体も壁に固定"),
                .point("冷蔵庫：背面上部の取っ手にベルトを通し壁の強度のある部分と連結"),
                .point("照明器具：落下防止ワイヤーやチェーンで天井と複数箇所固定"),
                .header1("収納の工夫"),
                .point("重いものは下段・軽いものは上段に収納し重心を下げる"),
                .point("「耐震ラッチ」で扉が開かないようにする"),
                .point("棚の中に「滑り止めシート」を敷く"),
                .point("食器棚のガラス面には飛散防止フィルムを貼る")
            ]
        ),
        DescriptionSection(
            title: "自宅の備えチェックリスト",
            color: .blue,
            icon: "checkmark.circle.fill",
            contents: [
                .point("テレビとテレビ台の両方が固定されているか"),
                .point("冷蔵庫や家具の上に落下しやすい物が置いていないか"),
                .point("窓ガラスの近くに大型家具を置いていないか"),
                .point("突っ張り棒を使用する場合マットやストッパーを併用しているか"),
                .point("安全エリアに厚手の手袋や底の厚い履物を用意しているか")
            ]
        )
    ]

    // MARK: - Information
    static let information: [DescriptionSection] = [
        DescriptionSection(
            title: "災害時に必須の防災アプリ",
            color: .blue,
            icon: "iphone.radiowaves.left.and.right",
            contents: [
                .keyPoint("事前にインストールと設定を済ませておく"),
                .point("防災速報（気象庁/Yahoo!防災速報）：地震速報・津波警報・気象警報をプッシュ通知で受信"),
                .point("NHKニュース・防災アプリ：停電でテレビが見られない時もライブ視聴可能"),
                .point("自治体の公式防災アプリ：避難指示・ハザードマップ・避難所情報を直接受信"),
                .point("全国避難所ガイド（Yahoo!）：現在地から近い避難所を検索。オフライン対応あり"),
                .point("ココダヨ：緊急地震速報と連動し家族の位置情報を自動共有"),
                .point("クロスゼロ：備蓄品管理からハザードマップ確認・安否確認までワンストップ"),
                .header1("アプリ活用のコツ"),
                .point("通知設定と位置情報の許可をオンにしておく"),
                .lifesaver("大容量のモバイルバッテリー（10,000〜20,000mAh以上）を必ずセットで備える")
            ]
        ),
        DescriptionSection(
            title: "多様な情報収集・連絡手段",
            color: .blue,
            icon: "antenna.radiowaves.left.and.right",
            contents: [
                .keyPoint("アプリやネットが使えない状況を想定し複数の手段を確保する"),
                .point("緊急速報メール：登録不要で対象地域の携帯電話に一斉配信"),
                .point("SNS（X/旧Twitter）：地域の公式アカウントをフォローしリアルタイムで情報収集"),
                .point("LINEの安否確認機能：ワンタップで「無事」を友人に知らせる"),
                .point("防災行政無線・広報車：屋外スピーカーや車両による放送"),
                .point("携帯ラジオ：停電時や通信障害時でも電池さえあれば情報を得られる"),
                .header1("信頼性の高いサイト"),
                .point("気象庁公式サイト：緊急地震速報・津波警報の詳細を確認"),
                .point("災害用伝言板（Web171）：インターネット上で安否情報を登録・確認"),
                .point("各自治体の防災ポータルサイト：避難所の混雑状況・給水所の場所など")
            ]
        ),
        DescriptionSection(
            title: "緊急時に使う電話番号",
            color: .blue,
            icon: "phone.fill",
            contents: [
                .keyPoint("災害用伝言ダイヤル（171）"),
                .header1("その他の電話番号"),
                .point("警察（110）"),
                .point("火事・救急（119）"),
                .point("子供の急病時（#8000）"),
                .point("道路での落下物などの緊急事態の発見時（#9910）"),
                .point("病気やケガをした時・救急車を呼ぶか迷った時（#7119）"),
                .header1("災害用伝言ダイヤルの使い方"),
                .header2("メッセージを送る人"),
                .point("171 ＋ 1 ＋ 被災地の人の電話番号"),
                .header2("メッセージを受け取る人"),
                .point("171 ＋ 2 ＋ 被災地の人の電話番号"),
                .keyPoint("1伝言あたり30秒以内"),
                .point("安否・今いる場所・待ち合わせ場所と時間を録音する"),
                .lifesaver("緊急時に使う電話番号のリストを作りいつも携帯する")
            ]
        )
    ]
}

struct PreparationEmergencyBagScreen: View {
    var body: some View {
        GuideSectionDestination(section: PreparationSection.emergencyBag.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct PreparationDailyStockpileScreen: View {
    var body: some View {
        GuideSectionDestination(section: PreparationSection.dailyStockpile.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct PreparationHomeScreen: View {
    var body: some View {
        GuideSectionDestination(section: PreparationSection.homePreparation.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct PreparationInformationScreen: View {
    var body: some View {
        GuideSectionDestination(section: PreparationSection.information.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

// MARK: - Previews
#Preview("非常用持ち出し袋") {
    NavigationStack {
        PreparationEmergencyBagScreen()
    }
}

