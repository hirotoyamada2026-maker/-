//
//  QuestScreen.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/16.
//

import SwiftUI

// MARK: - Section Identity

struct QuestSectionIdentity: Identifiable {
    let id: String
    let name: String
    let englishName: String
    let icon: String
    let color: Color
    let darkColor: Color
    let backgroundAccentColor: Color
    let category: SectionCategory

    enum SectionCategory {
        case naturalDisaster
        case bousaiKnowledge
    }
}

extension QuestSectionIdentity {
    static let all: [QuestSectionIdentity] = [
        // Natural Disaster
        QuestSectionIdentity(
            id: "earthquake",
            name: "地震",
            englishName: "Earthquake",
            icon: "waveform.path",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            darkColor: Color(red: 0.75, green: 0.35, blue: 0.05),
            backgroundAccentColor: Color(red: 1.0, green: 0.88, blue: 0.72),
            category: .naturalDisaster
        ),
        QuestSectionIdentity(
            id: "fire",
            name: "火災",
            englishName: "Fire",
            icon: "flame.fill",
            color: Color(red: 0.95, green: 0.25, blue: 0.28),
            darkColor: Color(red: 0.72, green: 0.10, blue: 0.12),
            backgroundAccentColor: Color(red: 1.0, green: 0.82, blue: 0.82),
            category: .naturalDisaster
        ),
        QuestSectionIdentity(
            id: "tsunami",
            name: "津波",
            englishName: "Tsunami",
            icon: "water.waves",
            color: Color(red: 0.18, green: 0.78, blue: 0.72),
            darkColor: Color(red: 0.08, green: 0.55, blue: 0.50),
            backgroundAccentColor: Color(red: 0.78, green: 0.96, blue: 0.94),
            category: .naturalDisaster
        ),
        QuestSectionIdentity(
            id: "flood",
            name: "水害",
            englishName: "Flood",
            icon: "drop.triangle.fill",
            color: Color(red: 0.22, green: 0.55, blue: 0.95),
            darkColor: Color(red: 0.10, green: 0.35, blue: 0.72),
            backgroundAccentColor: Color(red: 0.80, green: 0.88, blue: 1.0),
            category: .naturalDisaster
        ),
        // Bousai Knowledge
        QuestSectionIdentity(
            id: "medical",
            name: "応急手当",
            englishName: "First Aid",
            icon: "cross.fill",
            color: Color(red: 0.88, green: 0.18, blue: 0.18),
            darkColor: Color(red: 0.62, green: 0.08, blue: 0.08),
            backgroundAccentColor: Color(red: 1.0, green: 0.82, blue: 0.82),
            category: .bousaiKnowledge
        ),
        QuestSectionIdentity(
            id: "preparation",
            name: "備え",
            englishName: "Preparation",
            icon: "bag.fill",
            color: Color(red: 0.35, green: 0.78, blue: 0.30),
            darkColor: Color(red: 0.18, green: 0.55, blue: 0.15),
            backgroundAccentColor: Color(red: 0.82, green: 0.96, blue: 0.80),
            category: .bousaiKnowledge
        ),
        QuestSectionIdentity(
            id: "shelter",
            name: "避難生活",
            englishName: "Shelter Life",
            icon: "house.fill",
            color: Color(red: 0.58, green: 0.38, blue: 0.88),
            darkColor: Color(red: 0.38, green: 0.20, blue: 0.65),
            backgroundAccentColor: Color(red: 0.90, green: 0.84, blue: 1.0),
            category: .bousaiKnowledge
        ),
    ]

    static let naturalDisaster = all.filter { $0.category == .naturalDisaster }
    static let bousaiKnowledge = all.filter { $0.category == .bousaiKnowledge }
}

// MARK: - Section Screen Router

struct SectionQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    @EnvironmentObject var staminaStore: StaminaStore

    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()

            switch identity.id {
            case "earthquake": EarthquakeQuestScreen(identity: identity)
            case "fire":       FireQuestScreen(identity: identity)
            case "tsunami":    TsunamiQuestScreen(identity: identity)
            case "flood":      FloodQuestScreen(identity: identity)
            case "medical":    MedicalQuestScreen(identity: identity)
            case "preparation":PreparationQuestScreen(identity: identity)
            case "shelter":    ShelterQuestScreen(identity: identity)
            default:           GenericQuestScreen(identity: identity)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
    }
}

