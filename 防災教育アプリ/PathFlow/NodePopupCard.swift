//
//  NodePopupCard.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/17.
//

import SwiftUI

// MARK: - NodeCenterPreferenceKey.swift
struct NodeCenterPreferenceKey: PreferenceKey {
    static var defaultValue: [String: Anchor<CGPoint>] = [:]

    static func reduce(value: inout [String: Anchor<CGPoint>], nextValue: () -> [String: Anchor<CGPoint>]) {
        value.merge(nextValue(), uniquingKeysWith: { _, new in new })
    }
}

struct TriangleArrow: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

// MARK: - NodeQuestCard.swift
struct NodeQuestCard: View {
    let sectionTitle: String
    let arrowXOffset: CGFloat
    let accentColor: Color
    let onStart: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    private let cardWidth: CGFloat = 330
    private let arrowWidth: CGFloat = 28
    private let arrowHeight: CGFloat = 16

    var body: some View {
        VStack(spacing: 0) {
            TriangleArrow()
                .fill(accentColor)
                .frame(width: arrowWidth * scale, height: arrowHeight * scale)
                .offset(x: clampedArrowOffset)

            VStack(spacing: 12 * scale) {
                Text(sectionTitle)
                    .font(.system(size: 23 * scale, weight: .heavy))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)

                Button(action: onStart) {
                    Text("スタート")
                        .font(.system(size: 20 * scale, weight: .bold))
                        .foregroundColor(accentColor)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12 * scale)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12 * scale, style: .continuous))
                }
            }
            .padding(16 * scale)
            .frame(width: cardWidth * scale)
            .background(accentColor)
            .clipShape(RoundedRectangle(cornerRadius: 12 * scale, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 20 * scale, style: .continuous)
                    .stroke(accentColor.opacity(0.6), lineWidth: 3 * scale)
            )
        }
    }

    private var clampedArrowOffset: CGFloat {
        let maxOffset = (cardWidth * scale) / 2 - (arrowWidth * scale)
        return min(max(arrowXOffset, -maxOffset), maxOffset)
    }
}
