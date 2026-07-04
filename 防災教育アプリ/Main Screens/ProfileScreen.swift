//
//  ProfileScreen.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/20.
//

import SwiftUI

struct ProfileScreen: View {
    @EnvironmentObject var pointStore: PointStore
    @EnvironmentObject var questProgress: QuestProgressStore

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    private let badgeColors: [Color] = [
        Color(red: 0.78, green: 0.45, blue: 0.92),
        Color(red: 0.56, green: 0.38, blue: 0.92),
        Color(red: 0.96, green: 0.38, blue: 0.72),
        Color(red: 0.32, green: 0.52, blue: 0.96),
    ]

    private let certificateColors: [Color] = [
        Color(red: 0.04, green: 0.32, blue: 0.72),
        Color(red: 0.15, green: 0.06, blue: 0.62),
    ]

    var body: some View {
        ZStack(alignment: .top) {
            Color(.systemGray6)
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Purple header
                headerCard

                // MARK: Scroll content
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 28) {

                        // MY BADGES
                        VStack(alignment: .leading, spacing: 16) {
                            Text("MY BADGES")
                                .font(.system(size: w * 0.058, weight: .black, design: .rounded))
                                .foregroundStyle(Color(red: 0.12, green: 0.10, blue: 0.08))

                            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 14), count: 4), spacing: 14) {
                                ForEach(badgeColors.indices, id: \.self) { i in
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(badgeColors[i])
                                        .aspectRatio(1, contentMode: .fit)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                .stroke(Color.black, lineWidth: 3.5)
                                        )
                                }
                            }
                        }

                        // CERTIFICATES
                        VStack(alignment: .leading, spacing: 16) {
                            Text("CERTIFICATES")
                                .font(.system(size: w * 0.058, weight: .black, design: .rounded))
                                .foregroundStyle(Color(red: 0.12, green: 0.10, blue: 0.08))

                            HStack(spacing: 14) {
                                ForEach(certificateColors.indices, id: \.self) { i in
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .fill(certificateColors[i])
                                        .frame(height: h * 0.20)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                                .stroke(Color.black, lineWidth: 3.5)
                                        )
                                }
                            }
                        }

                        Spacer().frame(height: h * 0.10)
                    }
                    .padding(.horizontal, w * 0.06)
                    .padding(.top, 28)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }

    // MARK: - Header card

    private var headerCard: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(alignment: .top, spacing: 12) {
                VStack(alignment: .leading, spacing: 10) {
                    Text("PROFILE NAME")
                        .font(.system(size: w * 0.072, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.12, green: 0.10, blue: 0.08))
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(.white)
                        )

                    Text("LEVEL \(pointStore.currentLevel): 防災マスター")
                        .font(.system(size: w * 0.044, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.12, green: 0.10, blue: 0.08))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(.white)
                        )
                }

                Spacer()

                Button {
                    // TODO: change avatar
                } label: {
                    Text("CHANGE")
                        .font(.system(size: w * 0.038, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.20, green: 0.18, blue: 0.16))
                        .padding(.horizontal, 18)
                        .padding(.vertical, 14)
                        .background(
                            Capsule()
                                .fill(Color(.systemGray4))
                        )
                }
            }
            .padding(.horizontal, w * 0.06)
            .padding(.top, h * 0.07)

            profileIllustration
                .frame(maxWidth: .infinity)
                .padding(.top, h * 0.015)
        }
        .padding(.bottom, 28)
        .frame(maxWidth: .infinity)
        .background(
            Color(red: 0.58, green: 0.38, blue: 0.92)
        )
        .clipped()
    }

    private var profileIllustration: some View {
        let s = w * 0.62
        let lineWidth = s * 0.045
        let headDiameter = s * 0.40
        
        return ZStack {
            Circle()
                .stroke(Color.black, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .frame(width: headDiameter, height: headDiameter)
                .position(x: s * 0.5, y: s * 0.27)
            
            Path { path in
                path.move(to: CGPoint(x: s * 0.16, y: s * 1.05))
                path.addCurve(
                    to: CGPoint(x: s * 0.5, y: s * 0.48),
                    control1: CGPoint(x: s * 0.16, y: s * 0.74),
                    control2: CGPoint(x: s * 0.25, y: s * 0.48)
                )
                path.addCurve(
                    to: CGPoint(x: s * 0.84, y: s * 1.05),
                    control1: CGPoint(x: s * 0.75, y: s * 0.48),
                    control2: CGPoint(x: s * 0.84, y: s * 0.74)
                )
            }
            .stroke(Color.black, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round))
        }
        .frame(width: s, height: s * 0.85)
        .clipped()
    }
}

// MARK: - Hexagon shape

struct Hexagon: Shape {
    func path(in rect: CGRect) -> Path {
        let w = rect.width
        let h = rect.height
        var path = Path()
        path.move(to: CGPoint(x: w * 0.5, y: 0))
        path.addLine(to: CGPoint(x: w, y: h * 0.25))
        path.addLine(to: CGPoint(x: w, y: h * 0.75))
        path.addLine(to: CGPoint(x: w * 0.5, y: h))
        path.addLine(to: CGPoint(x: 0, y: h * 0.75))
        path.addLine(to: CGPoint(x: 0, y: h * 0.25))
        path.closeSubpath()
        return path
    }
}

#Preview {
    NavigationStack {
        ProfileScreen()
            .environmentObject(PointStore())
            .environmentObject(QuestProgressStore())
    }
}