// MARK: - Shared Quest Screen Layout

struct QuestScreenLayout<Decoration: View>: View {
    let identity: QuestSectionIdentity
    let quests: [PathQuest]
    let decoration: () -> Decoration

    @EnvironmentObject var questProgress: QuestProgressStore
    @Environment(\.dismiss) var dismiss

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        ZStack(alignment: .top) {
            Color(.systemBackground).ignoresSafeArea()

            // Decorative art in background
            decoration()
                .allowsHitTesting(false)

            VStack(spacing: 0) {
                // Section header
                sectionHeader

                // Snake path
                ScrollView(showsIndicators: false) {
                    SnakePathView(
                        quests: quests,
                        color: identity.color,
                    )
                    .environmentObject(questProgress)
                    Spacer().frame(height: h * 0.12)
                }
            }
        }
    }

    private var sectionHeader: some View {
        VStack(spacing: 0) {
            HStack {
                Button { dismiss() } label: {
                    ZStack {
                        Circle()
                            .fill(Color(.systemGray5))
                            .frame(width: 36, height: 36)
                        Image(systemName: "chevron.left")
                            .font(.system(size: 15, weight: .black))
                            .foregroundStyle(.primary)
                    }
                }
                .buttonStyle(.plain)

                Spacer()

                VStack(spacing: 2) {
                    Text(identity.englishName.uppercased())
                        .font(.system(size: w * 0.024, weight: .black, design: .rounded))
                        .foregroundStyle(identity.color)
                        .tracking(1.5)
                    Text(identity.name)
                        .font(.system(size: w * 0.052, weight: .black, design: .rounded))
                        .foregroundStyle(.primary)
                }

                Spacer()

                // Spacer to balance back button
                Color.clear.frame(width: 36, height: 36)
            }
            .padding(.horizontal, w * 0.045)
            .padding(.top, h * 0.065)
            .padding(.bottom, 12)

            Divider().opacity(0.15)
        }
        .background(
            Color(.systemBackground)
                .ignoresSafeArea(edges: .top)
                .shadow(color: .black.opacity(0.04), radius: 6, x: 0, y: 2)
        )
    }
}

// MARK: - 1. Earthquake — cracked ground + shockwave rings

struct EarthquakeQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        QuestScreenLayout(identity: identity, quests: earthquakeQuests) {
            ZStack {
                // Shockwave rings bottom-left
                ForEach(0..<4) { i in
                    Ellipse()
                        .stroke(identity.backgroundAccentColor.opacity(0.5 - Double(i) * 0.1), lineWidth: 3)
                        .frame(width: w * (0.4 + Double(i) * 0.18),
                               height: w * (0.2 + Double(i) * 0.09))
                        .offset(x: -w * 0.3, y: h * 0.35 + CGFloat(i) * 15)
                }
                // Crack lines top-right
                Path { p in
                    p.move(to: CGPoint(x: w * 0.70, y: h * 0.08))
                    p.addLine(to: CGPoint(x: w * 0.88, y: h * 0.18))
                    p.addLine(to: CGPoint(x: w * 0.78, y: h * 0.24))
                    p.addLine(to: CGPoint(x: w * 0.95, y: h * 0.36))
                }
                .stroke(identity.backgroundAccentColor.opacity(0.45), style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))

                Path { p in
                    p.move(to: CGPoint(x: w * 0.80, y: h * 0.10))
                    p.addLine(to: CGPoint(x: w * 0.72, y: h * 0.22))
                    p.addLine(to: CGPoint(x: w * 0.90, y: h * 0.28))
                }
                .stroke(identity.backgroundAccentColor.opacity(0.30), style: StrokeStyle(lineWidth: 2, lineCap: .round))
            }
        }
        .environmentObject(questProgress)
    }

    var earthquakeQuests: [PathQuest] {
        GuideQuestContent.earthquake.enumerated().map { i, gqs in
            PathQuest(id: gqs.id, name: gqs.title, icon: gqs.icon,
                      isCompleted: questProgress.isCompleted(gqs.id),
                      isLocked: i > 0 && !questProgress.isCompleted(GuideQuestContent.earthquake[i-1].id),
                      guideSection: gqs)
        }
    }
}

