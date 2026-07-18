//
//  Lifeline.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/18.
//

import SwiftUI

// MARK: - LifelineStore.swift
class LifelineStore: ObservableObject {

    /// 現在の保有数。award(_:)でのみ増え、useLifeline(for:)でのみ減る。
    @Published private(set) var count: Int {
        didSet { save() }
    }

    private let saveKey = "lifelineDataV1"

    init() {
        self.count = LifelineStore.loadCount(saveKey: LifelineStore.staticSaveKey)
    }

    // MARK: - Award

    /// XP実績・クエスト完了報酬などからライフラインを付与する。
    /// amountは常に正の値を想定(負の増減はuseLifelineの責務)。
    func award(_ amount: Int) {
        guard amount > 0 else { return }
        count += amount
    }

    // MARK: - Use

    /// 指定されたレベルのクエストに対してライフラインを使用できるかどうか。
    /// TRAINEEは対象外、かつ保有数が1以上必要。
    func canUseLifeline(for level: QuestLevelKind) -> Bool {
        level != .trainee && count > 0
    }

    /// ライフラインを1つ消費する。TRAINEE、または保有数0の場合は消費されず false を返す。
    /// 「TRAINEEでは使えない」というルールをここに一本化することで、
    /// 呼び出し側(各クエストフローの失敗処理)が毎回 level を判定する必要がなくなる。
    @discardableResult
    func useLifeline(for level: QuestLevelKind) -> Bool {
        guard canUseLifeline(for: level) else { return false }
        count -= 1
        return true
    }

    // MARK: - Persist

    private func save() {
        UserDefaults.standard.set(count, forKey: saveKey)
    }

    private static let staticSaveKey = "lifelineDataV1"

    private static func loadCount(saveKey: String) -> Int {
        UserDefaults.standard.object(forKey: saveKey) as? Int ?? 0
    }
}

struct LifelineBadgeView: View {
    let count: Int

    private var scale: CGFloat { ScreenUI.current.scale }

    private let numberColor = Color(red: 0.93, green: 0.27, blue: 0.38)
    private let backgroundColor = Color(red: 0.98, green: 0.87, blue: 0.87)

    var body: some View {
        HStack(spacing: 4 * scale) {
            Image("lifeline")
                .resizable()
                .scaledToFit()
                .frame(width: 35 * scale, height: 35 * scale)

            Text("\(count)")
                .font(.system(size: 24 * scale, weight: .heavy))
                .foregroundColor(numberColor)
        }
        .padding(.horizontal, 10 * scale)
        .padding(.vertical, 8 * scale)
        .background(
            RoundedRectangle(cornerRadius: 12 * scale).fill(backgroundColor)
        )
        .fixedSize()
    }
}

