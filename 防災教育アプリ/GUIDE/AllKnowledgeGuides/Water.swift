//
//  Water.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.
//
import SwiftUI


// MARK: - Flood Section Enum
enum FloodGuideSection: String, CaseIterable, Identifiable, GuideSectionCase {
    case homeResponse
    case warningLevels
    case streetEvacuation
    case vehicleEvacuation

    var id: String { rawValue }

    var name: String {
        switch self {
        case .homeResponse:      return "自宅対処"
        case .warningLevels:     return "警戒レベル"
        case .streetEvacuation:  return "路上での避難行動"
        case .vehicleEvacuation: return "車内の避難行動"
        }
    }

    var subtitle: String {
        switch self {
        case .homeResponse:      return "風の侵入を防ぎ窓ガラスの破損・飛散防止対策をしよう"
        case .warningLevels:     return "命を守るために取る行動を示した段階表示"
        case .streetEvacuation:  return "逃げ遅れを防ぐために知っておきたい行動"
        case .vehicleEvacuation: return "通常の避難が困難になった場合の行動指針"
        }
    }

    var icon: String {
        switch self {
        case .homeResponse:      return "house.and.flag.fill"
        case .warningLevels:     return "exclamationmark.triangle.fill"
        case .streetEvacuation:  return "figure.walk"
        case .vehicleEvacuation: return "car.fill"
        }
    }

    var imageName: String { icon }

    var color: Color {
        switch self {
        case .homeResponse:      return Color(red: 0.15, green: 0.30, blue: 0.58)
        case .warningLevels:     return Color(red: 0.12, green: 0.25, blue: 0.50)
        case .streetEvacuation:  return Color(red: 0.10, green: 0.20, blue: 0.44)
        case .vehicleEvacuation: return Color(red: 0.08, green: 0.16, blue: 0.38)
        }
    }

