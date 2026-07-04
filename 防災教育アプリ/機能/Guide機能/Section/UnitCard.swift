//
//  UnitCard.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/15.
//

import SwiftUI

struct UnitCard<S: GuideSectionCase>: View {
    let section: S
   
    @Environment(\.currentScreen) var currentScreen
    

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                AccordionSection(
                    data: section.data,
                    
                   
                )
            }
            .padding(.vertical)
        }
    }
    
    func sectionList<S: GuideSectionCase>(_ sectionType: S.Type) -> some View {
        ForEach(Array(sectionType.allCases), id: \.self) { section in
            AccordionSection(
                data: section.data,
                
            )
        }
    }
}
