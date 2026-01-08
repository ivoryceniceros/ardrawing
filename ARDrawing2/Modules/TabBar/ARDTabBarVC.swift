//
//  ARDTabBarVC.swift
//
//  Created on 2.04.25
//

import UIKit
import SnapKit

protocol ARDTabBarViewModelProtocol {
    func buttonDidTap()
}

final class ARDTabBarVC: UITabBarController {
    
    private let viewModel: ARDTabBarViewModelProtocol
    
    init(viewModel: ARDTabBarViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        let customTabBar = ARDCustomTabBar()
        navigationItem.backButtonTitle = ""
        setValue(customTabBar, forKey: "tabBar")
        delegate = self
        customTabBar.configureButtonAction(target: self, action: #selector(buttonDidTap))
    }
    
    @objc private func buttonDidTap() {
        viewModel.buttonDidTap()
    }
}



extension ARDTabBarVC: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
        guard let selectedIndex = tabBarController.viewControllers?.firstIndex(of: viewController) else { return true }
        return selectedIndex == 1 ? false : true
    }
}
