//
//  SketchMO+CoreDataClass.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//
//

import Foundation
import CoreData

@objc(SketchMO)
public class SketchMO: NSManagedObject {
    func apply(_ dto: Sketch) {
        self.id = dto.id
        self.date = dto.date
        self.typeStr = dto.type.rawValue
        self.isFavorite = dto.isFavorite
    }
}
