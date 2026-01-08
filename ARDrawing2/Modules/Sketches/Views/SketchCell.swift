//
//  SketchCell.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit
import SnapKit

final class SketchesCell: UICollectionViewCell {
    
    var didChangeIsFavorite: (() -> Void)?
    
    private lazy var imagebackgroundView: UIView = {
        let view = UIView()
        view.backgroundColor = .app00
        view.cornerRadius = 8
        return view
    }()
    
    private lazy var imageView: UIImageView = {
        let view = UIImageView()
        view.backgroundColor = .clear
        view.contentMode = .scaleAspectFit
        return view
    }()
    
    private lazy var favoriteButton: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.isFavorite0.withRenderingMode(.alwaysOriginal), for: .normal)
        button.setImage(.isFavorite1.withRenderingMode(.alwaysOriginal), for: .selected)
        button.addTarget(self, action: #selector(favoriteDidTap), for: .touchUpInside)
        button.backgroundColor = .clear
        return button
    }()
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 1
        label.textAlignment = .natural
        label.font = .subtitle2
        label.textColor = .app90
        return label
    }()
    
    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 1
        label.textAlignment = .natural
        label.font = .body3
        label.textColor = .app90
        return label
    }()
    
    private lazy var proLabel: UILabel = {
        let label = UILabel()
        label.font = .caption
        label.text = .Sketches.pro
        label.textColor = .app00
        label.textAlignment = .center
        label.numberOfLines = 1
        label.backgroundColor = .primary500
        label.cornerRadius = 24/2
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    func config(for sketch: Sketch, isPro: Bool = false) {
        
        titleLabel.isHidden = sketch.type == .uploaded
        subtitleLabel.isHidden = sketch.type == .uploaded
        favoriteButton.isHidden = sketch.type == .uploaded
        
        imageView.image = sketch.image
        titleLabel.text = sketch.name
        subtitleLabel.text = sketch.drawDuration?.rawValue ?? DrawDuration.medium.rawValue
        favoriteButton.isSelected = sketch.isFavorite
        proLabel.isHidden = !isPro
    }
    
    override var isSelected: Bool {
        didSet {
            backgroundColor = isSelected ? .app30 : .clear
            imagebackgroundView.backgroundColor = isSelected ? .app30 : .app00
        }
    }
    
    private func setupUI() {
        contentView.backgroundColor = .clear
        backgroundColor = .clear
        cornerRadius = 8
        
        contentView.addSubview(imagebackgroundView)
        imagebackgroundView.addSubview(imageView)
        contentView.addSubview(favoriteButton)
        contentView.addSubview(proLabel)
        contentView.addSubview(titleLabel)
        contentView.addSubview(subtitleLabel)
        
        imagebackgroundView.snp.makeConstraints { make in
            make.top.horizontalEdges.equalToSuperview()
            make.height.equalTo(imagebackgroundView.snp.width)
        }
        
        imageView.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview().inset(13)
            make.verticalEdges.equalToSuperview().inset(14)
        }
        
        proLabel.snp.makeConstraints { make in
            make.top.leading.equalToSuperview().inset(8)
            make.width.equalTo(52)
            make.height.equalTo(24)
        }
        
        favoriteButton.snp.makeConstraints { make in
            make.size.equalTo(32)
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalTo(imagebackgroundView.snp.bottom)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(imagebackgroundView.snp.bottom).offset(16)
            make.horizontalEdges.equalToSuperview()
        }
        
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(4)
            make.bottom.horizontalEdges.equalToSuperview()
        }
    }
    
    @objc private func favoriteDidTap(_ sender: UIButton) {
        sender.isSelected.toggle()
        didChangeIsFavorite?()
    }
}

