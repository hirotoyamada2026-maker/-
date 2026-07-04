//
//  Banner.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/03.
//

import SwiftUI

struct SectionHeader: View {
    private let screen = UIScreen.main.bounds
    let title: String
    let color: Color
    
    var body: some View {
        ZStack {
            // Scroll banner shape
            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(Color(color.opacity(0.18)))
                .overlay(
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .stroke(Color.primary.opacity(0.15), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.06), radius: 4, x: 0, y: 2)

            // Left curl
            VStack(spacing: 0) {
                curlTab
                Spacer()
                curlTab
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.leading, -2)

            // Right curl
            VStack(spacing: 0) {
                curlTab
                Spacer()
                curlTab
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
            .padding(.trailing, -2)

            Text(title)
                .font(.system(size: screen.width * 0.048, weight: .heavy, design: .rounded))
                .foregroundStyle(.primary)
        }
        .frame(height: screen.height * 0.062)
    }

    private var curlTab: some View {
        RoundedRectangle(cornerRadius: 3, style: .continuous)
            .fill(Color(.systemBackground))
            .frame(width: 10, height: 10)
            .overlay(
                RoundedRectangle(cornerRadius: 3, style: .continuous)
                    .stroke(Color.primary.opacity(0.15), lineWidth: 1)
            )
    }
}
