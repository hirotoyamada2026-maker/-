//
//  SwiftUIView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/01.
//

import SwiftUI

struct HomeScreen: View {
    @EnvironmentObject var pointStore: PointStore
    @EnvironmentObject var staminaStore: StaminaStore
    @StateObject private var questProgress = QuestProgressStore()

    @State private var selectedIdentity: QuestSectionIdentity = QuestSectionIdentity.all[0]
    @State private var showSectionPicker = false
    @State private var selectedQuest: PathQuest? = nil
    @State private var selectedQuestPosition: CGPoint = .zero
    @State private var navigateToQuest: PathQuest? = nil
    @State private var isNavigating = false

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var body: some View {
        ZStack(alignment: .top) {

            Color(.systemGray6)
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Top bar
                topBar
                    .background(Color(.systemBackground))

                Rectangle()
                    .fill(Color(red: 0.58, green: 0.38, blue: 0.88))
                    .frame(height: 2)

                // MARK: Scroll content
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {

                        // Section banner
                        sectionBanner
                            .padding(.horizontal, w * 0.06)
                            .padding(.top, 18)
                            .padding(.bottom, 30)

                        // Nodes
                        SnakePathView(
                            quests: questsFor(selectedIdentity),
                            color: selectedIdentity.color,
                            onQuestTapped: { quest, point in
                                withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                    if selectedQuest?.id == quest.id {
                                        selectedQuest = nil
                                    } else {
                                        selectedQuest = quest
                                        selectedQuestPosition = point
                                    }
                                }
                            }
                        )
                        .id(selectedIdentity.id)

                        Spacer().frame(height: h * 0.14)
                    }
                }
                .simultaneousGesture(
                    DragGesture().onChanged { _ in
                        if selectedQuest != nil {
                            withAnimation(.spring(response: 0.25)) {
                                selectedQuest = nil
                            }
                        }
                    }
                )
            }

            // Hidden NavigationLink
            if let quest = navigateToQuest, let gqs = quest.guideSection {
                NavigationLink(
                    destination: GuideQuestFlow(
                        sections: [gqs],
                        questID: quest.id,
                        color: selectedIdentity.color,
                        onComplete: {
                            questProgress.complete(quest.id)
                            navigateToQuest = nil
                        }
                    ),
                    isActive: $isNavigating
                ) { EmptyView() }
            }

            // Quest popup
            if let quest = selectedQuest {
                QuestPopup(
                    quest: quest,
                    color: selectedIdentity.color,
                    darkColor: selectedIdentity.darkColor,
                    position: selectedQuestPosition
                ) {
                    navigateToQuest = quest
                    selectedQuest = nil
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                        isNavigating = true
                    }
                } onDismiss: {
                    withAnimation(.spring(response: 0.25)) {
                        selectedQuest = nil
                    }
                }
                .zIndex(10)
                .transition(.scale(scale: 0.88).combined(with: .opacity))
                .animation(.spring(response: 0.3, dampingFraction: 0.7), value: quest.id)
            }

            // Section picker
            if showSectionPicker {
                sectionPickerSheet
                    .zIndex(20)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.spring(response: 0.4, dampingFraction: 0.85), value: showSectionPicker)
            }
        }
        .navigationBarBackButtonHidden(true)
        .navigationBarHidden(true)
        .environmentObject(questProgress)
    }

    // MARK: - Top bar

    private var topBar: some View {
        let tier = pointStore.currentRankTier

        return HStack(spacing: 10) {

            // Rank + Level pill
            HStack(spacing: 5) {
                Image(systemName: tier.iconName)
                    .font(.system(size: w * 0.028, weight: .black))
                Text("LV \(pointStore.currentLevel)")
                    .font(.system(size: w * 0.034, weight: .black, design: .rounded))
            }
            .foregroundStyle(.white)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Capsule().fill(tier.color))

            // XP bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color(.systemGray5))
                        .frame(height: 12)
                    Capsule()
                        .fill(tier.color)
                        .frame(width: geo.size.width * pointStore.xpProgress, height: 12)
                        .animation(.spring(response: 0.55, dampingFraction: 0.78), value: pointStore.xpProgress)
                }
            }
            .frame(height: 12)

            // Hearts (compact — 5 hearts inline, no ring track shown here)
            HStack(spacing: 4) {
                ForEach(0..<5, id: \.self) { index in
                    compactHeart(index: index)
                }
            }
        }
        .padding(.horizontal, w * 0.045)
        .padding(.top, h * 0.02)
        .padding(.bottom, h * 0.015)
        .background(Color(.systemBackground))
    }

    @ViewBuilder
    private func compactHeart(index: Int) -> some View {
        let filled   = index < staminaStore.hearts
        let isNext   = index == staminaStore.hearts
        let isFull   = staminaStore.hearts >= 5
        let heartRed = Color(red: 0.93, green: 0.22, blue: 0.32)
        let gold     = Color(red: 0.97, green: 0.78, blue: 0.15)
        let ringColor: Color = isFull ? gold : heartRed
        let size: CGFloat = w * 0.072

        ZStack {
            Circle()
                .stroke(ringColor.opacity(0.18), lineWidth: 2)
                .frame(width: size, height: size)

            if isNext && !isFull {
                Circle()
                    .trim(from: 0, to: staminaStore.refillProgress)
                    .stroke(heartRed, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    .rotationEffect(.degrees(-90))
                    .frame(width: size, height: size)
                    .animation(.linear(duration: 1), value: staminaStore.refillProgress)
            }

            if filled {
                Circle()
                    .stroke(ringColor, lineWidth: 2)
                    .frame(width: size, height: size)
            }

            Image(systemName: filled ? "heart.fill" : "heart")
                .font(.system(size: size * 0.44, weight: .black))
                .foregroundStyle(filled ? heartRed : heartRed.opacity(0.22))
        }
    }

    // MARK: - Section banner (now a button)

    private var sectionBanner: some View {
        Button {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                showSectionPicker = true
            }
        } label: {
            HStack(spacing: 0) {
                ZStack {
                    Image(systemName: selectedIdentity.icon)
                        .foregroundStyle(.white)
                        .font(.system(size: w * 0.082, weight: .black, design: .rounded))
                        .padding(.leading, 14)
                }
                .padding(.leading, 8)

                Text(selectedIdentity.name)
                    .font(.system(size: w * 0.052, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.leading, 14)

                Spacer()

                Rectangle()
                    .fill(.white.opacity(0.7))
                    .frame(width: 2, height: 28)

                Image(systemName: "book.fill")
                    .font(.system(size: 22, weight: .black))
                    .foregroundStyle(.white)
                    .frame(width: 56, height: 70)
            }
            .frame(height: 70)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(selectedIdentity.color)
            )
        }
        .buttonStyle(.plain)
    }

    // MARK: - Quests

    private func questsFor(_ identity: QuestSectionIdentity) -> [PathQuest] {
        let content: [GuideQuestSection]
        switch identity.id {
        case "earthquake": content = GuideQuestContent.earthquake
        case "fire":       content = GuideQuestContent.fire
        case "tsunami":    content = GuideQuestContent.tsunami
        case "flood":      content = GuideQuestContent.flood
        default:           return []
        }
        return content.enumerated().map { i, gqs in
            PathQuest(
                id: gqs.id,
                name: gqs.title,
                icon: gqs.icon,
                isCompleted: questProgress.isCompleted(gqs.id),
                isLocked: i > 0 && !questProgress.isCompleted(content[i - 1].id),
                guideSection: gqs
            )
        }
    }

    // MARK: - Section picker sheet (now shows all 7 quest types)

    private var sectionPickerSheet: some View {
        ZStack {
            Color.black.opacity(0.35)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.spring(response: 0.3)) { showSectionPicker = false }
                }

            VStack(spacing: 0) {
                Spacer()
                VStack(spacing: 0) {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color(.systemGray4))
                        .frame(width: 36, height: 5)
                        .padding(.top, 12)
                        .padding(.bottom, 20)

                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .leading, spacing: 28) {

                            // 自然災害QUEST
                            VStack(alignment: .leading, spacing: 14) {
                                HStack(spacing: 8) {
                                    Image(systemName: "globe.asia.australia.fill")
                                        .font(.system(size: 22, weight: .black))
                                        .foregroundStyle(Color(red: 0.30, green: 0.60, blue: 0.90))
                                    Text("自然災害QUEST")
                                        .font(.system(size: w * 0.046, weight: .black, design: .rounded))
                                        .foregroundStyle(Color(red: 0.22, green: 0.18, blue: 0.12))
                                }
                                .padding(.horizontal, 20)

                                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 4), spacing: 16) {
                                    ForEach(QuestSectionIdentity.naturalDisaster) { identity in
                                        Button {
                                            withAnimation(.spring(response: 0.35)) {
                                                selectedIdentity = identity
                                                selectedQuest = nil
                                                showSectionPicker = false
                                            }
                                        } label: {
                                            VStack(spacing: 8) {
                                                ZStack {
                                                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                                                        .fill(identity.color)
                                                        .frame(height: w * 0.19)
                                                        .overlay(
                                                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                                                .stroke(
                                                                    selectedIdentity.id == identity.id ? .white : .clear,
                                                                    lineWidth: 3
                                                                )
                                                        )
                                                    Image(systemName: identity.icon)
                                                        .font(.system(size: w * 0.085, weight: .black))
                                                        .foregroundStyle(.white)
                                                }
                                                Text(identity.name)
                                                    .font(.system(size: w * 0.030, weight: .black, design: .rounded))
                                            }
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                                .padding(.horizontal, 16)
                            }

                            Divider()
                                .padding(.horizontal, 20)

                            // 防災知識QUEST
                            VStack(alignment: .leading, spacing: 14) {
                                HStack(spacing: 8) {
                                    Image(systemName: "brain.head.profile")
                                        .font(.system(size: 22, weight: .black))
                                        .foregroundStyle(Color(red: 0.40, green: 0.40, blue: 0.40))
                                    Text("防災知識QUEST")
                                        .font(.system(size: w * 0.046, weight: .black, design: .rounded))
                                        .foregroundStyle(Color(red: 0.22, green: 0.18, blue: 0.12))
                                }
                                .padding(.horizontal, 20)

                                LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 3), spacing: 16) {
                                    bousaiCard(
                                        name: "備え",
                                        icon: "figure.run",
                                        color: Color(red: 0.35, green: 0.78, blue: 0.30)
                                    )
                                    bousaiCard(
                                        name: "応急手当",
                                        icon: "cross.fill",
                                        color: Color(red: 0.88, green: 0.20, blue: 0.20)
                                    )
                                    bousaiCard(
                                        name: "避難生活",
                                        icon: "exclamationmark.triangle.fill",
                                        color: Color(red: 0.95, green: 0.78, blue: 0.15)
                                    )
                                }
                                .padding(.horizontal, 16)
                            }
                            .padding(.bottom, 32)
                        }
                        .padding(.bottom, h * 0.06)
                    }
                    .frame(maxHeight: h * 0.72)
                }
                .background(
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(Color(.systemBackground))
                )
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }

    // MARK: - 防災知識 card (locked/coming soon)

    @ViewBuilder
    private func bousaiCard(name: String, icon: String, color: Color) -> some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(color.opacity(0.25))
                    .frame(height: w * 0.19)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .stroke(color.opacity(0.3), lineWidth: 1.5)
                    )

                VStack(spacing: 4) {
                    Image(systemName: icon)
                        .font(.system(size: w * 0.075, weight: .black))
                        .foregroundStyle(color.opacity(0.5))
                    Text("準備中")
                        .font(.system(size: w * 0.022, weight: .black, design: .rounded))
                        .foregroundStyle(color.opacity(0.6))
                }
            }

            Text(name)
                .font(.system(size: w * 0.032, weight: .black, design: .rounded))
                .foregroundStyle(Color(red: 0.60, green: 0.58, blue: 0.55))
        }
    }
}

