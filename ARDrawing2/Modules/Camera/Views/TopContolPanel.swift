//
//  TopContolPanel.swift
//  ARDrawing2
//
//  Created on 4.04.25.
//

import UIKit
import SnapKit

protocol TopContolPanelDelegate: AnyObject {
    func hide(_ hide: Bool)
    func rotateLeft()
    func rotateRight()
    func flip()
    func toggleTorch(sender: UIButton)
}

final class TopContolPanel: UIView {
    weak var delegate: TopContolPanelDelegate?
    
    var isOpen: Bool {
        get { !hideButton.isSelected }
        set { hideButton.isSelected = !newValue }
    }
    
    private lazy var hideButton: HideButton = {
        let button = HideButton()
        button.addTarget(self, action: #selector(hideButtonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var rotateView: UIView = {
        let view = UIView()
        view.backgroundColor = .app00
        view.layer.cornerRadius = 32/2
        view.addShadow(color: .app60)
        return view
    }()
    
    private lazy var rotateViewSeparator: UIView = {
       let view = UIView()
        view.backgroundColor = .app90
        return view
    }()
    
    private lazy var leftButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.rotateLeft.withRenderingMode(.alwaysOriginal), for: .normal)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(leftDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var rightButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.rotateRight.withRenderingMode(.alwaysOriginal), for: .normal)
        button.backgroundColor = .clear
        button.addTarget(self, action: #selector(rightDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var flipButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.flip0.withRenderingMode(.alwaysOriginal), for: .normal)
        button.setImage(.flip1.withRenderingMode(.alwaysOriginal), for: .selected)
        button.backgroundColor = .clear
        button.layer.cornerRadius = 32/2
        button.addShadow(color: .app60)
        button.addTarget(self, action: #selector(flipDidTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var tourchButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.flash0.withRenderingMode(.alwaysOriginal), for: .normal)
        button.setImage(.flash1.withRenderingMode(.alwaysOriginal), for: .selected)
        button.backgroundColor = .clear
        button.layer.cornerRadius = 32/2
        button.addShadow(color: .app60)
        button.addTarget(self, action: #selector(tourchDidTap), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        addSubview(hideButton)
        addSubview(rotateView)
        rotateView.addSubview(leftButton)
        rotateView.addSubview(rightButton)
        rotateView.addSubview(rotateViewSeparator)
        addSubview(flipButton)
        addSubview(tourchButton)
        
        hideButton.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.verticalEdges.equalToSuperview()
        }
        
        flipButton.snp.makeConstraints { make in
            make.size.equalTo(32)
            make.verticalEdges.equalToSuperview()
            make.trailing.equalTo(rotateView.snp.leading).offset(-16)
        }
        
        tourchButton.snp.makeConstraints { make in
            make.size.equalTo(32)
            make.verticalEdges.equalToSuperview()
            make.trailing.equalTo(flipButton.snp.leading).offset(-16)
        }
        
        rightButton.snp.makeConstraints { make in
            make.size.equalTo(18)
            make.verticalEdges.equalToSuperview().inset(7)
            make.trailing.equalToSuperview().inset(12)
        }
        
        rotateViewSeparator.snp.makeConstraints { make in
            make.width.equalTo(1)
            make.trailing.equalTo(rightButton.snp.leading).offset(-8)
            make.height.equalTo(16)
            make.centerY.equalToSuperview()
        }
        
        rotateView.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.verticalEdges.equalToSuperview()
        }
        
        leftButton.snp.makeConstraints { make in
            make.size.centerY.equalTo(rightButton)
            make.leading.equalToSuperview().inset(12)
            make.trailing.equalTo(rotateViewSeparator.snp.leading).offset(-8)
        }
        
    }
    
    @objc private func hideButtonTapped() {
        hideButton.isSelected.toggle()
        delegate?.hide(hideButton.isSelected)
    }
    
    @objc private func leftDidTap() {
        delegate?.rotateLeft()
    }
    
    @objc private func rightDidTap() {
        delegate?.rotateRight()
    }
    
    @objc private func flipDidTap() {
        flipButton.isSelected.toggle()
        delegate?.flip()
    }
    
    @objc private func tourchDidTap(_ button: UIButton) {
        delegate?.toggleTorch(sender: button)
    }
}

final class HideButton: UIButton {
    
    private lazy var label: UILabel = {
        let label = UILabel()
        label.font = .button
        label.textColor = .app90
        label.textAlignment = .center
        return label
    }()
    
    private lazy var customImageView: UIImageView = {
        let imageView = UIImageView()
        return imageView
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        label.text = isSelected ? .CameraPreview.open : .CameraPreview.hide
        customImageView.image = isSelected ? .unhideArrow : .hideArrow
        setupUI()
    }
    
    private func setupUI() {
        backgroundColor = .app00
        layer.cornerRadius = 32/2
        addShadow(color: .app60)
        addSubview(customImageView)
        addSubview(label)

        
        customImageView.snp.makeConstraints { make in
            make.size.equalTo(18)
            make.verticalEdges.equalToSuperview().inset(7)
            make.trailing.equalToSuperview().inset(12)
        }
        
        label.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(12)
            make.centerY.equalToSuperview()
            make.trailing.equalTo(customImageView.snp.leading).offset(-8)
        }
        
        
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override var isSelected: Bool {
        didSet {
            label.text = isSelected ? .CameraPreview.open : .CameraPreview.hide
            customImageView.image = isSelected ? .unhideArrow : .hideArrow
        }
    }
}
