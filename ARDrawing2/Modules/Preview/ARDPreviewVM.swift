//
//  ARDPreviewVM.swift
//
//  Created on 4.04.25
//

import UIKit

protocol ARDPreviewRouterProtocol {
    func push(_ vc: UIViewController)
}

final class ARDPreviewVM: ARDPreviewViewModelProtocol {
    private let router: ARDPreviewRouterProtocol
    private let storage = SketchesWorker()
    
    var sketch: Sketch
    
    init(
        router: ARDPreviewRouterProtocol,
        sketch: Sketch
    ) {
        self.router = router
        self.sketch = sketch
    }
    func likeDidTap() {
        sketch.isFavorite.toggle()
        storage.update(dto: sketch)
    }
    
    func cameraDidTap() {
        let vc = ARDCameraPreviewAssembler.make(sketch: sketch)
        router.push(vc)
    }
    
    func canvasDidTap() {
        let vc = ARDCanvasPreviewAssembler.make(sketch: sketch)
        router.push(vc)
    }
}