// MARK: - New Snake Path View (uniform circles, gold/gray ring)

struct SnakePathView: View {
    let quests: [PathQuest]
    let color: Color
    var onQuestTapped: ((PathQuest, CGPoint) -> Void)? = nil

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }

    private let nodeSize: CGFloat = 100
    private let ringWidth: CGFloat = 8
    private let rowHeight: CGFloat = 130
    private let xPattern: [CGFloat] = [0.50, 0.43, 0.33, 0.43, 0.50, 0.57, 0.67, 0.57]

    private func xPos(for index: Int) -> CGFloat {
        w * xPattern[index % xPattern.count]
    }

    private func yPos(for index: Int) -> CGFloat {
        CGFloat(index) * rowHeight + nodeSize / 2 + 20
    }

    private var totalHeight: CGFloat {
        CGFloat(max(quests.count, 1)) * rowHeight + 60
    }

    private var completedCount: Int {
        quests.filter { $0.isCompleted }.count
    }

    var body: some View {
        ZStack(alignment: .topLeading) {
            ForEach(quests.indices, id: \.self) { i in
                let quest = quests[i]
                nodeButton(quest, index: i)
                    .position(x: xPos(for: i), y: yPos(for: i))
            }
        }
        .frame(width: w, height: totalHeight)
    }

    @ViewBuilder
    private func nodeButton(_ quest: PathQuest, index: Int) -> some View {
        Button {
            onQuestTapped?(quest, CGPoint(x: xPos(for: index), y: yPos(for: index)))
        } label: {
            nodeVisual(quest, index: index)
        }
        .buttonStyle(.plain)
        .disabled(quest.isLocked)
    }

    @ViewBuilder
    private func nodeVisual(_ quest: PathQuest, index: Int) -> some View {
        let isUnlocked = !quest.isLocked
        let ringColor: Color = isUnlocked
            ? Color(red: 0.98, green: 0.75, blue: 0.18)
            : Color(.systemGray4)
        let fillColor: Color = isUnlocked
            ? color
            : color.opacity(0.45)

        ZStack {
            Circle()
                .stroke(ringColor, lineWidth: ringWidth)
                .frame(width: nodeSize, height: nodeSize)

            Circle()
                .fill(fillColor)
                .frame(width: nodeSize - ringWidth * 1.6, height: nodeSize - ringWidth * 1.6)

            if quest.isCompleted {
                Image(systemName: "star.fill")
                    .font(.system(size: nodeSize * 0.32, weight: .black))
                    .foregroundStyle(.white)
            } else if quest.isLocked {
                Image(systemName: "lock.fill")
                    .font(.system(size: nodeSize * 0.26, weight: .black))
                    .foregroundStyle(.white.opacity(0.85))
            }
        }
    }
}


extension Comparable {
    func clamped(to range: ClosedRange<Self>) -> Self {
        min(max(self, range.lowerBound), range.upperBound)
    }
}

#Preview {
    NavigationStack {
        HomeScreen()
            .environmentObject(PointStore())
            .environmentObject(StaminaStore())
    }
}
