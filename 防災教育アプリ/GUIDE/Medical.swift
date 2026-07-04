//
//  Medical.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.
//

import SwiftUI

// MARK: - Medical Section Screen
struct MedicalSectionScreen: View {
    let section: GuideSectionData
    private let screen = UIScreen.main.bounds

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // MARK: - Content
                VStack(alignment: .leading, spacing: screen.height * 0.055) {
                    ForEach(section.items) { item in
                        VStack(alignment: .center, spacing: screen.height * 0.01) {
                            GuideSubsectionHeader(item: item, color: section.color)
                            AccordionBody(items: item.contents)
                        }
                    }
                }

                Spacer(minLength: 40)
            }
            .padding(.top, 16)
        }
        .navigationTitle(section.title)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                ReusableBackButton()
            }
        }
    }
}

// MARK: - Medical Content with icons
enum MedicalContent {

    // MARK: - CPR Flow
    static let cprFlow: [DescriptionSection] = [
        DescriptionSection(
            title: "心肺蘇生法の流れ",
            color: .pink,
            icon: "heart.fill",
            contents: [
                .header1("1. 反応（意識）の確認"),
                .point("周囲の安全を確認して二次事故を防止する"),
                .point("肩をやさしく叩きながら耳元で「大丈夫ですか？」と大声で呼びかける"),
                .caption("反応がない場合や判断に迷う場合も「心停止」の可能性を考えて行動する"),
                .caption("突然の心停止直後にけいれんが見られることがあるが、これは反応ではない"),
                .header1("2. 119番通報とAEDの手配"),
                .point("協力者がいれば「あなた、119番通報をお願いします」と具体的に役割を指示する"),
                .point("「あなた、AEDを持ってきてください」と別の人に依頼する"),
                .caption("誰も来ない場合はまず自分で119番通報を行う"),
                .header1("3. 呼吸の確認"),
                .point("胸と腹部の動きを10秒以内で観察する"),
                .keyPoint("「死戦期呼吸」に注意する"),
                .caption("しゃくりあげるような途切れ途切れの呼吸は普段通りの呼吸ではない"),
                .point("呼吸がない、または普段通りでないと判断したら直ちに胸骨圧迫を開始する"),
                .header1("4. 胸骨圧迫（心臓マッサージ）"),
                .keyPoint("1分間100〜120回のペースで胸が約5cm沈み込むように強く圧迫する"),
                .point("押す位置は胸の真ん中（左右の真ん中で上下の真ん中にある胸骨の下半分）"),
                .point("片方の手のひらの付け根を当て、もう片方の手を重ねて指を組む"),
                .point("肘を真っ直ぐに伸ばし垂直に体重をかける"),
                .point("圧迫した後は胸が元の高さに戻るまでしっかり手を緩める"),
                .caption("手が胸から離れないように注意する"),
                .point("疲労による質の低下を防ぐため1〜2分を目安に役割を交代する"),
                .caption("交代による中断時間は最小限（数秒以内）にする"),
                .header1("5. 人工呼吸（実施可能な場合）"),
                .point("気道を確保し（頭部後屈あご先挙上法）鼻をつまんで口から約1秒かけて吹き込む"),
                .point("胸が上がるのがわかる程度の量を2回繰り返す"),
                .caption("吹き込みによる胸骨圧迫の中断は10秒以内にとどめる"),
                .lifesaver("人工呼吸の訓練を受けていない場合や流行期は胸骨圧迫のみを継続する"),
                .header1("6. AEDの使用"),
                .point("AEDが届いたら直ちに電源を入れ、音声メッセージに従う"),
                .point("衣服を取り除き電極パッドを肌に直接貼り付ける"),
                .caption("貼る位置は胸の右上と左脇の下（心臓を挟み込む位置）"),
                .point("体が濡れていたらタオル等で拭き取る。貼り薬がある場合は剥がして薬剤を拭き取る"),
                .keyPoint("解析中やショックボタンを押す際は誰も傷病者に触れていないことを確認する"),
                .point("電気ショック後または「ショック不要」の指示があっても直ちに胸骨圧迫を再開する")
            ]
        ),
        DescriptionSection(
            title: "NG行動",
            color: .pink,
            icon: "xmark.circle.fill",
            contents: [
                .ng("心臓マッサージの心得のある人を探す"),
                .ng("負傷者が異性なのでプライバシーに配慮してAEDを使わない")
            ]
        )
    ]

