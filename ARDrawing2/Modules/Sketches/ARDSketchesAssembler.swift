//
//  ARDSketchesAssembler.swift
//
//  Created on 2.04.25
//

import UIKit

final class ARDSketchesAssembler {
    private init() {}
    
    static func make(navigation delegate: TabBarNavigationDelegate) -> UIViewController {
        let router = ARDSketchesRouter()
        router.delegate = delegate
        let vm = ARDSketchesVM(router: router)
        let vc = ARDSketchesVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



