//
//  ParametrsKeeper.swift
//  ARDrawing2
//
//  Created on 6.04.25.
//

import Foundation

final class ParametrsKeeper {
    private init() {}
    
    enum ParameterKey: String {
        case isPremium
        case isUnbordered
        case isSystemAlertPresented
    }
    
    private static var ud: UserDefaults = .standard
    
    static func set(_ key: ParameterKey, value: Bool) {
        ud.setValue(value, forKey: key.rawValue)
    }
    
    static func get(_ key: ParameterKey) -> Bool {
        ud.bool(forKey: key.rawValue)
    }
}
