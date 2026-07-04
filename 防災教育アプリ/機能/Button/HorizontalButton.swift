//
//  Untitled.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/05/03.
//

import SwiftUI


struct HorizontalButton<Destination: View>: View {
    @State private var screen = UIScreen.main.bounds

    let title: String
    let subtitle: String
    let colors: [Color]
    let systemImage: String?
    let height: CGFloat?
    let destination: Destination

    init(
        title: String,
        subtitle: String,
        colors: [Color] = [.blue, .cyan],
        systemImage: String? = nil,
        height: CGFloat? = nil,
        @ViewBuilder destination: () -> Destination
    ) {
        self.title = title
        self.subtitle = subtitle
        self.colors = colors
        self.systemImage = systemImage
        self.height = height
        self.destination = destination()
    }

    var body: some View {
        NavigationLink {
            destination
        } label: {
            HStack(spacing: 0) {
                ZStack {
                    LinearGradient(
                        colors: [
                            colors.first?.opacity(0.75) ?? .blue,
                            colors.last?.opacity(0.45) ?? .cyan
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )

                    if let systemImage {
                        Image(systemName: systemImage)
                            .font(.system(size: screen.width * 0.11, weight: .black))
                            .foregroundStyle(.white.opacity(0.9))
                    }
                }
                .frame(width: screen.width * 0.34)
                .frame(maxHeight: .infinity)
                .clipped()

                VStack(alignment: .leading, spacing: screen.height * 0.006) {
                    HStack(spacing: 8) {
                        Image(systemName: "square.grid.2x2")
                            .font(.system(size: screen.width * 0.028, weight: .bold))

                        Text("防災教育")
                            .font(.system(size: screen.width * 0.038, weight: .medium))

                        Spacer()

                       
                    }
                    .foregroundStyle(.white)

                    Text(title)
                        .font(.system(size: screen.width * 0.047, weight: .heavy))
                        .foregroundStyle(.white)
                        .lineLimit(2)
                        .minimumScaleFactor(0.78)

                    Text(subtitle)
                        .font(.system(size: screen.width * 0.034, weight: .medium))
                        .foregroundStyle(.white.opacity(0.95))
                        .lineLimit(1)

                }
                .padding(.horizontal, screen.width * 0.035)
                .padding(.vertical, screen.height * 0.012)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(colors.first ?? Color(red: 0.28, green: 0.22, blue: 0.10))
            }
            .frame(width: screen.width * 0.92)
            .frame(height: screen.height * 0.122)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        }
        .buttonStyle(.plain)
    }

}

struct HorizontalButtonItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let colors: [Color]
    let systemImage: String?
    let height: CGFloat?
    let destination: AnyView

    init<Destination: View>(
        title: String,
        subtitle: String,
        colors: [Color] = [.blue, .cyan],
        systemImage: String? = nil,
        height: CGFloat? = nil,
        @ViewBuilder destination: () -> Destination
    ) {
        self.title = title
        self.subtitle = subtitle
        self.colors = colors
        self.systemImage = systemImage
        self.height = height
        self.destination = AnyView(destination())
    }
}

struct HorizontalButtonStack: View {
    let items: [HorizontalButtonItem]
    let spacing: CGFloat
    let horizontalPadding: CGFloat

    init(
        items: [HorizontalButtonItem],
        spacing: CGFloat = 14,
        horizontalPadding: CGFloat = 16
    ) {
        self.items = items
        self.spacing = spacing
        self.horizontalPadding = horizontalPadding
    }

    var body: some View {
        VStack(spacing: spacing) {
            ForEach(items) { item in
                HorizontalButton(
                    title: item.title,
                    subtitle: item.subtitle,
                    colors: item.colors,
                    systemImage: item.systemImage,
                    height: item.height
                ) {
                    item.destination
                }
            }
        }
        .padding(.horizontal, horizontalPadding)
    }
}


// MARK: - Redesigned HorizontalQuizButton

// HorizontalQuizButton の NavigationLink を Button に差し替え

struct HorizontalQuizButton<Item: QuizDisplayable, Destination: View>: View {
    let item: Item
    let index: Int
    let destination: Destination
    var onTap: (() -> Void)? = nil   // ← 追加

    private let screen = UIScreen.main.bounds

    init(item: Item, index: Int, onTap: (() -> Void)? = nil, @ViewBuilder destination: () -> Destination) {
        self.item = item
        self.index = index
        self.onTap = onTap
        self.destination = destination()
    }

