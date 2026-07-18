//
//  AmateurGuide.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/12.
//

import SwiftUI

// MARK: - Color Token
enum RecapCardColorToken {
    case green
    case yellow
    case blue
    
    var backgroundColor: Color {
        switch self {
        case .green:
            return Color(red: 0.87, green: 0.96, blue: 0.90)
        case .yellow:
            return Color(red: 0.99, green: 0.96, blue: 0.80)
        case .blue:
            return Color(red: 0.85, green: 0.96, blue: 0.97)
        }
    }

    /// アイコン円の濃い塗り色
    var iconTintColor: Color {
        switch self {
        case .green:
            return Color(red: 0.30, green: 0.70, blue: 0.55)
        case .yellow:
            return Color(red: 0.95, green: 0.68, blue: 0.20)
        case .blue:
            return Color(red: 0.35, green: 0.66, blue: 0.85)
        }
    }
}

extension RecapCardColorToken {
    /// カード全体の背景色
    var cardBackgroundColor: Color {
        switch self {
        case .green:
            return Color(red: 0.82, green: 0.93, blue: 0.62)
        case .yellow:
            return Color(red: 0.99, green: 0.90, blue: 0.63)
        case .blue:
            return Color(red: 0.68, green: 0.93, blue: 0.98)
        }
    }

    /// アイコン円の塗り色
    var iconCircleColor: Color {
        switch self {
        case .green:
            return Color(red: 0.31, green: 0.68, blue: 0.55)
        case .yellow:
            return Color(red: 0.96, green: 0.65, blue: 0.14)
        case .blue:
            return Color(red: 0.31, green: 0.63, blue: 0.85)
        }
    }

    /// ラベル文字（KEYPOINT等）の濃い色
    var labelTextColor: Color {
        switch self {
        case .green:
            return Color(red: 0.16, green: 0.42, blue: 0.28)
        case .yellow:
            return Color(red: 0.55, green: 0.36, blue: 0.05)
        case .blue:
            return Color(red: 0.08, green: 0.35, blue: 0.55)
        }
    }
}

// MARK: - RecapSlide.swift
struct RecapSlide: Identifiable {
    let id: String
    let cards: [AmateurRecapCard]
}

// MARK: - RecapCardKind (updated)

protocol CardVisualStyle {
    var imageName: String { get }
    var labelText: String { get }
    var accentColorToken: RecapCardColorToken { get }
}

enum RecapCardKind: CardVisualStyle {
    case corePrinciple
    case cautionReminder
    case thinkingPoint

    var imageName: String {
        switch self {
        case .corePrinciple:
            return "keypoint"
        case .cautionReminder:
            return "caution"
        case .thinkingPoint:
            return "think"
        }
    }

    var labelText: String {
        switch self {
        case .corePrinciple:
            return "KEYPOINT"
        case .cautionReminder:
            return "CAUTION"
        case .thinkingPoint:
            return "THINK"
        }
    }

    var accentColorToken: RecapCardColorToken {
        switch self {
        case .corePrinciple:
            return .green
        case .cautionReminder:
            return .yellow
        case .thinkingPoint:
            return .blue
        }
    }
}

// MARK: - Recap Card Contract
protocol RecapCardRepresentable: Identifiable {
    var kind: RecapCardKind { get }
    var text: String { get }
}

// MARK: - Concrete Recap Card
struct AmateurRecapCard: RecapCardRepresentable {
    let id: String
    let kind: RecapCardKind
    let text: String
}

struct RecapCardView: View {
    let card: AmateurRecapCard

    private var scale: CGFloat { ScreenUI.current.scale }
    private var token: RecapCardColorToken { card.kind.accentColorToken }

    var body: some View {
        VStack(alignment: .leading, spacing: 14 * scale) {
            header
            contentBox
        }
        .padding(16 * scale)
        .background(token.cardBackgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: 24 * scale, style: .continuous))
    }

    private var header: some View {
        HStack(spacing: 10 * scale) {
            Image(card.kind.imageName)
                .resizable()
                .scaledToFit()
                .foregroundColor(.white)
                .frame(width: 40 * scale, height: 40 * scale)
                

            Text(card.kind.labelText)
                .font(.system(size: 20 * scale, weight: .bold))
                .foregroundColor(token.labelTextColor)

            Spacer()
        }
    }

    private var contentBox: some View {
        Text(card.text)
            .font(.system(size: 18 * scale, weight: .medium))
            .foregroundColor(.primary)
            .multilineTextAlignment(.center)
            .lineLimit(2)
            .minimumScaleFactor(0.8)
            .frame(maxWidth: .infinity, minHeight: 64 * scale)
            .padding(.horizontal, 16 * scale)
            .padding(.vertical, 14 * scale)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 18 * scale, style: .continuous))
    }
}

