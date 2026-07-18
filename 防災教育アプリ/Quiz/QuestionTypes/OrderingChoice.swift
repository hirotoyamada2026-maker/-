//
//  OrderingChoice.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/10.
//

import SwiftUI
import CoreTransferable

// MARK: - 並べ替え対象の1項目
struct OrderableItem: Identifiable, Equatable, Codable, Transferable {
    let id: UUID
    let text: String

    init(id: UUID = UUID(), text: String) {
        self.id = id
        self.text = text
    }
    static var transferRepresentation: some TransferRepresentation {
        CodableRepresentation(for: OrderableItem.self, contentType: .data)
    }
}

// MARK: - 順序並べ替え問題 Representable
protocol OrderingQuizRepresentable {
    var id: UUID { get }
    var promptText: String { get }
    var items: [OrderableItem] { get }
    var correctOrder: [UUID] { get }
    var explanation: String { get }
    var question: String { get }
}

extension OrderingQuizRepresentable {
    var question: String { promptText }

    func isCorrect(_ orderedIDs: [UUID]) -> Bool {
        orderedIDs == correctOrder
    }

    var shuffledInitialOrder: [UUID] {
        items.map(\.id).shuffled()
    }
}

// MARK: - VETERAN 順序並べ替え問題 Item
struct VeteranOrderingQuizItem: OrderingQuizRepresentable, Identifiable {
    let id: UUID
    let promptText: String
    let items: [OrderableItem]
    let correctOrder: [UUID]
    let explanation: String
    let hintText: String

    init(
        id: UUID = UUID(),
        promptText: String,
        items: [OrderableItem],
        correctOrder: [UUID],
        explanation: String,
        hintText: String
    ) {
        self.id = id
        self.promptText = promptText
        self.items = items
        self.correctOrder = correctOrder
        self.explanation = explanation
        self.hintText = hintText
    }
}

// MARK: - 並べ替え1行の見た目状態
enum OrderingRowState {
    case normal
    case correctPosition
    case incorrectPosition
}

struct OrderingItemRow: View {
    let text: String
    let slot: QuizChoiceSlot
    let state: OrderingRowState
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        HStack(spacing: 12 * scale) {
            Text(text)
                .font(.system(size: 18 * scale, weight: .semibold))
                .foregroundColor(.black)
                .frame(maxWidth: .infinity, alignment: .leading)

            Image(systemName: "line.3.horizontal")
                .font(.system(size: 20 * scale, weight: .bold))
                .foregroundColor(.black.opacity(0.75))
        }
        .padding(.horizontal, 22 * scale)
        .frame(minHeight: 58 * scale)
        .padding(.vertical, 10 * scale)
        .lineLimit(2)
        .background(backgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: 15 * scale, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 15 * scale, style: .continuous)
                .stroke(borderColor, lineWidth: borderWidth * scale)
        )
        // 背景色だけの余白部分もドラッグの掴み判定に含める。
        // これがないと見た目上はボタンの内側でも、透明な部分は掴めないことがある。
        .contentShape(RoundedRectangle(cornerRadius: 15 * scale, style: .continuous))
    }

    private var backgroundColor: Color {
        switch state {
        case .normal:            return slot.color
        case .correctPosition:   return Color.green.opacity(0.4)
        case .incorrectPosition: return Color.red.opacity(0.4)
        }
    }

    private var borderColor: Color {
        switch state {
        case .correctPosition:   return .green
        case .incorrectPosition: return .red
        default:                 return .clear
        }
    }

    private var borderWidth: CGFloat {
        state == .correctPosition || state == .incorrectPosition ? 3 : 0
    }
}

// MARK: - 並べ替えドロップ処理
struct OrderingItemDropDelegate: DropDelegate {
    let targetID: UUID
    let orderedItemIDs: [UUID]
    @Binding var draggedItemID: UUID?
    let onReorder: ([UUID]) -> Void

    func dropEntered(info: DropInfo) {
        guard let draggedItemID,
              draggedItemID != targetID,
              let fromIndex = orderedItemIDs.firstIndex(of: draggedItemID),
              let toIndex = orderedItemIDs.firstIndex(of: targetID) else { return }

        var newOrder = orderedItemIDs
        newOrder.move(
            fromOffsets: IndexSet(integer: fromIndex),
            toOffset: toIndex > fromIndex ? toIndex + 1 : toIndex
        )
        onReorder(newOrder)
    }

