//
//  ARDFavoritesAssembler.swift
//
//  Created on 2.04.25
//

import UIKit

final class ARDFavoritesAssembler {
    private init() {}
    
    static func make(navigation delegate: TabBarNavigationDelegate) -> UIViewController {
        let router = ARDFavoritesRouter()
        router.delegate = delegate
        let vm = ARDFavoritesVM(router: router)
        let vc = ARDFavoritesVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



