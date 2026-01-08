//
//  ARDTabBarRouter.swift
//
//  Created on 2.04.25
//

import UIKit

final class ARDTabBarRouter: NSObject, ARDTabBarRouterProtocol {
    weak var root: UIViewController?
    
    func present(_ vc: UIViewController) {
        root?.present(vc, animated: true)
    }
    
    func push(_ vc: UIViewController) {
        root?.navigationController?.delegate = self
        root?.navigationController?.pushViewController(vc, animated: true)
    }
}


extension ARDTabBarRouter: UINavigationControllerDelegate {
    func navigationController(_ navigationController: UINavigationController, willShow viewController: UIViewController, animated: Bool) {
        guard let root else { return }
        
        let tabBar = root.tabBarController?.tabBar
        let navigationBar = root.navigationController?.navigationBar
        
        let isPushing = navigationController.viewControllers.count > 1
        
        tabBar?.isHidden = isPushing
        navigationBar?.isHidden = !isPushing
    }
}

