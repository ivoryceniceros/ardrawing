//
//  ARDPaywallRouter.swift
//
//  Created on 6.04.25
//

import UIKit

final class ARDPaywallRouter: ARDPaywallRouterProtocol {
    weak var root: UIViewController?
    
    func present(_ vc: UIViewController) {
        root?.present(vc, animated: true)
    }
    
    func close() {
        root?.dismiss(animated: true)
    }
}


