//
//  AppRouter.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import UIKit
import StoreKit
import MessageUI

final class AppRouter: NSObject {
    
    private let windowScene: UIWindowScene
    private var window: UIWindow?
    private var isSendingEmail: Bool = false
    
    init(windowScene: UIWindowScene) {
        self.windowScene = windowScene
        super.init()
        configNavigationAppearence()
        PWService.shared.fetch(for: .onboarding_paywall)
        PWService.shared.fetch(for: .inapp_paywall)
    }
    
    func start() {
        window = UIWindow(windowScene: windowScene)
        openMain() { [weak self] in
            if !ParametrsKeeper.get(.isUnbordered) {
                self?.openOnboarding()
            }
        }
    }
    
    private func openMain(completion: (() -> Void)? = nil) {
        let vc = ARDTabBarAssembler.make()
        let nc = UINavigationController(rootViewController: vc)
        window?.rootViewController = nc
        vc.navigationController?.navigationBar.isHidden = true
        window?.makeKeyAndVisible()
        completion?()
    }
    
    private func openOnboarding() {
        let topVC = UIApplication.topViewController()
        guard (topVC as? PWVC) == nil else { return }
        PWService.shared.fetch(for: .onboarding_paywall) { products, remoteConfig in
            let vc = ARDOnboardingAssembler.make(configure: remoteConfig, products: products)
            vc.modalPresentationStyle = .fullScreen
            topVC?.present(vc, animated: true)
        }
        
    }
    
    func pushPaywall() {
        guard !isSendingEmail else { return }
        guard !ParametrsKeeper.get(.isPremium) else { return }
        let topVC = UIApplication.topViewController()
        guard (topVC as? PWVC) == nil else { return }
        
        PWService.shared.fetch(for: .inapp_paywall) { products, remoteConfig in
            let vc = ARDPaywallAssembler.make(isInApp: true, config: remoteConfig, products: products)
            vc.modalPresentationStyle = .fullScreen
            topVC?.present(vc, animated: true)
        }
    }
    
    func rate() {
        SKStoreReviewController.requestReview(in: windowScene)
    }
    
    
    private func configNavigationAppearence() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.shadowColor = nil
        appearance.backgroundColor = .clear
        appearance.titleTextAttributes = [.foregroundColor: UIColor.black, .font: UIFont.headerH3]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.black]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
}

extension AppRouter: MFMailComposeViewControllerDelegate {
    func showEmailClient() {
        guard !isSendingEmail else { return }
        isSendingEmail = true
        guard MFMailComposeViewController.canSendMail() else {
            isSendingEmail = false
            return
        }
        
        let composeVC = MFMailComposeViewController()
        composeVC.mailComposeDelegate = self
        composeVC.setToRecipients([AppConstance.email])
        let vc = window?.rootViewController?.presentedViewController ?? window?.rootViewController
        vc?.present(composeVC, animated: true)
    }
    
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        isSendingEmail = false
        controller.dismiss(animated: true, completion: nil)
    }
}
