//
//  GlassButton.swift
//  Genkai
//
//  Created by Hiroto Yamada on 2026/01/24.
//

import SwiftUI

protocol DisasterGuideDisplayable: Identifiable {
    var id: String { get }
    var name: String { get }
    var icon: String { get }
    var color: Color { get }
    var definition: String { get }
}

// MARK: - Protocol extension for sectionScreens
protocol DisasterSectionDisplayable {
    var sectionScreens: [GuideSectionData] { get }
}


struct DisasterGuideCard: View {
    let item: any DisasterGuideDisplayable & DisasterSectionDisplayable
    private let screen = UIScreen.main.bounds
    private var sections: [GuideSectionData] { item.sectionScreens }

    @State private var selectedSection: GuideSectionData? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {

            // MARK: Category header
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .fill(item.color.opacity(0.15))
                        .frame(width: 48, height: 48)
                    Image(systemName: item.icon)
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(item.color)
                }
                VStack(alignment: .leading, spacing: 3) {
                    Text(item.name)
                        .font(.system(size: screen.width * 0.048, weight: .heavy, design: .rounded))
                        .foregroundStyle(item.color)
                    Text("防災ガイド")
                        .font(.system(size: screen.width * 0.028, weight: .medium))
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: item.icon)
                    .font(.system(size: screen.width * 0.14, weight: .black))
                    .foregroundStyle(item.color.opacity(0.06))
            }
            .padding(.horizontal, 18)
            .padding(.top, 18)
            .padding(.bottom, 14)

            // MARK: Definition
            Text(item.definition)
                .font(.system(size: screen.width * 0.033, weight: .regular))
                .foregroundStyle(.secondary)
                .lineLimit(2)
                .minimumScaleFactor(0.85)
                .padding(.horizontal, 18)
                .padding(.bottom, 16)

            // MARK: Section list header
            HStack(spacing: 6) {
                Rectangle()
                    .fill(item.color)
                    .frame(width: 3, height: 16)
                    .clipShape(Capsule())
                Image(systemName: "list.bullet.rectangle.portrait.fill")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(item.color)
                Text("ガイド一覧")
                    .font(.system(size: screen.width * 0.034, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 12)
            .background(item.color.opacity(0.04))

            // MARK: Numbered section rows
            VStack(spacing: 0) {
                ForEach(sections.indices, id: \.self) { i in
                    sectionRow(sections[i], index: i + 1)
                    if i < sections.count - 1 {
                        Divider().padding(.leading, 64)
                    }
                }
            }
            .padding(.bottom, 14)
        }
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(.systemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(item.color.opacity(0.18), lineWidth: 1)
        )
        .shadow(color: item.color.opacity(0.08), radius: 10, x: 0, y: 3)
        .padding(.horizontal, screen.width * 0.04)
        .navigationDestination(item: $selectedSection) { section in
            GuideSectionScreen(section: section)
        }
    }

    @ViewBuilder
    private func sectionRow(_ section: GuideSectionData, index: Int) -> some View {
        Button {
            selectedSection = section
        } label: {
            HStack(spacing: 14) {
                ZStack {
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(item.color.opacity(0.1))
                        .frame(width: 30, height: 30)
                    Text("\(index)")
                        .font(.system(size: 13, weight: .heavy, design: .monospaced))
                        .foregroundStyle(item.color)
                }
                .padding(.leading, 18)

                ZStack {
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .fill(section.color.opacity(0.13))
                        .frame(width: 42, height: 42)
                    Image(systemName: section.icon)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(section.color)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(section.title)
                        .font(.system(size: screen.width * 0.042, weight: .heavy, design: .rounded))
                        .foregroundStyle(.primary)
                        .lineLimit(1)
                    Text(section.subtitle)
                        .font(.system(size: screen.width * 0.028, weight: .regular))
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                        .minimumScaleFactor(0.85)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                Image(systemName: "chevron.right")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(item.color.opacity(0.5))
                    .padding(.trailing, 18)
            }
            .padding(.vertical, 14)
            .frame(width: screen.width * 0.92)
        }
        .buttonStyle(.plain)
    }
}

enum GuideCategory: String, CaseIterable, Identifiable {
    case earthquake
    case fire
    case tsunami
    case flood
    case medical
    case preparation
    case evacuation

    var id: String { rawValue }

    var name: String {
        switch self {
        case .earthquake:  return "地震"
        case .fire:        return "火災"
        case .tsunami:     return "津波"
        case .flood:       return "水害"
        case .medical:     return "応急手当"
        case .preparation: return "備え"
        case .evacuation:  return "避難生活"
        }
    }

    var scrollID: String { name }

    var color: Color {
        switch self {
        case .earthquake:  return Color(red: 0.72, green: 0.18, blue: 0.18)
        case .fire:        return Color(red: 0.78, green: 0.42, blue: 0.10)
        case .tsunami:     return Color(red: 0.10, green: 0.42, blue: 0.45)
        case .flood:       return Color(red: 0.15, green: 0.30, blue: 0.58)
        case .medical:     return Color(red: 0.78, green: 0.22, blue: 0.42)
        case .preparation: return Color(red: 0.15, green: 0.48, blue: 0.28)
        case .evacuation:  return Color(red: 0.28, green: 0.25, blue: 0.62)
        }
    }
}

// MARK: - Guide Filter Tabs

struct GuideFilterTabs: View {
    @Binding var selected: GuideCategory
    private let screen = UIScreen.main.bounds

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: screen.width * 0.03) {
                ForEach(GuideCategory.allCases) { cat in
                    Button {
                        withAnimation(.easeInOut) {
                            selected = cat
                        }
                    } label: {
                        Text(cat.name)
                            .font(.system(size: screen.width * 0.04, weight: .semibold))
                            .foregroundStyle(selected == cat ? .white : .primary)
                            .lineLimit(1)
                            .padding(.horizontal, screen.width * 0.04)
                            .frame(height: screen.height * 0.05)
                            .background(
                                RoundedRectangle(cornerRadius: screen.width * 0.025)
                                    .fill(selected == cat ? cat.color : Color(.systemBackground))
                                    .shadow(
                                        color: .black.opacity(selected == cat ? 0.15 : 0.07),
                                        radius: selected == cat ? 6 : 4,
                                        y: 2
                                    )
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, screen.width * 0.04)
            .padding(.vertical, screen.width * 0.01)
        }
        .mask(
            HStack(spacing: 0) {
                Rectangle().fill(.black)
                LinearGradient(
                    colors: [.black, .clear],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .frame(width: screen.width * 0.15)
            }
        )
    }
}
