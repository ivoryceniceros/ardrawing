//
//  ARDUploadedPreviewRouter.swift
//
//  Created on 3.04.25
//

import UIKit

final class ARDCameraPreviewRouter: ARDUploadedPreviewRouterProtocol {
    weak var root: UIViewController?
    
    func present(_ vc: UIViewController) {
        root?.present(vc, animated: true)
    }
}


