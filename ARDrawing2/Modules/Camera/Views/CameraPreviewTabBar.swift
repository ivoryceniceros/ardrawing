//
//  CameraPreviewTabBar.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit
import SnapKit

protocol CameraBarViewDelegate: AnyObject {
    func didSelect(_ state: CameraBarViewState?)
}

enum CameraBarViewState {
    case opacity, zooming, camera, grid
}

final class CameraPreviewTabBar: UIView {
    
    weak var delegate: CameraBarViewDelegate?
    private var buttons: [UIButton] {
        [opacityButton, zoomingButton, cameraButton, gridButton]
    }
    
    private lazy var opacityButton: ARDBarButton = {
       let button = ARDBarButton()
        button.image = .opacity0
        button.selectedImage = .opacity1
        button.title = .CameraPreview.opacity
        button.addTarget(self, action: #selector(buttonDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var zoomingButton: ARDBarButton = {
       let button = ARDBarButton()
        button.image = .zoom0
        button.selectedImage = .zoom1
        button.title = .CameraPreview.zooming
        button.addTarget(self, action: #selector(buttonDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var cameraButton: ARDBarButton = {
       let button = ARDBarButton()
        button.image = .camera0
        button.selectedImage = .camera1
        button.title = .CameraPreview.camera
        button.addTarget(self, action: #selector(buttonDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var gridButton: ARDBarButton = {
       let button = ARDBarButton()
        button.image = .grid0
        button.selectedImage = .grid1
        button.title = .CameraPreview.grid
        button.addTarget(self, action: #selector(buttonDidTap), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        backgroundColor = .app00
        addSubview(opacityButton)
        addSubview(zoomingButton)
        addSubview(cameraButton)
        addSubview(gridButton)
        
        opacityButton.snp.makeConstraints { make in
            make.leading.verticalEdges.equalToSuperview()
            make.width.equalToSuperview().multipliedBy(0.25)
        }
        
        zoomingButton.snp.makeConstraints { make in
            make.leading.equalTo(opacityButton.snp.trailing)
            make.width.verticalEdges.equalTo(opacityButton)
        }
        
        cameraButton.snp.makeConstraints { make in
            make.leading.equalTo(zoomingButton.snp.trailing)
            make.width.verticalEdges.equalTo(opacityButton)
        }
        
        gridButton.snp.makeConstraints { make in
            make.leading.equalTo(cameraButton.snp.trailing)
            make.trailing.equalToSuperview()
            make.width.verticalEdges.equalTo(opacityButton)
        }
        
    }
    
    @objc private func buttonDidTap(_ sender: UIButton) {
        if sender.isSelected {
            sender.isSelected.toggle()
            delegate?.didSelect(nil)
        } else {
            buttons.forEach { $0.isSelected = false }
            sender.isSelected = true

            switch sender {
            case opacityButton:
                delegate?.didSelect(.opacity)
            case zoomingButton:
                delegate?.didSelect(.zooming)
            case cameraButton:
                delegate?.didSelect(.camera)
            case gridButton:
                delegate?.didSelect(.grid)
            default:
                return
            }
        }
    }
}
