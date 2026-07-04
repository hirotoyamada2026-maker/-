//
//  CardHeader.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/04/24.

import SwiftUI

struct CardHeader: View {
    let title: String
    let subtitle: String
    let colors: [Color]
    let systemImage: String?
    let height: CGFloat?
    let width: CGFloat?
    let systemImageFrame: CGSize

    init(
        title: String,
        subtitle: String,
        colors: [Color] = [Color.blue, Color.cyan],
        systemImage: String? = nil,
        height: CGFloat? = nil,
        width: CGFloat? = nil,
        systemImageFrame: CGSize = CGSize(width: 54, height: 54)
    ) {
        self.title = title
        self.subtitle = subtitle
        self.colors = colors
        self.systemImage = systemImage
        self.height = height
        self.width = width
        self.systemImageFrame = systemImageFrame
    }

    var body: some View {
        HStack(spacing: 14) {
            if let systemImage {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(.white.opacity(0.16))
                        .frame(width: systemImageFrame.width, height: systemImageFrame.height)

                    Image(systemName: systemImage)
                        .font(.system(size: min(systemImageFrame.width, systemImageFrame.height) * 0.45, weight: .bold))
                        .foregroundStyle(.white)
                }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text(title)
                    .font(.system(size: 30, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.8)

                Text(subtitle)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(3)
                    .minimumScaleFactor(0.85)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .frame(width: width, height: height, alignment: .leading)
        .background(
            LinearGradient(
                colors: colors,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: colors.first?.opacity(0.18) ?? .blue.opacity(0.18), radius: 12, y: 6)
    }
}
#Preview{
    CardHeader(
        title: "防災TIP",
        subtitle: "重要な行動をカード形式で素早く確認",
        colors: [.blue, .cyan],
        systemImage: "lightbulb.fill",
        height: 140,
        systemImageFrame: CGSize(width: 70, height: 70)
    )
}
