//
//  Screen .swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - ScreenUI
// 基準デザインサイズ(iPhone 15: 393x852pt)に対して、
// 実機の画面サイズがどれくらいの比率かを保持するだけの純粋なデータ構造。

struct ScreenUI {

    /// Figma/モックアップ作成時に基準としたデザインサイズ
    static let referenceSize = CGSize(width: 393, height: 852)

    /// 実際にレンダリングされている画面サイズ
    let screenSize: CGSize

    /// 横幅を基準にしたスケール係数
    var scale: CGFloat {
        guard ScreenUI.referenceSize.width > 0 else { return 1.0 }
        let rawScale = screenSize.width / ScreenUI.referenceSize.width

        // 極端な拡大を防ぐための安全弁（iPad等での暴走防止の暫定対応）
        // 恒久対応ではなく、Size Classベースの設計に移行するまでの応急処置
        return min(rawScale, 1.3)
    }
    
    var isUnsupportedAspectRatio: Bool {
       let aspectRatio = screenSize.height / screenSize.width
       let referenceAspectRatio = ScreenUI.referenceSize.height / ScreenUI.referenceSize.width
       return abs(aspectRatio - referenceAspectRatio) > 0.5
   }
}

// MARK: - EnvironmentKey

private struct ScreenUIKey: EnvironmentKey {
    static let defaultValue = ScreenUI(screenSize: ScreenUI.referenceSize)
}

extension EnvironmentValues {
    var screenUI: ScreenUI {
        get { self[ScreenUIKey.self] }
        set { self[ScreenUIKey.self] = newValue }
    }
}

// MARK: - ScreenUIProvider
// GeometryReaderで実機の画面サイズを取得し、
// ScreenUIを生成して子View階層全体に配布するだけの薄いラッパー。

struct ScreenUIProvider<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        GeometryReader { geometry in
            content()
                .environment(\.screenUI, ScreenUI(screenSize: geometry.size))
                .frame(width: geometry.size.width, height: geometry.size.height)
        }
    }
}
