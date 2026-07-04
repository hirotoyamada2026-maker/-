//
//  GenkaiApp.swift
//  Genkai
//
//  Created by Hiroto Yamada on 2025/11/29.
//

import SwiftUI
import SwiftData

@main
struct YourApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var pointStore = PointStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(pointStore)
                .onAppear {
                    AppDelegate.lockOrientation(.portrait)
                }
        }
    }
}

class AppDelegate: NSObject, UIApplicationDelegate {

    static func lockOrientation(_ orientation: UIInterfaceOrientationMask) {
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            windowScene.requestGeometryUpdate(.iOS(interfaceOrientations: orientation))
        }
    }

    func application(
        _ application: UIApplication,
        supportedInterfaceOrientationsFor window: UIWindow?
    ) -> UIInterfaceOrientationMask {
        return .portrait
    }
}
