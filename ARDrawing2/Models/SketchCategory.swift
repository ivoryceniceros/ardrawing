//
//  SketchCategory.swift
//  ARDrawing2
//
//  Created on 2.04.25.
//

import Foundation

enum SketchCategory: String, CaseIterable {
    case anime, chibi, people, cute, animals, plants
    
    var localized: String {
        return rawValue.localized
    }
}
