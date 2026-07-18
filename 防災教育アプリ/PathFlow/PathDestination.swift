//
//  PathDestination.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/18.
//

import SwiftUI

// MARK: - QuestDestination.swift
struct QuestDestination<Section: QuestSectionBadge>: Identifiable {
    let section: Section
    let level: QuestLevelKind

    var id: String { "\(level.idPrefix)_\(section.rawValue)" }
}

extension QuestDestination {
    @ViewBuilder
    func makeFlowView(onExit: @escaping () -> Void) -> some View {
        let content = section.questContent

        switch level {
        case .trainee:
            TraineeQuestFlowView(
                questTitle: section.label,
                steps: content.traineeSteps,
                accentColor: level.nodeColor.strokeColor,
                onExitQuest: onExit
            )

        case .amateur:
            AmateurQuestFlowView(
                questTitle: section.label,
                recapSlides: content.amateurRecapSlides,
                quizItems: content.amateurQuizItems,
                accentColor: level.nodeColor.strokeColor,
                onDetailedGuideTap: {},
                onExit: onExit
            )

        case .veteran:
            VeteranQuestFlowView(
                quizItems: content.veteranQuizItems,
                accentColor: level.nodeColor.strokeColor,
                onExit: onExit
            )
        }
    }
}

// MARK: - QuestNode+SectionInit.swift（制約をQuestSectionBadgeのみに簡略化）
extension QuestNode {
    init<Section: QuestSectionBadge>(
        section: Section,
        level: QuestLevelKind,
        state: QuestNodeState
    ) {
        self.id = QuestNode.makeID(section: section, level: level)
        self.iconName = section.badgeIconName
        self.nodeColor = level.nodeColor
        self.state = state
    }

    static func makeID<Section: QuestSectionBadge>(
        section: Section,
        level: QuestLevelKind
    ) -> String {
        "\(level.idPrefix)_\(section.rawValue)"
    }
}

// MARK: - ThemeCategory.swift
enum ThemeCategory: String, CaseIterable, Identifiable {
    case naturalDisaster   // 自然災害
    case disasterKnowledge // 防災知識

    var id: String { rawValue }

    var label: String {
        switch self {
        case .naturalDisaster:   return "自然災害"
        case .disasterKnowledge: return "防災知識"
        }
    }

    var iconName: String {
        switch self {
        case .naturalDisaster:   return "naturaldisaster"
        case .disasterKnowledge: return "disasterknowledge"
        }
    }

    var color: Color {
        switch self {
        case .naturalDisaster:   return Color(red: 0.25, green: 0.65, blue: 0.35) // green
        case .disasterKnowledge: return Color(red: 0.95, green: 0.65, blue: 0.15) // orange/yellow
        }
    }
}

// MARK: - DisasterTheme.swift
enum DisasterTheme: String, CaseIterable, Identifiable {
    case earthquake      // QUEST① 地震
    case fire            // QUEST② 火災
    case tsunami         // QUEST③ 津波
    case flood           // QUEST④ 水害(大雨・洪水)
    case firstAid        // QUEST⑤ 応急処置・救助
    case preparedness    // QUEST⑥ 事前防災
    case shelterLife     // QUEST⑦ 避難生活

    var id: String { rawValue }

    var label: String {
        switch self {
        case .earthquake:   return "地震"
        case .fire:         return "火災"
        case .tsunami:      return "津波"
        case .flood:        return "水害"
        case .firstAid:     return "応急手当"
        case .preparedness: return "備え"
        case .shelterLife:  return "避難生活"
        }
    }

    /// ThemeSwitcherView中央ラベル用のフルネーム(シート内グリッドの短縮ラベルとは別)
    var fullLabel: String {
        switch self {
        case .earthquake:   return "地震編"
        case .fire:         return "火災編"
        case .tsunami:      return "津波編"
        case .flood:        return "水害編"
        case .firstAid:     return "応急処置・救助編"
        case .preparedness: return "事前防災編"
        case .shelterLife:  return "避難生活編"
        }
    }

    var subtitle: String {
        switch self {
        case .earthquake:   return "突然の揺れから命を守る"
        case .fire:         return "出火から鎮火・避難までの初動"
        case .tsunami:      return "地震後の海からの二次災害"
        case .flood:        return "じわじわ迫る浸水への備えと行動"
        case .firstAid:     return "目の前の負傷者・要救助者を助ける"
        case .preparedness: return "災害が起きる前に済ませておく準備"
        case .shelterLife:  return "発災後、数日〜数週間をどう生き延びるか"
        }
    }

