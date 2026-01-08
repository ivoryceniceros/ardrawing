//
//  ARDSettingsRouter.swift
//
//  Created on 5.04.25
//

import UIKit

final class ARDSettingsRouter: ARDSettingsRouterProtocol {
    func present(_ vc: UIViewController) {
        root?.present(vc, animated: true)
    }
    
    weak var root: UIViewController?
}


