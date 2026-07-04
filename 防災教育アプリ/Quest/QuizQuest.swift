//
//  GuideQuiz.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/13.
//

import SwiftUI

// MARK: - Confirmation Quiz Item (選択肢3つ、systemImage optional)

struct ConfirmQuizItem {
    let question: String
    let systemImage: String?   // optional
    let options: [String]      // 3択
    let correctIndex: Int
    let explanation: String
}

// MARK: - Confirmation Quiz Phase

enum ConfirmPhase {
    case question
    case correct
    case incorrect
    case complete
}

// MARK: - Confirmation Quiz Flow

struct ConfirmQuizFlow: View {
    let items: [ConfirmQuizItem]
    let color: Color
    let onComplete: () -> Void

    @State private var queue: [ConfirmQuizItem] = []
    @State private var currentIndex: Int = 0
    @State private var phase: ConfirmPhase = .question
    @State private var selectedAnswer: Int? = nil
    @State private var totalAnswered: Int = 0
    @Environment(\.dismiss) var dismiss

    private let screen = UIScreen.main.bounds

    var current: ConfirmQuizItem? {
        guard currentIndex < queue.count else { return nil }
        return queue[currentIndex]
    }
    
    var progress: Double {
        guard !items.isEmpty else { return 0 }
        return Double(totalAnswered) / Double(items.count)
    }

    var body: some View {
        ZStack {
            color.opacity(0.9).ignoresSafeArea()

            VStack(spacing: 0) {

                // Header
                HStack {
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    Spacer()
                    Text("\(min(totalAnswered + 1, items.count)) / \(items.count)")
                        .font(.system(size: 14, weight: .black, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.8))
                    Spacer()
                    Image(systemName: "list.bullet.clipboard.fill")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .padding(.horizontal, screen.width * 0.05)
                .padding(.top, screen.height * 0.02)
                .padding(.bottom, screen.height * 0.01)

                // Progress gauge
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(.white.opacity(0.25))
                            .frame(height: 10)
                        Capsule()
                            .fill(.white)
                            .frame(width: geo.size.width * progress, height: 10)
                            .animation(.spring(response: 0.5), value: progress)
                    }
                }
                .frame(height: 10)
                .padding(.horizontal, screen.width * 0.05)
                .padding(.bottom, screen.height * 0.02)

                Spacer()
                    .frame(height: screen.height * 0.05)
                
                // Card
                ZStack {
                    switch phase {
                    case .question:
                        if let item = current {
                            ConfirmQuestionCard(item: item, color: color) { index in
                                selectedAnswer = index
                                if index == item.correctIndex {
                                    withAnimation(.spring(response: 0.3)) {
                                        phase = .correct
                                    }
                                } else {
                                    withAnimation(.spring(response: 0.3)) {
                                        phase = .incorrect
                                    }
                                }
                            }
                        }

                    case .correct:
                        if let item = current {
                            ConfirmCorrectCard(item: item, color: color) {
                                advanceNext()
                            }
                            .transition(.opacity.combined(with: .scale(scale: 0.96)))
                            .animation(.spring(response: 0.4, dampingFraction: 0.8), value: phase)
                        }

                    case .incorrect:
                        if let item = current, let answer = selectedAnswer {
                            ConfirmIncorrectCard(item: item, color: color, selectedAnswer: answer) {
                                var transaction = Transaction()
                                transaction.disablesAnimations = true
                                withTransaction(transaction) {
                                    phase = .question
                                }
                            }
                            .transition(.opacity.combined(with: .scale(scale: 0.96)))
                            .animation(.spring(response: 0.4, dampingFraction: 0.8), value: phase)
                        }

                    case .complete:
                        ConfirmCompleteCard(color: color, total: items.count) {
                            onComplete()
                            dismiss()
                        }
                        .transition(.scale(scale: 0.92).combined(with: .opacity))
                        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: phase)
                    }
                }
                .frame(height: screen.height * 0.7)

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
        .onAppear {
            queue = items
        }
    }

    private func advanceNext() {
        totalAnswered += 1
        let nextIndex = currentIndex + 1

        if nextIndex >= queue.count {
            withAnimation(.spring(response: 0.4)) {
                phase = .complete
            }
        } else {
            currentIndex = nextIndex
            selectedAnswer = nil
            var transaction = Transaction()
            transaction.disablesAnimations = true
            withTransaction(transaction) {
                phase = .question
            }
        }
    }
}