    // MARK: - CPR Method
    static let cprMethod: [DescriptionSection] = [
        DescriptionSection(
            title: "心臓マッサージの正しいやり方",
            color: .pink,
            icon: "hand.raised.fill",
            contents: [
                .keyPoint("1分間100〜120回のペースで絶え間なく押し続けることが必要"),
                .point("押す位置は胸の真ん中、乳首の真ん中の少し下"),
                .point("両手を重ね力が一点に集中するように"),
                .point("手の付け根部分で押すことを意識する"),
                .point("腕の力ではなく体重を乗せるようにして強く押すことがコツ"),
                .point("中断をなるべく少なくするため周りの人と1〜2分程度で交代する")
            ]
        ),
        DescriptionSection(
            title: "乳児・小児への対応",
            color: .pink,
            icon: "figure.and.child.holdinghands",
            contents: [
                .header1("乳児（1歳未満）"),
                .point("胸骨圧迫は2本の指で胸の厚みの約1/3沈む深さまで行う"),
                .point("人工呼吸は救助者の口で乳児の鼻と口を同時に覆って行う"),
                .header1("小児（1歳以上）"),
                .point("胸骨圧迫は片手または両手で胸の厚みの約1/3沈む深さまで行う"),
                .lifesaver("子どもの心停止は呼吸障害が原因であることが多いため可能な限り人工呼吸を組み合わせる")
            ]
        ),
        DescriptionSection(
            title: "AED使用時の注意点",
            color: .pink,
            icon: "bolt.heart.fill",
            contents: [
                .keyPoint("近くのAEDはスマートフォンで検索することができる"),
                .point("湿布やネックレスは外すまたはずらす"),
                .point("小学生以上は「成人モード」、小学生未満は「小児モード」で対応"),
                .point("体格的にわからない場合は成人モードにする")
            ]
        )
    ]

    // MARK: - Wounds and Bleeding
    static let woundsAndBleeding: [DescriptionSection] = [
        DescriptionSection(
            title: "打撲・捻挫への対処（RICE処置）",
            color: .pink,
            icon: "cross.fill",
            contents: [
                .header1("Rest（安静）"),
                .point("損傷部位を動かさないように固定し安静を保つ"),
                .header1("Ice（冷却）"),
                .point("氷水や冷却パックで患部を冷やし痛みや腫れを抑える"),
                .caption("冷却パックは直接肌に当てず薄い布を挟んで凍傷を防ぐ"),
                .caption("1回15〜20分程度冷やし間隔を空けて繰り返す"),
                .header1("Compression（圧迫）"),
                .point("弾力包帯やテーピングで患部を軽く圧迫し内出血や腫れを防ぐ"),
                .header1("Elevation（挙上）"),
                .point("患部を心臓より高い位置に上げ腫れを軽減させる")
            ]
        ),
        DescriptionSection(
            title: "切り傷・擦り傷への対処",
            color: .pink,
            icon: "bandage.fill",
            contents: [
                .keyPoint("傷口を流水で洗い、消毒せず、乾かさない（湿潤治療）"),
                .numberedPoint("水道水などの清潔な流水で汚れや細菌を十分に洗い流す"),
                .numberedPoint("出血がある場合は清潔なガーゼで傷口を直接強く押さえる（直接圧迫止血法）"),
                .numberedPoint("傷口を覆う程度の食品用ラップをあて縁をテープで留める"),
                .caption("毎日または汚れたら傷口を洗いラップを交換する"),
                .ng("深い刺し傷・動物に噛まれた傷にラップ療法を行う"),
                .caption("感染のリスクが高いため医療機関を受診する")
            ]
        ),
        DescriptionSection(
            title: "大出血には直接圧迫止血法で対処",
            color: .pink,
            icon: "drop.fill",
            contents: [
                .numberedPoint("感染対策としてビニール袋やレジ袋などで手を覆う"),
                .numberedPoint("タオルやハンカチなどで傷口を直接押さえ強く圧迫する"),
                .numberedPoint("場合によって全体重をかけないといけない場合もある")
            ]
        ),
        DescriptionSection(
            title: "刺さったものを固定する方法",
            color: .pink,
            icon: "exclamationmark.triangle.fill",
            contents: [
                .keyPoint("体の奥深くまで刺さったものは抜かずに固定する"),
                .caption("抜くとフタが外れたような状態になり大出血を招く"),
                .numberedPoint("安全確認・救急（119番）へ通報"),
                .numberedPoint("タオルをクロスさせて長く切ったテープで固定する"),
                .caption("タオルを折り返して囲むようにクロスさせる"),
                .numberedPoint("テープで仮止めする"),
                .numberedPoint("衣服の上からテープを貼り完全に固定する")
            ]
        ),
        DescriptionSection(
            title: "災害時の代用手当",
            color: .pink,
            icon: "bag.fill",
            contents: [
                .header1("食品用ラップの活用"),
                .point("傷口の保護：清潔な水で洗った後ラップを傷口に巻き乾燥を防ぐ"),
                .point("固定：添え木を当てた上からラップを巻き患部を固定できる"),
                .point("防寒：新聞紙をお腹に当てその上からラップを巻くと保温効果が高まる"),
                .header1("レジ袋・ポリ袋"),
                .point("三角巾として：袋の両端を切って首から下げることで腕を吊れる"),
                .point("感染防止グローブ：出血している傷口に触れる際手に被せて感染を防ぐ"),
                .header1("新聞紙・雑誌"),
                .point("添え木：厚く丸めて骨折部位に当てる。患部の上下の関節を含めて固定する"),
                .header1("ペットボトル"),
                .point("洗浄シャワー：キャップに穴を開ければ傷口の汚れを効果的に洗い流せる")
            ]
        )
    ]

