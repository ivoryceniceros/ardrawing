//
//  OB1.swift
//  ARDrawing2
//
//  Created n 6.04.25.
//

import UIKit
import SnapKit

final class OB1: UIViewController {
        
    private lazy var imageView: UIImageView = {
        let view = UIImageView(image: .ob1)
        view.contentMode = .scaleAspectFill
        return view
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .app90
        label.text = .Onboarding.ob1_ttl
        label.font = .headerH1
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineSpacing = 6
        
        let attributedString = NSAttributedString(
            string: .Onboarding.ob1_sttl,
            attributes: [
                .font: UIFont.body3,
                .foregroundColor: UIColor.app60,
                .paragraphStyle: paragraphStyle
            ])
        label.attributedText = attributedString
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .app05
        
        view.addSubview(imageView)
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        
        imageView.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).inset(12)
            make.centerX.equalToSuperview()
            make.width.equalToSuperview().multipliedBy(isSmallScreen ? 0.9 : 1).inset(16)
            make.height.equalTo(imageView.snp.width).multipliedBy(1.268)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(16)
            make.top.equalTo(imageView.snp.bottom).offset(isSmallScreen ? 16 : 32*2)
        }
        
        subtitleLabel.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(8)
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
        }
    }
}
