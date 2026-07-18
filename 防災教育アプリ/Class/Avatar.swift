//
//  Avatar.swift
//  防災教育アプリ
//
//  Created by Hiroto Yamada on 2026/07/18.
//

import SwiftUI

// MARK: - UserAvatar.swift
enum UserAvatar: String, CaseIterable, Identifiable {
    case alien
    case dragon
    case eagle
    case gamer
    case knight
    case man
    case panda
    case pufferFish = "puffer-fish"
    case robot
    case seaLion = "sea-lion"
    case shark
    case woman

    var id: String { rawValue }

    /// Assets.xcassets上の画像名(rawValueがそのままアセット名)
    var imageName: String { rawValue }

    /// アバターごとの背景色(イラストの主色と調和する色)
    var backgroundColor: Color {
        switch self {
        case .alien:      return Color(red: 0.95, green: 0.35, blue: 0.30) // red
        case .dragon:     return Color(red: 0.55, green: 0.40, blue: 0.90) // purple
        case .eagle:      return Color(red: 0.55, green: 0.80, blue: 0.95) // light blue
        case .gamer:      return Color(red: 0.75, green: 0.65, blue: 0.90) // lavender
        case .knight:     return Color(red: 0.55, green: 0.60, blue: 0.70) // steel gray
        case .man:        return Color(red: 0.98, green: 0.80, blue: 0.30) // yellow
        case .panda:      return Color(red: 0.45, green: 0.75, blue: 0.55) // green
        case .pufferFish: return Color(red: 0.98, green: 0.60, blue: 0.25) // orange
        case .robot:      return Color(red: 0.95, green: 0.70, blue: 0.35) // amber
        case .seaLion:    return Color(red: 0.30, green: 0.60, blue: 0.90) // blue
        case .shark:      return Color(red: 0.55, green: 0.75, blue: 0.90) // sky blue
        case .woman:      return Color(red: 0.98, green: 0.75, blue: 0.55) // peach
        }
    }

    /// ランダムに1体選ぶ
    static func random() -> UserAvatar {
        allCases.randomElement() ?? .shark
    }
}

// MARK: - AvatarStore.swift
final class AvatarStore: ObservableObject {
    @Published var avatar: UserAvatar {
        didSet { UserDefaults.standard.set(avatar.rawValue, forKey: saveKey) }
    }

    private let saveKey = "userAvatarV1"

    init() {
        if let saved = UserDefaults.standard.string(forKey: saveKey),
           let restored = UserAvatar(rawValue: saved) {
            self.avatar = restored
        } else {
            let randomAvatar = UserAvatar.random()
            self.avatar = randomAvatar
            UserDefaults.standard.set(randomAvatar.rawValue, forKey: saveKey)
        }
    }

    /// 明示的に引き直したいとき(プロフィール画面の「ランダム変更」ボタン等)
    func reroll() {
        avatar = UserAvatar.random()
    }
}

// MARK: - AvatarIconView.swift
struct AvatarIconView: View {
    let avatar: UserAvatar
    var size: CGFloat = 44

    private var scale: CGFloat { ScreenUI.current.scale }

    var body: some View {
        ZStack {
            Circle()
                .fill(avatar.backgroundColor)

            Image(avatar.imageName)
                .resizable()
                .scaledToFit()
                .padding(4 * scale)
        }
        .frame(width: size * scale, height: size * scale)
        .clipShape(Circle())
    }
}

// MARK: - Preview
#Preview("全アバター一覧") {
    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 16) {
        ForEach(UserAvatar.allCases) { avatar in
            AvatarIconView(avatar: avatar, size: 56)
        }
    }
    .padding()
    .background(Color.white)
}

#Preview("ランダム1体") {
    AvatarIconView(avatar: .random(), size: 80)
        .padding()
        .background(Color.white)
}