    // MARK: - Fracture and Bruise
    static let fractureAndBruise: [DescriptionSection] = [
        DescriptionSection(
            title: "腕の骨折",
            color: .pink,
            icon: "figure.arms.open",
            contents: [
                .point("周りのものを添え木にして骨折部の両側の関節と添え木をロープなどで縛り固定する"),
                .point("左右を底の部分まで切ったレジ袋で腕をつり頭をくぐらせる")
            ]
        ),
        DescriptionSection(
            title: "脚の骨折",
            color: .pink,
            icon: "figure.walk",
            contents: [
                .point("傘など長い棒のものを脚にタオルなどで結んで固定する")
            ]
        ),
        DescriptionSection(
            title: "足首の骨折",
            color: .pink,
            icon: "shoeprints.fill",
            contents: [
                .point("養生テープなどを内くるぶしの上から踵を通って外くるぶしの上まで貼る"),
                .point("足首に密着するようにテープを一本ずつ切って1周させて巻く")
            ]
        ),
        DescriptionSection(
            title: "添え木・三角巾の代用品",
            color: .pink,
            icon: "list.bullet",
            contents: [
                .header1("添え木の代用品"),
                .point("かさ・新聞・雑誌・段ボール・毛布等"),
                .header1("三角巾の代用品"),
                .point("タオル・バンダナ・風呂敷・食品用ラップ・レジ袋・スカーフ・ストッキング等")
            ]
        )
    ]

    // MARK: - Trapped Rescue
    static let trappedRescue: [DescriptionSection] = [
        DescriptionSection(
            title: "挟まれた人の救助手順",
            color: .pink,
            icon: "person.fill.xmark",
            contents: [
                .keyPoint("要救助者に状況を確認する"),
                .numberedPoint("近所や周囲の人に助けを求める"),
                .numberedPoint("余震や二次災害に注意を払う"),
                .numberedPoint("要救助者に過重がかかるのを防ぐために物を置いて安定化させる"),
                .numberedPoint("パンタグラフジャッキを利用して転倒した家具を持ち上げる"),
                .numberedPoint("要救助者に声をかけながら慎重に引き出す"),
                .ng("長時間挟まれているので、とにかく早く引き出す"),
                .header1("クラッシュシンドローム"),
                .keyPoint("2時間以上挟まれている場合は急に助け出さない"),
                .point("長時間の圧迫により破壊された筋細胞が救出後の圧迫解放により血流に乗って全身に運ばれ死亡その他重篤な症状になる"),
                .lifesaver("可能であれば挟まった状態のまま1リットル以上の水を飲ませ毒素を薄める")
            ]
        ),
        DescriptionSection(
            title: "パンタグラフジャッキの使い方",
            color: .pink,
            icon: "car.fill",
            contents: [
                .keyPoint("ハンドルを右に回すと上がり左に回すと下がる"),
                .numberedPoint("ジャッキを安定している平坦な場所に設定する"),
                .numberedPoint("パンタグラフジャッキをまっすぐにしてポイントにかませる"),
                .numberedPoint("バランスを確認しながらゆっくりと右に回転させて持ち上げる"),
                .numberedPoint("持ち上げる際にできる隙間にあて木を差し込む（落下防止措置）"),
                .numberedPoint("ハンドルをゆっくりと左に回転させてあて木に過重させる"),
                .numberedPoint("要救助者を引き出す")
            ]
        ),
        DescriptionSection(
            title: "手布を使ったCSR法",
            color: .pink,
            icon: "rectangle.portrait.fill",
            contents: [
                .keyPoint("倒壊した建物やがれきが散乱する狭い空間での救助方法"),
                .numberedPoint("手布の長辺を両端から中央に向かって丸める"),
                .numberedPoint("要救助者の左側に手布を置く"),
                .numberedPoint("要救助者の体を手布の上に移動して巻いていた手布を広げる"),
                .numberedPoint("体を密着させて横に持ち上げ手布を体の下にしっかり入れ込む"),
                .numberedPoint("体を手布で包み頭部を保護しながら引き出す")
            ]
        )
    ]