// MARK: - 2. Fire — flame silhouettes

struct FireQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        QuestScreenLayout(identity: identity, quests: fireQuests) {
            ZStack {
                // Large flame blob right side
                FlameShape()
                    .fill(identity.backgroundAccentColor.opacity(0.6))
                    .frame(width: w * 0.35, height: h * 0.28)
                    .offset(x: w * 0.25, y: h * 0.08)

                FlameShape()
                    .fill(identity.backgroundAccentColor.opacity(0.35))
                    .frame(width: w * 0.22, height: h * 0.18)
                    .offset(x: w * 0.32, y: h * 0.12)

                // Small flames left side
                FlameShape()
                    .fill(identity.backgroundAccentColor.opacity(0.4))
                    .frame(width: w * 0.18, height: h * 0.14)
                    .offset(x: -w * 0.35, y: h * 0.50)

                FlameShape()
                    .fill(identity.backgroundAccentColor.opacity(0.25))
                    .frame(width: w * 0.12, height: h * 0.10)
                    .offset(x: -w * 0.28, y: h * 0.55)
            }
        }
        .environmentObject(questProgress)
    }

    var fireQuests: [PathQuest] {
        GuideQuestContent.fire.enumerated().map { i, gqs in
            PathQuest(id: gqs.id, name: gqs.title, icon: gqs.icon,
                      isCompleted: questProgress.isCompleted(gqs.id),
                      isLocked: i > 0 && !questProgress.isCompleted(GuideQuestContent.fire[i-1].id),
                      guideSection: gqs)
        }
    }
}

struct FlameShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width, h = rect.height
        path.move(to: CGPoint(x: w * 0.5, y: h))
        path.addCurve(to: CGPoint(x: w * 0.1, y: h * 0.5),
                      control1: CGPoint(x: w * 0.0, y: h * 0.85),
                      control2: CGPoint(x: w * 0.0, y: h * 0.65))
        path.addCurve(to: CGPoint(x: w * 0.3, y: h * 0.2),
                      control1: CGPoint(x: w * 0.15, y: h * 0.35),
                      control2: CGPoint(x: w * 0.2, y: h * 0.1))
        path.addCurve(to: CGPoint(x: w * 0.5, y: h * 0.0),
                      control1: CGPoint(x: w * 0.35, y: h * 0.25),
                      control2: CGPoint(x: w * 0.45, y: h * 0.05))
        path.addCurve(to: CGPoint(x: w * 0.7, y: h * 0.2),
                      control1: CGPoint(x: w * 0.55, y: h * 0.05),
                      control2: CGPoint(x: w * 0.65, y: h * 0.25))
        path.addCurve(to: CGPoint(x: w * 0.9, y: h * 0.5),
                      control1: CGPoint(x: w * 0.8, y: h * 0.1),
                      control2: CGPoint(x: w * 0.85, y: h * 0.35))
        path.addCurve(to: CGPoint(x: w * 0.5, y: h),
                      control1: CGPoint(x: w * 1.0, y: h * 0.65),
                      control2: CGPoint(x: w * 1.0, y: h * 0.85))
        path.closeSubpath()
        return path
    }
}

// MARK: - 3. Tsunami — wave layers

struct TsunamiQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        QuestScreenLayout(identity: identity, quests: tsunamiQuests) {
            ZStack {
                // Wave layers right side
                ForEach(0..<3) { i in
                    WaveShape(phase: Double(i) * 0.3)
                        .fill(identity.backgroundAccentColor.opacity(0.35 - Double(i) * 0.08))
                        .frame(width: w * 0.55, height: h * 0.14)
                        .offset(x: w * 0.22, y: h * (0.08 + Double(i) * 0.06))
                }
                // Wave layers left bottom
                ForEach(0..<2) { i in
                    WaveShape(phase: Double(i) * 0.5)
                        .fill(identity.backgroundAccentColor.opacity(0.28 - Double(i) * 0.06))
                        .frame(width: w * 0.45, height: h * 0.10)
                        .offset(x: -w * 0.25, y: h * (0.55 + Double(i) * 0.05))
                }
            }
        }
        .environmentObject(questProgress)
    }

    var tsunamiQuests: [PathQuest] {
        GuideQuestContent.tsunami.enumerated().map { i, gqs in
            PathQuest(id: gqs.id, name: gqs.title, icon: gqs.icon,
                      isCompleted: questProgress.isCompleted(gqs.id),
                      isLocked: i > 0 && !questProgress.isCompleted(GuideQuestContent.tsunami[i-1].id),
                      guideSection: gqs)
        }
    }
}

