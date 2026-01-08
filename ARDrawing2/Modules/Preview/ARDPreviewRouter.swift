//
//  ARDPreviewRouter.swift
//
//  Created on 4.04.25
//

import UIKit

final class ARDPreviewRouter: ARDPreviewRouterProtocol {
    weak var root: UIViewController?
    
    func push(_ vc: UIViewController) {
        root?.navigationController?.pushViewController(vc, animated: true)
    }
}


