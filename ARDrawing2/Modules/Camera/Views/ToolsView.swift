//
//  ToolsView.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit
import SnapKit

protocol ToolsViewDelegate: AnyObject {
    func cameraDidTap()
    func opacityDidChange(_ opacity: CGFloat)
    func zoomDidChange(_ scale: CGFloat)
    func gridDidChange(_ state: GridControlsState)
}

final class ToolsView: UIView {
    
    weak var delegate: ToolsViewDelegate?
    
    private lazy var cameraButton: UIButton = {
        let button = UIButton(type: .system)
        button.isHidden = true
        button.setImage(.cameraButton.withRenderingMode(.alwaysOriginal), for: .normal)
        button.addTarget(self, action: #selector(cameraDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var opacitySlider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 0
        slider.maximumValue = 1
        slider.value = 1
        slider.minimumTrackTintColor = .primary500
        slider.maximumTrackTintColor = .app30
        slider.isHidden = true
        slider.addTarget(self, action: #selector(opacitySliderChanged), for: .valueChanged)
        return slider
    }()
    
    private lazy var zoomSlider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 1
        slider.maximumValue = 3
        slider.value = 1
        slider.minimumTrackTintColor = .primary500
        slider.maximumTrackTintColor = .app30
        slider.isHidden = true
        slider.addTarget(self, action: #selector(zoomSliderChanged), for: .valueChanged)
        return slider
    }()
    
    private lazy var gridControls: GridControlsView = {
        let view = GridControlsView()
        view.delegate = self
        view.isHidden = true
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        addSubview(cameraButton)
        addSubview(opacitySlider)
        addSubview(zoomSlider)
        addSubview(gridControls)
        
        snp.makeConstraints { $0.height.equalTo(76) }
        
        cameraButton.snp.makeConstraints { make in
            make.size.equalTo(60)
            make.center.equalToSuperview()
        }
        
        opacitySlider.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.center.equalToSuperview()
        }
        
        zoomSlider.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.center.equalToSuperview()
        }
        
        gridControls.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview()
            make.center.equalToSuperview()
        }
        
        
    }
    
    func config(for state: CameraBarViewState?) {
        let views = [cameraButton, opacitySlider, zoomSlider, gridControls]
        views.forEach { $0.isHidden = true }
        switch state {
        case .opacity:
            opacitySlider.isHidden.toggle()
        case .zooming:
            zoomSlider.isHidden.toggle()
        case .camera:
            cameraButton.isHidden.toggle()
        case .grid:
            gridControls.isHidden.toggle()
        case nil:
            return
        }
    }
    
    @objc private func cameraDidTap() {
        delegate?.cameraDidTap()
    }
    
    @objc private func opacitySliderChanged(_ slider: UISlider) {
        delegate?.opacityDidChange(CGFloat(slider.value))
    }
    @objc private func  zoomSliderChanged(_ slider: UISlider) {
        delegate?.zoomDidChange(CGFloat(slider.value))
    }
    
}


extension ToolsView: GridControlsDelegate {
    func didSelect(_ state: GridControlsState) {
        delegate?.gridDidChange(state)
    }
}
