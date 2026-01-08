//
//  ARDSettingsVM.swift
//
//  Created on 5.04.25
//

import UIKit
import SafariServices
import MessageUI
import StoreKit

protocol ARDSettingsRouterProtocol {
    func present(_ vc: UIViewController)
}

final class ARDSettingsVM: NSObject, ARDSettingsViewModelProtocol {
    private let router: ARDSettingsRouterProtocol
    
    var items: [SettingsItem] = SettingsItem.allCases
    
    init(router: ARDSettingsRouterProtocol) {
        self.router = router
    }
    
    func didSelect(at indexPath: IndexPath) {
        switch items[indexPath.row] {
        case .contactUs:
            contact()
        case .share:
            share()
        case .rate:
            rate()
        case .camera:
            camera()
        case .terms:
            terms()
        case .privacy:
            privacy()
        }
    }
    
    private func share() {
        guard let appUrl = URL(string: "https://apps.apple.com/app/id\(AppConstance.appID)") else { return }
        let vc = UIActivityViewController(activityItems: [appUrl], applicationActivities: nil)
        router.present(vc)
    }
    
    private func contact() {
        guard MFMailComposeViewController.canSendMail() else { return }
        
        let vc = MFMailComposeViewController()
        vc.mailComposeDelegate = self
        vc.setToRecipients([AppConstance.email])
        
        router.present(vc)
    }
    
    private func rate() {
        guard let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene  else { return }
        SKStoreReviewController.requestReview(in: scene)
    }
    
    private func terms() {
        guard let url = URL(string: AppConstance.terms) else { return }
        let vc = SFSafariViewController(url: url)
        router.present(vc)
    }
    
    private func privacy() {
        guard let url = URL(string: AppConstance.privacy) else { return }
        let vc = SFSafariViewController(url: url)
        router.present(vc)
    }
    
    private func camera() {
        guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(settingsURL)
    }
}


extension ARDSettingsVM: MFMailComposeViewControllerDelegate {
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: Error?) {
        controller.dismiss(animated: true, completion: nil)
    }
}
