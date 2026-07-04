//
//  ribbonSection.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/04.
//
import SwiftUI


struct SectionRibbon: View {
    @State private var screen = UIScreen.main.bounds
    let title: String
    let systemImage: String
    var onShowAll: (() -> Void)? = nil

    var body: some View {
        HStack {
            Spacer()
                .frame(width: screen.width * 0.02)
            
            Text(title)
                .font(.system(size: screen.width * 0.069, weight: .bold))
                .foregroundStyle(.primary)

            Spacer(minLength: 0)
        }
    }
}
