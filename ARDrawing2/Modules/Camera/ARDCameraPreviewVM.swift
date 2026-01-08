//
//  ARDUploadedPreviewVM.swift
//
//  Created on 3.04.25
//

import UIKit
import Photos

protocol ARDUploadedPreviewRouterProtocol {
    func present(_ vc: UIViewController)
}

final class ARDCameraPreviewVM: ARDUploadedPreviewViewModelProtocol {
    private let router: ARDUploadedPreviewRouterProtocol
    var sketch: Sketch
    
    init(
        router: ARDUploadedPreviewRouterProtocol,
        sketch: Sketch
    ) {
        self.router = router
        self.sketch = sketch
    }
    
    
    func showPhotosAccessAlert() {
        let alert = UIAlertController(
            title: .Alert.photos_access_denied,
            message: .Alert.enable_photos_access_in_settings,
            preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: .Alert.settings, style: .default) { _ in
            if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(settingsURL)
            }
        })
        
        alert.addAction(UIAlertAction(title: .Alert.cancel, style: .cancel))
        
        DispatchQueue.main.async { [weak self] in
            self?.router.present(alert)
        }
    }
    
    func toggleFlashlight(_ button: UIButton) {
        guard let device = AVCaptureDevice.default(for: .video), device.hasTorch  else { return }
        
        do {
            try device.lockForConfiguration()
            if device.torchMode == .off {
                try device.setTorchModeOn(level: AVCaptureDevice.maxAvailableTorchLevel)
                button.isSelected = true
            } else {
                device.torchMode = .off
                button.isSelected = false
            }
            device.unlockForConfiguration()
        } catch {
            print("[\(Self.self)] error: \(error.localizedDescription)")
        }
    }
    
}


