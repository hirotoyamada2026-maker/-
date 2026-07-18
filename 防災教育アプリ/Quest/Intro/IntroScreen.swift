//
//  IntroScreen.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/15.
//

import SwiftUI

struct IntroDescriptionContent: View {
    let illustrationName: String
    let badgeIcon: String
    let badgeTitle: String
    let content: String

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(illustrationName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .frame(height: 270 * scale)
                .background(Color(.systemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12 * scale))
                .padding(.horizontal, 20 * scale)
                .padding(.top, 54 * scale)

            HStack(spacing: 10 * scale) {
                Image(badgeIcon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50 * scale, height: 50 * scale)
                    .frame(width: 56 * scale, height: 56 * scale)
                    .background(AppColor.Red.vivid.opacity(0.7))
                    .clipShape(Circle())

                Text(badgeTitle)
                    .font(.system(size: 28 * scale, weight: .bold))

                Spacer()
            }
            .padding(.horizontal, 8 * scale)
            .padding(.vertical, 6 * scale)
            .background(AppColor.Orange.pastel)
            .clipShape(RoundedRectangle(cornerRadius: 12 * scale))
            .padding(.horizontal, 20 * scale)
            .padding(.top, 20 * scale)

            Spacer()
                .frame(height: 8 * scale)
            
            Text(content)
                .font(.system(size: 20 * scale))
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 24 * scale)
                .padding(.top, 14 * scale)
        }
    }
}
// MARK: - データモデル
struct HistoricalEvent: Identifiable {
    let id = UUID()
    let year: String
    let title: String
    let content: String
}

struct PastEventsRegionGroup: Identifiable {
    let id = UUID()
    let iconName: String   // "japan" or "earth"
    let regionTitle: String
    let accentColor: Color
    let events: [HistoricalEvent]
}

// MARK: - コンテンツView
struct IntroPastEventsContent: View {
    let groups: [PastEventsRegionGroup]

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(alignment: .leading, spacing: 48 * scale) {
            ForEach(groups) { group in
                VStack(alignment: .leading, spacing: 16 * scale) {
                    regionHeader(group)

                    VStack(alignment: .leading, spacing: 20 * scale) {
                        ForEach(group.events) { event in
                            eventRow(event, tint: group.accentColor)
                        }
                    }
                }
            }
        }
        .padding(.horizontal, 20 * scale)
        .padding(.top, 36 * scale)
    }

    private func regionHeader(_ group: PastEventsRegionGroup) -> some View {
        HStack(spacing: 10 * scale) {
            Image(group.iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 42 * scale, height: 42 * scale)
                .padding(1 * scale)
                .background(Color.white.opacity(0.7))
                .clipShape(Circle())

            Text(group.regionTitle)
                .font(.system(size: 25 * scale, weight: .bold))

            Spacer()
        }
        .padding(.horizontal, 8 * scale)
        .padding(.vertical, 6 * scale)
        .background(group.accentColor.opacity(0.15))
        .clipShape(RoundedRectangle(cornerRadius: 24 * scale))
    }

    private func eventRow(_ event: HistoricalEvent, tint: Color) -> some View {
        VStack(alignment: .leading, spacing: 8 * scale) {
            HStack(spacing: 8 * scale) {
                Text(event.year)
                    .font(.system(size: 18 * scale, weight: .bold))
                Text(event.title)
                    .font(.system(size: 18 * scale, weight: .bold))
            }
            .padding(.horizontal, 12 * scale)
            .padding(.vertical, 6 * scale)
            .background(tint.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 14 * scale))

            Text(event.content)
                .font(.system(size: 17 * scale))
                .foregroundColor(.primary)
                .padding(.horizontal, 18 * scale)
        }
    }
}
// MARK: - データ構造
struct IntroPriorityContent {
    let badgeTitle: String        // 例:「身の安全を最優先」
    let illustrationName: String  // 例:「family_shield」
    let content: String
}

// MARK: - コンテンツView
struct IntroPriorityContentView: View {
    let data: IntroPriorityContent

    /// バッジのアイコンは全スライド共通で固定
    private let badgeIconName = "important"

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(spacing: 10 * scale) {
            Spacer()
                .frame(height: 10 * scale)
            
            // バッジ(アイコン固定 + タイトル)
            HStack(spacing: 10 * scale) {
                Image(badgeIconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 54 * scale, height: 54 * scale)
                    .padding(3 * scale)
                    .background(AppColor.Yellow.pastel)
                    .clipShape(Circle())

                Text(data.badgeTitle)
                    .font(.system(size: 30 * scale, weight: .bold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Spacer()
            }
            .padding(.horizontal, 10 * scale)
            .padding(.vertical, 5 * scale)
            .background(AppColor.Orange.pastel)
            .clipShape(RoundedRectangle(cornerRadius: 12 * scale))
            .padding(.horizontal, 20 * scale)
            .padding(.top, 20 * scale)

            // イラスト
            Image(data.illustrationName)
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .frame(height: 250 * scale)
                .padding(.top, 24 * scale)

            // 本文(枠線付きボックス)
            Text(data.content)
                .font(.system(size: 22 * scale))
                .foregroundColor(.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16 * scale)
                .padding(.horizontal, 20 * scale)
                .padding(.top, 24 * scale)

        }
    }
}

struct IntroFinishView: View {
    let illustrationName: String
    let onFinish: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            Image(illustrationName)
                .resizable()
                .scaledToFill()
                .frame(width: 280 * scale, height: 280 * scale)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color(red: 0.95, green: 0.45, blue: 0.4), lineWidth: 6 * scale)
                )

            VStack(spacing: 4 * scale) {
                Text("INTRO")
                Text("COMPLETE")
            }
            .font(.system(size: 54 * scale, weight: .heavy))
            .foregroundColor(Color(red: 0.95, green: 0.75, blue: 0.35))
            .padding(.top, 32 * scale)

            Spacer()

            Button(action: onFinish) {
                Text("ホーム画面へ")
                    .font(.system(size: 25 * scale, weight: .bold))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 64 * scale)
                    .background(AppColor.Blue.bright)
                    .clipShape(RoundedRectangle(cornerRadius: 16 * scale))
            }
            .padding(.horizontal, 20 * scale)
            .padding(.bottom, 24 * scale)
        }
    }
}

#Preview("Intro Finish") {
    IntroFinishView(
        illustrationName: "earthquake",
        onFinish: { print("ホーム画面へ遷移") }
    )
}
