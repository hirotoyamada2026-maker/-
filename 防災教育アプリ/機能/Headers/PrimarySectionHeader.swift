//
//  PrimarySectionHeader.swift
//  Genkai
//
//  Created by Hiroto Yamada on 2026/02/11.
//

import SwiftUI

struct PrimarySectionHeader<Item: PrimaryScrollDisplayable>: View {
    let item: Item

    var body: some View {
        GeometryReader { geo in
            let h = geo.size.height
            let w = geo.size.width

            ZStack(alignment: .topTrailing) {
                HStack(spacing: 12) {
                    Image(item.systemImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: h * 0.6, height: h * 0.6)
                        .shadow(color: .black.opacity(0.15), radius: 6, x: 0, y: 3)

                    VStack(alignment: .trailing, spacing: 4) {
                        Spacer()
                            .frame(height: h * 0.1)
                        Text(item.name)
                            .font(.system(size: h * 0.18, weight: .bold, design: .serif))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)

                        Text(item.descriptionText)
                            .font(.system(size: h * 0.1, weight: .medium))
                            .foregroundStyle(.white.opacity(0.75))
                            .lineLimit(1)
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

                if item.year != 0 {
                    Text(String(item.year))
                        .font(.system(size: h * 0.14, weight: .heavy, design: .monospaced))
                        .foregroundStyle(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(.ultraThinMaterial)
                        .clipShape(Capsule())
                        .padding(12)
                }
            }
        }
        .frame(height: UIScreen.main.bounds.height * 0.22)
    }
}

struct PrimaryScrollSection<Item: PrimaryScrollDisplayable>: View {
    let items: [Item]
    @State private var currentIndex: Int = 0

    var body: some View {
        VStack(spacing: 8) {
            TabView(selection: $currentIndex) {
                ForEach(items.indices, id: \.self) { index in
                    PrimarySectionHeader(item: items[index])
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
