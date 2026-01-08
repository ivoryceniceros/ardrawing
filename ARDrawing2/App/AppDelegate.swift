//
//  AppDelegate.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import UIKit
import CoreData
import ApphudSDK

@main
class AppDelegate: UIResponder, UIApplicationDelegate {



    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        Apphud.start(apiKey: AppConstance.Apphud.key)
        application.shortcutItems = makeShortcuts()
        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) { }
    
    private func makeShortcuts() -> [UIApplicationShortcutItem] {
        [
            UIMutableApplicationShortcutItem(
                type: "rate",
                localizedTitle: .App.rate_ttl,
                localizedSubtitle: .App.rate_sttl,
                icon: .init(systemImageName: "circlebadge"),
                userInfo: nil
            ),
            UIMutableApplicationShortcutItem(
                type: "support1",
                localizedTitle: .App.unsubscribe_ttl,
                localizedSubtitle: .App.unsubscribe_sttl,
                icon: .init(systemImageName: "circlebadge"),
                userInfo: nil
            ),
            UIMutableApplicationShortcutItem(
                type: "support2",
                localizedTitle: .App.help_ttl,
                localizedSubtitle: .App.help_sttl,
                icon: .init(systemImageName: "circlebadge"),
                userInfo: nil
            )
        ]
    }
}

