//
//  PathNode.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - LEVELセクションのタイトル(点線区切り)
struct LevelSectionHeader: View {
    let title: String
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        HStack(spacing: 12 * scale) {
            dottedLine
            Text(title)
                .font(.system(size: 20 * scale, weight: .regular))
                .tracking(2 * scale)
                .fixedSize()
            dottedLine
        }
    }

    private var dottedLine: some View {
        Rectangle()
            .frame(height: 1.5 * scale)
            .overlay(
                Rectangle()
                    .stroke(style: StrokeStyle(lineWidth: 1.5 * scale, dash: [3 * scale, 5 * scale]))
            )
            .foregroundColor(.black.opacity(0.75))
    }
}

// MARK: - QuestNodePathView.swift（scale対応済みなので変更なし・確認用に再掲）
struct QuestNodePathView<NodeContent: View>: View {
    let nodes: [QuestNode]
    @ViewBuilder let nodeContent: (QuestNode) -> NodeContent

    private var scale: CGFloat { ScreenUI.current.scale }

    private let pathPattern: [Int] = [1, 2, 1]

    private var groupedNodes: [[QuestNode]] {
        var result: [[QuestNode]] = []
        var index = 0
        var patternIndex = 0
        while index < nodes.count {
            let count = pathPattern[patternIndex % pathPattern.count]
            let end = min(index + count, nodes.count)
            result.append(Array(nodes[index..<end]))
            index = end
            patternIndex += 1
        }
        return result
    }

    var body: some View {
        VStack(spacing: 24 * scale) {
            ForEach(Array(groupedNodes.enumerated()), id: \.offset) { _, group in
                HStack(spacing: 24 * scale) {
                    ForEach(group) { node in
                        nodeContent(node)
                    }
                }
            }
        }
    }
}

extension QuestNodePathView where NodeContent == QuestNodeView {
    init(nodes: [QuestNode]) {
        self.nodes = nodes
        self.nodeContent = { node in QuestNodeView(node: node) }
    }
}

// MARK: - QuestSectionMapView.swift（scale対応版・ポップアップ表示機能は持たずタップ通知のみ）
struct QuestSectionMapView: View {
    let levelTitle: String
    let nodes: [QuestNode]
    /// タップされたノードをそのまま上位（QuestMapScrollContainer）へ通知するだけ。
    /// 「どれが選択中か」「ポップアップをどう出すか」はこのViewの責務ではない。
    let onNodeTap: (QuestNode) -> Void

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        VStack(spacing: 24 * scale) {
            levelHeader

            QuestNodePathView(nodes: nodes) { node in
                nodeButton(for: node)
            }

            Spacer()
                .frame(height: 50 * scale)
        }
    }

    private var levelHeader: some View {
        HStack(spacing: 8 * scale) {
            dashedLine
            Text(levelTitle)
                .font(.system(size: 18 * scale, weight: .heavy))
            dashedLine
        }
    }

    private var dashedLine: some View {
        Rectangle()
            .fill(Color.clear)
            .frame(height: 1 * scale)
            .overlay(
                Rectangle()
                    .stroke(style: StrokeStyle(lineWidth: 1 * scale, dash: [4 * scale]))
                    .foregroundColor(Color.gray.opacity(0.6))
            )
    }

    @ViewBuilder
    private func nodeButton(for node: QuestNode) -> some View {
        QuestNodeView(node: node)
            .onTapGesture {
                guard node.state != .locked else { return }
                onNodeTap(node)
            }
            // アンカー登録はここに残す。preferenceは親階層へ自動的にバブルアップするため、
            // 表示元(GeometryReader/overlayPreferenceValue)をコンテナ側に移しても問題なく届く。
            .anchorPreference(key: NodeCenterPreferenceKey.self, value: .center) { anchor in
                [node.id: anchor]
            }
    }
}


// MARK: - TRAINEE / AMATEUR / VETERAN（型制約をQuestSectionBadgeのみに簡略化）
struct TraineeSectionMapView<Section: QuestSectionBadge>: View {
    var sections: [Section] = Array(Section.allCases)
    var onNodeTap: (QuestNode) -> Void = { _ in }

    // TODO: 将来的に進捗管理システムと連携して自動判定する予定。
    private var isIntroCompleted: Bool { true }
    private func isQuestCompleted(at index: Int) -> Bool { false }

    private var nodes: [QuestNode] {
        sections.enumerated().map { index, section in
            let completed = isQuestCompleted(at: index)
            let state: QuestNodeState = completed ? .complete : (isIntroCompleted ? .unlocked : .locked)
            return QuestNode(section: section, level: .trainee, state: state)
        }
    }

    var body: some View {
        QuestSectionMapView(levelTitle: "TRAINEE", nodes: nodes, onNodeTap: onNodeTap)
    }
}

struct AmateurSectionMapView<Section: QuestSectionBadge>: View {
    var sections: [Section] = Array(Section.allCases)
    var onNodeTap: (QuestNode) -> Void = { _ in }

    // TODO: 将来的に進捗管理システムと連携して自動判定する予定。
    private var isTraineeAllCompleted: Bool { true }
    private func isQuestCompleted(at index: Int) -> Bool { false }

    private var nodes: [QuestNode] {
        sections.enumerated().map { index, section in
            let completed = isQuestCompleted(at: index)
            let state: QuestNodeState = completed ? .complete : (isTraineeAllCompleted ? .unlocked : .locked)
            return QuestNode(section: section, level: .amateur, state: state)
        }
    }

