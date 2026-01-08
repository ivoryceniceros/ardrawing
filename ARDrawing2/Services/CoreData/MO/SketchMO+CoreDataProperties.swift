//
//  SketchMO+CoreDataProperties.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//
//

import Foundation
import CoreData


extension SketchMO {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<SketchMO> {
        return NSFetchRequest<SketchMO>(entityName: "SketchMO")
    }

    @NSManaged public var id: String?
    @NSManaged public var date: Date?
    @NSManaged public var isFavorite: Bool
    @NSManaged public var typeStr: String?

}

extension SketchMO : Identifiable {

}
