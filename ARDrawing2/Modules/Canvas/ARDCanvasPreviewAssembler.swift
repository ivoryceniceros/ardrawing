//
//  ARDCanvasPreviewAssembler.swift
//
//  Created on 4.04.25
//

import UIKit

final class ARDCanvasPreviewAssembler {
    private init() {}
    
    static func make(sketch: Sketch) -> UIViewController {
        let router = ARDCanvasPreviewRouter()
        let vm = ARDCanvasPreviewVM(router: router, sketch: sketch)
        let vc = ARDCanvasPreviewVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



