//
//  ARDPreviewAssembler.swift
//
//  Created on 4.04.25
//

import UIKit

final class ARDPreviewAssembler {
    private init() {}
    
    static func make(sketch: Sketch) -> UIViewController {
        let router = ARDPreviewRouter()
        let vm = ARDPreviewVM(router: router, sketch: sketch)
        let vc = ARDPreviewVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



