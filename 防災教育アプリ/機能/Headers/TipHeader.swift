//
//  TipHeader.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/30.
//

import SwiftUI

struct TipHeader<Item: DisasterDisplayable>: View {
    let item: Item

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height

            ZStack(alignment: .topTrailing) {
                HStack(spacing: 12) {
                    Image(systemName: item.systemImage)
                        .resizable()
                        .scaledToFit()
                        .fontWeight(.light)
                        .foregroundStyle(.white.opacity(0.9))
                        .frame(width: h * 0.5, height: h * 0.5)

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text(item.name)
                            .font(.system(size: h * 0.18, weight: .bold, design: .serif))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)

                        Text(item.basicDescription)
                            .font(.system(size: h * 0.09, weight: .medium))
                            .foregroundStyle(.white.opacity(0.75))
                            .lineLimit(2)
                            .minimumScaleFactor(0.6)
                            .multilineTextAlignment(.trailing)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .frame(height: h)
                .background(
                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    item.color.opacity(0.9),
                                    item.color.opacity(0.7)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                )

                // warning sign badge
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: h * 0.09, weight: .semibold))
                    Text(item.warningSign)
                        .font(.system(size: h * 0.09, weight: .semibold, design: .monospaced))
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 5)
                .background(.ultraThinMaterial)
                .clipShape(Capsule())
                .padding(12)
            }
        }
        .frame(height: UIScreen.main.bounds.height * 0.22)
    }
}

struct TipScrollSection<Item: DisasterDisplayable>: View {
    let items: [Item]
    @State private var currentIndex: Int = 0

    var body: some View {
        VStack(spacing: 8) {
            TabView(selection: $currentIndex) {
                ForEach(items.indices, id: \.self) { index in
                    TipHeader(item: items[index])
                        .padding(.horizontal, 16)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .frame(height: UIScreen.main.bounds.height * 0.22)

            HStack(spacing: 6) {
                ForEach(items.indices, id: \.self) { index in
                    Capsule()
                        .fill(index == currentIndex ? Color.primary : Color.secondary.opacity(0.4))
                        .frame(width: index == currentIndex ? 20 : 6, height: 6)
                        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: currentIndex)
                }
            }
        }
    }
}
