//
//  ARDUploadedPreviewAssembler.swift
//
//  Created on 3.04.25
//

import UIKit

final class ARDCameraPreviewAssembler {
    private init() {}
    
    static func make(sketch: Sketch) -> UIViewController {
        let router = ARDCameraPreviewRouter()
        let vm = ARDCameraPreviewVM(router: router, sketch: sketch)
        let vc = ARDCameraPreviewVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



