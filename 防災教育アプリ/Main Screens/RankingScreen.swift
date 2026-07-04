//
//  RankingScreen.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/20.
//

import SwiftUI

struct RankingScreen: View {
    @EnvironmentObject var pointStore: PointStore

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    // Sample data — replace with real leaderboard data source
    private let topThree: [RankingEntry] = [
        RankingEntry(rank: 1, name: "防災マスター", points: 4820),
        RankingEntry(rank: 2, name: "ぼうさい太郎", points: 4510),
        RankingEntry(rank: 3, name: "そなえ花子", points: 4280),
    ]

    private let nearbyRanks: [RankingEntry] = [
        RankingEntry(rank: 20, name: "あんしん次郎", points: 1120),
        RankingEntry(rank: 21, name: "あなた", points: 1080, isCurrentUser: true),
        RankingEntry(rank: 22, name: "みまもり美咲", points: 1040),
    ]

    var body: some View {
        ZStack(alignment: .top) {

            // MARK: Background — purple split
            VStack(spacing: 0) {
                Color(red: 0.78, green: 0.45, blue: 0.92)
                    .frame(height: h * 0.30)
                Color(red: 0.58, green: 0.38, blue: 0.92)
            }
            .ignoresSafeArea()

            // MARK: Bird illustration
            HStack {
                Image("normal")
                    .resizable()
                    .scaledToFit()
                    .frame(width: w * 1, height: h * 0.38)
                    .offset(x: -w * 0.24, y: 0)
                Spacer()
            }

            // MARK: Title
            HStack {
                Spacer()
                Text("ランキング")
                    .font(.system(size: w * 0.093, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.trailing, w * 0.07)
                    .padding(.top, h * 0.1)
            }

            // MARK: Ranking card
            VStack(spacing: 0) {
                Spacer().frame(height: h * 0.235)

                VStack(spacing: 0) {
                    VStack(spacing: 14) {
                        ForEach(topThree) { entry in
                            rankingRow(entry)
                        }

                        // Divider gap indicator
                        HStack {
                            ForEach(0..<3) { _ in
                                Circle()
                                    .fill(Color(.systemGray4))
                                    .frame(width: 5, height: 5)
                            }
                        }
                        .padding(.vertical, 4)

                        ForEach(nearbyRanks) { entry in
                            rankingRow(entry)
                        }
                    }
                    .padding(.horizontal, w * 0.05)
                    .padding(.top, 22)
                    .padding(.bottom, h * 0.05)
                }
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: 26, style: .continuous)
                        .fill(.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 26, style: .continuous)
                                .stroke(Color(red: 0.58, green: 0.38, blue: 0.92), lineWidth: 2.5)
                        )
                )
                .padding(.horizontal, w * 0.05)
                .padding(.bottom, h * 0.02)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }

    // MARK: - Ranking row

    @ViewBuilder
    private func rankingRow(_ entry: RankingEntry) -> some View {
        HStack(spacing: 14) {

            // Rank badge
            Group {
                if entry.rank <= 3 {
                    Text("\(entry.rank)")
                        .font(.system(size: w * 0.052, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(width: 56, height: 56)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(rankColor(entry.rank))
                        )
                } else {
                    Text("\(entry.rank)")
                        .font(.system(size: w * 0.046, weight: .black, design: .rounded))
                        .foregroundStyle(entry.isCurrentUser
                                          ? Color(red: 0.45, green: 0.20, blue: 0.70)
                                          : Color(red: 0.30, green: 0.28, blue: 0.26))
                        .frame(width: 56, height: 56)
                        .background(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(entry.isCurrentUser
                                      ? Color(red: 0.78, green: 0.62, blue: 0.92)
                                      : .white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                                        .stroke(Color(.systemGray3), lineWidth: 1.5)
                                )
                        )
                }
            }

            // Icon circle
            ZStack {
                Circle()
                    .fill(Color(.systemGray5))
                    .frame(width: 50, height: 50)
                Image(systemName: "person.fill")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(Color(.systemGray2))
            }

            // Profile name
            Text(entry.name)
                .font(.system(size: w * 0.044, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.16, green: 0.14, blue: 0.12))
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Spacer()

            // Points pill
            Text("\(entry.points)pt")
                .font(.system(size: w * 0.032, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.40, green: 0.38, blue: 0.36))
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(Color(.systemGray5))
                )
        }
        .padding(.vertical, entry.isCurrentUser ? 6 : 0)
        .background(
            entry.isCurrentUser
                ? RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .fill(Color(red: 0.58, green: 0.38, blue: 0.92).opacity(0.08))
                : nil
        )
    }

    private func rankColor(_ rank: Int) -> Color {
        switch rank {
        case 1: return Color(red: 0.98, green: 0.78, blue: 0.10)
        case 2: return Color(.systemGray3)
        case 3: return Color(red: 0.72, green: 0.45, blue: 0.10)
        default: return Color(.systemGray4)
        }
    }
}

// MARK: - Ranking Entry Model

struct RankingEntry: Identifiable {
    let id = UUID()
    let rank: Int
    let name: String
    let points: Int
    var isCurrentUser: Bool = false
}

#Preview {
    NavigationStack {
        RankingScreen()
            .environmentObject(PointStore())
    }
}
