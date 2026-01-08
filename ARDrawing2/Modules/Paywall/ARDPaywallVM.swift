//
//  ARDPaywallVM.swift
//
//  Created on 6.04.25
//

import Foundation
import SafariServices
import ApphudSDK

protocol ARDPaywallRouterProtocol {
    func present(_ vc: UIViewController)
    func close()
}

final class ARDPaywallVM: ARDPaywallViewModelProtocol {
    private let router: ARDPaywallRouterProtocol
    
    var isInApp: Bool
    var config: RemoteConfig
    private let products: [ApphudProduct]

    var subTitle: String { buildSubTitle() }
    var buttonTitle: String? { buildButtonTitle() }
    var buttonSubtitle: String? { buildButtonSubTitle() }
    private var isTrialEnabled: Bool = false
    private var price: String { selectedProduct?.skProduct?.localizedCurrencyPrice ?? "n/a "}
    private var selectedProduct: ApphudProduct? = nil
    private var remoteTitle: String? { isInApp ? config.paywallButtonTitle : config.onboardingButtonTitle }
    var updateUI: (() -> Void)?
    
    init(
        router: ARDPaywallRouterProtocol,
        isInApp: Bool,
        config: RemoteConfig,
        products: [ApphudProduct]
    ) {
        self.router = router
        self.isInApp = isInApp
        self.config = config
        self.products = products
        configOB()
        setSelectedProduct()
    }
    
    func configOB() {
        if !isInApp {
            isTrialEnabled = products.contains { $0.productId == AppConstance.Product.trial.rawValue }
        }
    }
    
    func isTrial(enabled: Bool) {
        isTrialEnabled = enabled
        setSelectedProduct()
    }
    
    func contineuButtonDidTap() {
        guard let selectedProduct else {
            let alert = UIAlertController(title: .Alert.oops, message: .Alert.something_went_wrong, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: .Alert.cancel, style: .cancel))
            alert.addAction(UIAlertAction(title: .Alert.try_again, style: .default, handler: { [weak self]  _ in self?.contineuButtonDidTap() } ))
            router.present(alert)
            return
        }
        
        PWService.shared.purchase(product: selectedProduct) { [weak self] result in
            switch result {
            case .success( _):
                let alert = UIAlertController(title: .Alert.success, message: nil, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: .Alert.ok, style: .cancel, handler: { [weak self]  _ in self?.closeDidTap() } ))
                self?.router.present(alert)
            case .failure( _):
                let alert = UIAlertController(title: .Alert.oops, message: .Alert.something_went_wrong, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: .Alert.cancel, style: .cancel))
                alert.addAction(UIAlertAction(title: .Alert.try_again, style: .default, handler: { [weak self]  _ in self?.contineuButtonDidTap() } ))
                self?.router.present(alert)
            }
        }
    }
    
    func privacyDidTap() {
        guard let url = URL(string: AppConstance.privacy) else { return }
        let vc = SFSafariViewController(url: url)
        router.present(vc)
    }
    
    func termsDidTap() {
        guard let url = URL(string: AppConstance.terms) else { return }
        let vc = SFSafariViewController(url: url)
        router.present(vc)
    }
    
    func restoreDidTap() {
        PWService.shared.restore { [weak self] error in
            if let error {
                print("[\(Self.self)] error: \(error.localizedDescription)")
                let alert = UIAlertController(title: .Alert.oops, message: .Alert.something_went_wrong, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: .Alert.cancel, style: .cancel))
                alert.addAction(UIAlertAction(title: .Alert.try_again, style: .default, handler: { [weak self] _ in self?.restoreDidTap() } ))
                self?.router.present(alert)
            } else {
                let alert = UIAlertController(title: .Alert.success, message: nil, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: .Alert.ok, style: .cancel, handler: { [weak self] _ in self?.closeDidTap() } ))
                self?.router.present(alert)
            }
        }
    }
    
    func closeDidTap() {
        ParametrsKeeper.set(.isUnbordered, value: true)
        router.close()
    }
    
    private func setSelectedProduct() {
        if isTrialEnabled {
            selectedProduct = products.first() { $0.productId == AppConstance.Product.trial.rawValue}
        } else {
            selectedProduct = products.first() { $0.productId == AppConstance.Product.weakly.rawValue} ?? products.first
        }
        updateUI?()
    }
    
    private func buildSubTitle() -> String {
        isTrialEnabled ? .Onboarding.start_a_3_day_trial_and + price + .Onboarding.per_week : .Onboarding.start_with_no_limits_just_for + price + .Onboarding.per_week
    }
    
    
    private func buildButtonTitle() -> String {
        if let remoteTitle {
            return remoteTitle
        }
        
        let trialTitle = .Onboarding.try_3_day_trial_then + price + .Onboarding.per_week
        let noTrialTitle = .Onboarding.subscribe_for + price + .Onboarding.per_week
        
        return isTrialEnabled ? trialTitle : noTrialTitle
    }
    
    private func buildButtonSubTitle() -> String? {
        remoteTitle == nil ? .Onboarding.auto_renewable_cancel_anytime : nil
    }
    
    
    
}


