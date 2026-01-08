//
//  ARDSettingsAssembler.swift
//
//  Created on 5.04.25
//

import UIKit

final class ARDSettingsAssembler {
    private init() {}
    
    static func make() -> UIViewController {
        let router = ARDSettingsRouter()
        let vm = ARDSettingsVM(router: router)
        let vc = ARDSettingsVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



