//
//  ARDPaywallVC.swift
//
//  Created on 6.04.25
//

import UIKit
import SnapKit

protocol ARDPaywallViewModelProtocol {
    var isInApp: Bool { get }
    var subTitle: String { get }
    var buttonTitle: String? { get }
    var buttonSubtitle: String? { get }
    var config: RemoteConfig { get }
    func isTrial(enabled: Bool)
    func contineuButtonDidTap()
    func privacyDidTap()
    func termsDidTap()
    func restoreDidTap()
    func closeDidTap()
    var updateUI: (() -> Void)? { get set }
}

final class ARDPaywallVC: UIViewController, PWVC {
    
    private var viewModel: ARDPaywallViewModelProtocol
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView(image: .ob4)
        view.contentMode = .scaleAspectFill
        return view
    }()
    
    private lazy var closeButton: UIButton = {
        let button = UIButton(type: .system)
        button.backgroundColor = .clear
        button.alpha = 0
        button.setImage(.close, for: .normal)
        button.addTarget(self, action: #selector(closeDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .app90
        label.text = .Onboarding.pw_ttl
        label.font = .headerH1
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private lazy var trialSwich: ARDPaywallSwitch = {
        let view = ARDPaywallSwitch()
        view.isHidden = !viewModel.isInApp
        view.delegate = self
        return view
    }()
    
    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 6
        
        let attributedString = NSAttributedString(
            string: viewModel.subTitle,
            attributes: [
                .font: UIFont.body3,
                .foregroundColor: UIColor.app60,
                .paragraphStyle: paragraphStyle
            ])
        label.attributedText = attributedString
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private lazy var button: ARDOnboardingButton = {
        let button = ARDOnboardingButton()
        button.config(style: .paywall, title: viewModel.buttonTitle, subtitle: viewModel.buttonSubtitle)
        button.addTarget(self, action: #selector(contineuButtonDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var termsLabel: UILabel = {
        let label = UILabel()
        label.textColor = .app60
        label.text = .Onboarding.terms_ttl
        label.font = .caption
        label.numberOfLines = 0
        label.textAlignment = .natural
        label.alpha = 0
        return label
    }()
    
    private lazy var restoreButton: UIButton = {
        let button = UIButton(type: .system)
        let attributedTitle = NSAttributedString(
            string: .Onboarding.restore,
            attributes: [
                .foregroundColor: UIColor.app60,
                .font: UIFont.caption
            ]
        )
        button.setAttributedTitle(attributedTitle, for: .normal)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(restoreDidTap), for: .touchUpInside)
        button.alpha = 0
        return button
    }()
    

    
    private lazy var termsButton: UIButton = {
        let button = UIButton(type: .system)
        let attributedTitle = NSAttributedString(
            string: .Onboarding.terms,
            attributes: [
                .foregroundColor: UIColor.app60,
                .font: UIFont.caption
            ]
        )
        button.setAttributedTitle(attributedTitle, for: .normal)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(termsDidTap), for: .touchUpInside)
        button.alpha = 0
        return button
    }()
    
    private lazy var privacyButton: UIButton = {
        let button = UIButton(type: .system)
        let attributedTitle = NSAttributedString(
            string: .Onboarding.privacy,
            attributes: [
                .foregroundColor: UIColor.app60,
                .font: UIFont.caption
            ]
        )
        button.setAttributedTitle(attributedTitle, for: .normal)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(privacyDidTap), for: .touchUpInside)
        button.alpha = 0
        return button
    }()

    
    init(viewModel: ARDPaywallViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        bind()
        showClosesButton()
        showTerms()
    }
    
    private func bind() {
        viewModel.updateUI = { [weak self] in
            DispatchQueue.main.async { [weak self] in
                self?.subtitleLabel.text = self?.viewModel.subTitle
                self?.button.config(style: .paywall, title: self?.viewModel.buttonTitle, subtitle: self?.viewModel.buttonSubtitle)
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        bounceAnimation()
        showButton()
    }
    private func showButton() {
        if !viewModel.isInApp {
            button.alpha = 0
            UIView.animate(withDuration: 1,  animations: { [weak self] in
                self?.button.alpha = 1
            })
        }
    }
    
    private func setupUI() {
        view.backgroundColor = .app05
        view.addSubview(imageView)
        view.addSubview(closeButton)
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(trialSwich)
        view.addSubview(button)
        
        closeButton.snp.makeConstraints { make in
            make.size.equalTo(24)
            make.top.equalTo(view.safeAreaLayoutGuide).offset(12)
            make.leading.equalToSuperview().offset(16)
        }
        
        imageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(12)
            make.centerX.equalToSuperview()
            make.width.equalToSuperview().multipliedBy(isSmallScreen ? 0.85 : 1).inset(16)
            make.height.equalTo(imageView.snp.width).multipliedBy(1.268)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.top.equalTo(imageView.snp.bottom).offset(isSmallScreen ? 16 : 32*2)
        }
        
        subtitleLabel.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(8)
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
        }
        
        trialSwich.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.bottom.equalTo(button.snp.top).offset(-6)
        }
        
        button.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.horizontalEdges.equalToSuperview().inset(16)
        }
        
        let stackView = UIStackView(arrangedSubviews: [termsLabel, privacyButton, restoreButton, termsButton])
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.alignment = .center

        view.addSubview(stackView)
        stackView.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(button.snp.bottom)
            make.height.equalTo(18)
            make.horizontalEdges.greaterThanOrEqualToSuperview().inset(16)
        }
    }
    
    @objc private func closeDidTap() {
        viewModel.closeDidTap()
    }
    @objc private func contineuButtonDidTap() {
        viewModel.contineuButtonDidTap()
    }
    @objc private func restoreDidTap() {
        viewModel.restoreDidTap()
    }
    @objc private func termsDidTap() {
        viewModel.termsDidTap()
    }
    @objc private func privacyDidTap() {
        viewModel.privacyDidTap()
    }
    
    private func bounceAnimation() {
        UIView.animate(withDuration: 0.6,
                       delay: 0,
                       options: [.repeat, .autoreverse, .allowUserInteraction],
                       animations: { [weak self] in
            self?.button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }, completion: nil)
    }
    
    
    private func showClosesButton() {
        let closeDelay: Int = Int(viewModel.isInApp ? (viewModel.config.paywallCloseDelay * 1000) : (viewModel.config.onboardingCloseDelay * 1000))
        let delay = DispatchTime.now() + .milliseconds(closeDelay)
        DispatchQueue.main.asyncAfter(deadline: delay) { [weak self] in
            UIView.animate(withDuration: 1.0) { [weak self] in
                self?.closeButton.alpha = 1
            }
        }
    }
    
    private func showTerms() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) { [weak self] in
            UIView.animate(withDuration: 1.0) { [weak self] in
                self?.termsLabel.alpha = 1
                self?.restoreButton.alpha = 1
                self?.termsButton.alpha = 1
                self?.privacyButton.alpha = 1
            }
        }
    }
}



extension ARDPaywallVC: ARDPaywallSwitchDelegate {
    func didChange(state: Bool) {
        viewModel.isTrial(enabled: state)
    }
}