// MARK: - RecapSlideHeaderView.swift
struct RecapSlideHeaderView: View {
    let onClose: () -> Void
    let onDetailedGuideTap: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        ZStack {
            Text("RECAP SLIDE")
                .font(.system(size: 28 * scale, weight: .heavy))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)

            HStack {
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 22 * scale, weight: .semibold))
                        .foregroundColor(.white.opacity(0.85))
                }
                Spacer()
                Button(action: onDetailedGuideTap) {
                    Image(systemName: "doc.text.fill")
                        .font(.system(size: 26 * scale, weight: .medium))
                        .foregroundColor(Color(red: 0.42, green: 0.53, blue: 0.94))
                        .frame(width: 50 * scale, height: 50 * scale)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 10 * scale, style: .continuous))
                }
            }
        }
        .padding(.horizontal, 20 * scale)
        .padding(.vertical, 20 * scale)
        .background(Color(red: 0.49, green: 0.44, blue: 0.93))
    }
}

// MARK: - RecapSlideView.swift
struct RecapSlideView: View {
    let slide: RecapSlide
    let onClose: () -> Void
    let onDetailedGuideTap: () -> Void
    let onContinue: () -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(spacing: 0 * scale) {
            
            Spacer()
                .frame(height: 20 * scale)
            
            RecapSlideHeaderView(
                onClose: onClose,
                onDetailedGuideTap: onDetailedGuideTap
            )

            Spacer()
                .frame(height: 5 * scale)
            
            VStack(spacing: 20 * scale) {
                ForEach(slide.cards) { card in
                    RecapCardView(card: card)
                }
            }
            .padding(20 * scale)
            

            
            HStack(spacing: 12 * scale) {
                Button(action: onContinue) {
                    Text("クイズへ")
                        .font(.system(size: 25 * scale, weight: .heavy))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 64 * scale)
                        .background(Color(red: 0.42, green: 0.53, blue: 0.94))
                        .clipShape(RoundedRectangle(cornerRadius: 20 * scale, style: .continuous))
                }
            }
            .padding(20 * scale)
            
        }
        .background(Color.white)
        .ignoresSafeArea(edges: .top)
    }

    private var bottomBar: some View {
        HStack(spacing: 12 * scale) {
            Button(action: onDetailedGuideTap) {
                Image(systemName: "doc.text")
                    .font(.system(size: 22 * scale, weight: .medium))
                    .foregroundColor(Color(red: 0.42, green: 0.53, blue: 0.94))
                    .frame(width: 64 * scale, height: 64 * scale)
                    .background(Color(red: 0.94, green: 0.90, blue: 0.98))
                    .clipShape(RoundedRectangle(cornerRadius: 20 * scale, style: .continuous))
            }

            Button(action: onContinue) {
                Text("理解した！")
                    .font(.system(size: 20 * scale, weight: .heavy))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 64 * scale)
                    .background(Color(red: 0.42, green: 0.53, blue: 0.94))
                    .clipShape(RoundedRectangle(cornerRadius: 20 * scale, style: .continuous))
            }
        }
        .padding(20 * scale)
    }
}

#Preview {
    RecapSlideView(
        slide: RecapSlide(
            id: "1",
            cards: [
                AmateurRecapCard(id: "1", kind: .corePrinciple, text: "揺れを感じたら、まず自分の身を守ることを最優先する"),
                AmateurRecapCard(id: "2", kind: .cautionReminder, text: "大丈夫だろうと思ってしまいがちだが、揺れたらまず行動する"),
                AmateurRecapCard(id: "3", kind: .thinkingPoint, text: "もし今、電車の中で大きな揺れが来たらどう行動する？")
            ]
        ),
        onClose: {},
        onDetailedGuideTap: {},
        onContinue: {}
    )
}
