//
//  AccordionBody.swift
//  Genkai
//
//  Created by Hiroto Yamada on 2026/01/27.
//

import SwiftUI

struct AccordionBody: View {
    let items: [BodyItem]
    private let screen = UIScreen.main.bounds
    @Environment(\.currentScreen) var currentScreen
       
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                itemView(for: item, at: index)
            }
        }
        .padding(.horizontal, screen.width * 0.03)
        .frame(width: screen.width * 0.92, alignment: .leading)
        .padding(.bottom, 14)
        .padding(.top, 10)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color.clear)
                .shadow(color: .black.opacity(0.06), radius: 8, y: 3)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }

    @ViewBuilder
    private func itemView(for item: BodyItem, at index: Int) -> some View {
        switch item {
        case .header1(let text):   header1View(text)
        case .header2(let text):   header2View(text)
        case .caption(let text):   captionView(text)
        case .text(let text):      textView(text)
        case .keyPoint(let text):  keyPointView(text)
        case .point(let text):     pointView(text)
        case .numberedPoint(let text): numberedPointView(text, at: index)
        case .subpoint(let text):  subpointView(text)
        case .lifesaver(let text): lifesaverView(text)
        case .ng(let text):        ngView(text)
        case .image(let name, let caption): imageView(name, caption: caption)
        }
    }

    // MARK: - Headers
    private func header1View(_ text: String) -> some View {
        Text(text)
            .font(.system(size: screen.height * 0.028, weight: .bold, design: .rounded))
            .foregroundStyle(.primary)
            .padding(.top, 6)
    }

    private func header2View(_ text: String) -> some View {
        Text(text)
            .font(.system(size: screen.height * 0.022, weight: .semibold, design: .rounded))
            .foregroundStyle(.primary.opacity(0.9))
            .padding(.top, 2)
    }

    // MARK: - Text
    private func captionView(_ text: String) -> some View {
        Text(text)
            .font(.system(size: screen.height * 0.017, weight: .medium))
            .foregroundStyle(.secondary)
            .lineSpacing(2)
    }

    private func textView(_ text: String) -> some View {
        Text(text)
            .font(.system(size: screen.height * 0.021, weight: .regular, design: .rounded))
            .foregroundStyle(.primary.opacity(0.92))
            .lineSpacing(4)
            .fixedSize(horizontal: false, vertical: true)
    }

    // MARK: - Key Point
    private func keyPointView(_ text: String) -> some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: "star.fill")
                .font(.system(size: screen.width * 0.045, weight: .bold))
                .foregroundStyle(Color(red: 0.85, green: 0.45, blue: 0.00))

            Text(text)
                .font(.system(size: screen.height * 0.021, weight: .bold, design: .rounded))
                .foregroundStyle(.primary)
                .minimumScaleFactor(0.7)
                .lineLimit(2)
                .lineSpacing(3)

            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
    }

    // MARK: - Point
    private func pointView(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Circle()
                .fill(Color.primary.opacity(0.35))
                .frame(width: 7, height: 7)
                .padding(.top, 6)

            Text(text)
                .font(.system(size: screen.height * 0.021, weight: .regular, design: .rounded))
                .foregroundStyle(.primary)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
    }

    // MARK: - Numbered Point
    private func numberedPointView(_ text: String, at index: Int) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(pointIndex(upTo: index))")
                .font(.system(size: screen.height * 0.018, weight: .bold, design: .monospaced))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(
                    RoundedRectangle(cornerRadius: 6, style: .continuous)
                        .fill(Color(.systemGray6))
                )
                .padding(.top, 2)

            Text(text)
                .font(.system(size: screen.height * 0.021, weight: .regular, design: .rounded))
                .foregroundStyle(.primary)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)

            Spacer(minLength: 0)
        }
    }

    // MARK: - Subpoint
    private func subpointView(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.secondary.opacity(0.5))
                .frame(width: 10, height: 2)
                .padding(.top, 12)

            Text(text)
                .font(.system(size: screen.height * 0.019, weight: .regular, design: .rounded))
                .foregroundStyle(.secondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(.leading, 8)
    }

    // MARK: - Lifesaver
    private func lifesaverView(_ text: String) -> some View {
        HStack(alignment: .center, spacing: screen.width * 0.025) {
            ZStack {
                Circle()
                    .fill(Color.cyan.opacity(0.16))
                    .frame(width: screen.width * 0.1, height: screen.width * 0.1)

                Image(systemName: "heart.fill")
                    .font(.system(size: screen.width * 0.048, weight: .bold))
                    .foregroundStyle(.cyan)
            }

            VStack(alignment: .leading, spacing: screen.height * 0.006) {
                Text("命を救う知識")
                    .font(.system(size: screen.width * 0.04, weight: .bold, design: .rounded))
                    .foregroundStyle(.primary)

                Text(text)
                    .font(.system(size: screen.width * 0.035, weight: .medium, design: .rounded))
                    .foregroundStyle(.primary.opacity(0.95))
                    .lineSpacing(2)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: 0)
        }
        .padding(.horizontal, screen.width * 0.035)
        .padding(.vertical, screen.height * 0.014)
        .background(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(Color.cyan.opacity(0.10))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.cyan.opacity(0.16), lineWidth: 1)
        )
    }

    // MARK: - NG
    private func ngView(_ text: String) -> some View {
        HStack(alignment: .center, spacing: 12) {
            Image(systemName: "xmark.circle.fill")
                .font(.system(size: screen.width * 0.045, weight: .bold))
                .foregroundStyle(Color.red.opacity(0.75))

            Text(text)
                .font(.system(size: screen.height * 0.023, weight: .bold, design: .rounded))
                .foregroundStyle(Color.red.opacity(0.85))
                .minimumScaleFactor(0.7)
                .lineLimit(2)
                .lineSpacing(3)

            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
    }

    // MARK: - Image
    private func imageView(_ name: String, caption: String?) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(name)
                .resizable()
                .scaledToFit()
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .stroke(Color.black.opacity(0.06), lineWidth: 1)
                )

            if let caption {
                Text(caption)
                    .font(.system(size: screen.height * 0.017))
                    .foregroundStyle(.secondary)
                    .lineSpacing(2)
            }
        }
        .padding(.vertical, 6)
    }

    // MARK: - Helper
    private func pointIndex(upTo index: Int) -> Int {
        items[0...index].filter {
            if case .numberedPoint = $0 { return true }
            return false
        }.count
    }
}

