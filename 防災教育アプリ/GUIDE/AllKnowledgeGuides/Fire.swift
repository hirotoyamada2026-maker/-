//
//  Fire.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.
//

import SwiftUI



// MARK: - Fire Content
enum FireContent {

    // MARK: - Evacuation
    static let fireEvacuation_principles: [DescriptionSection] = [
        DescriptionSection(
            title: "避難の三大原則",
            color: .orange,
            icon: "figure.run",
            contents: [
                .keyPoint("早く逃げ始める・煙を吸わない・逃げたら絶対に戻らない"),
                .header1("早く逃げる"),
                .point("火災報知器が鳴ったら即座に避難を開始する"),
                .point("住宅火災で避難に使える時間はわずか3〜5分程度"),
                .header1("煙を吸わない"),
                .point("火災で最も恐ろしいのは炎よりも煙"),
                .point("一酸化炭素などの有毒ガスを吸い込むと命に関わる"),
                .header1("絶対に戻らない"),
                .ng("荷物を取りに戻る"),
                .point("一度逃げ出したら何があっても戻ってはいけない")
            ]
        )
    ]

    static let fireEvacuation_movement: [DescriptionSection] = [
        DescriptionSection(
            title: "移動時の姿勢と方法",
            color: .orange,
            icon: "arrow.down.circle.fill",
            contents: [
                .keyPoint("姿勢を低くして移動する"),
                .point("煙は天井から溜まっていくため、床付近の空気を吸うように低い姿勢で避難する"),
                .header1("鼻と口を覆う"),
                .point("ハンカチやタオル、なければ衣服の袖で鼻と口を覆う"),
                .lifesaver("タオルを濡らすことにこだわらない"),
                .caption("濡れたタオルは呼吸がしにくくなる。乾いたものでも良いのですぐに口に当てて逃げる"),
                .ng("エレベーターを使用する"),
                .caption("停電や誤作動で閉じ込められるリスクが高く、シャフトが煙の通り道になる"),
                .header1("被害を拡大させないための行動"),
                .point("部屋を出る際はドアや窓を閉めて逃げる"),
                .caption("空気の供給を遮断し、延焼や煙の拡散を遅らせることができる"),
                .point("ドアを開ける前にドアノブを手の甲でそっと触り温度を確認する"),
                .caption("熱ければ外に出るのを避ける")
            ]
        )
    ]

    static let fireEvacuation_trapped: [DescriptionSection] = [
        DescriptionSection(
            title: "避難が困難になった場合",
            color: .orange,
            icon: "door.left.hand.closed",
            contents: [
                .keyPoint("煙の侵入を防いで待機する"),
                .point("ドアの隙間に衣類やティッシュを詰め目張りをして煙を入れないようにする"),
                .point("窓から目立つものを振ったり大声を出して逃げ遅れたことを知らせる"),
                .ng("不用意に飛び降りる"),
                .point("2階から逃げる場合はベランダに一度ぶら下がってから手を離す"),
                .caption("落下距離を2〜3メートル短縮でき着地時の衝撃を大幅に下げられる"),
                .header1("服に火がついた場合"),
                .ng("パニックになって走る"),
                .caption("火の勢いが増してしまう"),
                .keyPoint("ぴたっ（止まる）・ばたっ（倒れる）・ごろごろん（転がる）")
            ]
        )
    ]

