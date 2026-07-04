//
//  Untitled.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/25.
//

import SwiftUI

// MARK: - Stamina Store


class StaminaStore: ObservableObject {
    @Published var hearts: Int = 5
    @Published var refillProgress: Double = 0.0  // 0.0 → 1.0 within current 30-min cycle

    private let maxHearts = 5
    private let refillSeconds: TimeInterval = 30 * 60  // 30 minutes
    private let saveKey = "staminaDataV2"
    private var timer: Timer?

    init() {
        load()
        startTimer()
    }

    var isFull: Bool { hearts >= maxHearts }
    var canPlay: Bool { hearts > 0 }

    // MARK: - Use

    func useHeart() {
        guard canPlay else { return }
        hearts -= 1
        if hearts < maxHearts && refillProgress == 0 {
            // start a fresh cycle if not already counting
        }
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
        guard hearts < maxHearts else {
            refillProgress = 0
            return
        }
        refillProgress += 1.0 / refillSeconds
        if refillProgress >= 1.0 {
            hearts = min(maxHearts, hearts + 1)
            refillProgress = hearts < maxHearts ? 0.0 : 0.0
            save()
        }
    }

    // MARK: - Persist

    private func save() {
        let data: [String: Any] = [
            "hearts": hearts,
            "refillProgress": refillProgress,
            "savedAt": Date().timeIntervalSince1970
        ]
        UserDefaults.standard.set(data, forKey: saveKey)
    }

    private func load() {
        guard let data = UserDefaults.standard.dictionary(forKey: saveKey),
              let savedHearts = data["hearts"] as? Int,
              let savedProgress = data["refillProgress"] as? Double,
              let savedAt = data["savedAt"] as? Double else {
            hearts = maxHearts; refillProgress = 0; return
        }

        let elapsed = Date().timeIntervalSince1970 - savedAt
        var h = savedHearts
        var p = savedProgress + elapsed / refillSeconds

        while p >= 1.0 && h < maxHearts {
            p -= 1.0
            h += 1
        }

        hearts = min(maxHearts, h)
        refillProgress = h >= maxHearts ? 0.0 : min(p, 0.9999)
    }

    deinit { timer?.invalidate() }
}

// MARK: - Heart Row View

struct HeartsView: View {
    @ObservedObject var staminaStore: StaminaStore

    private let heartColor   = Color(red: 0.93, green: 0.22, blue: 0.32)
    private let goldColor    = Color(red: 0.97, green: 0.78, blue: 0.15)
    private let size: CGFloat = 36

    var body: some View {
        HStack(spacing: 10) {
            ForEach(0..<5, id: \.self) { index in
                heartCell(index: index)
            }
        }
    }

    @ViewBuilder
    private func heartCell(index: Int) -> some View {
        let filled   = index < staminaStore.hearts
        let isNext   = index == staminaStore.hearts   // the next heart to refill
        let isFull   = staminaStore.hearts >= 5
        let ringColor: Color = isFull ? goldColor : heartColor

        ZStack {
            // Ring background track
            Circle()
                .stroke(ringColor.opacity(0.18), lineWidth: 3)
                .frame(width: size, height: size)

            // Animated progress ring (only on the next-to-fill slot)
            if isNext && !isFull {
                Circle()
                    .trim(from: 0, to: staminaStore.refillProgress)
                    .stroke(heartColor, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: size, height: size)
                    .animation(.linear(duration: 1), value: staminaStore.refillProgress)
            }

            // Full ring when heart is filled (gold when all 5)
            if filled {
                Circle()
                    .stroke(ringColor, lineWidth: 3)
                    .frame(width: size, height: size)
            }

            // Heart icon
            Image(systemName: filled ? "heart.fill" : "heart")
                .font(.system(size: size * 0.44, weight: .black))
                .foregroundStyle(filled ? heartColor : heartColor.opacity(0.25))
        }
    }
}
