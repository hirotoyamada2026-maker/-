//
//  StepHeader.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/16.
//

import SwiftUI

struct StepHeader: View {
    let step: Int
    let title: String
    let color: Color
    private let screen = UIScreen.main.bounds

    var body: some View {
        HStack(spacing: screen.width * 0.025) {
            Text("STEP \(step)")
                .font(.system(size: screen.width * 0.042, weight: .bold, design: .rounded))
                .padding(.horizontal, screen.width * 0.03)
                .padding(.vertical, screen.height * 0.008)
                .background(color.opacity(0.18))
                .foregroundStyle(color)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            Text(title)
                .font(.system(size: screen.width * 0.05, weight: .semibold, design: .rounded))
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.75)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, screen.width * 0.04)
        .padding(.vertical, screen.height * 0.018)
        .frame(width: screen.width * 0.92, height: screen.height * 0.074)
        .background(
            TagNotchShape(notch: 14, curve: 6)
                .fill(color.opacity(0.2))
                .shadow(color: .black.opacity(0.08), radius: 6, y: 2)
        )
        .overlay(
            TagNotchShape(notch: 14, curve: 6)
                .stroke(Color.gray.opacity(0.15), lineWidth: 1)
        )
    }
}

struct TagNotchShape: Shape {
    var notch: CGFloat = 14
    var curve: CGFloat = 6

    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.minX + notch, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        p.addLine(to: CGPoint(x: rect.minX + notch, y: rect.maxY))
        p.addQuadCurve(to: CGPoint(x: rect.minX, y: rect.midY),
                       control: CGPoint(x: rect.minX + notch - curve, y: rect.maxY))
        p.addQuadCurve(to: CGPoint(x: rect.minX + notch, y: rect.minY),
                       control: CGPoint(x: rect.minX + notch - curve, y: rect.minY))
        p.closeSubpath()
        return p
    }
}
