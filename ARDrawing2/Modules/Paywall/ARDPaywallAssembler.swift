//
//  ARDPaywallAssembler.swift
//
//  Created on 6.04.25
//

import UIKit
import ApphudSDK

final class ARDPaywallAssembler {
    private init() {}
    
    static func make(isInApp: Bool, config: RemoteConfig, products: [ApphudProduct]) -> UIViewController {
        let router = ARDPaywallRouter()
        let vm = ARDPaywallVM(router: router, isInApp: isInApp, config: config, products: products)
        let vc = ARDPaywallVC(viewModel: vm)
        router.root = vc
        return vc
    }
}



