//
//  QuizResultView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/02/14.
//
import SwiftUI

struct QuizResultView<Quiz: QuizDisplayable, Destination: View>: View {
    let quizType: Quiz
    let backDestination: Destination

    @Environment(\.currentScreen) var currentScreen
    @Environment(\.score) var score
    @Environment(\.totalQuestions) var totalQuestions

    private let screen = UIScreen.main.bounds

    init(
        quizType: Quiz,
        @ViewBuilder backDestination: () -> Destination
    ) {
        self.quizType = quizType
        self.backDestination = backDestination()
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    quizType.color.opacity(0.18),
                    Color.white
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: screen.height * 0.03) {
                HStack(spacing: 12) {
                    Image(systemName: quizType.icon)
                        .font(.system(size: screen.height * 0.035, weight: .bold))
                        .foregroundStyle(quizType.color)
                        .frame(width: 48, height: 48)
                        .background(quizType.color.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 14))

                    VStack(alignment: .leading, spacing: 4) {
                        Text(quizType.name)
                            .font(.system(size: screen.height * 0.028, weight: .bold))
                        Text("結果")
                            .font(.system(size: screen.height * 0.018, weight: .medium))
                            .foregroundStyle(.secondary)
                    }

                    Spacer()
                }
                .padding(.horizontal)

                VStack(spacing: 12) {
                    Text("スコア")
                        .font(.system(size: screen.height * 0.018, weight: .semibold))
                        .foregroundStyle(.secondary)

                    Text("\(score.wrappedValue)")
                        .font(.system(size: screen.height * 0.065, weight: .bold))
                        .foregroundStyle(.primary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, screen.height * 0.03)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(.white)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 6)
                )
                .padding(.horizontal)

                NavigationLink {
                    backDestination
                } label: {
                    Text("戻る")
                        .font(.system(size: screen.height * 0.03, weight: .bold))
                        .frame(maxWidth: .infinity, minHeight: 50)
                        .background(quizType.color)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
                .simultaneousGesture(
                    TapGesture().onEnded {
                        score.wrappedValue = 0
                        totalQuestions.wrappedValue = 0
                    }
                )
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, screen.height * 0.05)
        }
        .navigationBarBackButtonHidden(true)
        .onDisappear {
            score.wrappedValue = 0
            totalQuestions.wrappedValue = 0
        }
    }
}

