//
//  ARDTabBarAssembler.swift
//
//  Created on 2.04.25
//

import UIKit

final class ARDTabBarAssembler {
    private init() {}
    
    static func make() -> UIViewController {
        let router = ARDTabBarRouter()
        let vm = ARDTabBarVM(router: router)
        let vc = ARDTabBarVC(viewModel: vm)
        vc.viewControllers = [makeSketches(navigation: vm), UIViewController(), makeFavorites(navigation: vm)]
        router.root = vc
        return vc
    }
    
    private static func makeSketches(navigation delegate: TabBarNavigationDelegate) -> UIViewController {
        let vc = ARDSketchesAssembler.make(navigation: delegate)
        vc.tabBarItem = UITabBarItem(title: .TabBar.sketches,
                                     image: .sketches0,
                                     selectedImage: .sketches1)
        let nc = UINavigationController(rootViewController: vc)
        vc.title = .TabBar.sketches
        nc.navigationBar.isHidden = false
        return nc
    }
    
    private static func makeFavorites(navigation delegate: TabBarNavigationDelegate) -> UIViewController {
        let vc = ARDFavoritesAssembler.make(navigation: delegate)
        vc.tabBarItem = UITabBarItem(title: .TabBar.favorites,
                                     image: .favorites0,
                                     selectedImage: .favorites1)
        let nc = UINavigationController(rootViewController: vc)
        vc.title = .TabBar.favorites
        nc.navigationBar.isHidden = false
        return nc
    }
}



