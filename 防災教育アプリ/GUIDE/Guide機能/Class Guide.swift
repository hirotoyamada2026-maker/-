//
//  Enum Guide.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/03/13.
//

import SwiftUI

//Guide
enum DisasterGuideType: String, CaseIterable, Identifiable {
    case earthquake
    case tsunami
    case flood
    case fire
    case medical
    case preparation
    case evacuation

    var id: String { rawValue }

    var name: String {
        switch self {
        case .earthquake:  return "地震"
        case .tsunami:     return "津波"
        case .flood:       return "水害"
        case .fire:        return "火災"
        case .medical:     return "応急処置"
        case .preparation: return "事前防災"
        case .evacuation:  return " 避難生活"
        }
    }

    var icon: String {
        switch self {
        case .earthquake:  return "waveform.path"
        case .tsunami:     return "water.waves"
        case .flood:       return "drop.triangle.fill"
        case .fire:        return "flame.fill"
        case .medical:     return "cross.case.fill"
        case .preparation: return "checklist"
        case .evacuation:  return "house.and.flag.fill"
        }
    }

    var color: Color {
        switch self {
        case .earthquake:  return Color(red: 0.72, green: 0.18, blue: 0.18)
        case .tsunami:     return Color(red: 0.10, green: 0.42, blue: 0.45)
        case .flood:       return Color(red: 0.15, green: 0.30, blue: 0.58)
        case .fire:        return Color(red: 0.78, green: 0.42, blue: 0.10)
        case .medical:     return Color(red: 0.78, green: 0.22, blue: 0.42)
        case .preparation: return Color(red: 0.15, green: 0.48, blue: 0.28)
        case .evacuation:  return Color(red: 0.28, green: 0.25, blue: 0.62)
        }
    }

    var definition: String {
        switch self {
        case .earthquake:
            return "プレートのずれで起きる揺れ。倒壊・火災・津波を引き起こす。日本は世界有数の地震大国。"
        case .tsunami:
            return "海底地震で発生する巨大な波。到達まで時間が短く、迅速な高台避難が命を救う。"
        case .flood:
            return "大雨・台風・河川氾濫による浸水被害。警戒レベルに応じた早めの避難が命を守る。"
        case .fire:
            return "可燃物に着火し急速に延焼する災害。初期消火が鍵。煙による窒息が最大の死因。"
        case .medical:
            return "災害時の応急処置・救助・搬送の知識。心肺蘇生・止血・骨折対応が命を救う。"
        case .preparation:
            return "事前の備えが最大の対策。持ち出し袋・備蓄・家具固定・情報収集の4つが基本。"
        case .evacuation:
            return "水・トイレ・電気・食事の確保が最優先。在宅か避難所かの判断も重要。"
            
        }
    }

    var sectionScreens: [GuideSectionData] {
        switch self {
        case .earthquake:  return EarthquakeSection.allCases.map { $0.data }
        case .tsunami:     return TsunamiSection.allCases.map { $0.data }
        case .flood:       return FloodSection.allCases.map { $0.data }
        case .fire:        return FireSection.allCases.map { $0.data }
        case .medical:     return MedicalSection.allCases.map { $0.data }
        case .preparation: return PreparationSection.allCases.map { $0.data }
        case .evacuation:  return EvacuationLifeSection.allCases.map { $0.data }
        }
    }
}

extension DisasterGuideType: DisasterGuideDisplayable {}
extension DisasterGuideType: DisasterSectionDisplayable {}

enum BodyItem: Identifiable {
    case header1(String)
    case header2(String)
    case caption(String)
    case text(String)
    case keyPoint(String)
    case point(String)
    case numberedPoint(String)
    case subpoint(String)
    case lifesaver(String)
    case image(name: String, caption: String?)
    case ng(String)

    var id: UUID { UUID() }
}

struct GuideSectionData: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let items: [DescriptionSection]

    static func == (lhs: GuideSectionData, rhs: GuideSectionData) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

protocol GuideDisplayable {
    var id: String { get }
    var name: String { get }
    var subtitle: String { get }
    var imageName: String { get }
    var icon: String { get }
    var color: Color { get }
}

// MARK: - Guide Section Destination
struct GuideSectionDestination<Content: View>: View {
    let section: GuideSectionData
    let content: (GuideSectionData) -> Content

    init(
        section: GuideSectionData,
        @ViewBuilder content: @escaping (GuideSectionData) -> Content
    ) {
        self.section = section
        self.content = content
    }

    var body: some View {
        content(section)
    }
}


struct GuideSectionScreen: View {
    let section: GuideSectionData
    private let screen = UIScreen.main.bounds

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {

                // MARK: - Content
                VStack(alignment: .leading, spacing: screen.height * 0.055) {
                    ForEach(section.items) { item in
                        VStack(alignment: .center, spacing: screen.height * 0.01) {
                            GuideSubsectionHeader(item: item, color: section.color)
                            AccordionBody(items: item.contents)
                        }
                    }
                }

                Spacer(minLength: 40)
            }
            .padding(.top, 16)
        }
        .navigationTitle(section.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}


protocol GuideSectionCase: CaseIterable, Hashable {
    var data: GuideSectionData { get }
}

//extension DisasterTypeGuideTypes: GuideDisplayable {}
//extension DisasterKnowledgeGuideTypes: GuideDisplayable {}
//extension GuideTypes: GuideDisplayable {}
//
//extension GuideTypes {
//    var quizType: QuizTypes? {
//        switch self {
//        case .earthquake:
//            return .earthquakequiz
//        case .tsunami:
//            return .tsunamiquiz
//        case .water:
//            return .waterquiz
//        case .fire:
//            return .firequiz
//        case .preparation:
//            return .preparationquiz
//        case .shelterLife:
//            return .shelterLifequiz
//        case .medicalGuide:
//            return .medicalquiz
//        }
//    }
//}


//protocol QuestSectionDisplayable: UnitSectionDisplayable {
//    var id: String { get }
//    var name: String { get }
//    var unit: String { get }
//    var descriptionText: String { get }
//    var imageName: String { get }
//    var color: Color { get }
//    var guideType: GuideTypes { get } // add this
//}

protocol UnitSectionDisplayable{
    associatedtype SectionType: GuideSectionCase
    var section: SectionType { get }
}
