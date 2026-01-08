//
//  ARDSketchesVM.swift
//
//  Created on 2.04.25
//

import UIKit

protocol ARDSketchesRouterProtocol {
    func push(_ vc: UIViewController)
    func present(_ vc: UIViewController)
}

final class ARDSketchesVM: ARDSketchesViewModelProtocol {
    private let router: ARDSketchesRouterProtocol
    private let storage = SketchesWorker()
    var updateUI: (() -> Void)?
    var sketches: [Sketch] = []
    private var sketchesBackup: [Sketch] = []
    private var selectedCategory: SketchCategory?
    
    init(router: ARDSketchesRouterProtocol) {
        self.router = router
    }
    
    func viewWillAppear() {
        fetch()
    }
    
    private func fetch() {
        storage.loadFavorites { [weak self] dic in
            self?.sketchesBackup = Sketch.inApp.map { sketch in
                var mutableSketch = sketch
                mutableSketch.isFavorite = dic[sketch.id] ?? false
                return mutableSketch
            }
            self?.select(category: self?.selectedCategory ?? .anime)
            self?.updateUI?()
        }
    }
    
    func select(category: SketchCategory) {
        selectedCategory = category
        sketches = sketchesBackup.filter { $0.category == category }
        updateUI?()
    }
    
    func toggleFavorite(at indexPath: IndexPath) {
        var sketch = sketches[indexPath.row]
        sketch.isFavorite = !sketch.isFavorite
        storage.update(dto: sketch)
    }
    
    func didSelect(at indexPath: IndexPath) {
        
        //MARK: paywall
        guard ParametrsKeeper.get(.isPremium) || indexPath.row == 0 else {
            PWService.shared.fetch(for: .inapp_paywall) { [weak self] products, remoteConfig in
                let vc = ARDPaywallAssembler.make(isInApp: true, config: remoteConfig, products: products)
                vc.modalPresentationStyle = .fullScreen
                self?.router.present(vc)
            }
            return
        }
        
        
        let sketch = sketches[indexPath.row]
        let vc = ARDPreviewAssembler.make(sketch: sketch)
        router.push(vc)
    }
    
    func settingsDidTap() {
        let vc = ARDSettingsAssembler.make()
        router.push(vc)
    }
    
    func premiumDidTap() {
        PWService.shared.fetch(for: .inapp_paywall) { [weak self] products, remoteConfig in
            let vc = ARDPaywallAssembler.make(isInApp: true, config: remoteConfig, products: products)
            vc.modalPresentationStyle = .fullScreen
            self?.router.present(vc)
        }
    }
    
    
}