struct WaveShape: Shape {
    var phase: Double
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width, h = rect.height
        path.move(to: CGPoint(x: 0, y: h * 0.5))
        stride(from: 0.0, through: w, by: 2).forEach { x in
            let angle = (x / w) * Double.pi * 2 + phase
            let y = h * 0.5 + h * 0.35 * sin(angle)
            path.addLine(to: CGPoint(x: x, y: y))
        }
        path.addLine(to: CGPoint(x: w, y: h))
        path.addLine(to: CGPoint(x: 0, y: h))
        path.closeSubpath()
        return path
    }
}

// MARK: - 4. Flood — rain drops + water ripples

struct FloodQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    private let dropPositions: [(CGFloat, CGFloat)] = [
        (0.82, 0.06), (0.88, 0.12), (0.75, 0.10), (0.92, 0.20),
        (0.12, 0.48), (0.06, 0.55), (0.18, 0.52), (0.08, 0.62),
        (0.85, 0.65), (0.78, 0.72), (0.90, 0.70)
    ]

    var body: some View {
        QuestScreenLayout(identity: identity, quests: floodQuests) {
            ZStack {
                // Rain drops
                ForEach(dropPositions.indices, id: \.self) { i in
                    let pos = dropPositions[i]
                    Capsule()
                        .fill(identity.backgroundAccentColor.opacity(0.5))
                        .frame(width: 4, height: 14)
                        .rotationEffect(.degrees(10))
                        .offset(x: w * pos.0 - w * 0.5, y: h * pos.1)
                }
                // Ripple circles bottom-right
                ForEach(0..<3) { i in
                    Circle()
                        .stroke(identity.backgroundAccentColor.opacity(0.35 - Double(i) * 0.08), lineWidth: 2.5)
                        .frame(width: w * (0.18 + Double(i) * 0.12))
                        .offset(x: w * 0.30, y: h * 0.75)
                }
                // Ripple circles top-left
                ForEach(0..<2) { i in
                    Circle()
                        .stroke(identity.backgroundAccentColor.opacity(0.28 - Double(i) * 0.08), lineWidth: 2)
                        .frame(width: w * (0.14 + Double(i) * 0.10))
                        .offset(x: -w * 0.32, y: h * 0.22)
                }
            }
        }
        .environmentObject(questProgress)
    }

    var floodQuests: [PathQuest] {
        GuideQuestContent.flood.enumerated().map { i, gqs in
            PathQuest(id: gqs.id, name: gqs.title, icon: gqs.icon,
                      isCompleted: questProgress.isCompleted(gqs.id),
                      isLocked: i > 0 && !questProgress.isCompleted(GuideQuestContent.flood[i-1].id),
                      guideSection: gqs)
        }
    }
}

// MARK: - 5. Medical — cross + heartbeat line

struct MedicalQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        QuestScreenLayout(identity: identity, quests: medicalQuests) {
            ZStack {
                // Large faint cross right
                Image(systemName: "cross.fill")
                    .font(.system(size: w * 0.38, weight: .black))
                    .foregroundStyle(identity.backgroundAccentColor.opacity(0.35))
                    .offset(x: w * 0.28, y: -h * 0.08)

                // Small cross left bottom
                Image(systemName: "cross.fill")
                    .font(.system(size: w * 0.18, weight: .black))
                    .foregroundStyle(identity.backgroundAccentColor.opacity(0.25))
                    .offset(x: -w * 0.30, y: h * 0.55)

                // Heartbeat line
                HeartbeatShape()
                    .stroke(identity.backgroundAccentColor.opacity(0.40),
                            style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
                    .frame(width: w * 0.80, height: h * 0.08)
                    .offset(x: 0, y: h * 0.35)
            }
        }
        .environmentObject(questProgress)
    }

    var medicalQuests: [PathQuest] {
        // Placeholder — add GuideQuestContent.medical when ready
        []
    }
}

