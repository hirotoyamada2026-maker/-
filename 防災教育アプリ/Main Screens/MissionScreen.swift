//
//  DailyMission.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/18.
//

import SwiftUI

struct DailyMissionView: View {
    @EnvironmentObject var questProgress: QuestProgressStore
    @EnvironmentObject var pointStore: PointStore
    @Environment(\.dismiss) var dismiss

    @State private var dailyMissions: [MissionItem] = makeTodaysMissions()
    @State private var specialMissions: [MissionItem] = makeSpecialMissions()
    @State private var rewardedMissionIDs: Set<UUID> = []

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    private var monthName: String {
        let fmt = DateFormatter()
        fmt.dateFormat = "MMMM"
        fmt.locale = Locale(identifier: "en_US")
        return fmt.string(from: Date()).uppercased()
    }

    private var dailyProgress: Double {
        dailyMissions.isEmpty ? 0 : Double(dailyMissions.filter { $0.isCompleted }.count) / Double(dailyMissions.count)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 0) {

                headerBanner

                VStack(alignment: .leading, spacing: 24) {

                    MissionCardView(
                        title: "デイリーミッション",
                        missions: dailyMissions
                    ) { completed in
                        awardXPIfNeeded(for: completed, source: .dailyMission)
                    }
                    .padding(.top, 26)

                    specialMissionDivider

                    MissionCardView(
                        title: "スペシャルミッション",
                        missions: specialMissions,
                        isHighlighted: true
                    ) { completed in
                        awardXPIfNeeded(for: completed, source: .specialMission)
                    }
                    .padding(.bottom, 40)
                }
                .padding(.horizontal, w * 0.05)
            }
        }
        .background(Color(.systemBackground).ignoresSafeArea())
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .xpToast(store: pointStore)
    }

    private func awardXPIfNeeded(for item: MissionItem, source: XPSource) {
        guard item.isCompleted, !rewardedMissionIDs.contains(item.id) else { return }
        rewardedMissionIDs.insert(item.id)
        pointStore.award(source)
    }
    // MARK: - Header banner

    private var headerBanner: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.60, green: 0.40, blue: 0.94),
                    Color(red: 0.48, green: 0.30, blue: 0.86)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            HStack(alignment: .top, spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color(red: 0.98, green: 0.78, blue: 0.20))
                        .frame(width: w * 0.22, height: w * 0.22)
                    // TODO: swap for your mascot illustration asset
                    Image(systemName: "bird.fill")
                        .font(.system(size: w * 0.12, weight: .black))
                        .foregroundStyle(.white)
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("\(monthName) CHALLENGE")
                        .font(.system(size: w * 0.054, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .padding(.top, 6)

                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(dailyMissions.count)個のミッションに挑戦中")
                            .font(.system(size: w * 0.034, weight: .bold, design: .rounded))
                            .foregroundStyle(Color(red: 0.18, green: 0.15, blue: 0.10))

                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule()
                                    .fill(Color(.systemGray5))
                                Capsule()
                                    .fill(Color(red: 0.98, green: 0.55, blue: 0.22))
                                    .frame(width: geo.size.width * dailyProgress)
                            }
                        }
                        .frame(height: 10)
                    }
                    .padding(14)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(.white)
                    )
                }
            }
            .padding(.horizontal, w * 0.06)
            .padding(.top, h * 0.07)
            .padding(.bottom, 24)
        }
        .ignoresSafeArea(edges: .top)
    }

    // MARK: - Special mission divider

    private var specialMissionDivider: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(Color(.systemGray3))
                .frame(width: 7, height: 7)
            Rectangle()
                .fill(Color(.systemGray4))
                .frame(height: 2)
            Circle()
                .fill(Color(.systemGray3))
                .frame(width: 7, height: 7)
        }
    }
}

struct MissionCardView: View {
    let title: String
    let missions: [MissionItem]
    var isHighlighted: Bool = false
    var onMissionCompleted: (MissionItem) -> Void = { _ in }

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.system(size: w * 0.050, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.18, green: 0.15, blue: 0.10))

            VStack(spacing: 14) {
                ForEach(missions) { item in
                    MissionRowView(item: item) {
                        onMissionCompleted(item)
                    }
                }
            }
            .padding(isHighlighted ? 14 : 0)
            .overlay(
                Group {
                    if isHighlighted {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .stroke(Color(red: 0.55, green: 0.35, blue: 0.92), lineWidth: 2)
                    }
                }
            )
        }
    }
}

struct MissionRowView: View {
    let item: MissionItem
    var onComplete: () -> Void = {}

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }

    var body: some View {
        HStack(spacing: 14) {

            ZStack {
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(item.isCompleted
                          ? Color(red: 0.22, green: 0.72, blue: 0.40)
                          : Color(red: 0.58, green: 0.38, blue: 0.92))
                    .frame(width: w * 0.155, height: w * 0.155)
                Image(systemName: item.isCompleted ? "checkmark" : item.icon)
                    .font(.system(size: w * 0.07, weight: .black))
                    .foregroundStyle(.white)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text(item.name)
                    .font(.system(size: w * 0.038, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color(red: 0.15, green: 0.13, blue: 0.10))
                    .lineLimit(2)
                    .fixedSize(horizontal: false, vertical: true)

                ZStack {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            Capsule()
                                .fill(Color(red: 0.93, green: 0.91, blue: 0.88))
                            Capsule()
                                .fill(item.isCompleted
                                      ? Color(red: 0.22, green: 0.72, blue: 0.40)
                                      : Color(red: 0.98, green: 0.69, blue: 0.18))
                                .frame(width: max(geo.size.width * progress, geo.size.height))
                        }
                    }
                    Text("\(item.current) / \(item.total)")
                        .font(.system(size: w * 0.032, weight: .black, design: .rounded))
                        .foregroundStyle(item.isCompleted ? .white : Color(red: 0.55, green: 0.36, blue: 0.05))
                }
                .frame(height: 30)
            }

            Spacer(minLength: 8)

            // TODO: wire up hint behavior
            Button {
            } label: {
                Text("Hint")
                    .font(.system(size: w * 0.032, weight: .bold, design: .rounded))
                    .foregroundStyle(Color(red: 0.40, green: 0.38, blue: 0.35))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(Color(.systemGray6))
                    )
            }
            .buttonStyle(.plain)
        }
        .onChange(of: item.current) { _ in
            if item.isCompleted {
                onComplete()
            }
        }
    }

    private var progress: Double {
        item.total > 0 ? min(Double(item.current) / Double(item.total), 1.0) : 0
    }
}

#Preview {
    NavigationStack {
        DailyMissionView()
            .environmentObject(QuestProgressStore())
            .environmentObject(PointStore())
    }
}
