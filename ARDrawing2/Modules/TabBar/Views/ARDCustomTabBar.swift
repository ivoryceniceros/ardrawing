//
//  ARDCustomTabBar.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import UIKit

final class ARDCustomTabBar: UITabBar {
        
    private var shapeLayer: CAShapeLayer?
    
    private lazy var button: UIButton = {
        let button = UIButton(type: .custom)
        button.setImage(.tbButton, for: .normal)
        
        button.layer.shadowColor = UIColor.primary500.withAlphaComponent(0.5).cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 4)
        button.layer.shadowRadius = 12
        button.layer.shadowOpacity = 1
        button.layer.masksToBounds = false
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setAppearence()
        addSubview(button)
        button.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview().inset(-22)
            make.size.equalTo(56)
        }
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        addShape()
    }
    
    func configureButtonAction(target: Any, action: Selector) {
        button.addTarget(target, action: action, for: .touchUpInside)
    }
    
    private func addShape() {
        shapeLayer?.removeFromSuperlayer()
        
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = createPath()
        shapeLayer.fillColor = UIColor.primary50.cgColor
        shapeLayer.strokeColor = UIColor.clear.cgColor
        shapeLayer.lineWidth = 0
        
        shapeLayer.shadowColor = UIColor.primary500.cgColor
        shapeLayer.shadowOffset = CGSize(width: 0, height: 1)
        shapeLayer.shadowRadius = 3
        shapeLayer.shadowOpacity = 0.3
        
        self.layer.insertSublayer(shapeLayer, at: 0)
        self.shapeLayer = shapeLayer
    }
    
    private func createPath() -> CGPath {
        let radius: CGFloat = 72/2
        let path = UIBezierPath()
        let centerX = bounds.width / 2

        path.move(to: CGPoint(x: 0, y: 0))
        path.addLine(to: CGPoint(x: centerX - radius * 2, y: 0))
        
        path.addArc(
            withCenter: CGPoint(x: centerX, y: 6),
            radius: -radius,
            startAngle: .pi,
            endAngle: 0,
            clockwise: false
        )
        
        path.addLine(to: CGPoint(x: bounds.width, y: 0))
        path.addLine(to: CGPoint(x: bounds.width, y: bounds.height))
        path.addLine(to: CGPoint(x: 0, y: bounds.height))
        path.close()
        
        return path.cgPath
    }
    
    private func setAppearence() {
        let itemAppearance = UITabBarItemAppearance()
        
        let attributesNormal: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.clear, .font: UIFont.systemFont(ofSize: 0)]
        itemAppearance.normal.titleTextAttributes = attributesNormal
        itemAppearance.normal.iconColor = .app30
        
        let attributesSelected: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor.primary500, .font: UIFont.caption]
        itemAppearance.selected.titleTextAttributes = attributesSelected
        itemAppearance.selected.iconColor = .primary500

        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        appearance.shadowColor = nil
        appearance.stackedLayoutAppearance = itemAppearance
        appearance.inlineLayoutAppearance = itemAppearance
        appearance.compactInlineLayoutAppearance = itemAppearance
        
        appearance.backgroundColor = .white
        appearance.backgroundEffect = nil
        
        unselectedItemTintColor = .app30
        standardAppearance = appearance
        scrollEdgeAppearance = appearance
    }

    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
        if isHidden { return nil }
        let pointInButton = button.convert(point, from: self)
        return button.bounds.contains(pointInButton) ? button : super.hitTest(point, with: event)
    }
}
