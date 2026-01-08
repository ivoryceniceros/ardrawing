//
//  SceneDelegate.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    
    var router: AppRouter?
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        router = AppRouter(windowScene: windowScene)
        router?.start()
    }
    
    func windowScene(_ windowScene: UIWindowScene, performActionFor shortcutItem: UIApplicationShortcutItem, completionHandler: @escaping (Bool) -> Void) {
        if shortcutItem.type == "rate" {
            router?.rate()
        } else if shortcutItem.type == "support1" || shortcutItem.type ==  "support2" {
            router?.showEmailClient()
        }
    }
    
    func sceneDidDisconnect(_ scene: UIScene) {}
    
    func sceneDidBecomeActive(_ scene: UIScene) {
        guard
            !isAlertPresented(),
            ParametrsKeeper.get(.isUnbordered),
            !ParametrsKeeper.get(.isSystemAlertPresented)
        else { return }
        router?.pushPaywall()
    }
    
    func sceneWillResignActive(_ scene: UIScene) {}
    
    func sceneWillEnterForeground(_ scene: UIScene) {}
    
    func sceneDidEnterBackground(_ scene: UIScene) {
        CoreDataService.shared.save()
    }
    
    private func isAlertPresented() -> Bool {
        let vc = UIApplication.topViewController()
        return vc is UIAlertController
    }
    
}

