//
//  CategoriesViewCell.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import UIKit
import SnapKit

final class CategoriesViewCell: UICollectionViewCell {
    
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .subtitle2
        label.textColor = .app90
        label.textAlignment = .center
        return label
    }()
    
    override var isSelected: Bool {
        didSet {
            contentView.backgroundColor = isSelected ? .primary500 : .primary50
            titleLabel.textColor = isSelected ? .app00 : .app90
            titleLabel.font = isSelected ? .subtitle1 : .subtitle2
        }
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    func config(for category: SketchCategory) {
        titleLabel.text = category.localized
    }
    
    private func setupUI() {
        contentView.cornerRadius = 36/2
        contentView.backgroundColor = .primary50
        contentView.addSubview(titleLabel)
        
        titleLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }

}
