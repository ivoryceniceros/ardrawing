//
//  SketchType.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import Foundation

enum SketchType: String, Codable, CaseIterable {
    case inApp, uploaded
    
    var title: String {
        switch self {
        case .inApp:
                .Favorites.favorites
        case .uploaded:
                .Favorites.uploaded
        }
    }
}
