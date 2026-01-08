//
//  SettingsCell.swift
//  ARDrawing2
//
//  Created on 5.04.25.
//

import UIKit

final class SettingsCell: UITableViewCell {
    
    private lazy var container: UIView = {
       let view = UIView()
        view.backgroundColor = .app00
        view.cornerRadius = 60/2
        return view
    }()
    
    private lazy var cellImageView: UIImageView = {
        let imageView = UIImageView()
        return imageView
    }()
    
    private lazy var title: UILabel = {
       let label = UILabel()
        label.font = .subtitle2
        label.textColor = .app90
        label.numberOfLines = 1
        label.textAlignment = .natural
        return label
    }()
    
    private lazy var chevronImageView: UIImageView = {
        let imageView = UIImageView(image: .arrow)
        return imageView
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    func config(for item: SettingsItem) {
        cellImageView.image = item.image
        title.text = item.title
    }
    
    override func setHighlighted(_ highlighted: Bool, animated: Bool) {
        super.setHighlighted(highlighted, animated: animated)
        container.backgroundColor = highlighted ? .app30 : .app00
    }
    
    private func setupUI() {
        contentView.backgroundColor = .clear
        backgroundView?.backgroundColor = .clear
        backgroundColor = .clear
        let selectedView = UIView()
        selectedView.backgroundColor = .clear
        selectedBackgroundView = selectedView
        
        contentView.addSubview(container)
        container.addSubview(cellImageView)
        container.addSubview(title)
        container.addSubview(chevronImageView)
        
        container.snp.makeConstraints { make in
            make.horizontalEdges.equalToSuperview()
            make.verticalEdges.equalToSuperview().inset(4)
        }
        
        cellImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
            make.leading.equalToSuperview().inset(16)
            make.verticalEdges.equalToSuperview().inset(18)
        }
        
        title.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.leading.equalTo(cellImageView.snp.trailing).offset(17)
            make.trailing.equalTo(chevronImageView.snp.leading).offset(-8)
        }
        
        chevronImageView.snp.makeConstraints { make in
            make.size.equalTo(24)
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
        }
    }
}