    // MARK: - Locked Rescue
    static let lockedRescue: [DescriptionSection] = [
        DescriptionSection(
            title: "トイレの鍵解除法",
            color: .pink,
            icon: "lock.open.fill",
            contents: [
                .header1("コイン溝タイプ"),
                .keyPoint("ドアの外側に横一直線の溝があるとき"),
                .numberedPoint("コイン（10円玉）を溝に差し込む"),
                .numberedPoint("ゆっくり90度回す"),
                .numberedPoint("鍵が解除される"),
                .header1("押し穴タイプ"),
                .keyPoint("ドアノブ付近に小さな丸い穴があるとき"),
                .numberedPoint("クリップなど細いものをまっすぐ差し込む"),
                .numberedPoint("押し込むと解除される"),
                .header1("レバータイプ"),
                .keyPoint("非常用のつまみ・レバーがあるとき"),
                .point("矢印の右方向に回す、または押す"),
                .ng("無理に力を加える"),
                .caption("鍵を破壊する可能性があり脱出の可能性が減少する")
            ]
        ),
        DescriptionSection(
            title: "玄関外からのU字ロックの解除法",
            color: .pink,
            icon: "door.left.hand.open",
            contents: [
                .keyPoint("緊急救助以外では使わないでください"),
                .numberedPoint("U字ロックにヒモを通して結ぶ"),
                .numberedPoint("先端部分に寄せる"),
                .numberedPoint("ヒモをドアの上にかける"),
                .numberedPoint("ドアを閉めながらヒモを引っ張る"),
                .numberedPoint("開始から数十秒で開く")
            ]
        ),
        DescriptionSection(
            title: "パーテーションの破り方",
            color: .pink,
            icon: "rectangle.slash.fill",
            contents: [
                .point("マンションの場合パーテーションを破り自宅のベランダに入る"),
                .numberedPoint("靴底がしっかりしたものを履く"),
                .numberedPoint("パーテーションの真ん中に踵があたるように軸足を置き手すりにつかまる"),
                .numberedPoint("一点に力が集中するようかかとで蹴り破る"),
                .numberedPoint("破れない場合は後ろ向きに蹴ってみる")
            ]
        )
    ]