    static let fireEvacuation_special: [DescriptionSection] = [
        DescriptionSection(
            title: "特殊な場所での避難",
            color: .orange,
            icon: "building.2.fill",
            contents: [
                .header1("地下街"),
                .keyPoint("落ち着いて館内放送や係員の指示・誘導灯に従う"),
                .point("地下街の地上出口は約60メートル間隔で設置されている"),
                .point("停電や煙で視界が悪い場合は壁に手を当てて伝い歩きをする"),
                .header1("高層マンション・タワーマンション"),
                .ng("エレベーターを使う"),
                .point("放送の指示に従い、火災が発生した階とその周辺階から優先的に避難"),
                .point("廊下や階段に煙が充満している場合は無理に外へ出ず室内で救助を待つ"),
                .lifesaver("ベランダの避難ハッチから下の階へ降りる"),
                .caption("ただし11階以上には設置されていない場合がある"),
                .header1("階段が1つしかない建物"),
                .point("階段が煙で使えない場合は避難はしごがあるバルコニーへ移動する"),
                .point("窓のある居室へ移動しドアを閉め隙間をガムテープで目張りして救助を待つ"),
                .point("消防機関へ通報し「どの部屋に何人が退避しているか」を具体的に伝える")
            ]
        )
    ]

    static let fireEvacuation_smoke: [DescriptionSection] = [
        DescriptionSection(
            title: "煙の特性",
            color: .orange,
            icon: "cloud.fill",
            contents: [
                .header1("上に広がります"),
                .point("煙は階段や吹抜けを伝って急速に上に広がる"),
                .caption("階段に流れた煙が上昇する速度は約3〜5m/秒"),
                .point("室内ではまず天井に広がって次第に床面へと下がる"),
                .header1("視界を奪います"),
                .point("大量の煙で視界が奪われ避難する方向が分からなくなる"),
                .keyPoint("煙がまだ天井を漂っている初期状態で避難することが大切"),
                .header1("多くの有毒ガスを含んでいる"),
                .point("一酸化炭素"),
                .point("塩化水素"),
                .point("シアン化水素等"),
                .header1("室内が高温になる"),
                .point("火災最盛期の室内温度は1,000℃を超えることもある"),
                .point("熱気を吸い込むと気管支や肺にやけどを負い呼吸ができなくなる")
            ]
        )
    ]

    static let fireEvacuation: [DescriptionSection] =
        fireEvacuation_principles +
        fireEvacuation_movement +
        fireEvacuation_trapped +
        fireEvacuation_special +
        fireEvacuation_smoke

    // MARK: - Extinguisher
    static let fireExtinguisher_types: [DescriptionSection] = [
        DescriptionSection(
            title: "消火器の種類",
            color: .orange,
            icon: "flame.fill",
            contents: [
                .header1("粉末（ABC）消火器"),
                .keyPoint("日本で最も普及しているタイプ"),
                .point("普通火災・油火災・電気火災のすべてに対応"),
                .point("火の勢いを抑える即効性が高い"),
                .ng("精密機器や食品の近くで使う"),
                .caption("粉が広範囲に飛散し大きなダメージを与える"),
                .point("冷却効果が低いため木材などの深部火災では再燃する恐れがある"),
                .header1("強化液（中性）消火器"),
                .keyPoint("天ぷら油など油火災に非常に強い"),
                .point("冷却効果と浸透性に優れ再燃を防ぐ効果が高い"),
                .point("視界も遮られにくく後片付けも比較的容易"),
                .header1("二酸化炭素消火器"),
                .point("電気火災や精密機器に最適"),
                .point("使用後に汚れが残らない"),
                .ng("密閉空間で使用する"),
                .caption("窒息や二酸化炭素中毒の危険がある"),
                .header1("蓄圧式・加圧式の違い"),
                .keyPoint("女性やお年寄りは蓄圧式消火器を使用する方が良い"),
                .point("蓄圧式：レバーの操作で噴射を調整できる。圧力計で使用可否を確認できる"),
                .point("加圧式：一度薬剤を噴射すると止めることができない")
            ]
        )
    ]