    var body: some View {
        QuestSectionMapView(levelTitle: "AMATEUR", nodes: nodes, onNodeTap: onNodeTap)
    }
}

struct VeteranSectionMapView<Section: QuestSectionBadge>: View {
    var sections: [Section] = Array(Section.allCases)
    var onNodeTap: (QuestNode) -> Void = { _ in }

    // TODO: 将来的に進捗管理システムと連携して自動判定する予定。
    private var isAmateurAllCompleted: Bool { true }
    private func isQuestCompleted(at index: Int) -> Bool { false }

    private var nodes: [QuestNode] {
        sections.enumerated().map { index, section in
            let completed = isQuestCompleted(at: index)
            let state: QuestNodeState = completed ? .complete : (isAmateurAllCompleted ? .unlocked : .locked)
            return QuestNode(section: section, level: .veteran, state: state)
        }
    }

    var body: some View {
        QuestSectionMapView(levelTitle: "VETERAN", nodes: nodes, onNodeTap: onNodeTap)
    }
}


// MARK: - QuestMapScrollContainer.swift（フル実装）
struct SelectedPopupIDPreferenceKey: PreferenceKey {
    static var defaultValue: String?
    static func reduce(value: inout String?, nextValue: () -> String?) {
        if let next = nextValue() { value = next }
    }
}

// MARK: - QuestMapScrollContainer.swift（selectedDestination + fullScreenCoverを追加）
struct QuestMapScrollContainer<Section: QuestSectionBadge>: View {
    let sections: [Section]
    let onStartQuest: (Section, QuestLevelKind) -> Void

    init(
        sections: [Section] = Array(Section.allCases),
        onStartQuest: @escaping (Section, QuestLevelKind) -> Void = { _, _ in }
    ) {
        self.sections = sections
        self.onStartQuest = onStartQuest
    }

    private var scale: CGFloat { ScreenUI.current.scale }

    @State private var selectedNodeID: String?
    @State private var selectedDestination: QuestDestination<Section>?

    var body: some View {
        ScrollViewReader { scrollProxy in
            ScrollView {
                content
                    .overlayPreferenceValue(NodeCenterPreferenceKey.self) { anchors in
                        GeometryReader { proxy in
                            popupOverlay(anchors: anchors, proxy: proxy)
                        }
                    }
                    .padding(.bottom, 220 * scale)
            }
            .onChange(of: selectedNodeID) { newValue in
                guard let newValue else { return }
                withAnimation(.easeInOut(duration: 0.35)) {
                    scrollProxy.scrollTo("popup_\(newValue)", anchor: UnitPoint(x: 0.5, y: 0.7))
                }
            }
        }
        .fullScreenCover(item: $selectedDestination) { destination in
            destination.makeFlowView {
                selectedDestination = nil
            }
        }
    }

    private var content: some View {
        VStack(spacing: 32 * scale) {
            TraineeSectionMapView(sections: sections, onNodeTap: handleNodeTap)
            AmateurSectionMapView(sections: sections, onNodeTap: handleNodeTap)
            VeteranSectionMapView(sections: sections, onNodeTap: handleNodeTap)
        }
    }

    private func handleNodeTap(_ node: QuestNode) {
        withAnimation {
            selectedNodeID = (selectedNodeID == node.id) ? nil : node.id
        }
    }

    @ViewBuilder
    private func popupOverlay(anchors: [String: Anchor<CGPoint>], proxy: GeometryProxy) -> some View {
        if let id = selectedNodeID,
           let anchor = anchors[id],
           let (section, level) = sectionAndLevel(for: id) {
            let center = proxy[anchor]

            NodeQuestCard(
                sectionTitle: section.label,
                arrowXOffset: center.x - proxy.size.width / 2,
                accentColor: level.nodeColor.strokeColor,
                onStart: {
                    selectedNodeID = nil
                    selectedDestination = QuestDestination(section: section, level: level)
                    onStartQuest(section, level)
                }
            )
            .position(x: proxy.size.width / 2, y: center.y + 90 * scale)
            .id("popup_\(id)")
            .transition(.opacity.combined(with: .move(edge: .top)))
            .animation(.spring(response: 0.35, dampingFraction: 0.85), value: selectedNodeID)
        }
    }

    private func sectionAndLevel(for nodeID: String) -> (Section, QuestLevelKind)? {
        let levels: [QuestLevelKind] = [.trainee, .amateur, .veteran]
        for level in levels {
            let expectedPrefix = "\(level.idPrefix)_"
            guard nodeID.hasPrefix(expectedPrefix) else { continue }
            let rawValue = String(nodeID.dropFirst(expectedPrefix.count))
            guard let section = Section(rawValue: rawValue) else { return nil }
            return (section, level)
        }
        return nil
    }
}

enum QuestLevelKind {
    case trainee
    case amateur
    case veteran
    
    var idPrefix: String {
        switch self {
        case .trainee: return "trainee"
        case .amateur: return "amateur"
        case .veteran: return "veteran"
        }
    }

    /// このレベルのノードが使う色。QuestMapScrollContainer.accentColor(for:) と
    /// UnlockedQuestNodeView/CompletedQuestNodeView に渡す色を、ここに一本化する。
    var nodeColor: NodeColor {
        switch self {
        case .trainee: return .trainee
        case .amateur: return .amateur
        case .veteran: return .veteran
        }
    }
}

