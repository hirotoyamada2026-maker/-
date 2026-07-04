//
//  Quest.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/06/11.
//

import SwiftUI

// MARK: - Guide Quest Data Models
struct GuideLoop {
    let question: GuideQuestion
    let keyPoint: String
    let additionalFacts: [String]
}

struct GuideQuestSection {
    let id: String
    let title: String
    let subtitle: String
    let icon: String
    let color: Color
    let loops: [GuideLoop]
    let confirmItems: [ConfirmQuizItem]
}
struct GuideQuestion {
    let text: String
    let options: [String]        // 3択
    let correctIndex: Int
    let explanation: String
}

// MARK: - Guide Quest Content (地震サンプル)

// MARK: - Guide Phase

enum GuidePhase {
    case question
    case result
    case keypoint
    case cheerful
    case complete
}

// MARK: - Guide Quest Flow

struct GuideQuestFlow: View {
    let sections: [GuideQuestSection]
    let questID: String
    let color: Color
    let onComplete: () -> Void

    @State private var currentIndex = 0
    @State private var currentLoopIndex = 0
    @State private var phase: GuidePhase = .question
    @State private var selectedAnswer: Int? = nil
    @State private var showConfirm: Bool = false
    @Environment(\.dismiss) var dismiss

    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    var currentSection: GuideQuestSection? {
        guard currentIndex < sections.count else { return nil }
        return sections[currentIndex]
    }

    var body: some View {
        ZStack {
            color.opacity(0.85)
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // Title
                if let sec = currentSection {
                    Text(sec.title)
                        .font(.system(size: w * 0.076, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .shadow(color: .black.opacity(0.15), radius: 0, x: 0, y: 1)
                        .padding(.top, h * 0.02)
                        .padding(.horizontal, w * 0.04)
                        .padding(.bottom, h * 0.046)
                }

                // Card
                ZStack {
                    Group {
                        switch phase {
                        case .question:
                            if let sec = currentSection,
                               currentLoopIndex < sec.loops.count {
                                GuideQuestionCard(
                                    sec: sec,
                                    loop: sec.loops[currentLoopIndex],
                                    color: color
                                ) { index in
                                    selectedAnswer = index
                                    withAnimation(.spring(response: 0.3)) { phase = .result }
                                }
                                .transition(.asymmetric(
                                    insertion: .move(edge: .trailing).combined(with: .opacity),
                                    removal: .move(edge: .leading).combined(with: .opacity)
                                ))
                            }

                        case .result:
                            if let sec = currentSection,
                               let answer = selectedAnswer,
                               currentLoopIndex < sec.loops.count {
                                GuideResultCard(
                                    sec: sec,
                                    loop: sec.loops[currentLoopIndex],
                                    color: color,
                                    selectedAnswer: answer
                                ) {
                                    withAnimation(.spring(response: 0.4)) { phase = .keypoint }
                                }
                                .transition(.opacity.combined(with: .scale(scale: 0.97)))
                            }

                        case .keypoint:
                            if let sec = currentSection,
                               currentLoopIndex < sec.loops.count {
                                GuideKeypointCard(
                                    sec: sec,
                                    loop: sec.loops[currentLoopIndex],
                                    color: color
                                ) {
                                    withAnimation(.spring(response: 0.4)) {
                                        if currentLoopIndex < sec.loops.count - 1 {
                                            currentLoopIndex += 1
                                            selectedAnswer = nil
                                            phase = .question
                                        } else {
                                            phase = .cheerful
                                        }
                                    }
                                }
                                .transition(.opacity.combined(with: .scale(scale: 0.97)))
                            }

                        case .cheerful:
                            GuideCheerfulCard(color: color) {
                                showConfirm = true
                            }
                            .transition(.scale(scale: 0.92).combined(with: .opacity))

                        case .complete:
                            GuideCompleteCard(
                                color: color,
                                onDone: {
                                    onComplete()
                                    dismiss()
                                }
                            )
                            .transition(.scale(scale: 0.92).combined(with: .opacity))
                        }
                    }
                    .animation(.spring(response: 0.4, dampingFraction: 0.8), value: phase)
                }
                .frame(height: h * 0.65)

                Spacer()

                // Progress bar
                HStack(spacing: 5) {
                    ForEach(sections.indices, id: \.self) { i in
                        if i < currentIndex {
                            Capsule()
                                .fill(Color.white)
                                .frame(height: 10)
                                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: currentIndex)
                        } else if i == currentIndex {
                            HStack(spacing: 3) {
                                ForEach(sections[i].loops.indices, id: \.self) { loopI in
                                    Capsule()
                                        .fill(loopI < currentLoopIndex
                                              ? Color.white
                                              : loopI == currentLoopIndex
                                              ? Color.white.opacity(0.75)
                                              : Color.white.opacity(0.22))
                                        .frame(height: 10)
                                        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: currentLoopIndex)
                                }
                                if phase == .cheerful || phase == .complete {
                                    Capsule()
                                        .fill(Color.white)
                                        .frame(height: 10)
                                }
                            }
                        } else {
                            Capsule()
                                .fill(Color.white.opacity(0.22))
                                .frame(height: 10)
                                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: currentIndex)
                        }
                    }
                }
                .padding(.horizontal, w * 0.05)
                .padding(.bottom, h * 0.02)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
        }
        .fullScreenCover(isPresented: $showConfirm) {
            if let sec = currentSection {
                NavigationStack {
                    ConfirmQuizFlow(
                        items: sec.confirmItems,
                        color: color,
                        onComplete: {
                            showConfirm = false
                            withAnimation(.spring(response: 0.4)) {
                                if currentIndex < sections.count - 1 {
                                    currentIndex += 1
                                    currentLoopIndex = 0
                                    selectedAnswer = nil
                                    phase = .question
                                } else {
                                    phase = .complete
                                }
                            }
                        }
                    )
                }
            }
        }
    }
}