    var iconName: String {
        switch self {
        case .earthquake:   return "earthquake"
        case .fire:         return "fire"
        case .tsunami:      return "tsunami"
        case .flood:        return "flood"
        case .firstAid:     return "first aid"
        case .preparedness: return "preparation"
        case .shelterLife:  return "shelter"
        }
    }

    var category: ThemeCategory {
        switch self {
        case .earthquake, .flood, .tsunami, .fire:
            return .naturalDisaster
        case .firstAid, .preparedness, .shelterLife:
            return .disasterKnowledge
        }
    }
}

// MARK: - ThemeSwitcherViewModel.swift
final class ThemeSwitcherViewModel: ObservableObject {
    @Published private(set) var currentIndex: Int
    @Published var isShowingThemeSelector: Bool = false

    private let themes: [DisasterTheme] = DisasterTheme.allCases

    init(initialTheme: DisasterTheme = .earthquake) {
        self.currentIndex = themes.firstIndex(of: initialTheme) ?? 0
    }

    var currentTheme: DisasterTheme {
        themes[currentIndex]
    }

    func goToNext() {
        currentIndex = (currentIndex + 1) % themes.count
    }

    func goToPrevious() {
        currentIndex = (currentIndex - 1 + themes.count) % themes.count
    }

    /// シートのグリッドからテーマを直接選択したとき
    func select(_ theme: DisasterTheme) {
        guard let index = themes.firstIndex(of: theme) else { return }
        currentIndex = index
        isShowingThemeSelector = false
    }

    /// カテゴリ別にグルーピングされたテーマ一覧(シート表示用)
    var themesByCategory: [(category: ThemeCategory, themes: [DisasterTheme])] {
        ThemeCategory.allCases.map { category in
            (category, themes.filter { $0.category == category })
        }
    }
}

struct ThemeSelectorSheetView: View {
    @ObservedObject var viewModel: ThemeSwitcherViewModel
    private var scale: CGFloat { ScreenUI.current.scale }

    private let backgroundColor = Color(red: 0.94, green: 0.97, blue: 1.0) // ちょい青がかった白

    private let columns = [
        GridItem(.flexible()), GridItem(.flexible()),
        GridItem(.flexible()), GridItem(.flexible())
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 28 * scale) {
            ForEach(viewModel.themesByCategory, id: \.category) { group in
                categorySection(category: group.category, themes: group.themes)
            }
        }
        .padding(.horizontal, 20 * scale)
        .padding(.top, 24 * scale)
        .padding(.bottom, 24 * scale)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(backgroundColor)
    }

    @ViewBuilder
    private func categorySection(category: ThemeCategory, themes: [DisasterTheme]) -> some View {
        VStack(alignment: .leading, spacing: 14 * scale) {
            categoryBadge(category)

            LazyVGrid(columns: columns, spacing: 16 * scale) {
                ForEach(themes) { theme in
                    themeGridItem(theme)
                }
            }
        }
    }

    private func categoryBadge(_ category: ThemeCategory) -> some View {
        HStack(spacing: 8 * scale) {
            Image(category.iconName)
                .resizable()
                .scaledToFill()
                .frame(width: 38 * scale, height: 38 * scale)
                .clipShape(Circle())
            
            Text(category.label)
                .font(.system(size: 22 * scale, weight: .heavy))
        }
        .foregroundColor(.black)
        .padding(.horizontal, 10 * scale)
        .padding(.vertical, 8 * scale)
        .background(
            RoundedRectangle(cornerRadius: 16 * scale, style: .continuous)
                .fill(category.color.opacity(0.35))
        )
    }

    private func themeGridItem(_ theme: DisasterTheme) -> some View {
        Button(action: { viewModel.select(theme) }) {
            VStack(spacing: 8 * scale) {
                Image(theme.iconName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 78 * scale, height: 78 * scale)
                    .clipShape(Circle())

                Text(theme.label)
                    .font(.system(size: 17 * scale, weight: .bold))
                    .foregroundColor(.primary)
            }
        }
        .buttonStyle(.plain)
    }
}
// MARK: - ThemeIconButton.swift
struct ThemeIconButton: View {
    let theme: DisasterTheme
    let action: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 3 * scale) {
                ZStack {
                    Image(theme.iconName)
                        .resizable()
                        .scaledToFit()
                        .padding(8 * scale)
                }
                .frame(width: 70 * scale, height: 70 * scale)
                
                Text(theme.label)
                    .font(.system(size: 20 * scale, weight: .bold))
                    .foregroundColor(.primary)
            }
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Preview
#Preview {
    HStack(spacing: 12) {
        ThemeIconButton(theme: .flood, action: {})      // 自然災害・green
        ThemeIconButton(theme: .firstAid, action: {})   // 防災知識・orange
    }
    .padding()
    .background(Color.white)
}
