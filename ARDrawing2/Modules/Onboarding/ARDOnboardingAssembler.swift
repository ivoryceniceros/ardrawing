//
//  ARDOnboardingAssembler.swift
//
//  Created on 6.04.25
//

import UIKit
import ApphudSDK

final class ARDOnboardingAssembler {
    private init() {}
    
    static func make(configure: RemoteConfig, products: [ApphudProduct]) -> UIViewController {
        let router = ARDOnboardingRouter()
        let pages = [
            OB1(),
            OB2(),
            OB3(),
            ARDPaywallAssembler.make(isInApp: false, config: configure, products: products)
        ]
        let vm = ARDOnboardingVM(router: router, pages: pages, configure: configure)
        let vc = ARDOnboardingVC(viewModel: vm)
        router.root = vc
        return vc
    }
    

}



