//
//  GuideGeneralSection.swift
//  Genkai
//
//  Created by Hiroto Yamada on 2026/01/25.
//

import SwiftUI

struct AccordionSection: View {
    let data: GuideSectionData
    
    
    @Environment(\.currentScreen) var currentScreen
    @Environment(\.score) var score
    @Environment(\.totalQuestions) var totalQuestions
    
    private let screen = UIScreen.main.bounds

    init(
        data: GuideSectionData,
        
    ) {
        self.data = data
      
    }

    var body: some View {
        VStack(alignment: .center, spacing: screen.height * 0.046) {
            ForEach(Array(data.items.enumerated()), id: \.element.id) { index, item in
                VStack(alignment: .center, spacing: screen.height * 0.03) {
                    StepHeader(step: index + 1, title: item.title, color: item.color)
                        .padding(.horizontal)
                    RectHeader(title: "GUIDE", color: item.color)
                    AccordionBody(items: item.contents)
                        .padding(.horizontal)
                   
                    Divider()
                }
            }
        }
        .background(Color.clear)
        .frame(width: screen.width * 0.92)
        .padding(.horizontal)
    }
}

struct QuizStepLinkCard<Destination: View>: View {
    let step: Int
    let title: String
    let color: Color
    let destination: Destination
    private let screen = UIScreen.main.bounds

    init(
        step: Int,
        title: String,
        color: Color,
        @ViewBuilder destination: () -> Destination
    ) {
        self.step = step
        self.title = title
        self.color = color
        self.destination = destination()
    }

    var body: some View {
        NavigationLink {
            destination
        } label: {
            HStack(spacing: screen.width * 0.04) {
                VStack(alignment: .leading, spacing: screen.height * 0.018) {
                    HStack(spacing: screen.width * 0.025) {
                        Text("STEP \(step)")
                            .font(.system(size: screen.width * 0.036, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                            .padding(.horizontal, screen.width * 0.035)
                            .padding(.vertical, screen.height * 0.008)
                            .background(
                                Capsule()
                                    .fill(color.opacity(0.95))
                            )

                        Spacer()
                    }

                    Text(title)
                        .font(.system(size: screen.width * 0.062, weight: .heavy, design: .rounded))
                        .foregroundStyle(.black.opacity(0.82))
                        .lineLimit(2)
                        .minimumScaleFactor(0.55)

                    HStack(spacing: 8) {
                        Text("セクションテスト")
                            .font(.system(size: screen.width * 0.033, weight: .semibold, design: .rounded))
                            .foregroundStyle(.black.opacity(0.55))

        
                    }
                }

                Spacer()

                ZStack {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(.white.opacity(0.35))
                        .frame(width: screen.width * 0.27, height: screen.width * 0.27)

                    Image(systemName: "scroll")
                        .font(.system(size: screen.width * 0.15, weight: .medium))
                        .foregroundStyle(color.opacity(0.95))
                }
            }
            .padding(.horizontal, screen.width * 0.055)
            .padding(.vertical, screen.height * 0.03)
            .frame(width: screen.width * 0.92, height: screen.height * 0.22)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    color.opacity(0.24),
                                    color.opacity(0.12),
                                    color.opacity(0.18),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )

                    RoundedRectangle(cornerRadius: 28, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [
                                    .white.opacity(0.16),
                                    .clear,
                                    color.opacity(0.08)
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [
                                .white.opacity(0.65),
                                color.opacity(0.22)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1.4
                    )
            )
            .shadow(color: color.opacity(0.16), radius: 18, y: 10)
        }
        .buttonStyle(.plain)
    }
}