// MARK: - Question Card (Kahoot style)

struct ConfirmQuestionCard: View {
    let item: ConfirmQuizItem
    let color: Color
    let onAnswer: (Int) -> Void

    @State private var timeRemaining: Double = 20
    @State private var timer: Timer? = nil
    @State private var timedOut = false

    private let screen = UIScreen.main.bounds

    private let answerColors: [Color] = [
        Color(red: 0.86, green: 0.20, blue: 0.28),
        Color(red: 0.22, green: 0.52, blue: 0.88),
        Color(red: 0.85, green: 0.65, blue: 0.10),
    ]

    private let shapes = ["triangle.fill", "diamond.fill", "circle.fill"]

    var timerColor: Color {
        if timeRemaining > 12 { return Color(red: 0.22, green: 0.72, blue: 0.40) }
        if timeRemaining > 6  { return Color(red: 0.96, green: 0.75, blue: 0.10) }
        return Color(red: 0.86, green: 0.20, blue: 0.28)
    }

    var body: some View {
        VStack(spacing: 0) {

            // MARK: Question + image — one connected block
            VStack(spacing: 0) {

                // Timer bar + count
                HStack(spacing: screen.width * 0.03) {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color(.systemGray5))
                                .frame(height: 10)
                            RoundedRectangle(cornerRadius: 6)
                                .fill(timerColor)
                                .frame(width: geo.size.width * (timeRemaining / 20.0), height: 10)
                                .animation(.linear(duration: 0.1), value: timeRemaining)
                        }
                    }
                    .frame(height: 10)

                    ZStack {
                        Circle()
                            .fill(timerColor)
                            .frame(width: screen.width * 0.1, height: screen.width * 0.1)
                        Text("\(Int(ceil(timeRemaining)))")
                            .font(.system(size: screen.width * 0.038, weight: .black, design: .monospaced))
                            .foregroundStyle(.white)
                    }
                    .frame(width: screen.width * 0.1)
                }
                .padding(.horizontal, screen.width * 0.045)
                .padding(.top, screen.height * 0.018)
                .padding(.bottom, screen.height * 0.018)
                

                // Question text
                Text(item.question)
                    .font(.system(size: screen.width * 0.048, weight: .black, design: .rounded))
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(4)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, screen.width * 0.05)
                    .padding(.bottom, screen.height * 0.02)

                // System image area
                if let sysImg = item.systemImage {
                    Image(systemName: sysImg)
                        .font(.system(size: screen.width * 0.22, weight: .black))
                        .foregroundStyle(color.opacity(0.25))
                        .frame(maxWidth: .infinity)
                        .frame(height: screen.height * 0.16)
                        .background(color.opacity(0.06))
                } else {
                    color.opacity(0.06)
                        .frame(height: screen.height * 0.16)
                }
            }
            .padding(.horizontal, screen.width * 0.045)
            .padding(.bottom, screen.height * 0.025)
            .frame(width: screen.width * 0.92)
            .background(Color(.systemBackground))
            .clipShape(.rect(topLeadingRadius: 28, topTrailingRadius: 28))

            // MARK: Answer buttons — individual rounded cards
            VStack(spacing: screen.height * 0.015) {
                ForEach(item.options.indices, id: \.self) { i in
                    Button {
                        timer?.invalidate()
                        onAnswer(i)
                    } label: {
                        HStack(spacing: screen.width * 0.04) {
                            Image(systemName: shapes[i % shapes.count])
                                .font(.system(size: screen.width * 0.05, weight: .bold))
                                .foregroundStyle(.white.opacity(0.9))
                                .frame(width: screen.width * 0.08)

                            Text(item.options[i])
                                .font(.system(size: screen.width * 0.045, weight: .black, design: .rounded))
                                .foregroundStyle(.white)
                                .multilineTextAlignment(.leading)
                                .lineLimit(2)
                                .fixedSize(horizontal: false, vertical: true)

                            Spacer()
                        }
                        .padding(.horizontal, screen.width * 0.05)
                        .frame(maxWidth: .infinity)
                        .frame(height: screen.height * 0.1)
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(answerColors[i % answerColors.count])
                                .shadow(color: answerColors[i % answerColors.count].opacity(0.4),
                                        radius: 0, x: 0, y: 4)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, screen.width * 0.045)
            .padding(.bottom, screen.height * 0.025)
            .frame(width: screen.width * 0.92)
            .background(Color(.systemBackground))
            .clipShape(.rect(bottomLeadingRadius: 28, bottomTrailingRadius: 28))
        }
        .shadow(color: .black.opacity(0.12), radius: 16, x: 0, y: 6)
        .padding(.horizontal, screen.width * 0.045)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .onAppear { startTimer() }
        .onDisappear { timer?.invalidate() }
    }

    private func startTimer() {
        timeRemaining = 20
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { t in
            if timeRemaining > 0 {
                timeRemaining -= 0.1
            } else {
                t.invalidate()
                timedOut = true
                // time out = treat as wrong answer
                onAnswer(-1)
            }
        }
    }
}