    func dropUpdated(info: DropInfo) -> DropProposal? {
        DropProposal(operation: .move)
    }

    func performDrop(info: DropInfo) -> Bool {
        draggedItemID = nil
        return true
    }
}

struct OrderingQuestionContent: View {
    let item: any OrderingQuizRepresentable
    let currentIndex: Int
    let totalCount: Int
    let phase: FourChoiceQuizPhase
    let orderedItemIDs: [UUID]
    let accentColor: Color
    let scale: CGFloat
    let onReorder: ([UUID]) -> Void

    @State private var draggingItem: OrderableItem?

    var body: some View {
        VStack(spacing: 30 * scale) {
            QuestionCard(
                question: item.promptText,
                questionText: "正しい順番に並び替えよう",
                currentIndex: currentIndex,
                totalCount: totalCount,
                accentColor: accentColor,
                height: 80
            )
            
            VStack(spacing: 12 * scale) {
                ForEach(Array(orderedItems.enumerated()), id: \.element.id) { index, orderableItem in
                    rowContent(for: orderableItem, at: index)
                        .modifier(
                            OrderingDragModifier(
                                isEnabled: phase == .question,
                                orderableItem: orderableItem,
                                index: index,
                                rowBuilder: { rowContent(for: orderableItem, at: index) },
                                onDragStart: { draggingItem = orderableItem },
                                onDropComplete: { draggingItem = nil },
                                onTargeted: { isTargeted in
                                    moveIfNeeded(isTargeted: isTargeted, target: orderableItem, toIndex: index)
                                }
                            )
                        )
                }
                
                Spacer()
            }
        }
    }

    // MARK: - 表示用データ

    private var orderedItems: [OrderableItem] {
        orderedItemIDs.compactMap { id in item.items.first(where: { $0.id == id }) }
    }

    private func rowContent(for orderableItem: OrderableItem, at index: Int) -> some View {
        OrderingItemRow(
            text: orderableItem.text,
            slot: slot(for: orderableItem.id),
            state: rowState(for: orderableItem.id, atDisplayedIndex: index)
        )
    }

    /// 色はアイテムそのものに固定する。表示位置(orderedItemIDs内の順序)ではなく、
    /// データ定義順(item.items内での位置)を色のキーにすることで、
    /// ドラッグで場所が変わっても各アイテムの色は変わらない。
    private func slot(for id: UUID) -> QuizChoiceSlot {
        let originalIndex = item.items.firstIndex(where: { $0.id == id }) ?? 0
        return QuizChoiceSlot(rawValue: originalIndex % 4) ?? .first
    }

    // MARK: - ドラッグ中にターゲットへ重なるたびに並びを更新

    private func moveIfNeeded(isTargeted: Bool, target: OrderableItem, toIndex: Int) {
        guard phase == .question,
              isTargeted,
              let draggingItem,
              draggingItem.id != target.id,
              let fromIndex = orderedItemIDs.firstIndex(of: draggingItem.id) else { return }

        var newOrder = orderedItemIDs
        withAnimation(.bouncy) {
            newOrder.move(
                fromOffsets: IndexSet(integer: fromIndex),
                toOffset: toIndex > fromIndex ? toIndex + 1 : toIndex
            )
        }
        onReorder(newOrder)
    }

    private func rowState(for id: UUID, atDisplayedIndex index: Int) -> OrderingRowState {
        switch phase {
        case .question:
            return .normal
        case .correct, .incorrect, .complete:
            guard item.correctOrder.indices.contains(index) else { return .incorrectPosition }
            return item.correctOrder[index] == id ? .correctPosition : .incorrectPosition
        }
    }
}

// MARK: - draggable/dropDestinationの有効・無効を出し分けるモディファイア
struct OrderingDragModifier<RowContent: View>: ViewModifier {
    let isEnabled: Bool
    let orderableItem: OrderableItem
    let index: Int
    let rowBuilder: () -> RowContent
    let onDragStart: () -> Void
    let onDropComplete: () -> Void
    let onTargeted: (Bool) -> Void