// MARK: - Shared answer colors

private func answerColor(index: Int) -> Color {
    [
        Color(red: 0.95, green: 0.25, blue: 0.35),
        Color(red: 0.96, green: 0.75, blue: 0.10),
        Color(red: 0.22, green: 0.72, blue: 0.40),
    ][index % 3]
}

// MARK: - Card wrapper

private struct GuideCardWrapper<Content: View>: View {
    let content: Content
    private let screen = UIScreen.main.bounds
    private var w: CGFloat { screen.width }
    private var h: CGFloat { screen.height }

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .frame(width: w * 0.92, height: h * 0.68)
            .background(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .fill(.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 28, style: .continuous)
                            .stroke(Color(.systemGray5), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.08), radius: 20, x: 0, y: 8)
            )
    }
}
 
// MARK: - #1 Question Card

struct GuideQuestionCard: View {
    let sec: GuideQuestSection
    let loop: GuideLoop
    let color: Color
    let onAnswer: (Int) -> Void

    private let screen = UIScreen.main.bounds

    var body: some View {
        GuideCardWrapper {
            VStack(spacing: 0) {
                ZStack {
                    RoundedRectangle(cornerRadius: 0)
                        .fill(color.opacity(0.1))
                    VStack(spacing: screen.height * 0.025) {
                        HStack {
                            Image(systemName: "clock.fill")
                                .font(.system(size: screen.width * 0.032, weight: .bold, design: .rounded))
                                .foregroundStyle(color)
                            Text("まず、考えてみよう…")
                                .font(.system(size: screen.width * 0.042, weight: .bold, design: .rounded))
                                .foregroundStyle(color)
                        }
                        Text(loop.question.text)
                            .font(.system(size: screen.width * 0.052, weight: .black, design: .rounded))
                            .foregroundStyle(.primary)
                            .multilineTextAlignment(.center)
                            .lineLimit(4)
                            .fixedSize(horizontal: false, vertical: true)
                            .padding(.horizontal, screen.width * 0.04)
                    }
                    .padding(.vertical, screen.height * 0.025)
                }
                .frame(maxWidth: .infinity)
                .frame(height: screen.height * 0.25)
                .clipShape(.rect(topLeadingRadius: 28, bottomLeadingRadius: 0,
                                 bottomTrailingRadius: 0, topTrailingRadius: 28))

                VStack(spacing: screen.height * 0.03) {
                    ForEach(loop.question.options.indices, id: \.self) { i in
                        Button { onAnswer(i) } label: {
                            HStack(spacing: screen.width * 0.03) {
                                ZStack {
                                    Circle()
                                        .fill(answerColor(index: i))
                                        .frame(width: screen.width * 0.08, height: screen.width * 0.08)
                                    Text("\(i + 1)")
                                        .font(.system(size: screen.width * 0.036, weight: .black, design: .rounded))
                                        .foregroundStyle(.white)
                                }
                                Text(loop.question.options[i])
                                    .font(.system(size: screen.width * 0.036, weight: .bold, design: .rounded))
                                    .foregroundStyle(.primary)
                                    .multilineTextAlignment(.leading)
                                    .lineLimit(3)
                                    .fixedSize(horizontal: false, vertical: true)
                                Spacer()
                            }
                            .padding(.horizontal, screen.width * 0.035)
                            .padding(.vertical, screen.height * 0.016)
                            .frame(height: screen.height * 0.08)
                            .background(
                                RoundedRectangle(cornerRadius: 14, style: .continuous)
                                    .fill(answerColor(index: i).opacity(0.06))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                                            .stroke(answerColor(index: i).opacity(0.25), lineWidth: 2)
                                    )
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, screen.width * 0.045)
                .padding(.top, screen.height * 0.04)

                Spacer()
            }
        }
    }
}

// MARK: - #2 Result Card

struct GuideResultCard: View {
    let sec: GuideQuestSection
    let loop: GuideLoop
    let color: Color
    let selectedAnswer: Int
    let onNext: () -> Void

    private let screen = UIScreen.main.bounds
    var isCorrect: Bool { selectedAnswer == loop.question.correctIndex }

    var body: some View {
        GuideCardWrapper {
            VStack(spacing: 0) {
                ZStack {
                    RoundedRectangle(cornerRadius: 0)
                        .fill(isCorrect
                              ? Color(red: 0.88, green: 0.98, blue: 0.88)
                              : Color(red: 0.99, green: 0.90, blue: 0.90))
                    VStack(spacing: screen.height * 0.018) {
                        Text(isCorrect ? "🎉 正解！よくできた！" : "惜しい！正解は・・")
                            .font(.system(size: screen.width * 0.062, weight: .black, design: .rounded))
                            .foregroundStyle(isCorrect
                                             ? Color(red: 0.15, green: 0.55, blue: 0.25)
                                             : Color(red: 0.75, green: 0.15, blue: 0.15))
                        HStack(spacing: screen.width * 0.02) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(Color(red: 0.15, green: 0.55, blue: 0.25))
                            Text(loop.question.options[loop.question.correctIndex])
                                .font(.system(size: screen.width * 0.046, weight: .black, design: .rounded))
                                .foregroundStyle(Color(red: 0.10, green: 0.40, blue: 0.18))
                        }
                        .padding(.horizontal, screen.width * 0.035)
                        .padding(.vertical, screen.height * 0.01)
                        .background(Capsule().fill(.white.opacity(0.6)))
                    }
                    .padding(.vertical, screen.height * 0.025)
                }
                .frame(maxWidth: .infinity)
                .frame(height: screen.height * 0.28)
                .clipShape(.rect(topLeadingRadius: 28, bottomLeadingRadius: 0,
                                 bottomTrailingRadius: 0, topTrailingRadius: 28))

                VStack(alignment: .leading, spacing: screen.height * 0.012) {
                    HStack(spacing: screen.width * 0.015) {
                        Image(systemName: "info.circle.fill")
                            .foregroundStyle(color)
                        Text("解説")
                            .font(.system(size: screen.width * 0.036, weight: .black, design: .rounded))
                            .foregroundStyle(color)
                    }
                    Text(loop.question.explanation)
                        .font(.system(size: screen.width * 0.037, weight: .medium))
                        .foregroundStyle(.primary)
                        .lineSpacing(4)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(screen.width * 0.045)

                Spacer()

                Button { onNext() } label: {
                    Text("了解")
                        .font(.system(size: screen.width * 0.042, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: screen.height * 0.062)
                        .background(RoundedRectangle(cornerRadius: 14).fill(color))
                }
                .buttonStyle(.plain)
                .padding(.horizontal, screen.width * 0.045)
                .padding(.bottom, screen.height * 0.025)
            }
        }
    }
}

// MARK: - #3 Keypoint Card

struct GuideKeypointCard: View {
    let sec: GuideQuestSection
    let loop: GuideLoop
    let color: Color
    let onNext: () -> Void

    private let screen = UIScreen.main.bounds

    var body: some View {
        GuideCardWrapper {
            VStack(spacing: 0) {
                ZStack {
                    color.opacity(0.1)
                    HStack(spacing: screen.width * 0.015) {
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundStyle(color)
                            .font(.system(size: screen.width * 0.052, weight: .bold))
                        Text(loop.question.options[loop.question.correctIndex])
                            .font(.system(size: screen.width * 0.05, weight: .black))
                            .foregroundStyle(.primary)
                    }
                    .padding(.vertical, screen.height * 0.018)
                }
                .frame(maxWidth: .infinity)
                .frame(height: screen.height * 0.135)
                .clipShape(.rect(topLeadingRadius: 28, bottomLeadingRadius: 0,
                                 bottomTrailingRadius: 0, topTrailingRadius: 28))

                VStack(spacing: screen.height * 0.016) {
                    VStack(alignment: .leading, spacing: screen.height * 0.01) {
                        HStack(spacing: screen.width * 0.012) {
                            Image(systemName: "star.fill")
                                .font(.system(size: screen.width * 0.028, weight: .bold))
                                .foregroundStyle(Color(red: 0.75, green: 0.45, blue: 0.05))
                            Text("KEYPOINT")
                                .font(.system(size: screen.width * 0.028, weight: .black, design: .rounded))
                                .foregroundStyle(Color(red: 0.75, green: 0.45, blue: 0.05))
                                .tracking(1)
                        }
                        Text(loop.keyPoint)
                            .font(.system(size: screen.width * 0.044, weight: .black, design: .rounded))
                            .foregroundStyle(Color(red: 0.55, green: 0.28, blue: 0.02))
                            .lineSpacing(4)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(screen.width * 0.04)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(red: 1.0, green: 0.93, blue: 0.72))
                            .overlay(
                                RoundedRectangle(cornerRadius: 16, style: .continuous)
                                    .stroke(Color(red: 0.96, green: 0.75, blue: 0.30), lineWidth: 2)
                            )
                    )

                    VStack(alignment: .leading, spacing: screen.height * 0.012) {
                        Text("他に知っておくべき知識は")
                            .font(.system(size: screen.width * 0.030, weight: .bold, design: .rounded))
                            .foregroundStyle(.secondary)
                        ForEach(loop.additionalFacts, id: \.self) { fact in
                            HStack(alignment: .top, spacing: screen.width * 0.025) {
                                Circle()
                                    .fill(color)
                                    .frame(width: 7, height: 7)
                                    .padding(.top, 6)
                                Text(fact)
                                    .font(.system(size: screen.width * 0.032, weight: .medium))
                                    .foregroundStyle(.primary)
                                    .lineSpacing(2)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                    .padding(screen.width * 0.04)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .fill(Color(.systemGray6))
                    )
                }
                .padding(screen.width * 0.04)

                Spacer()

                Button { onNext() } label: {
                    Text("理解した！")
                        .font(.system(size: screen.width * 0.042, weight: .black, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: screen.height * 0.062)
                        .background(RoundedRectangle(cornerRadius: 14).fill(color))
                }
                .buttonStyle(.plain)
                .padding(.horizontal, screen.width * 0.045)
                .padding(.bottom, screen.height * 0.025)
            }
        }
    }
}

// MARK: - #4 Cheerful Card

struct GuideCheerfulCard: View {
    let color: Color
    let onNext: () -> Void

    private let screen = UIScreen.main.bounds

    private let messages = [
        "お見事！", "スーパー！", "いい判断だ！",
        "頼もしい！", "防災力アップ！", "冷静な判断！"
    ]

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(color)

            Circle()
                .fill(.white.opacity(0.08))
                .frame(width: screen.width * 0.7)
                .offset(x: screen.width * 0.15, y: -screen.height * 0.1)

            Circle()
                .fill(.white.opacity(0.05))
                .frame(width: screen.width * 0.5)
                .offset(x: -screen.width * 0.2, y: screen.height * 0.15)

            VStack(spacing: 0) {
                Spacer()

                Image("happydog")
                    .resizable()
                    .scaledToFit()
                    .frame(width: screen.width * 0.58, height: screen.width * 0.58)
                    .background(
                        Circle()
                            .fill(.white.opacity(0.15))
                            .frame(width: screen.width * 0.62, height: screen.width * 0.62)
                    )
                    .shadow(color: .black.opacity(0.1), radius: 10, x: 0, y: 5)

                Spacer().frame(height: screen.height * 0.028)

                Text(messages.randomElement() ?? "お見事！")
                    .font(.system(size: screen.width * 0.11, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.15), radius: 0, x: 0, y: 2)

                Spacer()

                Button { onNext() } label: {
                    HStack(spacing: screen.width * 0.02) {
                        Text("確認テストへ")
                            .font(.system(size: screen.width * 0.048, weight: .black, design: .rounded))
                        Image(systemName: "arrow.right.circle.fill")
                            .font(.system(size: screen.width * 0.048, weight: .black))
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

// MARK: - #5 Complete Card

struct GuideCompleteCard: View {
    let color: Color
    let onDone: () -> Void

    private let screen = UIScreen.main.bounds

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(color)

            Circle()
                .fill(.white.opacity(0.08))
                .frame(width: screen.width * 0.8)
                .offset(x: -screen.width * 0.2, y: -screen.height * 0.12)

            Circle()
                .fill(.white.opacity(0.05))
                .frame(width: screen.width * 0.55)
                .offset(x: screen.width * 0.25, y: screen.height * 0.18)

            VStack(spacing: 0) {
                Spacer()

                ZStack {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(.white.opacity(0.2))
                        .frame(height: screen.height * 0.065)

                    HStack(spacing: screen.width * 0.025) {
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: screen.width * 0.06, weight: .black))
                            .foregroundStyle(.white)
                        Text("COMPLETE!")
                            .font(.system(size: screen.width * 0.068, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                            .shadow(color: .black.opacity(0.12), radius: 0, x: 0, y: 2)
                        Image(systemName: "checkmark.seal.fill")
                            .font(.system(size: screen.width * 0.06, weight: .black))
                            .foregroundStyle(.white)
                    }
                }
                .padding(.horizontal, screen.width * 0.045)

                Spacer().frame(height: screen.height * 0.022)

                Image("runningdogsmile")
                    .resizable()
                    .scaledToFit()
                    .frame(width: screen.width * 0.56, height: screen.width * 0.56)
                    .background(
                        Circle()
                            .fill(.white.opacity(0.12))
                            .frame(width: screen.width * 0.60)
                    )

                Spacer().frame(height: screen.height * 0.02)

                Text("全クエスト完了！")
                    .font(.system(size: screen.width * 0.072, weight: .black, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.12), radius: 0, x: 0, y: 1)

                Spacer().frame(height: screen.height * 0.008)

                Text("防災力がレベルアップした！")
                    .font(.system(size: screen.width * 0.044, weight: .bold, design: .rounded))
                    .foregroundStyle(.white.opacity(0.85))
                    .multilineTextAlignment(.center)

                Spacer()

                Button { onDone() } label: {
                    HStack(spacing: screen.width * 0.02) {
                        Image(systemName: "house.fill")
                            .font(.system(size: screen.width * 0.044, weight: .black))
                        Text("ホームへ")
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

// MARK: - Preview

#Preview {
    NavigationStack {
        GuideQuestFlow(
            sections: GuideQuestContent.earthquake,
            questID: "gq_eq_0",
            color: Color(red: 0.98, green: 0.55, blue: 0.22),
            onComplete: {}
        )
    }
}