    var content: [DescriptionSection] {
        switch self {
        case .homeResponse:      return FloodContent.homeResponse
        case .warningLevels:     return FloodContent.warningLevels
        case .streetEvacuation:  return FloodContent.streetEvacuation
        case .vehicleEvacuation: return FloodContent.vehicleEvacuation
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

extension FloodGuideSection: GuideDisplayable {}

// MARK: - Flood Content with icons
enum FloodContent {

    // MARK: - Home Response
    static let homeResponse: [DescriptionSection] = [
        DescriptionSection(
            title: "マイ・タイムラインの作成",
            color: .cyan,
            icon: "clock.fill",
            contents: [
                .keyPoint("「いつ」「誰が」「何をするのか」を時系列で整理しておく"),
                .header1("3つのステップ"),
                .numberedPoint("ハザードマップで自宅の浸水深や「家屋倒壊等氾濫想定区域」を確認する"),
                .numberedPoint("指定緊急避難場所だけでなく安全な親戚・知人宅やホテルも候補に入れ複数のルートを検討する"),
                .numberedPoint("家族一人ひとりの具体的な避難行動を決める"),
                .lifesaver("晴れた日に避難ルートを実際に歩きアンダーパスなどの危険箇所を把握しておく"),
                .point("完成した計画は家族で共有し冷蔵庫など目に触れやすい場所に貼っておく")
            ]
        ),
        DescriptionSection(
            title: "住まいと排水設備のメンテナンス",
            color: .cyan,
            icon: "wrench.and.screwdriver.fill",
            contents: [
                .keyPoint("自宅周りの側溝・雨どい・雨水ますを定期的に掃除し水の通り道を確保する"),
                .point("豪雨の予報が出た際はカーステップやプランターを移動させる"),
                .header1("水のうの作り方"),
                .point("ゴミ袋（45L程度）を二重にして半分ほど水を入れ口を縛るだけで作れる"),
                .point("水のうを段ボール箱に入れて並べブルーシートで包むとより強固な防水壁になる"),
                .header1("家財の配置工夫"),
                .point("貴重品・重要書類・家電製品をあらかじめ2階などの高い場所へ移動させる"),
                .lifesaver("加入している火災保険に「水災補償」が含まれているか確認する")
            ]
        ),
        DescriptionSection(
            title: "浸水が予想される・始まった時の対応",
            color: .cyan,
            icon: "drop.triangle.fill",
            contents: [
                .keyPoint("気象庁の「キキクル（危険度分布）」でリアルタイムの危険度を10分ごとにチェックする"),
                .header1("下水の逆流防止"),
                .point("トイレ・お風呂・洗濯機・キッチンの排水口に水のうを置いて重しにする"),
                .header1("浸水ブロック"),
                .point("玄関やガレージなどの浸水経路に水のうや止水板・段ボールなどを設置する"),
                .header1("家財の垂直移動"),
                .point("貴重品・重要書類・家電製品は浸水する前に2階などの高い場所へ移動させる"),
                .point("1階に畳がある場合食卓などの上に載せるだけでも浸水被害を免れることがある"),
                .header1("ライフラインの遮断"),
                .point("浸水が迫っている場合は漏電による火災や感電を防ぐためブレーカーを落とす"),
                .point("ガスの元栓を閉める")
            ]
        ),
        DescriptionSection(
            title: "避難の判断",
            color: .cyan,
            icon: "figure.run",
            contents: [
                .keyPoint("レベル4「避難指示」で全員が危険な場所から必ず避難する"),
                .header1("避難のタイミング"),
                .point("警戒レベル3「高齢者等避難」：避難に時間を要する人は避難を開始する"),
                .point("警戒レベル4「避難指示」：全員が危険な場所から避難する"),
                .header1("水平避難と垂直避難"),
                .point("原則は安全な場所への移動（水平避難）"),
                .point("夜間で屋外移動が危険な場合やすでに浸水が始まっている場合は自宅の2階以上へ移動する「垂直避難」を選択する"),
                .header1("自宅に留まれる3つの条件"),
                .numberedPoint("家屋倒壊等氾濫想定区域に入っていない"),
                .numberedPoint("浸水深より居室が高い"),
                .numberedPoint("水・食糧などの備えが十分にある"),
                .header1("被災後の対応"),
                .ng("浸水した車のエンジンをかける"),
                .caption("電気系統のショートで火災が発生する恐れがある"),
                .point("片付けを始める前に建物の外観・内観や被害箇所を写真に撮って記録する"),
                .point("床や壁を水で洗い流して乾燥させた後逆性石けんや塩素系漂白剤などで消毒する"),
                .lifesaver("自治体から発行される罹災証明書をもとに被災者生活再建支援金などの支援制度を活用する")
            ]
        )
    ]

    // MARK: - Warning Levels
    static let warningLevels: [DescriptionSection] = [
        DescriptionSection(
            title: "警戒レベル別の状況と行動",
            color: .cyan,
            icon: "chart.bar.fill",
            contents: [
                .keyPoint("「レベル4」が避難の期限。レベル5はすでに災害が発生している段階"),
                .header1("レベル1"),
                .caption("今後気象状況が悪化する可能性がある"),
                .point("災害への心構えを高める。最新の気象情報をこまめに確認する"),
                .header1("レベル2"),
                .caption("気象状況が悪化し災害のおそれがある"),
                .point("自らの避難行動を再確認する。ハザードマップで避難場所や経路をチェックし非常用持ち出し袋を準備する"),
                .header1("レベル3"),
                .caption("災害が発生するおそれが高まっている"),
                .point("高齢者・乳幼児連れ・障害のある方・妊婦など避難に時間を要する人は避難を開始する"),
                .point("それ以外の人も避難の準備を整え自主的な避難を検討する"),
                .header1("レベル4"),
                .caption("災害が発生するおそれが非常に高い"),
                .keyPoint("危険な場所から全員避難する"),
                .point("夜間や混雑を避け明るいうちに避難を完了させることが理想"),
                .header1("レベル5"),
                .caption("すでに災害が発生・切迫し命の危険がある"),
                .keyPoint("直ちに命を守るための最善の行動をとる"),
                .point("外出は極めて危険。建物内の上層階や近くの頑丈な建物へ移動する")
            ]
        ),
        DescriptionSection(
            title: "キキクル（危険度分布）の見方",
            color: .cyan,
            icon: "map.fill",
            contents: [
                .keyPoint("地図上の色で危険度をリアルタイムに確認できる（10分更新）"),
                .header2("紫（災害切迫）"),
                .point("警戒レベル4〜5相当。直ちに安全確保が必要"),
                .header2("赤（警報級）"),
                .point("警戒レベル3〜4相当。避難指示が出ていなくても自主避難を開始すべき危険な状態"),
                .header2("黄（注意報級）"),
                .point("警戒レベル2相当。避難準備を始める段階")
            ]
        ),
        DescriptionSection(
            title: "2026年5月からの名称変更",
            color: .cyan,
            icon: "arrow.triangle.2.circlepath",
            contents: [
                .keyPoint("情報のわかりにくさを解消するため2026年5月28日から新たな運用が始まる"),
                .point("名称にレベルを付与：「レベル3大雨警報」のように情報の名称を聞くだけで警戒レベルがわかる"),
                .point("「危険警報」の新設：新たに「レベル4大雨危険警報」などが運用され避難指示発令の目安となる"),
                .point("「レベル5大雨特別警報」などの名称に統一される"),
                .lifesaver("スマートフォンの緊急速報メールをオンにし自治体の防災メールやアプリにも登録しておく")
            ]
        )
    ]

    // MARK: - Street Evacuation
    static let streetEvacuation: [DescriptionSection] = [
        DescriptionSection(
            title: "夜間の避難行動における3つの鉄則",
            color: .cyan,
            icon: "moon.fill",
            contents: [
                .header1("単独で行動しない"),
                .point("暗闇では浸水箇所の深さや足元の危険が判断しにくいため必ず2人以上で行動する"),
                .header1("危険な場所を避ける"),
                .ng("水路や狭い道・アンダーパスを通行する"),
                .caption("道路冠水により水路と道路の境目が見えなくなるため転落の危険がある"),
                .caption("アンダーパスは短時間で激しく冠水するため絶対に通行しない"),
                .header1("車での移動は控える"),
                .ng("夜間に車で移動する"),
                .caption("路面の冠水状況が確認しにくくエンジンが停止し車内に閉じ込められるリスクが非常に高い")
            ]
        ),
        DescriptionSection(
            title: "夜間避難の装備と服装",
            color: .cyan,
            icon: "person.fill.checkmark",
            contents: [
                .keyPoint("LEDヘッドライトやネックライトで両手を空ける"),
                .ng("ろうそくを使用する"),
                .caption("停電の恐れがある場合でも火災のリスクがある"),
                .header1("適切な服装"),
                .ng("長靴を履く"),
                .caption("水が入ると重くなり泥に足を取られて歩行困難になる"),
                .point("紐付きの運動靴（できれば底が厚いもの）を履く"),
                .point("肌の露出を抑える長袖・長ズボンを着用しヘルメットや帽子を装備する"),
                .header1("足元の安全確認"),
                .point("濁った水でマンホールの蓋が外れているのが見えない場合があるため傘や杖などの棒で地面を突きながら進む"),
                .lifesaver("「自分だけは大丈夫」と思い込む正常性バイアスに注意し警戒レベル4で必ず全員避難を開始する")
            ]
        )
    ]

    // MARK: - Vehicle Evacuation
    static let vehicleEvacuation: [DescriptionSection] = [
        DescriptionSection(
            title: "浸水深による判断基準",
            color: .cyan,
            icon: "car.fill",
            contents: [
                .keyPoint("水害時の避難に車を使用することは原則控える"),
                .header1("10cm〜30cm（タイヤの半分未満）"),
                .point("ブレーキの性能が低下する。速やかに安全な高台へ車を移動させる"),
                .header1("30cm〜50cm（ドアの下部・エンジンの吸気口付近）"),
                .keyPoint("エンジンが停止し走行不能になる恐れがある。直ちに車を捨てて脱出を図る"),
                .header1("50cm以上"),
                .keyPoint("車が浮き始め水圧でドアやパワーウィンドウが開かなくなる極めて危険な状態"),
                .header1("路上での危険箇所"),
                .ng("アンダーパスに進入する"),
                .caption("地形的に雨水が集中しやすく短時間で急激に水位が上昇する"),
                .point("浸水した車を置いていく場合はキーはつけたままドアをロックせずに避難する")
            ]
        ),
        DescriptionSection(
            title: "車内からの脱出手順",
            color: .cyan,
            icon: "door.left.hand.open",
            contents: [
                .keyPoint("脱出用ハンマーを手の届く場所に固定しておく"),
                .numberedPoint("落ち着いてシートベルトを外す。ロックされている場合はカッター付きの脱出用ハンマーで切断する"),
                .numberedPoint("パワーウィンドウで窓を開ける。電気系統が生きているうちに窓を下げて脱出する"),
                .numberedPoint("窓が開かない場合はサイドガラスの四隅を脱出用ハンマーで叩いて割る"),
                .ng("フロントガラスをハンマーで割ろうとする"),
                .caption("フロントガラスは「合わせガラス」のためハンマーでも割ることができない"),
                .numberedPoint("脱出ツールがない場合は車内に水が入るのを待つ。車内外の水位差が小さくなると水圧が弱まりドアを開けられる可能性が高まる"),
                .caption("大きく息を吸い込み水位差が縮まったタイミングで足などに力を込めて一気にドアを押し開けて脱出する"),
                .ng("ヘッドレストや傘・スマートフォンで窓を割ろうとする"),
                .caption("水没時の水の抵抗もあり窓を割ることは極めて困難")
            ]
        ),
        DescriptionSection(
            title: "被災後の車両の扱い",
            color: .cyan,
            icon: "exclamationmark.triangle.fill",
            contents: [
                .ng("浸水した車のエンジンをかける"),
                .caption("電気系統のショートにより火災が発生する恐れがある"),
                .header1("ガソリン車"),
                .point("バッテリーのマイナス端子を外し絶縁処置をした上でロードサービスや販売店に連絡する"),
                .header1("ハイブリッド車（HV）・電気自動車（EV）"),
                .point("高電圧バッテリーを搭載しているためむやみに触らず専門家に相談する"),
                .caption("設計上冠水しても外側に漏電して感電する危険はないとされている")
            ]
        )
    ]
}

struct FloodHomeResponseScreen: View {
    var body: some View {
        GuideSectionDestination(section: FloodGuideSection.homeResponse.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FloodWarningLevelsScreen: View {
    var body: some View {
        GuideSectionDestination(section: FloodGuideSection.warningLevels.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FloodStreetEvacuationScreen: View {
    var body: some View {
        GuideSectionDestination(section: FloodGuideSection.streetEvacuation.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FloodVehicleEvacuationScreen: View {
    var body: some View {
        GuideSectionDestination(section: FloodGuideSection.vehicleEvacuation.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

// MARK: - Previews
#Preview("自宅対処") {
    NavigationStack {
        FloodHomeResponseScreen()
    }
}
