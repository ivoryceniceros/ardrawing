//
//  ARDTabBarVM.swift
//
//  Created on 2.04.25
//

import UIKit
import AVKit

protocol ARDTabBarRouterProtocol {
    func present(_ vc: UIViewController)
    func push(_ vc: UIViewController)
}

final class ARDTabBarVM: NSObject, ARDTabBarViewModelProtocol {
    private let router: ARDTabBarRouterProtocol
    private let picker = UIImagePickerController()
    private let storage = SketchesWorker()
    
    init(router: ARDTabBarRouterProtocol) {
        self.router = router
        super.init()
        picker.delegate = self
    }
    
    func buttonDidTap() {
        let alert = makeAlert()
        router.present(alert)
    }
    
    private func makeAlert() -> UIAlertController {
        let alert = UIAlertController(title: .Alert.sheetTitle, message: nil, preferredStyle: .actionSheet)
        let camera = UIAlertAction(title: .Alert.camera, style: .default) { [weak self] _ in
            //camera
            guard UIImagePickerController.isSourceTypeAvailable(.camera) else { return }
            guard let self else { return }
            
            let status = AVCaptureDevice.authorizationStatus(for: .video)
            guard status == .authorized || status == .notDetermined else { return }
            
            picker.sourceType = .camera
            picker.allowsEditing = false
            router.present(picker)
        }
        
        let gallery = UIAlertAction(title: .Alert.gallery, style: .default) { [weak self] _ in
            //gallery
            guard let self else { return }
            guard UIImagePickerController.isSourceTypeAvailable(.photoLibrary) else { return }
            picker.sourceType = .photoLibrary
            router.present(picker)
        }
        
        let cancel = UIAlertAction(title: .Alert.cancel, style: .cancel)
        alert.addAction(camera)
        alert.addAction(gallery)
        alert.addAction(cancel)
        return alert
    }
}

extension ARDTabBarVM: UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let image = info[.originalImage] as? UIImage else {
            print("[\(Self.self), \(#function)], Error: Cannot get image from info")
            return
        }
        picker.dismiss(animated: true) { [weak self] in
            let uploaded = Sketch(image: image, type: .uploaded)
            self?.storage.create(dto: uploaded) { _ in
                
                DispatchQueue.main.async {
                    let vc = ARDCameraPreviewAssembler.make(sketch: uploaded)
                    self?.router.push(vc)
                }
            }
        }
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}

extension ARDTabBarVM: TabBarNavigationDelegate {
    func push(_ vc: UIViewController) {
        router.push(vc)
    }
    
    func addNewSketch() {
        buttonDidTap()
    }
    
}
