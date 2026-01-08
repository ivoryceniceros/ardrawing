//
//  GridControlsView.swift
//  ARDrawing2
//
//  Created on 4.04.25.
//

import UIKit
import SnapKit

protocol GridControlsDelegate: AnyObject {
    func didSelect(_ state: GridControlsState)
}

enum GridControlsState {
    case none, three, four, six
}

final class GridControlsView: UIView {
    
    weak var delegate: GridControlsDelegate?
    private var buttons: [UIButton] {
        [noneButton, threeButton, fourButton, sixButton]
    }
    
    private lazy var noneButton: UIButton = {
        let button = UIButton(type: .custom)
        button.tag = 0
        button.setTitle("none", for: .normal)
        button.setTitleColor(.primary500, for: .normal)
        button.setTitleColor(.app00, for: .selected)
        button.titleLabel?.font = .button
        button.setBackgroundColor(.app00, for: .normal)
        button.setBackgroundColor(.primary600, for: .selected)
        button.cornerRadius = 36/2
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var threeButton:  UIButton = {
        let button = UIButton(type: .custom)
        button.tag = 1
        button.setTitle("3x3", for: .normal)
        button.setTitleColor(.primary500, for: .normal)
        button.setTitleColor(.app00, for: .selected)
        button.titleLabel?.font = .button
        button.setBackgroundColor(.app00, for: .normal)
        button.setBackgroundColor(.primary600, for: .selected)
        button.cornerRadius = 36/2
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var fourButton:  UIButton = {
        let button = UIButton(type: .custom)
        button.tag = 2
        button.setTitle("4x4", for: .normal)
        button.setTitleColor(.primary500, for: .normal)
        button.setTitleColor(.app00, for: .selected)
        button.titleLabel?.font = .button
        button.setBackgroundColor(.app00, for: .normal)
        button.setBackgroundColor(.primary600, for: .selected)
        button.cornerRadius = 36/2
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        return button
    }()
    
    private lazy var sixButton:  UIButton = {
        let button = UIButton(type: .custom)
        button.tag = 3
        button.setTitle("6x6", for: .normal)
        button.setTitleColor(.primary500, for: .normal)
        button.setTitleColor(.app00, for: .selected)
        button.titleLabel?.font = .button
        button.setBackgroundColor(.app00, for: .normal)
        button.setBackgroundColor(.primary600, for: .selected)
        button.cornerRadius = 36/2
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        noneButton.isSelected = true
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        addSubview(noneButton)
        addSubview(threeButton)
        addSubview(fourButton)
        addSubview(sixButton)
        
        noneButton.snp.makeConstraints { make in
            make.height.equalTo(36)
            make.verticalEdges.equalToSuperview()
            make.leading.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
        }
        
        threeButton.snp.makeConstraints { make in
            make.size.centerY.equalTo(noneButton)
            make.leading.equalTo(noneButton.snp.trailing).offset(16)
        }
        
        fourButton.snp.makeConstraints { make in
            make.size.centerY.equalTo(noneButton)
            make.leading.equalTo(threeButton.snp.trailing).offset(16)
        }
        
        sixButton.snp.makeConstraints { make in
            make.size.centerY.equalTo(noneButton)
            make.leading.equalTo(fourButton.snp.trailing).offset(16)
            make.trailing.equalToSuperview().inset(16)
        }
    }
    
    @objc private func buttonTapped(_ sender: UIButton) {
        buttons.forEach { $0.isSelected = false }
        sender.isSelected = true
        
        switch sender.tag {
        case 0:
            delegate?.didSelect(.none)
        case 1:
            delegate?.didSelect(.three)
        case 2:
            delegate?.didSelect(.four)
        case 3:
            delegate?.didSelect(.six)
        default:
            return
        }
    }
}
