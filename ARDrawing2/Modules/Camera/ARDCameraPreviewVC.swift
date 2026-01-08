//
//  ARDUploadedPreviewVC.swift
//
//  Created on 3.04.25
//

import UIKit
import SnapKit
import AVFoundation
import Photos

protocol ARDUploadedPreviewViewModelProtocol {
    var sketch: Sketch { get }
    func showPhotosAccessAlert()
    func toggleFlashlight(_ button: UIButton)
}

final class ARDCameraPreviewVC: UIViewController {
    
    private let viewModel: ARDUploadedPreviewViewModelProtocol
    private let session = AVCaptureSession()
    private lazy var output = AVCapturePhotoOutput()
    
    private lazy var lockButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.lock0.withRenderingMode(.alwaysOriginal), for: .normal)
        button.setImage(.lock1.withRenderingMode(.alwaysOriginal), for: .selected)
        button.addTarget(self, action: #selector(lockDidTap), for: .touchUpInside)
        return button
    }()

    private lazy var cameraView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        return view
    }()
    
    private lazy var previewLayer: AVCaptureVideoPreviewLayer = {
        let previewLayer = AVCaptureVideoPreviewLayer(session: session)
        previewLayer.videoGravity = .resizeAspectFill
        return previewLayer
    }()
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView(image: viewModel.sketch.image)
        view.contentMode = .scaleAspectFit
        view.isUserInteractionEnabled = false
        view.clipsToBounds = true
        return view
    }()
    
    
    private lazy var gridView: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    private lazy var topControlPanel: TopContolPanel = {
        let view = TopContolPanel()
        view.delegate = self
        return view
    }()
    
    private lazy var toolsBar: ToolsView = {
        let view = ToolsView()
        view.delegate = self
        return view
    }()
    
    private lazy var tabBar: CameraPreviewTabBar = {
        let view = CameraPreviewTabBar()
        view.delegate = self
        return view
    }()
    
    init(viewModel: ARDUploadedPreviewViewModelProtocol) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        topControlPanel.isOpen = false
        toolsBar.snp.updateConstraints { $0.height.equalTo(0)}
        toolsBar.alpha = 0
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard previewLayer.frame != cameraView.bounds else { return }
        previewLayer.frame = cameraView.bounds
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        startScaning()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        session.stopRunning()
    }
    
    private func setupUI() {
        view.backgroundColor = .app05
        title = viewModel.sketch.name ?? .Alert.camera
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: lockButton)
        
        view.addSubview(cameraView)
        cameraView.layer.addSublayer(previewLayer)
        cameraView.addSubview(imageView)
        cameraView.addSubview(topControlPanel)
        view.addSubview(gridView)
        view.addSubview(toolsBar)
        view.addSubview(tabBar)
        
        cameraView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(16)
            make.horizontalEdges.equalToSuperview().inset(16)
            make.bottom.equalTo(toolsBar.snp.top)
        }
        
        imageView.snp.makeConstraints { make in
            make.edges.equalTo(cameraView)
        }
        
        gridView.snp.makeConstraints { make in
            make.edges.equalTo(imageView)
        }
        
        topControlPanel.snp.makeConstraints { make in
            make.bottom.equalToSuperview().inset(16)
            make.horizontalEdges.equalToSuperview()
        }
        
        toolsBar.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview()
            make.bottom.equalTo(tabBar.snp.top)
        }
        
        tabBar.snp.makeConstraints { make in
            make.bottom.horizontalEdges.equalToSuperview()
        }
    }
    
    @objc private func lockDidTap() {
        lockButton.isSelected.toggle()
        UIApplication.shared.isIdleTimerDisabled = lockButton.isSelected
        tabBar.isUserInteractionEnabled = !lockButton.isSelected
        topControlPanel.isUserInteractionEnabled = !lockButton.isSelected
        toolsBar.isUserInteractionEnabled = !lockButton.isSelected
    }
    
}

extension ARDCameraPreviewVC: CameraBarViewDelegate {
    func didSelect(_ state: CameraBarViewState?) {
        toolsBar.config(for: state)
        topControlPanel.isOpen = true
        hide(false)
    }
}