    var body: some View {
        Button {
            onTap?()
        } label: {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(item.color.opacity(0.15))
                        .frame(width: 44, height: 44)
                    Image(systemName: item.icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(item.color)
                }
                VStack(alignment: .leading, spacing: 3) {
                    Text(item.name)
                        .font(.system(size: screen.width * 0.04, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Text(item.subtitle)
                        .font(.system(size: screen.width * 0.03, weight: .regular))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(Color(.systemBackground))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Redesigned HorizontalQuizButtonList

struct HorizontalQuizButtonList<T: QuizDisplayable & Hashable, Destination: View>: View {
    let items: [T]
    let destination: (T) -> Destination
    var onTap: ((T) -> Void)? = nil   // ← 追加

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element) { index, item in
                HorizontalQuizButton(item: item, index: index + 1, onTap: {
                    onTap?(item)
                }) {
                    destination(item)
                }
                if index < items.count - 1 {
                    Divider().padding(.leading, 70)
                }
            }
        }
    }
}

struct CategoryQuizCard<T: QuizDisplayable & Hashable>: View {
    let category: QuizCategory
    let items: [T]
    let onTap: (T) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 8) {
                Image(systemName: category.icon)
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(category.color)
                Text(category.label)
                    .font(.system(size: screen.width * 0.038, weight: .heavy, design: .rounded))
                    .foregroundStyle(.primary)
                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(category.color.opacity(0.06))

            Divider()

            VStack(spacing: 0) {
                ForEach(Array(items.enumerated()), id: \.element) { index, item in
                    Button { onTap(item) } label: {
                        HStack(spacing: 12) {
                            ZStack {
                                Circle()
                                    .fill(item.color.opacity(0.15))
                                    .frame(width: 44, height: 44)
                                Image(systemName: item.icon)
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundStyle(item.color)
                            }
                            VStack(alignment: .leading, spacing: 3) {
                                Text(item.name)
                                    .font(.system(size: screen.width * 0.04, weight: .bold, design: .rounded))
                                    .foregroundStyle(.primary)
                                    .lineLimit(1)
                                Text(item.subtitle)
                                    .font(.system(size: screen.width * 0.03, weight: .regular))
                                    .foregroundStyle(.secondary)
                                    .lineLimit(1)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            Image(systemName: "chevron.right")
                                .font(.system(size: 12, weight: .semibold))
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 12)
                        .background(Color(.systemBackground))
                    }
                    .buttonStyle(.plain)

                    if index < items.count - 1 {
                        Divider().padding(.leading, 70)
                    }
                }
            }
        }
        .background(RoundedRectangle(cornerRadius: 16, style: .continuous).fill(Color(.systemBackground)))
        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(Color.gray.opacity(0.13), lineWidth: 0.5))
        .shadow(color: .black.opacity(0.04), radius: 5, x: 0, y: 2)
        .padding(.horizontal, screen.width * 0.04)
    }

    private let screen = UIScreen.main.bounds
}

// MARK: - Category Filter Tabs

struct CategoryFilterTabs: View {
    @Binding var selected: QuizCategory
    private let screen = UIScreen.main.bounds

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: screen.width * 0.03) {
                ForEach(QuizCategory.allCases) { cat in
                    Button {
                        withAnimation(.easeInOut) {
                            selected = cat
                        }
                    } label: {
                        Text(cat.name)
                            .font(.system(size: screen.width * 0.04, weight: .semibold))
                            .foregroundStyle(selected == cat ? .primary : .secondary)
                            .lineLimit(1)
                            .padding(.horizontal, screen.width * 0.04)
                            .frame(height: screen.height * 0.05)
                            .background(
                                RoundedRectangle(cornerRadius: screen.width * 0.025)
                                    .fill(selected == cat ? Color(.systemBackground) : Color(.systemBackground))
                                    .shadow(
                                        color: selected == cat ? .black.opacity(0.1) : .black.opacity(0.07),
                                        radius: selected == cat ? 6 : 4,
                                        y: 2
                                    )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: screen.width * 0.025)
                                    .stroke(
                                        selected == cat ? cat.color.opacity(0.6) : Color.clear,
                                        lineWidth: 1.5
                                    )
                            )
                    }
                    .buttonStyle(.plain)
                }

            }
            .padding(.horizontal, screen.width * 0.04)
            .padding(.vertical, screen.width * 0.01)
        }
        .mask(
            HStack(spacing: 0) {
                Rectangle().fill(.black)
                LinearGradient(
                    colors: [.black, .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .frame(width: screen.width * 0.15)
            }
        )
    }
}
