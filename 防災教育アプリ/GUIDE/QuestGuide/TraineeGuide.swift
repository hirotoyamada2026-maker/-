//
//  SwiftUIView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/14.
//

import SwiftUI

// MARK: - ガイド本文1件分のデータを抽象化するプロトコル
protocol TraineeGuideRepresentable {
    var title: String { get }              // 例: "地震の基礎知識"
    var keypointText: String { get }       // 緑の枠内に表示される最重要ポイント
    var supportingPoints: [String] { get }  // 色分けされたリスト本文（複数）
}

// MARK: - ガイド本文リスト1行分の見た目用データ
struct TraineeGuidePointRow: Identifiable {
    let id: Int
    let slot: QuizChoiceSlot
    let text: String
}

// MARK: - TRAINEEガイド1件分の具体的なデータ
struct TraineeGuideItem: Identifiable {
    let id = UUID()
    let title: String
    let keypointText: String
    let supportingPoints: [String]
}

extension TraineeGuideItem: TraineeGuideRepresentable {}

struct TraineeGuideSectionView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    let item: any TraineeGuideRepresentable
    let title: String
    let currentSectionIndex: Int
    let totalSections: Int
    let accentColor: Color
    let onDismiss: () -> Void
    let onUnderstood: () -> Void

    private var pointRows: [TraineeGuidePointRow] {
        item.supportingPoints.enumerated().map { index, text in
            TraineeGuidePointRow(
                id: index,
                slot: QuizChoiceSlot(rawValue: index) ?? .first,
                text: text
            )
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            TraineeProgressHeader(
                title: title,
                currentSectionIndex: currentSectionIndex,
                totalSections: totalSections,
                phase: .guide,
                accentColor: accentColor,
                onHintTap: {
                    // ガイド中はヒント非表示のため、実質呼ばれない
                },
                onDismiss: onDismiss
            )
            .padding(.horizontal, 22 * scale)
            .padding(.top, 16 * scale)

            Spacer()
                .frame(height: 10 * scale)
            
            VStack(spacing: 20 * scale) {
                VStack(alignment: .leading, spacing: 14 * scale) {
                    HStack(spacing: 8 * scale) {
                        ZStack {
                            Circle()
                                .fill(AppColor.Mint.vivid)
                                .frame(width: 30 * scale, height: 30 * scale)
                            Image(systemName: "star.fill")
                                .font(.system(size: 14 * scale, weight: .bold))
                                .foregroundColor(.white)
                        }

                        Text("Keypoint")
                            .font(.system(size: 20 * scale, weight: .heavy))
                            .foregroundColor(AppColor.Mint.vivid)
                    }

                    Text(item.keypointText)
                        .font(.system(size: 20 * scale))
                        .foregroundColor(.black.opacity(0.85))
                        .multilineTextAlignment(.leading)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 16 * scale)
                        .padding(.vertical, 20 * scale)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14 * scale))
                }
                .padding(16 * scale)
                .background(AppColor.Lime.pastel)
                .clipShape(RoundedRectangle(cornerRadius: 20 * scale))

                Spacer()
                    .frame(height: 0 * scale)
                
                VStack(alignment: .leading, spacing: 24 * scale) {
                    ForEach(pointRows) { row in
                        HStack(alignment: .center, spacing: 14 * scale) {
                            Capsule()
                                .fill(row.slot.color)
                                .frame(width: 19 * scale)
                                .frame(minHeight: 60 * scale)
                                .padding(.leading, 10 * scale)

                            Text(row.text)
                                .font(.system(size: 19 * scale))
                                .foregroundColor(.black.opacity(0.85))
                                .fixedSize(horizontal: false, vertical: true)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                    }
                }
            }
            .padding(.horizontal, 20 * scale)
            .padding(.top, 20 * scale)
            .padding(.bottom, 20 * scale)
            

            Spacer()
                .frame(height: 10 * scale)
            
            Button(action: onUnderstood) {
                Text("理解した！！")
                    .font(.system(size: 24 * scale, weight: .heavy))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 16 * scale)
                    .background(AppColor.Blue.bright)
                    .clipShape(Capsule())
            }
            .padding(.horizontal, 20 * scale)
            .padding(.bottom, 20 * scale)
        }
        .background(Color.white)
    }
}

struct GuideContent: View {
    let item: any TraineeGuideRepresentable
    let accentColor: Color
    let scale: CGFloat

    private var pointRows: [TraineeGuidePointRow] {
        item.supportingPoints.enumerated().map { index, text in
            TraineeGuidePointRow(
                id: index,
                slot: QuizChoiceSlot(rawValue: index) ?? .first,
                text: text
            )
        }
    }

    var body: some View {
        VStack(spacing: 20 * scale) {
            VStack(alignment: .leading, spacing: 14 * scale) {
                HStack(spacing: 8 * scale) {
                    ZStack {
                        Circle()
                            .fill(AppColor.Mint.vivid)
                            .frame(width: 30 * scale, height: 30 * scale)
                        Image(systemName: "star.fill")
                            .font(.system(size: 14 * scale, weight: .bold))
                            .foregroundColor(.white)
                    }

                    Text("Keypoint")
                        .font(.system(size: 20 * scale, weight: .heavy))
                        .foregroundColor(AppColor.Mint.vivid)
                }

                Text(item.keypointText)
                    .font(.system(size: 20 * scale))
                    .foregroundColor(.black.opacity(0.85))
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16 * scale)
                    .padding(.vertical, 20 * scale)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14 * scale))
            }
            .padding(16 * scale)
            .background(AppColor.Lime.pastel)
            .clipShape(RoundedRectangle(cornerRadius: 20 * scale))

            VStack(alignment: .leading, spacing: 24 * scale) {
                ForEach(pointRows) { row in
                    HStack(alignment: .center, spacing: 14 * scale) {
                        Capsule()
                            .fill(row.slot.color)
                            .frame(width: 19 * scale)
                            .frame(minHeight: 60 * scale)
                            .padding(.leading, 10 * scale)

                        Text(row.text)
                            .font(.system(size: 19 * scale))
                            .foregroundColor(.black.opacity(0.85))
                            .fixedSize(horizontal: false, vertical: true)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
            }

            Spacer()
                .frame(height: 20 * scale)
        }
    }
}

#Preview("TraineeGuideSectionView - TraineeProgressHeader使用") {
    TraineeGuideSectionView(
        item: TraineeGuideItem(
            title: "地震の基礎知識",
            keypointText: "地震が起きたら、まず机の下に入り頭と体を守ることが最優先です。",
            supportingPoints: [
                "揺れが収まるまで動かないようにしましょう。",
                "外に飛び出すのは大変危険です。",
                "エレベーターは絶対に使用しないでください。"
            ]
        ),
        title: "地震の基礎知識",
        currentSectionIndex: 0,
        totalSections: 4,
        accentColor: AppColor.Blue.vivid,
        onDismiss: { print("閉じるタップ") },
        onUnderstood: { print("理解したタップ") }
    )
}