    func body(content: Content) -> some View {
        if isEnabled {
            content
                .draggable(hook()) {
                    rowBuilder()
                }
                .dropDestination(for: OrderableItem.self) { _, _ in
                    onDropComplete()
                    return false
                } isTargeted: { isTargeted in
                    onTargeted(isTargeted)
                }
        } else {
            content
        }
    }

    private func hook() -> OrderableItem {
        onDragStart()
        return orderableItem
    }
}


private let previewOrderingSteps: [OrderableItem] = [
    OrderableItem(text: "机の下に入り、頭と体を守る"),
    OrderableItem(text: "揺れがおさまるのを待つ"),
    OrderableItem(text: "火の元とガス栓を確認する"),
    OrderableItem(text: "扉や窓を開けて避難経路を確保する")
]

private let previewOrderingItemDrag = VeteranOrderingQuizItem(
    promptText: "地震発生直後にとるべき行動を正しい順に並べてください",
    items: previewOrderingSteps,
    correctOrder: previewOrderingSteps.map(\.id),
    explanation: "揺れの最中は保護、おさまってから安全確認、その後避難経路の確保という順序が基本です。",
    hintText: "「守る→確認する→逃げる」の流れを意識しよう"
)

#Preview("順序並べ替え（ドラッグ形式・セッション風）") {
    VeteranSessionPreviewWrapper(
        items: [.ordering(previewOrderingItemDrag)],
        accentColor: Color(red: 0.96, green: 0.42, blue: 0.42)
    )
}

// MARK: - Preview用ラッパー（並べ替え単体を VeteranQuizSessionView と同じ構成で確認）
struct VeteranSessionPreviewWrapper: View {
    @StateObject private var viewModel: VeteranQuizViewModel
    let accentColor: Color
    private var scale: CGFloat { ScreenUI.current.scale }
    @State private var isShowingExplanation: Bool = false

    init(items: [VeteranQuizQuestion], accentColor: Color) {
        _viewModel = StateObject(wrappedValue: VeteranQuizViewModel(items: items))
        self.accentColor = accentColor
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            VStack(spacing: 20 * scale) {
                VeteranQuizProgressHeader(
                    totalCount: viewModel.totalCount,
                    correctCount: viewModel.correctCount,
                    hintAvailable: false,
                    currentIndex: viewModel.currentIndex,
                    hasUsedHint: false,
                    accentColor: accentColor,
                    onHintTap: {},
                    onDismiss: {}
                )

                questionContent

                QuizActionButton(viewModel: viewModel)
            }
            .padding(.horizontal, 24 * scale)
            .padding(.vertical, 20 * scale)

            VeteranAnswerResultOverlay(
                viewModel: viewModel,
                onShowExplanation: {
                    isShowingExplanation = true
                }
            )
            .ignoresSafeArea(edges: .bottom)
        }
        .animation(.easeInOut(duration: 0.2), value: viewModel.phase)
        .sheet(isPresented: $isShowingExplanation) {
            VeteranMistakeExplanationView(
                item: viewModel.currentQuestion,
                onContinue: {
                    isShowingExplanation = false
                }
            )
        }
    }

    @ViewBuilder
    private var questionContent: some View {
        switch viewModel.currentQuestion {
        case .ordering(let item):
            OrderingQuestionContent(
                item: item,
                currentIndex: viewModel.currentIndex,
                totalCount: viewModel.totalCount,
                phase: viewModel.phase,
                orderedItemIDs: viewModel.orderedItemIDs,
                accentColor: accentColor,
                scale: scale,
                onReorder: { viewModel.reorderItems(to: $0) }
            )
        case .multipleChoice(let item):
            MultipleChoiceQuestionContent(
                item: item,
                currentIndex: viewModel.currentIndex,
                totalCount: viewModel.totalCount,
                phase: viewModel.phase,
                selectedIndices: viewModel.selectedChoiceIndices,
                accentColor: accentColor,
                scale: scale,
                onToggleChoice: { viewModel.toggleChoice($0) }
            )
        }
    }
}
