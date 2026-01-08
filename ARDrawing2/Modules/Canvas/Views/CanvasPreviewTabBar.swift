//
//  CanvasPreviewTabBar.swift
//  ARDrawing2
//
//  Created on 4.04.25.
//

import UIKit
import SnapKit

protocol CanvasBarViewDelegate: AnyObject {
    func didSelect(_ state: CameraBarViewState?)
}

enum CanvasBarViewState {
    case opacity, grid
}

final class CanvasPreviewTabBar: UIView {
    
    weak var delegate: CanvasBarViewDelegate?
    private var buttons: [UIButton] {
        [opacityButton, gridButton]
    }
    
    private lazy var opacityButton: ARDBarButton = {
       let button = ARDBarButton()
        button.image = .opacity0
        button.selectedImage = .opacity1
        button.title = .CameraPreview.opacity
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
        addSubview(gridButton)
        
        opacityButton.snp.makeConstraints { make in
            make.leading.verticalEdges.equalToSuperview()
        }
        
        gridButton.snp.makeConstraints { make in
            make.leading.equalTo(opacityButton.snp.trailing)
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
            case gridButton:
                delegate?.didSelect(.grid)
            default:
                return
            }
        }
    }
}