// MARK: - Correct Card

struct ConfirmCorrectCard: View {
    let item: ConfirmQuizItem
    let color: Color
    let onNext: () -> Void

    private let screen = UIScreen.main.bounds

    var body: some View {
        VStack(spacing: 0) {
            // Green top
            ZStack {
                Color(red: 0.15, green: 0.65, blue: 0.30)

                VStack(spacing: screen.height * 0.015) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: screen.width * 0.18, weight: .black))
                        .foregroundStyle(.white)

                    Text("正解！")
                        .font(.system(size: screen.width * 0.072, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .shadow(color: .black.opacity(0.15), radius: 0, x: 0, y: 2)
                }
            }
            .frame(width: screen.width * 0.92)
            .frame(height: screen.height * 0.32)
            .clipShape(.rect(topLeadingRadius: 28, topTrailingRadius: 28))

            // Explanation
            VStack(alignment: .leading, spacing: screen.height * 0.012) {
                HStack(spacing: screen.width * 0.02) {
                    Image(systemName: "info.circle.fill")
                        .foregroundStyle(color)
                    Text("解説")
                        .font(.system(size: screen.width * 0.038, weight: .black, design: .rounded))
                        .foregroundStyle(color)
                }
                Text(item.explanation)
                    .font(.system(size: screen.width * 0.034, weight: .medium))
                    .foregroundStyle(.primary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(screen.width * 0.045)
            .frame(width: screen.width * 0.92, alignment: .leading)

            Spacer()

            Button { onNext() } label: {
                Text("次の問題へ")
                    .font(.system(size: screen.width * 0.044, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: screen.height * 0.062)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color(red: 0.15, green: 0.65, blue: 0.30))
                    )
            }
            .buttonStyle(.plain)
            .padding(.horizontal, screen.width * 0.045)
            .padding(.bottom, screen.height * 0.025)
            .frame(width: screen.width * 0.92)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .shadow(color: .black.opacity(0.1), radius: 16, x: 0, y: 6)
    }
}

// MARK: - Incorrect Card

struct ConfirmIncorrectCard: View {
    let item: ConfirmQuizItem
    let color: Color
    let selectedAnswer: Int
    let onRetry: () -> Void

    private let screen = UIScreen.main.bounds

    var body: some View {
        VStack(spacing: 0) {
            // Red top
            ZStack {
                Color(red: 0.85, green: 0.18, blue: 0.18)

                VStack(spacing: screen.height * 0.012) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: screen.width * 0.16, weight: .black))
                        .foregroundStyle(.white)

                    Text("惜しい！")
                        .font(.system(size: screen.width * 0.068, weight: .black, design: .rounded))
                        .foregroundStyle(.white)

                    HStack(spacing: screen.width * 0.02) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.white.opacity(0.9))
                        Text(item.options[item.correctIndex])
                            .font(.system(size: screen.width * 0.038, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, screen.width * 0.04)
                    .padding(.vertical, screen.height * 0.008)
                    .background(Capsule().fill(.white.opacity(0.2)))
                }
            }
            .frame(width: screen.width * 0.92)
            .frame(height: screen.height * 0.32)
            .clipShape(.rect(topLeadingRadius: 28, topTrailingRadius: 28))

