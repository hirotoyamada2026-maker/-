//
//  ReusableBackButton.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/10.
//

import SwiftUI

struct ReusableBackButton: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "chevron.left")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
                .frame(width: 34, height: 34)
                .background(
                    Circle()
                        .fill(Color(.systemGray6))
                )
                .overlay(
                    Circle()
                        .stroke(Color.black.opacity(0.06), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }
}