    static let fireExtinguisher_usage: [DescriptionSection] = [
        DescriptionSection(
            title: "消火器の使い方（ピノキオ・PASS）",
            color: .orange,
            icon: "hand.point.up.left.fill",
            contents: [
                .keyPoint("使用前に必ず逃げ道を確保し「火事だ！」と周囲に知らせる"),
                .header1("操作手順"),
                .numberedPoint("ピ：ピンを抜く。黄色い安全ピンを真上に引き抜く"),
                .numberedPoint("ノ：ノズルを火の根元に向ける"),
                .numberedPoint("キ：距離をとる。火元から3〜5メートル程度を保つ"),
                .numberedPoint("オ：押す。レバーを両手で強く握る"),
                .numberedPoint("ほうきで掃くように左右にノズルを振りながら根元を狙って放射する"),
                .header1("消火活動の限界"),
                .keyPoint("炎が天井に届いたら即座に消火を諦めて避難する"),
                .caption("火の手が上がってからわずか3分前後で天井に燃え移ると言われる"),
                .point("一般的な消火器の薬剤放射時間は15〜20秒程度"),
                .lifesaver("蓄圧式消火器を備え、家庭用は5年を目安に交換する"),
                .header1("維持管理"),
                .point("圧力計の指針が緑色のゾーン（0.7〜0.98MPa）にあれば使用可能"),
                .point("設置場所は玄関やキッチンなど誰もが見やすく使いやすい場所"),
                .ng("底がさびている消火器を使う"),
                .caption("さびている場合は破裂する可能性がある")
            ]
        )
    ]

    static let fireExtinguisher: [DescriptionSection] =
        fireExtinguisher_types +
        fireExtinguisher_usage

    // MARK: - Indoor Hydrant
    static let indoorFireHydrant_types: [DescriptionSection] = [
        DescriptionSection(
            title: "屋内消火栓の種類",
            color: .orange,
            icon: "drop.fill",
            contents: [
                .header1("1号消火栓"),
                .point("放水量が多く消火能力が高い"),
                .point("ホースが太く重いため原則2人以上で操作"),
                .point("主に工場や大規模な建物に設置"),
                .header1("2号消火栓"),
                .point("1人でも操作できるように設計"),
                .point("ホースが細く軽量"),
                .point("病院やマンションなど不特定多数がいる場所に設置"),
                .header1("易操作性1号消火栓"),
                .keyPoint("近年の主流タイプ"),
                .point("1号消火栓の威力と2号消火栓の使いやすさを両立"),
                .header1("使用時の注意点"),
                .ng("油火災・電気火災に使用する"),
                .caption("感電や火のついた油が飛び散る危険がある"),
                .point("水圧が非常に強いため両手でしっかりノズルを持ち足を広げて踏ん張る"),
                .keyPoint("炎が天井に届いたら即座に消火を諦めて避難する")
            ]
        )
    ]

    static let indoorFireHydrant_type1: [DescriptionSection] = [
        DescriptionSection(
            title: "1号消火栓の使い方",
            color: .orange,
            icon: "1.circle.fill",
            contents: [
                .keyPoint("原則2人以上で操作。放水可能時間は約20分"),
                .caption("Aさんがバルブ操作担当、Bさんが放水担当を事前に決める"),
                .header1("使用手順"),
                .numberedPoint("消火栓箱を開け「起動ボタン」を強く押し込む"),
                .caption("消火ポンプが始動し表示灯が点滅して非常ベルが鳴る"),
                .numberedPoint("ノズルを持ち、火元に向かってホースをすべて引き出す"),
                .caption("ホースにねじれや折れがないように確認しながら伸ばす"),
                .numberedPoint("ノズル担当が火元近くで構え「放水はじめ！」と大きな声で合図を送る"),
                .numberedPoint("合図を受けた担当者が開閉弁を反時計回りに全開にして放水開始"),
                .ng("ホースをすべて引き出す前にバルブを開ける"),
                .caption("ホースが水圧で膨らみ箱から取り出せなくなる"),
                .header1("復旧方法"),
                .numberedPoint("開閉バルブを閉める（右回転）"),
                .numberedPoint("起動ボタンを復旧する"),
                .numberedPoint("自動火災報知設備の受信機で復旧操作を行う"),
                .numberedPoint("消火ポンプ制御盤で停止操作を行う")
            ]
        )
    ]

