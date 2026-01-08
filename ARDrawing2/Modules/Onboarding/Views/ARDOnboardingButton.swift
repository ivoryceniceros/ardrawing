//
//  ARDOnboardingButton.swift
//  ARDrawing2
//
//  Created on 6.04.25.
//

import UIKit
import SnapKit

final class ARDOnboardingButton: UIButton {
    private lazy var mainTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .button
        label.textAlignment = .center
        label.textColor = .app00
        return label
    }()
    
    private lazy var subTitleLabel: UILabel = {
        let label = UILabel()
        label.font = .button
        label.textAlignment = .center
        label.textColor = .app00
        return label
    }()
    
    private lazy var icon: UIImageView = {
        let imageView = UIImageView(image: .obIcon)
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    override var isHighlighted: Bool {
        didSet {
            backgroundColor = isHighlighted ? .primary500.withAlphaComponent(0.7) : .primary500
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    private func setupUI() {
        backgroundColor = .primary500
        cornerRadius = 56/2
        addSubview(mainTitleLabel)
        addSubview(subTitleLabel)
        addSubview(icon)
        
        mainTitleLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        mainTitleLabel.setContentHuggingPriority(.required, for: .horizontal)

        mainTitleLabel.snp.makeConstraints { make in
            make.top.greaterThanOrEqualToSuperview().inset(8).priority(.low)
            make.center.equalToSuperview().priority(.medium)
            make.horizontalEdges.greaterThanOrEqualToSuperview().inset(16).priority(.low)
        }
        
        icon.snp.makeConstraints { make in
            make.size.equalTo(24)
            make.centerY.equalToSuperview()
            make.leading.equalTo(mainTitleLabel.snp.trailing).offset(8)
        }
        
        subTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(mainTitleLabel.snp.bottom).offset(4)
            make.horizontalEdges.equalToSuperview().inset(16)
            make.bottom.equalToSuperview().inset(8)
        }
        
        snp.makeConstraints { make in
            make.width.greaterThanOrEqualTo(100)
            make.height.equalTo(56)
        }
    }
    
    enum BTNStyle {
        case onboarding, paywall
    }
    
    func config(style: BTNStyle, title: String? = nil, subtitle: String? = nil) {
        switch style {
        case .onboarding:
            mainTitleLabel.text = .Onboarding.ob_btn_ttl
            subTitleLabel.text = nil
        case .paywall:
            if subtitle == nil {
                mainTitleLabel.text = title
                subTitleLabel.text = nil
            } else {
                mainTitleLabel.text = title
                subTitleLabel.text = subtitle
                mainTitleLabel.font = .button
                icon.isHidden = true
            }
        }
        layoutIfNeeded()
    }
    
}
