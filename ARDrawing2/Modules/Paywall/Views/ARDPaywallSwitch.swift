//
//  ARDPaywallSwitch.swift
//  ARDrawing2
//
//  Created on 6.04.25.
//

import UIKit

protocol ARDPaywallSwitchDelegate: AnyObject {
    func didChange(state: Bool)
}

final class ARDPaywallSwitch: UIView {
    
    weak var delegate: ARDPaywallSwitchDelegate?
    
    private lazy var label: UILabel = {
        let label = UILabel()
        label.text = .Onboarding.pw_switch_ttl
        label.font = .caption
        label.textColor = .app90
        label.numberOfLines = 1
        label.textAlignment = .natural
        return label
    }()
    
    private lazy var switcher: UISwitch = {
        let switcher = UISwitch()
        switcher.addTarget(self, action: #selector(didChangeState), for: .valueChanged)
        return switcher
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    private func setupUI() {
        backgroundColor = .app00
        cornerRadius = 44/2
        addSubview(switcher)
        addSubview(label)
        
        label.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.leading.equalToSuperview().inset(26)
        }
        
        switcher.snp.makeConstraints { make in
            make.leading.greaterThanOrEqualTo(label.snp.trailing).offset(8)
            make.trailing.equalToSuperview().inset(18)
            make.height.equalTo(31)
            make.verticalEdges.equalToSuperview().inset(6.5)
        }
        
    }
    
    @objc private func didChangeState() {
        delegate?.didChange(state: switcher.isOn)
    }
}
