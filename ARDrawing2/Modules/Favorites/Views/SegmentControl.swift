//
//  SegmentControl.swift
//  ARDrawing2
//
//  Created on 5.04.25.
//

import Foundation

import UIKit

class SegmentControl: UISegmentedControl {
    private let segmentInset: CGFloat = 3
    private let segmentImage: UIImage? = UIImage(color: UIColor.primary500)
    
    override func layoutSubviews(){
        super.layoutSubviews()
        
        //background
        layer.cornerRadius = bounds.height/2
        //foreground
        let foregroundIndex = numberOfSegments
        if subviews.indices.contains(foregroundIndex), let foregroundImageView = subviews[foregroundIndex] as? UIImageView
        {
            foregroundImageView.bounds = foregroundImageView.bounds.insetBy(dx: segmentInset, dy: segmentInset)
            foregroundImageView.image = segmentImage
            foregroundImageView.layer.removeAnimation(forKey: "SelectionBounds")
            foregroundImageView.layer.masksToBounds = true
            foregroundImageView.layer.cornerRadius = foregroundImageView.bounds.height/2
        }
    }
}
