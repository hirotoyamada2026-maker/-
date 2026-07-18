//
//  Tsunami.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.
//

import SwiftUI



// MARK: - Tsunami Section Enum
enum TsunamiGuideSection: String, CaseIterable, Identifiable, GuideSectionCase {
    case coastalEvacuation
    case warnings

    var id: String { rawValue }

    var name: String {
        switch self {
        case .coastalEvacuation: return "海岸付近の避難"
        case .warnings:          return "警報・情報"
        }
    }

    var subtitle: String {
        switch self {
        case .coastalEvacuation: return "地震のあとに起こる最大の危険"
        case .warnings:          return "津波警報・注意報ごとの想定被害と取るべき行動"
        }
    }

    var icon: String {
        switch self {
        case .coastalEvacuation: return "water.waves"
        case .warnings:          return "exclamationmark.triangle.fill"
        }
    }

    var imageName: String { icon }

    var color: Color {
        switch self {
        case .coastalEvacuation: return Color(red: 0.10, green: 0.42, blue: 0.45)
        case .warnings:          return Color(red: 0.08, green: 0.34, blue: 0.38)
        }
    }

    var content: [DescriptionSection] {
        switch self {
        case .coastalEvacuation: return TsunamiContent.coastalEvacuation
        case .warnings:          return TsunamiContent.warnings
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

extension TsunamiGuideSection: GuideDisplayable {}

// MARK: - Tsunami Content with icons
enum TsunamiContent {

    // MARK: - Coastal Evacuation
    static let coastalEvacuation: [DescriptionSection] = [
        DescriptionSection(
            title: "避難を開始する判断基準",
            color: .blue,
            icon: "exclamationmark.circle.fill",
            contents: [
                .keyPoint("強い揺れ、または弱くてもゆっくりとした長い揺れを感じたら警報を待たずに直ちに避難する"),
                .ng("地震後しばらく様子を見る"),
                .caption("震源が陸地に近い場合警報が間に合わないことがある"),
                .ng("家の様子を見に行く"),
                .caption("寄り道は避難を遅らせ命を落とす大きな要因になる"),
                .header1("情報の過小評価を避ける"),
                .point("マグニチュード8を超える巨大地震の場合最初の警報では正確な高さが把握できない"),
                .point("「巨大」「高い」といった定性的な表現で発表される場合がある"),
                .lifesaver("数値が低く見えても安全サイドの予測であることを認識し危機感を持って行動する"),
                .header1("異常現象への対応"),
                .point("「潮が引く」といった現象だけでなく普段とは異なる海面の異常を感じたら直ちに高台へ避難する")
            ]
        ),
        DescriptionSection(
            title: "どこへ逃げるか",
            color: .blue,
            icon: "map.fill",
            contents: [
                .keyPoint("「遠く」より「高い」場所へ。1歩でも高い方向へ移動する"),
                .header1("建物の選び方"),
                .point("指定避難場所へ行く時間がない場合は近くの鉄筋コンクリート造の頑丈なビルの3階以上を目指す"),
                .caption("海岸に面した最前列の建物は流出した船舶などが衝突する危険がある。できれば2列目・3列目以降が安全"),
                .header1("具体的な目標を決めておく"),
                .point("「少なくとも〇〇号線より山側」「〇〇ビルの4階以上」など具体的な目標をあらかじめ決めておく"),
                .header1("河川から離れる"),
                .point("津波は河川を遡上し堤防を越えて氾濫する"),
                .point("川沿いを避難経路に使うのは避け流れに対して直角方向に離れる"),
                .header1("津波避難のマーク"),
                .header2("津波注意"),
                .caption("地震が起きた場合津波が襲ってくる危険性がある所"),
                .header2("津波避難場所"),
                .caption("津波に対して安全な退避場所"),
                .header2("津波避難ビル"),
                .caption("周りに高台がない場所に利用する。適切な高さ・耐震性のあるビル")
            ]
        ),
        DescriptionSection(
            title: "どのように逃げるか",
            color: .blue,
            icon: "figure.run",
            contents: [
                .keyPoint("地震発生後5分以内に避難を始めれば生存率が一気にアップする"),
                .header1("正しい避難の手順"),
                .numberedPoint("避難を前提として地震・津波の情報を正しく入手する"),
                .numberedPoint("まず高台へ避難することを考える"),
                .numberedPoint("高台への避難が困難または避難に遅れた場合は津波避難ビルへ避難する"),
                .header1("徒歩避難の徹底"),
                .keyPoint("原則として徒歩で避難する"),
                .ng("車で遠くに逃げる"),
                .caption("地震発生直後には信号が機能しなくなる"),
                .caption("渋滞の可能性が高く消防・警察・自衛隊などの緊急車両の妨げになる"),
                .point("やむを得ず車を置く場合はキーを付けたままドアロックをせずに離れる"),
                .ng("家の2階に避難する"),
                .caption("巨大津波の場合流失する危険性が高い"),
                .ng("家族と待ち合わせる"),
                .caption("津波からそれぞれ逃げることが大切"),
                .header1("津波てんでんこの実践"),
                .lifesaver("他人のことは構わず各自がてんでんばらばらに素早く逃げることが結果として多くの命を救う"),
                .header1("近くのマンションへ避難も選択肢に"),
                .point("体の不自由な方は避難が困難なのでこの選択肢を選ぶと良い"),
                .point("津波避難ビルの指定を受けていなくても逃げる")
            ]
        ),
        DescriptionSection(
            title: "避難の継続",
            color: .blue,
            icon: "clock.arrow.circlepath",
            contents: [
                .keyPoint("津波警報解除まで避難場所にとどまる"),
                .point("津波は何度も繰り返し来襲し第2波・第3波が最大になることも珍しくない"),
                .ng("一度波が引いたり最初の波が小さかったりして安心する"),
                .point("警報や注意報が完全に解除されるまで避難場所にとどまる"),
                .lifesaver("避難先でも継続的に最新情報を入手し続ける")
            ]
        )
    ]

    // MARK: - Warnings
    static let warnings: [DescriptionSection] = [
        DescriptionSection(
            title: "津波警報・注意報の種類",
            color: .blue,
            icon: "water.waves",
            contents: [
                .keyPoint("地震発生から約3分（早ければ2分）を目標に発表される"),
                .header1("大津波警報（3mを超える）"),
                .point("巨大な津波が襲い木造家屋が全壊・流失する"),
                .keyPoint("沿岸部や川沿いの人はただちに高台や避難ビルへ避難する"),
                .header1("津波警報（1m超〜3m以下）"),
                .point("標高の低い場所で浸水被害が発生し人が流される危険が極めて高くなる"),
                .keyPoint("沿岸部や川沿いの人はただちに避難を開始する"),
                .header1("津波注意報（0.2m以上〜1m以下）"),
                .point("海の中では人が速い流れに巻き込まれ小型船舶が転覆する恐れがある"),
                .keyPoint("海の中にいる人はただちに海から上がり海岸から離れる")
            ]
        ),
        DescriptionSection(
            title: "巨大地震発生時の特別な表現",
            color: .blue,
            icon: "exclamationmark.triangle.fill",
            contents: [
                .keyPoint("マグニチュード8を超える場合は定性的な言葉で非常事態が伝えられる"),
                .header2("「巨大」"),
                .point("大津波警報に対応。東日本大震災クラスの巨大な津波が来る恐れがある"),
                .header2("「高い」"),
                .point("津波警報に対応"),
                .lifesaver("これらの表現が使われた場合は一切の躊躇なく避難する")
            ]
        ),
        DescriptionSection(
            title: "情報の伝達手段",
            color: .blue,
            icon: "antenna.radiowaves.left.and.right",
            contents: [
                .keyPoint("警報を確実に受け取るために複数の手段を知っておく"),
                .header1("Jアラート（全国瞬時警報システム）"),
                .point("通信衛星を利用し市区町村の防災行政無線を自動起動させサイレンや放送で緊急情報を伝える"),
                .header1("津波フラッグ（U旗）"),
                .point("赤と白の格子模様の旗を振って津波の来襲を視覚的に伝える合図"),
                .caption("聴覚に障害がある方にとっても重要な合図となる"),
                .header1("緊急速報メール"),
                .point("携帯電話会社を通じて対象地域のスマートフォンなどに一斉配信される"),
                .header1("発炎筒"),
                .point("地域によっては津波注意報で「黄色」警報で「赤色」の発炎筒を用いる場合がある")
            ]
        ),
        DescriptionSection(
            title: "警報発表時の重要な心得",
            color: .blue,
            icon: "checkmark.shield.fill",
            contents: [
                .keyPoint("揺れたらすぐ逃げる"),
                .point("震源が陸地に近い場合警報が間に合わないことがある"),
                .point("強い揺れや弱くても長い揺れを感じたら警報を待たずに避難を開始する"),
                .keyPoint("解除まで戻らない"),
                .point("津波は何度も繰り返し襲い第2波・第3波の方が高くなることがある"),
                .ng("一度波が引いたり観測された数値が低かったりして安心する"),
                .point("警報が完全に解除されるまで避難場所にとどまる"),
                .keyPoint("正確な情報の継続収集"),
                .point("津波警報は最新の観測データに基づき随時更新される"),
                .point("避難先でもテレビ・ラジオ・防災アプリなどで情報の更新を追い続ける")
            ]
        )
    ]
}

struct TsunamiCoastalEvacuationScreen: View {
    var body: some View {
        GuideSectionDestination(section: TsunamiGuideSection.coastalEvacuation.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct TsunamiWarningsScreen: View {
    var body: some View {
        GuideSectionDestination(section: TsunamiGuideSection.warnings.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}
// MARK: - Previews
#Preview("海岸付近の避難行動") {
    NavigationStack {
        TsunamiCoastalEvacuationScreen()
    }
}
