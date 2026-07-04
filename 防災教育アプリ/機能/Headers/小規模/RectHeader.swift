//
//  RectHeader.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/19.

import SwiftUI

struct RectHeader: View {
    let title: String
    let color: Color
    
    private let screen = UIScreen.main.bounds

    var body: some View {
        HStack(spacing: screen.width * 0.025) {
            Capsule()
                .fill(
                    LinearGradient(
                        colors: [
                            color.opacity(0.95),
                            color.opacity(0.55)
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: screen.width * 0.018, height: screen.height * 0.048)

            Text(title)
                .font(.system(size: screen.width * 0.065, weight: .bold, design: .rounded))
                .foregroundStyle(Color.primary.opacity(0.95))
                .lineLimit(1)
                .minimumScaleFactor(0.75)

            Spacer(minLength: 0)
        }
        .padding(.horizontal, screen.width * 0.04)
        .frame(width: screen.width * 0.42, height: screen.height * 0.026, alignment: .leading)
    }
}

#Preview {
    RectHeader(title: "Guide", color: .cyan)
        .padding()
}
