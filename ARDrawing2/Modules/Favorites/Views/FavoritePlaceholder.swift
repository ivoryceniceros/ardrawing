//
//  FavoritePlaceholder.swift
//  ARDrawing2
//
//  Created on 5.04.25.
//

import UIKit
import SnapKit

protocol FavoritePlaceholderDelegate: AnyObject {
    func buttonDidTap()
}

final class FavoritePlaceholder: UIView {

    weak var delegate: FavoritePlaceholderDelegate?
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView(image: .placeholder)
        return view
    }()
    
    private lazy var title: UILabel = {
        let label = UILabel()
        label.font = .headerH2
        label.textColor = .black
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private lazy var subtitle: UILabel = {
        let label = UILabel()
        label.font = .body3
        label.textColor = .black
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private lazy var button: UIButton = {
        let button = UIButton(type: .system)
        button.cornerRadius = 56/2
        button.setBackgroundColor(.primary500, for: .normal)
        button.setTitleColor(.app00, for: .normal)
        button.addTarget(self, action: #selector(buttonDidTap), for: .touchUpInside)
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }

    private func setupUI() {
        addSubview(imageView)
        addSubview(title)
        addSubview(subtitle)
        addSubview(button)
        
        imageView.snp.makeConstraints { make in
            make.size.equalTo(120)
            make.top.centerX.equalToSuperview()
        }
        
        title.snp.makeConstraints { make in
            make.top.equalTo(imageView.snp.bottom).offset(8)
            make.horizontalEdges.equalToSuperview().inset(82)
        }
        
        subtitle.snp.makeConstraints { make in
            make.top.equalTo(title.snp.bottom).offset(8)
            make.horizontalEdges.equalToSuperview().inset(75)
        }
        
        button.snp.makeConstraints { make in
            make.width.equalTo(250)
            make.height.equalTo(56)
            make.centerX.equalToSuperview()
            make.top.equalTo(subtitle.snp.bottom).offset(16)
            make.bottom.equalToSuperview()
        }
    }

    func config(for type: SketchType) {
        switch type {
        case .inApp:
            title.text = .Favorites.sketch_title
            subtitle.text = .Favorites.sketch_subtitle
            button.setTitle(.Favorites.sketch_button, for: .normal)
        case .uploaded:
            title.text = .Favorites.upload_title
            subtitle.text = .Favorites.upload_subtitle
            button.setTitle(.Favorites.upload_button, for: .normal)
        }
    }
    
    @objc private func buttonDidTap() {
        delegate?.buttonDidTap()
    }
    
}
