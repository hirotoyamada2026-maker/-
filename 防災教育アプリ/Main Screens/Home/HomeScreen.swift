//
//  SwiftUIView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/01.
//

import SwiftUI

// MARK: - HomeScreenView.swift
struct HomeScreenView: View {
    @StateObject private var themeViewModel = ThemeSwitcherViewModel()
    @EnvironmentObject var pointStore: PointStore
    @EnvironmentObject var staminaStore: StaminaStore

    private var scale: CGFloat { ScreenUI.current.scale }
    private let headerHeight: CGFloat = 64

    var body: some View {
        VStack(spacing: 0) {
            StatusBarView(
                level: pointStore.currentLevel,
                iconName: "alien",
                stamina: staminaStore.stamina,
                lifelineCount: staminaStore.stamina / StaminaStore.questCost
            )
            .padding(.horizontal, 1 * scale)
            .padding(.vertical, 12 * scale)

            Divider()

            ZStack(alignment: .top) {
                TabView(selection: themeSelection) {
                    ForEach(DisasterTheme.allCases) { theme in
                        questMapView(for: theme)
                            .padding(.top, headerHeight * scale)
                            .tag(theme)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
            Divider()
                .padding(.bottom, 20 * scale)

                themeHeader
                    .frame(height: headerHeight * scale)
                    .background(Color(.systemBackground))
            }
        }
        .sheet(isPresented: $themeViewModel.isShowingThemeSelector) {
            ThemeSelectorSheetView(viewModel: themeViewModel)
                .presentationDetents([.fraction(0.55), .large])
                .presentationDragIndicator(.visible)
        }
    }

    // MARK: - ヘッダー(TabViewの上にZStackで固定表示)

    private var themeHeader: some View {
        HStack(spacing: 12 * scale) {
            ThemeIconButton(theme: themeViewModel.currentTheme) {
                themeViewModel.isShowingThemeSelector = true
            }
            
            Spacer()
        }
        .padding(.horizontal, 16 * scale)
    }

    // MARK: - テーマ→Section型 の出し分け

    @ViewBuilder
    private func questMapView(for theme: DisasterTheme) -> some View {
        switch theme {
        case .earthquake:
            EarthquakeQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        case .fire:
            FireQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        case .flood:
            FloodQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        case .tsunami:
            TsunamiQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        case .firstAid:
            FirstAidRescueQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        case .preparedness:
            PreparednessQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        case .shelterLife:
            EvacuationLifeQuestMapView(onStartQuest: { section, level in
                startQuest(section: section, level: level)
            })
        }
    }

    private func startQuest<Section: QuestSectionBadge>(section: Section, level: QuestLevelKind) {
        // TODO: QuestDestination(section:level:).makeFlowView(onExit:) をどう画面遷移させるか(sheet/NavigationStack)は未着手
        print("start quest: \(section.rawValue) / \(level)")
    }

    private var themeSelection: Binding<DisasterTheme> {
        Binding(
            get: { themeViewModel.currentTheme },
            set: { themeViewModel.select($0) }
        )
    }
}

// MARK: - HomeScreenView+Preview.swift
#Preview("Home Screen") {
    HomeScreenView()
        .environmentObject(PointStore())
        .environmentObject(StaminaStore())
}