    static let indoorFireHydrant_type2: [DescriptionSection] = [
        DescriptionSection(
            title: "2号・易操作性1号消火栓の使い方",
            color: .orange,
            icon: "2.circle.fill",
            contents: [
                .keyPoint("1人で操作可能。放水可能時間は約20分"),
                .point("ホースが保形ホース（ドラム巻き）になっておりホースを伸ばしながら同時に水を流せる"),
                .header1("使用手順"),
                .numberedPoint("消火栓箱を開け開閉弁（バルブ）を全開にする"),
                .caption("バルブを開けることでポンプが自動的に起動する"),
                .numberedPoint("ノズルを持って火元へ向かう"),
                .caption("ホースはドラムに巻かれているため必要な分だけ引き出せる"),
                .numberedPoint("ノズル先のコックをひねって放水を開始する"),
                .header1("復旧方法"),
                .numberedPoint("ノズルのバルブを閉める（右回転）"),
                .numberedPoint("開閉バルブを閉める（右回転）"),
                .numberedPoint("自動火災報知設備の受信機で復旧作業を行う"),
                .numberedPoint("消火ポンプ制御の停止操作を行う")
            ]
        )
    ]

    static let indoorFireHydrant_notes: [DescriptionSection] = [
        DescriptionSection(
            title: "屋内消火栓の注意点",
            color: .orange,
            icon: "exclamationmark.triangle.fill",
            contents: [
                .header1("油による火災には使用しない"),
                .point("揚げ油や灯油など油による火災に水をかけると燃え広がる"),
                .header1("電気による火災に使用しない"),
                .point("電気火災では感電の危険がある"),
                .header1("ノズルを離さない"),
                .keyPoint("開閉バルブをゆっくり開けるようにしよう"),
                .point("ホースには高い水圧がかかっており暴れるとケガをする危険がある"),
                .header1("ホースを折り曲げない"),
                .point("特に1号消火栓はホースが折り曲がっていると消火能力が低下する"),
                .lifesaver("消火栓は消火器よりも長い時間放水でき初期消火から少し進行した火災まで対応できる")
            ]
        )
    ]

    static let indoorFireHydrant: [DescriptionSection] =
        indoorFireHydrant_types +
        indoorFireHydrant_type1 +
        indoorFireHydrant_type2 +
        indoorFireHydrant_notes

    // MARK: - Oil Fire
    static let oilFire_mechanism: [DescriptionSection] = [
        DescriptionSection(
            title: "油火災のメカニズムと危険性",
            color: .orange,
            icon: "thermometer.high",
            contents: [
                .keyPoint("油は火種がなくても発火点（約360〜380℃）に達すると自ら燃え始める"),
                .point("家庭用コンロで加熱した場合、わずか20〜30分程度で発火点に達することがある"),
                .point("油の量が少ないと温度が上がりやすく、より短時間で発火する"),
                .point("IHコンロでも油が高温になれば火災が発生する"),
                .header1("発熱温度の変化"),
                .header2("7分後"),
                .text("180℃。天ぷらがカラッと揚がる調理温度"),
                .header2("12分後（発煙点）"),
                .text("250℃。発煙がひどくなりいやな臭いがしてくる"),
                .header2("14分後（引火点）"),
                .text("316℃。火をつければ燃え出す温度"),
                .header2("21分後（燃焼点）"),
                .text("340〜370℃"),
                .header2("その後（発火点）"),
                .text("370〜400℃で火を近づけなくても燃え出す")
            ]
        )
    ]

    static let oilFire_forbidden: [DescriptionSection] = [
        DescriptionSection(
            title: "絶対にやってはいけないこと",
            color: .orange,
            icon: "xmark.shield.fill",
            contents: [
                .keyPoint("燃えている油に水をかけることは厳禁"),
                .header1("水蒸気爆発の現象"),
                .point("水が一瞬で沸騰して体積が約1,700倍に膨張する"),
                .point("燃える油を周囲に飛散させ巨大な火柱が立ち上がる"),
                .ng("水をかける"),
                .ng("マヨネーズを投入する"),
                .caption("投入時に火傷をするリスクが高く不確実なため推奨されない")
            ]
        )
    ]

