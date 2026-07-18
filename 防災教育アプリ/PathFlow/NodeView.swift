//
//  NodeView.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/16.
//

import SwiftUI

// MARK: - ノード状態
enum QuestNodeState {
    case locked
    case unlocked
    case complete
}

// MARK: - LEVELごとの色定義
enum NodeColor {
    case trainee
    case amateur
    case veteran

    var fillColor: Color {
        switch self {
        case .trainee:
            return Color(red: 0.78, green: 0.94, blue: 0.98)
        case .amateur:
            return Color(red: 0.85, green: 0.98, blue: 0.75)
        case .veteran:
            return Color(red: 0.88, green: 0.82, blue: 0.96)
        }
    }

    var strokeColor: Color {
        switch self {
        case .trainee:
            return Color(red: 0.3, green: 0.75, blue: 0.85)
        case .amateur:
            return Color(red: 0.55, green: 0.8, blue: 0.4)
        case .veteran:
            return Color(red: 0.6, green: 0.45, blue: 0.85)
        }
    }
}

struct QuestNode: Identifiable {
    let id: String
    let iconName: String
    let nodeColor: NodeColor
    var state: QuestNodeState
}

struct UnlockedQuestNodeView: View {
    let iconName: String
    let nodeColor: NodeColor
    private var scale: CGFloat { ScreenUI.current.scale }
    
    var body: some View {
        ZStack {
            Circle()
                .fill(nodeColor.fillColor)
            
            Image(iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 84 * scale, height: 84 * scale)
        }
        .frame(width: 128 * scale, height: 128 * scale)
        .overlay(
            Circle()
                .stroke(nodeColor.strokeColor, lineWidth: 8 * scale)
        )
    }
}

struct LockedQuestNodeView: View {
    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        ZStack {
            Circle()
                .fill(Color(red: 0.93, green: 0.93, blue: 0.92))

            Image(systemName: "lock.fill")
                .font(.system(size: 56 * scale, weight: .regular))
                .foregroundColor(Color(red: 0.72, green: 0.72, blue: 0.71))
        }
        .frame(width: 128 * scale, height: 128 * scale)
        .overlay(
            Circle()
                .stroke(Color(red: 0.78, green: 0.78, blue: 0.77), lineWidth: 8 * scale)
        )
    }
}

struct CompletedQuestNodeView: View {
    let iconName: String
    private var scale: CGFloat { ScreenUI.current.scale }

    private let fillColor = Color(red: 0.98, green: 0.78, blue: 0.24)
    private let borderColor = Color(red: 0.94, green: 0.6, blue: 0.16)

    var body: some View {
        ZStack {
            Circle()
                .fill(fillColor)

            Image(iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 84 * scale, height: 84 * scale)
        }
        .frame(width: 128 * scale, height: 128 * scale)
        .overlay(
            Circle()
                .stroke(borderColor, lineWidth: 8 * scale)
        )
    }
}

struct QuestNodeView: View {
    let node: QuestNode

    var body: some View {
        switch node.state {
        case .locked:
            LockedQuestNodeView()
        case .unlocked:
            UnlockedQuestNodeView(iconName: node.iconName, nodeColor: node.nodeColor)
        case .complete:
            CompletedQuestNodeView(iconName: node.iconName)
        }
    }
}

