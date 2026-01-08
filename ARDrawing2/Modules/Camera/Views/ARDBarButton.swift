//
//  CameraBarButton.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit
import SnapKit

final class ARDBarButton: UIButton {
    
    var image: UIImage?
    var selectedImage: UIImage?
    
    var title: String? {
        get { buttonTitleLabel.text }
        set { buttonTitleLabel.text = newValue }
    }
    
    private lazy var buttonImageView: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    private lazy var buttonTitleLabel: UILabel = {
       let label = UILabel()
        label.font = .caption
        label.textColor = .app90
        label.textAlignment = .center
        return label
    }()
    
    override var isSelected: Bool {
        didSet {
            buttonTitleLabel.textColor = isSelected ? .primary500 : .app90
            buttonImageView.image = isSelected ? selectedImage : image
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        buttonImageView.image = isSelected ? selectedImage : image
    }
    
    private func setupUI() {
        addSubview(buttonImageView)
        addSubview(buttonTitleLabel)
        
        buttonImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
            make.top.equalToSuperview().inset(3.5)
            make.centerX.equalToSuperview()
        }
        
        buttonTitleLabel.snp.makeConstraints { make in
            make.top.equalTo(buttonImageView.snp.bottom)
            make.height.equalTo(18)
            make.bottom.equalToSuperview().inset(3.5 + (isSmallScreen ? 0 : 34))
            make.centerX.equalToSuperview()
        }
    }
}
