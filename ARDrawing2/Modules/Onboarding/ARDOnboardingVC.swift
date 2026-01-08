//
//  ARDOnboardingVC.swift
//
//  Created on 6.04.25
//

import UIKit
import SnapKit
import StoreKit

protocol PWVC: UIViewController {}

protocol ARDOnboardingViewModelProtocol {
    var pages: [UIViewController] { get }
    var configure: RemoteConfig { get }
}

final class ARDOnboardingVC: UIPageViewController, PWVC {
    
    private let viewModel: ARDOnboardingViewModelProtocol
    
    private lazy var pageControl: ARDPageControl = {
        let pc = ARDPageControl()
        pc.currentPage = 0
        pc.isHidden = !viewModel.configure.isPagingEnabled
        pc.numberOfPages = viewModel.pages.count + 1
        return pc
    }()
    
    private lazy var button: ARDOnboardingButton = {
        let button = ARDOnboardingButton()
        button.config(style: .onboarding)
        button.addTarget(self, action: #selector(continueDidTap), for: .touchUpInside)
        return button
    }()
    
    init(viewModel: ARDOnboardingViewModelProtocol) {
        self.viewModel = viewModel
        super.init(transitionStyle: .scroll, navigationOrientation: .horizontal)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        delegate = self
        setViewControllers([viewModel.pages[0]], direction: .forward, animated: true)
        setupUI()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        bounceAnimation()
    }
    
    private func setupUI() {
        view.addSubview(pageControl)
        view.addSubview(button)
        
        pageControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(button.snp.top).offset(-24)
        }
        
        button.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(24)
            make.horizontalEdges.equalToSuperview().inset(16)
        }
        
    }
    
    @objc private func continueDidTap() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        guard let currentPage = viewControllers?[0] else { return }
        guard let currentIndex = viewModel.pages.firstIndex(of: currentPage) else { return }
        let nextIndex = currentIndex + 1
        
        if nextIndex == viewModel.pages.count - 1 {
            UIView.animate(withDuration: 1, animations: { [weak self] in
                self?.button.alpha = 0
            }, completion: { [weak self] _  in
                self?.button.isHidden = true
            })
        }
        
        guard nextIndex < viewModel.pages.count else { return }
        let nextPage = viewModel.pages[nextIndex]
        if nextPage == viewModel.pages[1] && viewModel.configure.isReviewEnabled {
            guard let scene = UIApplication.shared.connectedScenes.first(where: { $0.activationState == .foregroundActive }) as? UIWindowScene  else { return }
            SKStoreReviewController.requestReview(in: scene)
        }
        
        pageControl.currentPage += 1
        setViewControllers([nextPage], direction: .forward, animated: true, completion: nil)
    }
    
    private func bounceAnimation() {
        UIView.animate(withDuration: 0.6,
                       delay: 0,
                       options: [.repeat, .autoreverse, .allowUserInteraction],
                       animations: {
            self.button.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }, completion: nil)
    }
}

extension ARDOnboardingVC: UIPageViewControllerDelegate {
    func pageViewController(_ pageViewController: UIPageViewController,
                            didFinishAnimating finished: Bool,
                            previousViewControllers: [UIViewController],
                            transitionCompleted completed: Bool) {
        
        guard let viewControllers = pageViewController.viewControllers else { return }
        guard let currentIndex = viewModel.pages.firstIndex(of: viewControllers[0]) else { return }
        
        pageControl.currentPage = currentIndex
    }
}


