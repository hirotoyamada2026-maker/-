//
//  QuestSectionGrd.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/13.
//

//import SwiftUI
//
//struct QuestSectionGrid<I: QuestSectionDisplayable & Identifiable>: View {
//    let items: [I]
//    @Environment(\.currentScreen) var currentScreen
//    @Environment(\.score) var score
//    @Environment(\.totalQuestions) var totalQuestions
//    
//    let columns = [GridItem(.flexible())]
//    private let screen = UIScreen.main.bounds
//
//    var body: some View {
//        NavigationStack {
//            LazyVGrid(columns: columns, spacing: screen.height * 0.05) {
//                ForEach(items) { item in
//                    QuestSection(
//                        item: item,
//                        currentScreen: currentScreen,
//                        score: score,
//                        totalQuestions: totalQuestions
//                        
//                    )
//                }
//            }
//            .padding(.horizontal)
//        }
//    }
//}