    // MARK: - Patient Transport
    static let patientTransport: [DescriptionSection] = [
        DescriptionSection(
            title: "搬送の基本原則",
            color: .pink,
            icon: "checklist.fill",
            contents: [
                .keyPoint("搬送前に必ず必要な応急措置をする"),
                .point("搬送前に全身を観察し必要な応急手当（止血や固定など）を行う"),
                .point("腰痛を防ぐため持ち上げる際は膝を使い自分の重心を傷病者に近づける"),
                .ng("頸椎損傷の疑いがある場合に無理に動かす"),
                .caption("緊急性がなければ極力動かさないのが原則"),
                .point("担架の搬送はなるべく水平に保ち安定性を重視する"),
                .point("階段や坂道の場合は負傷者の頭が上になるように搬送する"),
                .ng("駆け足で担架を運ぶ"),
                .lifesaver("本格的な搬送を考える時は担架はほぼ必須条件")
            ]
        ),
        DescriptionSection(
            title: "1人で行う搬送法",
            color: .pink,
            icon: "figure.stand",
            contents: [
                .header1("支持搬送（松葉杖代わり）"),
                .caption("意識があり足の負傷などで歩行が困難な人に適する"),
                .point("負傷した側の腕を自分の首に回して保持しもう一方の手で相手の腰部を掴む"),
                .point("相手の負傷した足に体重がかからないように支えて歩く"),
                .header1("背負い搬送（おんぶ）"),
                .caption("比較的長い距離を運ぶ場合に適する"),
                .ng("意識が悪い人や骨折・内臓損傷が疑われる人に行う"),
                .point("相手の腕を自分の首にかけ床から立ち上がり両腕の手首付近を握って運ぶ"),
                .header1("横抱き搬送（抱き上げ）"),
                .caption("小児や小柄な人に適する"),
                .point("一方の手で背中をもう一方の手で膝裏を抱える"),
                .header1("ファイヤーマンズキャリー（肩担ぎ）"),
                .point("相手の骨盤を自分の肩の上に乗せて立ち上がる"),
                .lifesaver("片手が空くため手すりを掴んだり照明器具を持ったりすることができる"),
                .header1("前屈搬送（引きずり）"),
                .caption("危険な場所から緊急に避難させる必要がある場合に使う"),
                .point("相手の頭部側に位置し両脇の下に手を入れ後方へ引きずる")
            ]
        ),
        DescriptionSection(
            title: "2人で行う搬送法",
            color: .pink,
            icon: "person.2.fill",
            contents: [
                .header1("前後抱き搬送"),
                .caption("通路が狭い場所や障害物がある場所での移動に適する"),
                .point("1人（頭部側）が背後から両脇の下に手を入れ上体を支える"),
                .point("もう1人（足部側）が相手の足を交差させ両手で抱え込む"),
                .point("2人が同時に持ち上げ足部側の人が進行方向を向いて運ぶ")
            ]
        ),
        DescriptionSection(
            title: "応急担架の作り方",
            color: .pink,
            icon: "rectangle.landscape.rotate",
            contents: [
                .header1("「手布と棒」式（最も理想的）"),
                .keyPoint("材料：丈夫な棒約2m × 2本・手布1枚"),
                .numberedPoint("手布を広げ左1/3のところに物干しざおを置き折り返す"),
                .numberedPoint("もう一本の物干しざおを置き右側の手布を折り返す"),
                .numberedPoint("右側から折り返した手布を左の物干しざおにかけて折り返す"),
                .header1("「衣服と棒」式"),
                .keyPoint("材料：丈夫な棒約2m × 2本・衣服5枚以上"),
                .point("上着のボタンをかけたまま物干しざおの両側から上着を通し少しずつ重ねて隙間がないようにする"),
                .header1("「手布のみ」式"),
                .keyPoint("必ず4人以上で搬送を行うこと"),
                .numberedPoint("手布の両端を内側に固く巻き負傷者を収容する幅だけを残す"),
                .numberedPoint("巻いた手布の端を持って搬送する"),
                .header1("棒として使えるもの"),
                .point("物干しざお・竹ざお・竹ぼうき・縦パイプ・モップの柄など")
            ]
        ),
        DescriptionSection(
            title: "瓦礫・狭隘空間での搬送",
            color: .pink,
            icon: "arrow.triangle.2.circlepath",
            contents: [
                .header1("パッキング（保温と保護）"),
                .point("被災者は低体温症のリスクが高いためブルーシートやラップで身体を包む"),
                .point("瓦礫の上を移動させる際の身体の保護にもなる"),
                .header1("毛布・シーツ担架"),
                .point("布の端を丸めて持ち手を作る"),
                .keyPoint("運ぶ際は頭から衝突するのを防ぐため足を進行方向に向けて運ぶ"),
                .header1("搬送中の配慮"),
                .lifesaver("「今から動かしますよ」「もうすぐ安全な場所です」と声をかけ続ける"),
                .point("搬送中も顔色や呼吸の状態に変化がないか観察を継続する")
            ]
        )
    ]
}

