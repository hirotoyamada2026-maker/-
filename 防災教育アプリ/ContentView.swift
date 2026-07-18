import SwiftUI

// MARK: - Data Model

struct ContentView: View {
    @State private var selectedTab: AppTab = .home
    @StateObject private var staminaStore = StaminaStore()
    @StateObject var pointStore: PointStore// ← 追加
    
    var body: some View {
        NavigationStack {
            Group {
                switch selectedTab {
                case .home:    HomeScreenView()
                case .mission: DailyMissionView()
                case .ranking: RankingScreen()
                case .profile: ProfileScreen()
                }
            }
            .safeAreaInset(edge: .bottom) {
                CustomTabBar(selectedTab: $selectedTab)
            }
        }
        .ignoresSafeArea(edges: .bottom)
        .environmentObject(staminaStore)
        .environmentObject(pointStore)
    }
}

// MARK: - App Screens Enum
enum Screen: Hashable {
    //ホーム画面
    case checklist
    case quiz
    case guide
    case tip
    

    //子供用のクイズ
    case quizkids
    case easykids
    case mediumkids
    case hardkids
    
    case knowbasic
    case knownormal
    case knowcritical
    case knowmaster
    
    case typebasic
    case typenormal
    case typecritical
    case typemaster
    
    //地震クイズ
    case eqhome
    case eqoutdoors
    case eqmedical
    
    // 火災
    case fireSafety          // 避難方法
    case fireExtTool         // 消火器
    case fireHose            // 消火栓
    case fireOilElectric     // 油・電気火災

    // 水害
    case floodHome           // 自宅での対処
    case floodStreet         // 路上での避難
    case floodCar            // 車内での避難
    case floodAlert          // 警戒レベル

    // 津波
    case tsunamiEvacuation   // 沿岸部の避難
    case tsunamiAlert        // 警報と情報

    // 事前防災
    case prepBag             // 持ち出し袋
    case prepStock           // 日常備蓄
    case prepHome            // 自宅の備え
    case prepInfo            // 情報・連絡手段

    // 応急処置・救助
    case aidCPR              // 心肺蘇生法
    case aidInjury           // けが・出血・打撲
    case aidRescue           // 救助・搬送

    // 避難生活
    case shelterJudge        // 避難の判断
    case shelterUtility      // ライフライン停止
    case shelterTips         // 生活の工夫
    case shelterGoods        // 役立つグッズ
    //クエスト
    
    case earthquakequest
    case preparationquest
    case shelterlifequest
    case medicalquest
    
    case tsunamiquest
    case waterquest
    case firequest
    
    
    //クイズ
    case preparationquiz
    case shelterLifequiz
    case medicalquiz
    
    case earthquakequiz
    case tsunamiquiz
    case waterquiz
    case firequiz
    
    case quizresult
}

// AppEnvironment.swift
import SwiftUI

private struct CurrentScreenKey: EnvironmentKey {
    static let defaultValue: Binding<Screen> = .constant(.quiz)
}
private struct ScoreKey: EnvironmentKey {
    static let defaultValue: Binding<Int> = .constant(0)
}
private struct TotalQuestionsKey: EnvironmentKey {
    static let defaultValue: Binding<Int> = .constant(0)
}

extension EnvironmentValues {
    var currentScreen: Binding<Screen> {
        get { self[CurrentScreenKey.self] }
        set { self[CurrentScreenKey.self] = newValue }
    }
    var score: Binding<Int> {
        get { self[ScoreKey.self] }
        set { self[ScoreKey.self] = newValue }
    }
    var totalQuestions: Binding<Int> {
        get { self[TotalQuestionsKey.self] }
        set { self[TotalQuestionsKey.self] = newValue }
    }
}

struct Item: Identifiable{
    let id = UUID()
    let title: String
    let detail: String?
}

struct DescriptionSection: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let color: Color
    let icon: String?
    let contents: [BodyItem]

    static func == (lhs: DescriptionSection, rhs: DescriptionSection) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

struct Disaster: Identifiable{
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
}

struct QuizType: Identifiable{
    let id = UUID()
    let name: String
    let icon: String
    let color: Color
}

struct QuizQuestion {
    let title: String
    let imageName: String
    let choices: [String]
    let correctIndex: Int
}




