//
//  ARDPageControl.swift
//  ARDrawing2
//
//  Created on 6.04.25.
//

import UIKit

class ARDPageControl: UIView {
    
    public var numberOfPages: Int = 0 { didSet { setupIndicators() } }
    public var currentPage: Int = 0 { didSet { updateIndicators() } }
    public var currentPageIndicatorColor: UIColor = .primary500
    public var pageIndicatorColor: UIColor = .app60.withAlphaComponent(0.2)
    let defaultIndicatorSize: CGFloat = 6
    let currentIndicatorWidth: CGFloat = 12
    let spacing: CGFloat = 4
    
    private var indicators: [UIView] = []
    
    public override func layoutSubviews() {
        super.layoutSubviews()
        layoutIndicators()
    }
    
    private func setupIndicators() {
        indicators.forEach { $0.removeFromSuperview() }
        indicators = []
        
        for _ in 0..<numberOfPages {
            let indicator = UIView()
            indicator.backgroundColor = pageIndicatorColor
            indicator.layer.cornerRadius = defaultIndicatorSize / 2
            addSubview(indicator)
            indicators.append(indicator)
        }
        updateIndicators()
    }
    
    private func layoutIndicators() {
        guard !indicators.isEmpty else { return }
        
        
        let totalWidth = CGFloat(numberOfPages - 1) * (defaultIndicatorSize + spacing) + currentIndicatorWidth
        var xOffset = (bounds.width - totalWidth) / 2
        
        for (index, indicator) in indicators.enumerated() {
            let indicatorWidth = index == currentPage ? currentIndicatorWidth : defaultIndicatorSize
            indicator.frame = CGRect(x: xOffset, y: (bounds.height - defaultIndicatorSize) / 2, width: indicatorWidth, height: defaultIndicatorSize)
            xOffset += indicatorWidth + spacing
        }
    }
    
    private func updateIndicators() {
        for (index, indicator) in indicators.enumerated() {
            UIView.animate(withDuration: 0.3) {
                if index == self.currentPage {
                    indicator.backgroundColor = self.currentPageIndicatorColor
                    indicator.frame.size.width = 25
                    indicator.layer.cornerRadius = self.defaultIndicatorSize / 2
                } else {
                    indicator.backgroundColor = self.pageIndicatorColor
                    indicator.frame.size.width = 10
                    indicator.layer.cornerRadius = self.defaultIndicatorSize / 2
                }
                indicator.frame.origin.x = self.calculateIndicatorXPosition(index: index)
            }
        }
    }
    
    private func calculateIndicatorXPosition(index: Int) -> CGFloat {
        
        var xOffset: CGFloat = (bounds.width - CGFloat(numberOfPages - 1) * (defaultIndicatorSize + spacing) - currentIndicatorWidth) / 2
        
        for i in 0..<index {
            xOffset += (i == currentPage ? currentIndicatorWidth : defaultIndicatorSize) + spacing
        }
        
        return xOffset
    }
}
