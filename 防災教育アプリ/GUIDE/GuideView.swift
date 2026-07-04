//
//  Earthquake.swift
//  Genkai
//
//  Created by Hiroto Yamada on 2025/12/29.
//

import SwiftUI

struct GuideView: View {
    @Environment(\.currentScreen) var currentScreen
    @Environment(\.score) var score
    @Environment(\.totalQuestions) var totalQuestions

    @State private var selectedCategory: GuideCategory = .earthquake
    private let screen = UIScreen.main.bounds

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
    

                ScrollViewReader { proxy in
                    VStack(spacing: 0) {

                        GuideFilterTabs(selected: $selectedCategory)
                            .padding(.vertical, screen.height * 0.012)
                            .onChange(of: selectedCategory) { cat in
                                withAnimation(.easeInOut) {
                                    proxy.scrollTo(cat.scrollID, anchor: .top)
                                }
                            }

                        Divider()

                        ScrollView {
                            VStack(spacing: 0) {
                                Spacer().frame(height: screen.height * 0.02)
                                
                                SectionHeader(title: "自然災害ガイド", color: .indigo)
                                    .padding(screen.height * 0.035)

                                DisasterGuideCard(item: DisasterGuideType.earthquake)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("地震")

                                DisasterGuideCard(item: DisasterGuideType.fire)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("火災")

                                DisasterGuideCard(item: DisasterGuideType.tsunami)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("津波")

                                DisasterGuideCard(item: DisasterGuideType.flood)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("水害")

                                SectionHeader(title: "防災知識ガイド", color: .teal)
                                    .padding(screen.height * 0.035)

                                DisasterGuideCard(item: DisasterGuideType.medical)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("応急手当")

                                DisasterGuideCard(item: DisasterGuideType.preparation)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("備え")

                                DisasterGuideCard(item: DisasterGuideType.evacuation)
                                    .padding(.bottom, screen.height * 0.02)
                                    .id("避難生活")

                                Spacer().frame(height: screen.height * 0.11)
                            }
                        }
                    }
                }
            }
            .navigationBarBackButtonHidden(true)
        }
    }
}
    

#Preview {
    @Previewable @State var currentScreen: Screen = .guide
    
    GuideView()
        .environmentObject(PointStore())
}
