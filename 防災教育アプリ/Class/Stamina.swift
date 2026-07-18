//
//  Untitled.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/25.
//

import SwiftUI

// MARK: - Stamina Store
class StaminaStore: ObservableObject {

    @Published var stamina: Int = 100
    @Published var percentProgress: Double = 0.0

    static let maxStamina = 100
    private let recoverySecondsPerPoint: TimeInterval = 90
    static let questCost = 20

    private let saveKey = "staminaDataV3"
    private var timer: Timer?

    init() {
        load()
        startTimer()
    }

    var isFull: Bool { stamina >= StaminaStore.maxStamina }
    var canPlay: Bool { stamina >= StaminaStore.questCost }

    // MARK: - Use

    /// クエスト開始時に呼ぶ。questCost(20)分のスタミナを消費する。
    /// 消費できるだけのスタミナがない場合は何もしない。
    func useForQuest() {
        guard canPlay else { return }
        stamina = max(0, stamina - StaminaStore.questCost)
        save()
    }

    // MARK: - Timer (ticks every second)

    private func startTimer() {
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self else { return }
            DispatchQueue.main.async { self.tick() }
        }
    }

    private func tick() {
        guard stamina < StaminaStore.maxStamina else {
            percentProgress = 0
            return
        }
        percentProgress += 1.0 / recoverySecondsPerPoint
        if percentProgress >= 1.0 {
            stamina = min(StaminaStore.maxStamina, stamina + 1)
            percentProgress = stamina < StaminaStore.maxStamina ? 0.0 : 0.0
            save()
        }
    }

    // MARK: - Persist

    private func save() {
        let data: [String: Any] = [
            "stamina": stamina,
            "percentProgress": percentProgress,
            "savedAt": Date().timeIntervalSince1970
        ]
        UserDefaults.standard.set(data, forKey: saveKey)
    }

    private func load() {
        guard let data = UserDefaults.standard.dictionary(forKey: saveKey),
              let savedStamina = data["stamina"] as? Int,
              let savedProgress = data["percentProgress"] as? Double,
              let savedAt = data["savedAt"] as? Double else {
            stamina = StaminaStore.maxStamina; percentProgress = 0; return
        }

        let elapsed = Date().timeIntervalSince1970 - savedAt
        var s = savedStamina
        var p = savedProgress + elapsed / recoverySecondsPerPoint

        while p >= 1.0 && s < StaminaStore.maxStamina {
            p -= 1.0
            s += 1
        }

        stamina = min(StaminaStore.maxStamina, s)
        percentProgress = s >= StaminaStore.maxStamina ? 0.0 : min(p, 0.9999)
    }

    deinit { timer?.invalidate() }
}

struct StaminaBadgeView: View {
    let stamina: Int

    private var scale: CGFloat { ScreenUI.current.scale }

    private let iconGradient = LinearGradient(
        colors: [
            Color(red: 0.85, green: 0.25, blue: 0.75),
            Color(red: 0.55, green: 0.35, blue: 0.92)
        ],
        startPoint: .top,
        endPoint: .bottom
    )

    private let numberGradient = LinearGradient(
        colors: [
            Color(red: 0.18, green: 0.24, blue: 0.85),
            Color(red: 0.62, green: 0.5, blue: 0.92)
        ],
        startPoint: .leading,
        endPoint: .trailing
    )

    private let backgroundColor = Color(red: 0.90, green: 0.85, blue: 0.98)

    var body: some View {
        HStack(spacing: 0 * scale) {
            Image("stamina")
                .resizable()
                .scaledToFit()
                .frame(width: 35 * scale, height: 32 * scale)
                .foregroundStyle(iconGradient)

            Text("\(stamina)%")
                .font(.system(size: 22 * scale, weight: .heavy))
                .foregroundStyle(numberGradient)
        }
        .padding(.horizontal, 4 * scale)
        .padding(.vertical, 8 * scale)
        .background(
            RoundedRectangle(cornerRadius: 12 * scale).fill(backgroundColor)
        )
        .fixedSize()
    }
}

// MARK: - StaminaBadgeView+Preview.swift
#Preview {
    VStack(spacing: 20) {
        StaminaBadgeView(stamina: 100)
        StaminaBadgeView(stamina: 60)
        StaminaBadgeView(stamina: 0)
    }
    .padding()
}