            // Explanation
            VStack(alignment: .leading, spacing: screen.height * 0.012) {
                HStack(spacing: screen.width * 0.02) {
                    Image(systemName: "arrow.counterclockwise.circle.fill")
                        .foregroundStyle(Color(red: 0.85, green: 0.18, blue: 0.18))
                    Text("もう一度挑戦！")
                        .font(.system(size: screen.width * 0.038, weight: .black, design: .rounded))
                        .foregroundStyle(Color(red: 0.85, green: 0.18, blue: 0.18))
                }
                Text(item.explanation)
                    .font(.system(size: screen.width * 0.034, weight: .medium))
                    .foregroundStyle(.primary)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(screen.width * 0.045)
            .frame(width: screen.width * 0.92, alignment: .leading)

            Spacer()

            Button { onRetry() } label: {
                HStack(spacing: screen.width * 0.02) {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: screen.width * 0.042, weight: .black))
                    Text("再挑戦")
                        .font(.system(size: screen.width * 0.044, weight: .black, design: .rounded))
                }
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: screen.height * 0.062)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color(red: 0.85, green: 0.18, blue: 0.18))
                )
            }
            .buttonStyle(.plain)
            .padding(.horizontal, screen.width * 0.045)
            .padding(.bottom, screen.height * 0.025)
            .frame(width: screen.width * 0.92)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        .shadow(color: .black.opacity(0.1), radius: 16, x: 0, y: 6)
    }
}

// MARK: - Complete Card

struct ConfirmCompleteCard: View {
    let color: Color
    let total: Int
    let onDone: () -> Void

    private let screen = UIScreen.main.bounds

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(color)

            // Decorative circles
            Circle()
                .fill(.white.opacity(0.07))
                .frame(width: screen.width * 0.8)
                .offset(x: -screen.width * 0.2, y: -screen.height * 0.15)

            Circle()
                .fill(.white.opacity(0.05))
                .frame(width: screen.width * 0.5)
                .offset(x: screen.width * 0.3, y: screen.height * 0.2)

            VStack(spacing: 0) {

                Spacer()

                // Achievement badge
                ZStack {
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(.white.opacity(0.2))
                        .frame(height: screen.height * 0.07)

                    HStack(spacing: screen.width * 0.025) {
                        Image(systemName: "checkmark.shield.fill")
                            .font(.system(size: screen.width * 0.055, weight: .black))
                            .foregroundStyle(.white)
                        Text("クイズ達成！")
                            .font(.system(size: screen.width * 0.072, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.15), radius: 0, x: 0, y: 2)
                        Image(systemName: "checkmark.shield.fill")
                            .font(.system(size: screen.width * 0.055, weight: .black))
                            .foregroundStyle(.white)
                    }
                }
                .padding(.horizontal, screen.width * 0.05)

                Spacer().frame(height: screen.height * 0.02)

                // Big mascot image
                Image("runningdogsmile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: screen.width * 0.72, height: screen.width * 0.72)
                    .background(
                        Circle()
                            .fill(.white.opacity(0.12))
                            .frame(width: screen.width * 0.76)
                    )

                Spacer()

                Button { onDone() } label: {
                    HStack(spacing: screen.width * 0.02) {
                        Image(systemName: "house.fill")
                            .font(.system(size: screen.width * 0.042, weight: .black))
                        Text("次へ")
                            .font(.system(size: screen.width * 0.044, weight: .black, design: .rounded))
                    }
                    .foregroundStyle(color)
                    .frame(maxWidth: .infinity)
                    .frame(height: screen.height * 0.065)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(.white)
                            .shadow(color: .black.opacity(0.1), radius: 0, x: 0, y: 4)
                    )
                }
                .buttonStyle(.plain)
                .padding(.horizontal, screen.width * 0.045)
                .padding(.bottom, screen.height * 0.028)
            }
        }
        .frame(width: screen.width * 0.92, height: screen.height * 0.65)
    }
}

#Preview {
    NavigationStack {
        ConfirmQuizFlow(
            items: [
                ConfirmQuizItem(
                    question: "地震発生時、まず最初にすべきことは？",
                    systemImage: "house.fill",
                    options: ["すぐ外へ逃げる", "頭を守り机の下へ", "窓を開ける"],
                    correctIndex: 1,
                    explanation: "揺れている間は落下物が危険。まず頭を守り、揺れが収まるまで待ちましょう。"
                ),
                ConfirmQuizItem(
                    question: "火元確認はいつ行うべき？",
                    systemImage: "flame.fill",
                    options: ["揺れている最中", "揺れが収まった直後", "避難してから"],
                    correctIndex: 1,
                    explanation: "揺れが収まったらすぐに火元を確認。二次災害の火災を防ぎます。"
                ),
            ],
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            onComplete: {}
        )
    }
}