    static let oilFire_response: [DescriptionSection] = [
        DescriptionSection(
            title: "油火災発生時の対処法",
            color: .orange,
            icon: "checkmark.shield.fill",
            contents: [
                .header1("ステップ1：熱源を断つ"),
                .numberedPoint("コンロの火を止める。ガスの元栓を閉めるかIHコンロの電源を切る"),
                .numberedPoint("「火事だ！」と叫び周りの協力を仰ぐ"),
                .numberedPoint("落ち着いて119番通報する"),
                .header1("ステップ2：空気を遮断する"),
                .keyPoint("強化液消火器が最も有効"),
                .point("4〜5メートル離れた場所から放射し徐々に火元に近づく"),
                .header2("濡れタオル・シーツを使用する場合"),
                .point("水滴が垂れない程度に固く絞る"),
                .caption("水分が多すぎると水蒸気爆発のリスクがある"),
                .point("菜箸などの長い棒の両端にタオルを掛けて盾のように持つ"),
                .point("「手前から」鍋全体を覆うようにそっと被せる"),
                .header2("鍋の蓋を使用する場合"),
                .point("ぴったり合う蓋で完全に覆う"),
                .caption("隙間があると空気が入り再燃する"),
                .header1("ステップ3：完全に冷めるまで放置"),
                .keyPoint("炎が消えても被せたものは絶対に取らない"),
                .caption("油の温度が発火点以上のままだと蓋を取った瞬間に再燃する")
            ]
        )
    ]

    static let oilFire_prevention: [DescriptionSection] = [
        DescriptionSection(
            title: "油火災の予防策",
            color: .orange,
            icon: "shield.fill",
            contents: [
                .ng("加熱したまま油のそばを離れる"),
                .point("電話や来客の際でも必ず火を消す習慣をつける"),
                .point("油の量が少ないと温度が急激に上がりやすい。適正な油量で調理する"),
                .header1("設備とメンテナンス"),
                .point("全ての火口に「調理油過熱防止装置」が備わったコンロの使用を検討する"),
                .point("排気フードやダクト内の油脂の固着は延焼の原因。日常的に清掃する"),
                .lifesaver("台所に住宅用強化液消火器を常備する"),
                .header1("盲点となるリスク"),
                .point("天ぷら油や美容オイルが付着した布や紙は酸化熱が蓄積して自然発火する"),
                .caption("捨てる際は水に十分浸してから捨てる"),
                .ng("油がついた衣類を乾燥機に入れる"),
                .caption("洗濯しても油は完全に落ちないため乾燥機で発火する危険がある")
            ]
        )
    ]

    static let oilFire: [DescriptionSection] =
        oilFire_mechanism +
        oilFire_forbidden +
        oilFire_response +
        oilFire_prevention

    // MARK: - Electrical Fire
    static let electricalFire_causes: [DescriptionSection] = [
        DescriptionSection(
            title: "電気火災の主な原因",
            color: .orange,
            icon: "bolt.fill",
            contents: [
                .keyPoint("火を直接使っていなくても以下の現象によって出火に至る"),
                .header1("トラッキング現象"),
                .point("差しっぱなしのプラグの隙間にホコリが溜まり湿気が加わると火花放電が繰り返される"),
                .point("電化製品のスイッチがOFFでも発生するのが特徴"),
                .header1("過電流（たこ足配線）"),
                .point("延長コードの定格容量（一般的に1,500W）を超えて機器を接続するとコードが過熱して発火"),
                .header1("半断線・コードの損傷"),
                .point("コードを家具の下敷きにしたり無理に折り曲げると内部の銅線が切れる"),
                .point("残った細い線に電流が集中して異常発熱し被覆が溶けて出火"),
                .header1("リチウムイオン電池の熱暴走"),
                .point("スマホやモバイルバッテリーなどが衝撃や過充電により内部で熱暴走を起こし発火"),
                .header1("通電火災"),
                .point("地震や台風などの後、停電が復旧した際に出火する"),
                .point("転倒した電気ストーブなどの熱電器具のそばに可燃物が散乱した状態で再作動して発火"),
                .lifesaver("避難時はブレーカーが落ちていることを必ず確認する")
            ]
        )
    ]

