//
//  ARDFavoritesVM.swift
//
//  Created on 2.04.25
//

import UIKit

protocol ARDFavoritesRouterProtocol {
    func push(_ vc: UIViewController)
    func present(_ vc: UIViewController)
    func openSketches()
    func addNewSketch()
}

final class ARDFavoritesVM: ARDFavoritesViewModelProtocol {
    private let router: ARDFavoritesRouterProtocol
    private let storage = SketchesWorker()
    var updateUI: (() -> Void)?
    var sketches: [Sketch] = [] { didSet { updateUI?() }}
    private var selectedType: SketchType = .inApp
    
    init(router: ARDFavoritesRouterProtocol) {
        self.router = router
    }
    
    func viewWillAppear() {
        fetch()
    }
    
    func select(type: SketchType) {
        selectedType = type
        fetch()
    }
    
    private func fetch() {
        switch selectedType {
        case .uploaded:
            fetchUploaded()
        case .inApp:
            fetchInApp()
        }
    }
    
    private func fetchInApp() {
        storage.loadFavorites { [weak self] dic in
            self?.sketches = Sketch.inApp
                .filter { dic[$0.id] ?? false}
                .map { sketch in
                    var mutableSketch = sketch
                    mutableSketch.isFavorite = true
                    return mutableSketch
                }
        }
    }
    
    private func fetchUploaded() {
        storage.fetch { [weak self] sketches in
            let uploaded = sketches.filter { $0.type == .uploaded }
            self?.sketches = uploaded
        }
    }
    
    func toggleFavorite(at indexPath: IndexPath) {
        var sketch = sketches[indexPath.row]
        sketch.isFavorite = !sketch.isFavorite
        storage.update(dto: sketch) { [weak self] _ in
            self?.fetch()
        }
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
    
    func placeholderDidTap() {
        switch selectedType {
        case .inApp:
            router.openSketches()
        case .uploaded:
            router.addNewSketch()
        }
    }
}