extension ARDCameraPreviewVC: ToolsViewDelegate {
    func gridDidChange(_ state: GridControlsState) {
        switch state {
        case .none:
            gridView.image = nil
        case .three:
            gridView.image = .grid3
        case .four:
            gridView.image = .grid4
        case .six:
            gridView.image = .grid6
        }
    }
    
    func zoomDidChange(_ scale: CGFloat) {
        imageView.transform = CGAffineTransform(scaleX: scale, y: scale)
    }
    
    func opacityDidChange(_ opacity: CGFloat) {
        imageView.alpha = opacity
    }
    
    func cameraDidTap() {
        guard output.connection(with: .video) != nil else { return }
        output.capturePhoto(with: AVCapturePhotoSettings(), delegate: self)
    }
    
}

extension ARDCameraPreviewVC: TopContolPanelDelegate {
    func toggleTorch(sender: UIButton) {
        viewModel.toggleFlashlight(sender)
    }
    
    func flip() {
        imageView.transform = imageView.transform.scaledBy(x: -1, y: 1)
    }
    
    func rotateLeft() {
        imageView.transform = imageView.transform.rotated(by: -.pi / 2)
    }
    
    func rotateRight() {
        imageView.transform = imageView.transform.rotated(by: .pi / 2)
    }
    
    func hide(_ hide: Bool) {
        toolsBar.snp.updateConstraints { make in
            make.height.equalTo(hide ? 0 : 76)
        }
        
        UIView.animate(withDuration: 0.3) { [weak self] in
            self?.toolsBar.alpha = hide ? 0 : 1
            self?.view.layoutIfNeeded()
        }
    }
}


//MARK: snapshot
extension ARDCameraPreviewVC: AVCapturePhotoCaptureDelegate {
    func photoOutput(_ output: AVCapturePhotoOutput, didFinishProcessingPhoto photo: AVCapturePhoto, error: Error?) {
        guard let imageData = photo.fileDataRepresentation(), let image = UIImage(data: imageData) else {
            print("Failed to capture photo")
            return
        }
        saveImageToPhotos(image)
        simulateScreenshotFlash()
    }
    
    @objc private func image(_ image: UIImage, didFinishSavingWithError error: Error?, contextInfo: UnsafeRawPointer) {
        if let error = error {
            print("Error saving photo: \(error.localizedDescription)")
        } else {
            print("Photo saved successfully")
        }
    }
    
    private func simulateScreenshotFlash() {
        let flashView = UIView(frame: cameraView.bounds)
        flashView.backgroundColor = .white
        flashView.alpha = 0
        cameraView.addSubview(flashView)
        
        UIView.animate(withDuration: 0.1, animations: {
            flashView.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.2, animations: {
                flashView.alpha = 0
            }) { _ in
                flashView.removeFromSuperview()
            }
        }
    }
    
    func saveImageToPhotos(_ image: UIImage) {
        PHPhotoLibrary.requestAuthorization { status in
               DispatchQueue.main.async { [weak self] in
                   guard let self else { return }
                   switch status {
                   case .authorized:
                       UIImageWriteToSavedPhotosAlbum(image, self, #selector(self.image(_:didFinishSavingWithError:contextInfo:)), nil)
                   case .denied, .restricted:
                       viewModel.showPhotosAccessAlert()
                   default:
                       break
                   }
               }
           }
    }
}

//MARK: camera
extension ARDCameraPreviewVC {
    private func startCameraSession() {
        guard session.inputs.isEmpty else { return }
        guard let device = AVCaptureDevice.default(for: .video) else { return }
        
        do {
            let input = try AVCaptureDeviceInput(device: device)
            session.addInput(input)
            
            if session.canAddOutput(output) {
                session.addOutput(output)
            }
            
            DispatchQueue.global(qos: .userInitiated).async {
                self.session.startRunning()
            }
        } catch {
            print("[\(Self.self)] error: \(error.localizedDescription)")
        }
    }
    
    private func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            completion(true)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video, completionHandler: completion)
        default:
            print("[\(Self.self)] Camera access denied")
            completion(false)
        }
    }
    
    private func startScaning() {
        ParametrsKeeper.set(.isSystemAlertPresented, value: true)
         checkCameraPermission { [weak self] isAllowed in
             guard isAllowed else { return }
             self?.startCameraSession()
             DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                 ParametrsKeeper.set(.isSystemAlertPresented, value: false)
             }
         }
     }
}

