//
//  GuideHeader.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/30.
//

import SwiftUI


// MARK: - Subsection Header (uses DescriptionSection)
struct GuideSubsectionHeader: View {
    let item: DescriptionSection
    let color: Color
    private let screen = UIScreen.main.bounds

    var body: some View {
        HStack(spacing: 0) {

            if let icon = item.icon {
                ZStack {
                    LinearGradient(
                        colors: [
                            color.opacity(0.85),
                            color.opacity(0.5)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    Image(systemName: icon)
                        .font(.system(size: screen.width * 0.11, weight: .black))
                        .foregroundStyle(.white.opacity(0.9))
                }
                .frame(width: screen.width * 0.28)
                .frame(height: screen.height * 0.10)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.system(size: screen.width * 0.052, weight: .heavy))
                    .foregroundStyle(.white)
                    .lineLimit(2)
                    .minimumScaleFactor(0.6)
            }
            .padding(.horizontal, screen.width * 0.04)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: screen.height * 0.10)
            .background(
                LinearGradient(
                    colors: [
                        color.opacity(item.icon != nil ? 0.75 : 0.85),
                        color.opacity(item.icon != nil ? 0.75 : 0.65)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
        }
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .padding(.horizontal, 16)
        .padding(.bottom, 8)
    }
}