struct HeartbeatShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width, h = rect.height
        path.move(to: CGPoint(x: 0, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.25, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.35, y: h * 0.1))
        path.addLine(to: CGPoint(x: w * 0.42, y: h * 0.9))
        path.addLine(to: CGPoint(x: w * 0.50, y: h * 0.5))
        path.addLine(to: CGPoint(x: w * 0.55, y: h * 0.3))
        path.addLine(to: CGPoint(x: w * 0.60, y: h * 0.5))
        path.addLine(to: CGPoint(x: w, y: h * 0.5))
        return path
    }
}

// MARK: - 6. Preparation — bag + checklist dots

struct PreparationQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        QuestScreenLayout(identity: identity, quests: prepQuests) {
            ZStack {
                // Large bag icon faint
                Image(systemName: "bag.fill")
                    .font(.system(size: w * 0.40, weight: .black))
                    .foregroundStyle(identity.backgroundAccentColor.opacity(0.30))
                    .offset(x: w * 0.26, y: -h * 0.05)

                // Checklist dots left side
                VStack(spacing: 18) {
                    ForEach(0..<5) { i in
                        HStack(spacing: 10) {
                            Circle()
                                .fill(identity.backgroundAccentColor.opacity(0.5))
                                .frame(width: 10, height: 10)
                            RoundedRectangle(cornerRadius: 3)
                                .fill(identity.backgroundAccentColor.opacity(0.28))
                                .frame(width: w * 0.18, height: 6)
                        }
                    }
                }
                .offset(x: -w * 0.28, y: h * 0.38)
            }
        }
        .environmentObject(questProgress)
    }

    var prepQuests: [PathQuest] { [] }
}

// MARK: - 7. Shelter Life — tent + stars

struct ShelterQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    private let starPositions: [(CGFloat, CGFloat, CGFloat)] = [
        (0.78, 0.06, 14), (0.88, 0.12, 9), (0.72, 0.14, 11),
        (0.92, 0.22, 7),  (0.08, 0.50, 12), (0.14, 0.58, 8),
        (0.04, 0.64, 10), (0.85, 0.68, 9),  (0.80, 0.76, 13)
    ]

    var body: some View {
        QuestScreenLayout(identity: identity, quests: shelterQuests) {
            ZStack {
                // Tent silhouette right
                TentShape()
                    .fill(identity.backgroundAccentColor.opacity(0.35))
                    .frame(width: w * 0.42, height: h * 0.18)
                    .offset(x: w * 0.22, y: h * 0.08)

                // Stars scattered
                ForEach(starPositions.indices, id: \.self) { i in
                    let pos = starPositions[i]
                    Image(systemName: "star.fill")
                        .font(.system(size: pos.2, weight: .black))
                        .foregroundStyle(identity.backgroundAccentColor.opacity(0.45))
                        .offset(x: w * pos.0 - w * 0.5, y: h * pos.1)
                }
            }
        }
        .environmentObject(questProgress)
    }

    var shelterQuests: [PathQuest] { [] }
}

struct TentShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let w = rect.width, h = rect.height
        path.move(to: CGPoint(x: 0, y: h))
        path.addLine(to: CGPoint(x: w * 0.5, y: 0))
        path.addLine(to: CGPoint(x: w, y: h))
        path.addLine(to: CGPoint(x: w * 0.65, y: h))
        path.addLine(to: CGPoint(x: w * 0.55, y: h * 0.55))
        path.addLine(to: CGPoint(x: w * 0.45, y: h * 0.55))
        path.addLine(to: CGPoint(x: w * 0.35, y: h))
        path.closeSubpath()
        return path
    }
}

// MARK: - Generic fallback
struct GenericQuestScreen: View {
    let identity: QuestSectionIdentity
    @EnvironmentObject var questProgress: QuestProgressStore

    var body: some View {
        QuestScreenLayout(identity: identity, quests: []) {
            EmptyView()
        }
        .environmentObject(questProgress)
    }
}

#Preview {
    NavigationStack {
        SectionQuestScreen(identity: QuestSectionIdentity.all[0])
            .environmentObject(QuestProgressStore())
            .environmentObject(StaminaStore())
    }
}
