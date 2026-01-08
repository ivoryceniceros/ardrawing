//
//  ARDSketchesRouter.swift
//
//  Created on 2.04.25
//

import UIKit

protocol TabBarNavigationDelegate: AnyObject {
    func push(_ vc: UIViewController)
    func addNewSketch()
}

final class ARDSketchesRouter: ARDSketchesRouterProtocol {
    weak var delegate: TabBarNavigationDelegate?
    weak var root: UIViewController?
    
    func push(_ vc: UIViewController) {
        delegate?.push(vc)
    }
    
    func present(_ vc: UIViewController) {
        root?.present(vc, animated: true)
    }
}


