//
//  QuizStartView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/05.
//

import SwiftUI

struct QuizStartView<Quiz: QuizDisplayable, Destination: View>: View {
    let quizType: Quiz
    let destination: Destination
    var onDismiss: (() -> Void)? = nil

    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var pointStore: PointStore

    @Binding var currentScreen: Screen
    @Binding var score: Int
    @Binding var totalQuestions: Int

    @State private var goToQuiz = false

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    init(
        quizType: Quiz,
        currentScreen: Binding<Screen>,
        score: Binding<Int>,
        totalQuestions: Binding<Int>,
        onDismiss: (() -> Void)? = nil,
        @ViewBuilder destination: () -> Destination
    ) {
        self.quizType = quizType
        self._currentScreen = currentScreen
        self._score = score
        self._totalQuestions = totalQuestions
        self.onDismiss = onDismiss
        self.destination = destination()
    }

    private let rules: [(icon: String, text: String)] = [
        ("10.circle.fill", "10問出題されます"),
        ("star.fill",      "1問正解で1000pt獲得"),
        ("flame.fill",     "連続正解でボーナスpt +10%"),
        ("clock.fill",     "制限時間はありません"),
    ]

    var body: some View {
        ZStack {
            // Popup card
            VStack(spacing: 0) {

                // MARK: Top color banner
                ZStack(alignment: .bottomLeading) {
                    LinearGradient(
                        colors: [quizType.color, quizType.color.opacity(0.7)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )

                    Image(systemName: quizType.icon)
                        .font(.system(size: w * 0.28, weight: .black))
                        .foregroundStyle(.white.opacity(0.07))
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .trailing)
                        .padding(.trailing, 12)

                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Text(quizType.name)
                                .font(.system(size: w * 0.06, weight: .heavy, design: .rounded))
                                .foregroundStyle(.white)
                            Spacer()
                            Button {
                                onDismiss?()
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 26))
                                    .foregroundStyle(.white.opacity(0.7))
                            }
                        }
                        Text(quizType.subtitle)
                            .font(.system(size: w * 0.03, weight: .medium))
                            .foregroundStyle(.white.opacity(0.85))
                            .lineLimit(2)
                        
                        Spacer().frame(height: h * 0.01)
                    }
                    .padding(18)
                }
                .frame(height: h * 0.16)

                Divider()

                // MARK: Rules list
                VStack(spacing: 0) {
                    ForEach(rules.indices, id: \.self) { i in
                        HStack(spacing: 12) {
                            Image(systemName: rules[i].icon)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundStyle(quizType.color)
                                .frame(width: 28)

                            Text(rules[i].text)
                                .font(.system(size: w * 0.038, weight: .semibold, design: .rounded))
                                .foregroundStyle(.primary)

                            Spacer()

                            Text("\(i + 1)")
                                .font(.system(size: 11, weight: .heavy, design: .monospaced))
                                .foregroundStyle(quizType.color)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 3)
                                .background(Capsule().fill(quizType.color.opacity(0.12)))
                        }
                        .padding(.horizontal, 20)
                        .padding(.vertical, 13)

                        if i < rules.count - 1 {
                            Divider().padding(.leading, 60)
                        }
                    }
                }
                .background(Color(.systemBackground))

                Divider()

                Button {
                    goToQuiz = true
                } label: {
                    HStack(spacing: 10) {
                        Image(systemName: "play.fill")
                            .font(.system(size: 15, weight: .bold))
                        Text("クイズをスタート")
                            .font(.system(size: w * 0.045, weight: .heavy, design: .rounded))
                    }
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: h * 0.065)
                    .background(quizType.color)
                }
                .buttonStyle(.plain)

                // Add to the ZStack or VStack:
                .navigationDestination(isPresented: $goToQuiz) {
                    destination
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .padding(.horizontal, 20)
            .shadow(color: .black.opacity(0.25), radius: 30, x: 0, y: 10)
        }
        .navigationBarBackButtonHidden(true)
    }
}

// MARK: - QuizStartItem

struct QuizStartItem: Identifiable, Equatable {
    let id = UUID()
    let startView: AnyView

    static func == (lhs: QuizStartItem, rhs: QuizStartItem) -> Bool {
        lhs.id == rhs.id
    }
}