    static let electricalFire_prevention: [DescriptionSection] = [
        DescriptionSection(
            title: "電気火災の予防策",
            color: .orange,
            icon: "powerplug.fill",
            contents: [
                .header1("見落としがちなリスク管理"),
                .point("延長コードの寿命は3〜5年が目安。見た目に異常がなくても定期的に交換する"),
                .point("差しっぱなしのプラグのホコリを乾いた布で定期的に掃除する"),
                .ng("コードを束ねたまま使用する"),
                .ng("コードを家具の下敷きにする"),
                .ng("延長コードの定格容量を超えて使用する"),
                .caption("消費電力の大きい家電は壁のコンセントに直接繋ぐ"),
                .header1("感震ブレーカー"),
                .keyPoint("地震を感知したら自動的にブレーカーを落とす機器"),
                .point("外出時や慌てて避難した時でも自動的に発動される"),
                .header2("種類"),
                .point("分電盤タイプ：分電盤のセンサーが揺れを感知しブレーカーを落とす"),
                .point("コンセントタイプ：コンセントのセンサーが揺れを感知し電気を遮断する"),
                .point("簡易タイプ：バネや重りが作動しブレーカーを落とす。電気工事不要で安価")
            ]
        )
    ]

    static let electricalFire_response: [DescriptionSection] = [
        DescriptionSection(
            title: "電気火災の対処法",
            color: .orange,
            icon: "wrench.and.screwdriver.fill",
            contents: [
                .header1("感電を防ぐ消火手順"),
                .keyPoint("まず電源を遮断してから消火活動を行う"),
                .numberedPoint("プラグを抜き、分電盤のブレーカーを落とす"),
                .numberedPoint("電気火災に対応した「青色の丸マーク（C火災用）」の消火器を使用する"),
                .header1("適切な消火剤"),
                .point("二酸化炭素消火器：精密機器やサーバー室に最適。汚損がなく不導電性"),
                .point("粉末（ABC）消火器：広範囲の火災に対応できるが後片付けが大変"),
                .ng("通電中に水をかける"),
                .caption("感電する恐れがあり非常に危険"),
                .header1("電気コード火災の件数"),
                .caption("平成30年〜令和4年の住宅火災データ"),
                .numberedPoint("電線の短絡（680件）"),
                .numberedPoint("金属の接触部過熱（391件）"),
                .numberedPoint("トラッキング（244件）"),
                .lifesaver("電気火災は火を使用している意識がないため気付きにくい")
            ]
        )
    ]

    static let electricalFire: [DescriptionSection] =
        electricalFire_causes +
        electricalFire_prevention +
        electricalFire_response
}

// MARK: - Evacuation
struct FireEvacuationSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [FireEvacuationSection] { [FireEvacuationSection()] }

    let id        = "fireEvacuation"
    let name      = "避難方法"
    let subtitle  = "炎より煙の方が怖い。落ち着いて行動すること"
    let icon      = "figure.run"
    let imageName = "figure.run"
    let color     = Color(red: 0.78, green: 0.42, blue: 0.10)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: FireContent.fireEvacuation
        )
    }
}

// MARK: - Extinguisher
struct FireExtinguisherSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [FireExtinguisherSection] { [FireExtinguisherSection()] }

    let id        = "fireExtinguisher"
    let name      = "消火器"
    let subtitle  = "大切な命と財産を守るための初期消火器具"
    let icon      = "flame.fill"
    let imageName = "flame.fill"
    let color     = Color(red: 0.72, green: 0.35, blue: 0.08)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: FireContent.fireExtinguisher
        )
    }
}

