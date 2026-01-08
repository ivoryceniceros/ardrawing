//
//  ARDFavoritesRouter.swift
//
//  Created on 2.04.25
//

import UIKit

final class ARDFavoritesRouter: ARDFavoritesRouterProtocol {
  
    weak var delegate: TabBarNavigationDelegate?
    weak var root: UIViewController?
    
    func push(_ vc: UIViewController) {
        delegate?.push(vc)
    }
    
    func openSketches() {
        root?.tabBarController?.selectedIndex = 0
    }
    func addNewSketch() {
        delegate?.addNewSketch()
    }
    
    func present(_ vc: UIViewController) {
        root?.present(vc, animated: true)
    }
}


