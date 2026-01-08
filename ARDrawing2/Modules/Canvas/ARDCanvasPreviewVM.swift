//
//  ARDCanvasPreviewVM.swift
//
//  Created on 4.04.25
//

import Foundation

protocol ARDCanvasPreviewRouterProtocol {}

final class ARDCanvasPreviewVM: ARDCanvasPreviewViewModelProtocol {
    var sketch: Sketch
    
    private let router: ARDCanvasPreviewRouterProtocol
    
    init(
        router: ARDCanvasPreviewRouterProtocol,
        sketch: Sketch
    ) {
        self.router = router
        self.sketch = sketch
    }
}


