//
//  ARDOnboardingVM.swift
//
//  Created on 6.04.25
//

import UIKit

protocol ARDOnboardingRouterProtocol {}

final class ARDOnboardingVM: ARDOnboardingViewModelProtocol {
    var pages: [UIViewController]
    var configure: RemoteConfig
    
    private let router: ARDOnboardingRouterProtocol
    
    init(
        router: ARDOnboardingRouterProtocol,
        pages: [UIViewController],
        configure: RemoteConfig
    ) {
        self.router = router
        self.pages = pages
        self.configure = configure
    }
}


