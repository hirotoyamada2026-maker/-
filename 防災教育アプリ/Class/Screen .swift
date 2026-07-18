//
//  Screen .swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/04.
//

import SwiftUI

// MARK: - ScreenUI
struct ScreenUI {

    /// Figma/モックアップ作成時に基準としたデザインサイズ
    static let referenceSize = CGSize(width: 393, height: 852)

    /// 実際の画面サイズ(UIScreen.main.boundsから取得)
    static var current: ScreenUI {
        ScreenUI(screenSize: UIScreen.main.bounds.size)
    }

    let screenSize: CGSize

    /// 横方向・縦方向、両方の比率のうち小さい方を採用するスケール係数。
    /// これにより「縦だけ足りない」機種でも安全にコンテンツが収まる。
    var scale: CGFloat {
        guard ScreenUI.referenceSize.width > 0, ScreenUI.referenceSize.height > 0 else { return 1.0 }
        let widthRatio = screenSize.width / ScreenUI.referenceSize.width
        let heightRatio = screenSize.height / ScreenUI.referenceSize.height

        let rawScale = min(widthRatio, heightRatio)

        // 異常値に対する安全弁
        return min(max(rawScale, 0.7), 1.3)
    }
}

enum AppColor {

    enum Orange {
        static let bright = Color(red: 1.00, green: 0.65, blue: 0.30)
        static let vivid  = Color(red: 0.95, green: 0.50, blue: 0.15)
        static let deep   = Color(red: 0.75, green: 0.35, blue: 0.05)
        static let pastel = Color(red: 1.00, green: 0.85, blue: 0.65)
        static let muted  = Color(red: 0.80, green: 0.55, blue: 0.35)
    }

    enum Red {
        static let bright = Color(red: 0.98, green: 0.45, blue: 0.45)
        static let vivid  = Color(red: 0.90, green: 0.25, blue: 0.25)
        static let deep   = Color(red: 0.70, green: 0.15, blue: 0.15)
        static let pastel = Color(red: 0.99, green: 0.80, blue: 0.80)
        static let muted  = Color(red: 0.75, green: 0.40, blue: 0.40)
    }

    enum Blue {
        static let bright = Color(red: 0.35, green: 0.65, blue: 0.95)
        static let vivid  = Color(red: 0.15, green: 0.50, blue: 0.90)
        static let deep   = Color(red: 0.05, green: 0.35, blue: 0.70)
        static let pastel = Color(red: 0.75, green: 0.88, blue: 0.98)
        static let muted  = Color(red: 0.45, green: 0.55, blue: 0.70)
    }

    enum Green {
        static let bright = Color(red: 0.55, green: 0.85, blue: 0.55)
        static let vivid  = Color(red: 0.30, green: 0.70, blue: 0.35)
        static let deep   = Color(red: 0.15, green: 0.50, blue: 0.20)
        static let pastel = Color(red: 0.80, green: 0.95, blue: 0.80)
        static let muted  = Color(red: 0.50, green: 0.65, blue: 0.50)
    }

    enum Purple {
        static let bright = Color(red: 0.72, green: 0.58, blue: 0.95)
        static let vivid  = Color(red: 0.55, green: 0.40, blue: 0.85)
        static let deep   = Color(red: 0.38, green: 0.25, blue: 0.65)
        static let pastel = Color(red: 0.88, green: 0.82, blue: 0.98)
        static let muted  = Color(red: 0.60, green: 0.55, blue: 0.75)
    }

    enum Indigo {
        static let bright = Color(red: 0.42, green: 0.52, blue: 0.95)
        static let vivid  = Color(red: 0.22, green: 0.32, blue: 0.88)
        static let deep   = Color(red: 0.05, green: 0.12, blue: 0.55)
        static let pastel = Color(red: 0.78, green: 0.83, blue: 0.98)
        static let muted  = Color(red: 0.45, green: 0.50, blue: 0.75)
    }

    enum Magenta {
        static let bright = Color(red: 0.95, green: 0.45, blue: 0.85)
        static let vivid  = Color(red: 0.85, green: 0.20, blue: 0.70)
        static let deep   = Color(red: 0.55, green: 0.08, blue: 0.42)
        static let pastel = Color(red: 0.98, green: 0.82, blue: 0.93)
        static let muted  = Color(red: 0.70, green: 0.42, blue: 0.62)
    }

    enum Pink {
        static let bright = Color(red: 0.98, green: 0.55, blue: 0.75)
        static let vivid  = Color(red: 0.93, green: 0.30, blue: 0.58)
        static let deep   = Color(red: 0.60, green: 0.12, blue: 0.35)
        static let pastel = Color(red: 0.99, green: 0.85, blue: 0.92)
        static let muted  = Color(red: 0.75, green: 0.50, blue: 0.62)
    }

    enum Yellow {
        static let bright = Color(red: 1.00, green: 0.90, blue: 0.45)
        static let vivid  = Color(red: 0.98, green: 0.78, blue: 0.20)
        static let deep   = Color(red: 0.65, green: 0.52, blue: 0.05)
        static let pastel = Color(red: 1.00, green: 0.95, blue: 0.78)
        static let muted  = Color(red: 0.78, green: 0.68, blue: 0.35)
    }

    enum Lime {
        static let bright = Color(red: 0.70, green: 0.92, blue: 0.35)
        static let vivid  = Color(red: 0.55, green: 0.82, blue: 0.20)
        static let deep   = Color(red: 0.20, green: 0.40, blue: 0.05)
        static let pastel = Color(red: 0.88, green: 0.97, blue: 0.75)
        static let muted  = Color(red: 0.60, green: 0.68, blue: 0.40)
    }

    enum Mint {
        static let bright = Color(red: 0.45, green: 0.95, blue: 0.72)
        static let vivid  = Color(red: 0.20, green: 0.82, blue: 0.55)
        static let deep   = Color(red: 0.05, green: 0.45, blue: 0.30)
        static let pastel = Color(red: 0.80, green: 0.98, blue: 0.90)
        static let muted  = Color(red: 0.45, green: 0.68, blue: 0.58)
    }

    enum Teal {
        static let bright = Color(red: 0.40, green: 0.80, blue: 0.85)
        static let vivid  = Color(red: 0.15, green: 0.60, blue: 0.65)
        static let deep   = Color(red: 0.05, green: 0.35, blue: 0.40)
        static let pastel = Color(red: 0.78, green: 0.93, blue: 0.95)
        static let muted  = Color(red: 0.42, green: 0.60, blue: 0.62)
    }

    enum Cyan {
        static let bright = Color(red: 0.45, green: 0.88, blue: 0.98)
        static let vivid  = Color(red: 0.20, green: 0.72, blue: 0.92)
        static let deep   = Color(red: 0.05, green: 0.42, blue: 0.60)
        static let pastel = Color(red: 0.82, green: 0.95, blue: 0.99)
        static let muted  = Color(red: 0.48, green: 0.65, blue: 0.72)
    }
}