// MARK: - Indoor Hydrant
struct FireIndoorHydrantSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [FireIndoorHydrantSection] { [FireIndoorHydrantSection()] }

    let id        = "fireIndoorHydrant"
    let name      = "屋内消火栓"
    let subtitle  = "消火栓を使い火災の被害を最小限に抑えよう"
    let icon      = "drop.fill"
    let imageName = "drop.fill"
    let color     = Color(red: 0.68, green: 0.30, blue: 0.06)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: FireContent.indoorFireHydrant
        )
    }
}

// MARK: - Oil Fire
struct FireOilFireSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [FireOilFireSection] { [FireOilFireSection()] }

    let id        = "fireOilFire"
    let name      = "油火災"
    let subtitle  = "天ぷら油などが加熱されて起こる家庭で多い火災"
    let icon      = "frying.pan.fill"
    let imageName = "frying.pan.fill"
    let color     = Color(red: 0.62, green: 0.26, blue: 0.05)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: FireContent.oilFire
        )
    }
}

// MARK: - Electrical Fire
struct FireElectricalFireSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [FireElectricalFireSection] { [FireElectricalFireSection()] }

    let id        = "fireElectricalFire"
    let name      = "電気火災"
    let subtitle  = "通電中の電気設備から出火する火災"
    let icon      = "bolt.fill"
    let imageName = "bolt.fill"
    let color     = Color(red: 0.55, green: 0.22, blue: 0.04)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: FireContent.electricalFire
        )
    }
}

// MARK: - Fire Screens
struct FireEvacuationScreen: View {
    var body: some View {
        GuideSectionDestination(section: FireEvacuationSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FireExtinguisherScreen: View {
    var body: some View {
        GuideSectionDestination(section: FireExtinguisherSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FireIndoorHydrantScreen: View {
    var body: some View {
        GuideSectionDestination(section: FireIndoorHydrantSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FireOilFireScreen: View {
    var body: some View {
        GuideSectionDestination(section: FireOilFireSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct FireElectricalFireScreen: View {
    var body: some View {
        GuideSectionDestination(section: FireElectricalFireSection().data) { section in
            GuideSectionScreen(section: section)
        }
    }
}
// MARK: - Previews
#Preview("避難方法") {
    NavigationStack {
        FireEvacuationScreen()
    }
}


enum FireGuideSection: String, CaseIterable, Identifiable, GuideSectionCase{
    case evacuation
    case extinguisher
    case indoorHydrant
    case oilFire
    case electricalFire

    var id: String { rawValue }

    var name: String {
        switch self {
        case .evacuation:     return "避難方法"
        case .extinguisher:   return "消火器"
        case .indoorHydrant:  return "屋内消火栓"
        case .oilFire:        return "油火災"
        case .electricalFire: return "電気火災"
        }
    }

    var subtitle: String {
        switch self {
        case .evacuation:     return "炎より煙の方が怖い。落ち着いて行動すること"
        case .extinguisher:   return "大切な命と財産を守るための初期消火器具"
        case .indoorHydrant:  return "消火栓を使い火災の被害を最小限に抑えよう"
        case .oilFire:        return "天ぷら油などが加熱されて起こる家庭で多い火災"
        case .electricalFire: return "通電中の電気設備から出火する火災"
        }
    }

    var icon: String {
        switch self {
        case .evacuation:     return "figure.run"
        case .extinguisher:   return "flame.fill"
        case .indoorHydrant:  return "drop.fill"
        case .oilFire:        return "frying.pan.fill"
        case .electricalFire: return "bolt.fill"
        }
    }

    var imageName: String { icon }

    var color: Color { .orange }

    var content: [DescriptionSection] {
        switch self {
        case .evacuation:     return FireContent.fireEvacuation
        case .extinguisher:   return FireContent.fireExtinguisher
        case .indoorHydrant:  return FireContent.indoorFireHydrant
        case .oilFire:        return FireContent.oilFire
        case .electricalFire: return FireContent.electricalFire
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

extension FireGuideSection: GuideDisplayable {}