// MARK: - Medical Section Structs with color variations
struct MedicalCPRSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [MedicalCPRSection] { [MedicalCPRSection()] }

    let id        = "medicalCPR"
    let name      = "心肺蘇生法"
    let subtitle  = "負傷者が異性でも躊躇せずに心臓マッサージとAEDを使おう"
    let icon      = "heart.fill"
    let imageName = "heart.fill"
    let color     = Color(red: 0.78, green: 0.22, blue: 0.42)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: MedicalContent.cprFlow + MedicalContent.cprMethod
        )
    }
}

struct MedicalWoundsSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [MedicalWoundsSection] { [MedicalWoundsSection()] }

    let id        = "medicalWounds"
    let name      = "けが・出血"
    let subtitle  = "体の奥深くまで刺さったものは抜かずに固定しよう"
    let icon      = "bandage.fill"
    let imageName = "bandage.fill"
    let color     = Color(red: 0.70, green: 0.18, blue: 0.36)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: MedicalContent.woundsAndBleeding + MedicalContent.fractureAndBruise
        )
    }
}

struct MedicalTrappedSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [MedicalTrappedSection] { [MedicalTrappedSection()] }

    let id        = "medicalTrapped"
    let name      = "救助"
    let subtitle  = "閉じ込められても自分で開けられるような知識をつけよう"
    let icon      = "person.fill.checkmark"
    let imageName = "person.fill.checkmark"
    let color     = Color(red: 0.62, green: 0.15, blue: 0.30)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: MedicalContent.trappedRescue + MedicalContent.lockedRescue
        )
    }
}

struct MedicalTransportSection: GuideSectionCase, GuideDisplayable {
    static var allCases: [MedicalTransportSection] { [MedicalTransportSection()] }

    let id        = "medicalTransport"
    let name      = "搬送方法"
    let subtitle  = "身の回りの物で担架を作り安静・安全・確実に搬送しよう"
    let icon      = "figure.walk"
    let imageName = "figure.walk"
    let color     = Color(red: 0.54, green: 0.12, blue: 0.25)

    var data: GuideSectionData {
        GuideSectionData(
            title: name,
            subtitle: subtitle,
            icon: icon,
            color: color,
            items: MedicalContent.patientTransport
        )
    }
}

// MARK: - Medical Screens
struct MedicalCPRScreen: View {
    var body: some View {
        GuideSectionDestination(section: MedicalSection.cpr.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct MedicalWoundsScreen: View {
    var body: some View {
        GuideSectionDestination(section: MedicalSection.wounds.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct MedicalTrappedScreen: View {
    var body: some View {
        GuideSectionDestination(section: MedicalSection.trapped.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

struct MedicalTransportScreen: View {
    var body: some View {
        GuideSectionDestination(section: MedicalSection.transport.data) { section in
            GuideSectionScreen(section: section)
        }
    }
}

enum MedicalSection: String, CaseIterable, Identifiable, GuideSectionCase {
    case cpr
    case wounds
    case trapped
    case transport

    var id: String { rawValue }

    var name: String {
        switch self {
        case .cpr:       return "心肺蘇生法"
        case .wounds:    return "けが・出血"
        case .trapped:   return "救助"
        case .transport: return "搬送方法"
        }
    }

    var subtitle: String {
        switch self {
        case .cpr:       return "負傷者が異性でも躊躇せずに心臓マッサージとAEDを使おう"
        case .wounds:    return "体の奥深くまで刺さったものは抜かずに固定しよう"
        case .trapped:   return "閉じ込められても自分で開けられるような知識をつけよう"
        case .transport: return "身の回りの物で担架を作り安静・安全・確実に搬送しよう"
        }
    }

    var icon: String {
        switch self {
        case .cpr:       return "heart.fill"
        case .wounds:    return "bandage.fill"
        case .trapped:   return "person.fill.checkmark"
        case .transport: return "figure.walk"
        }
    }

    var imageName: String { icon }

    var color: Color { .pink }

    var content: [DescriptionSection] {
        switch self {
        case .cpr:       return MedicalContent.cprFlow + MedicalContent.cprMethod
        case .wounds:    return MedicalContent.woundsAndBleeding + MedicalContent.fractureAndBruise
        case .trapped:   return MedicalContent.trappedRescue + MedicalContent.lockedRescue
        case .transport: return MedicalContent.patientTransport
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

extension MedicalSection: GuideDisplayable {}
// MARK: - Previews
#Preview("心肺蘇生法") {
    NavigationStack {
        MedicalCPRScreen()
    }
}

