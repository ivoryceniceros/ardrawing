//
//  UploadedStorage.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import Foundation
import CoreData

final class SketchesStorage {
    func fetch() -> [Sketch] {
        let request = SketchMO.fetchRequest()
        let context = CoreDataService.shared.mainContext
        return (try? context.fetch(request))?
            .compactMap() { Sketch(mo: $0)} ?? []
    }
    
    func create(
        dto: Sketch,
        completion: ((Bool) -> Void)? = nil
    ) {
        let context = CoreDataService.shared.backgroundContext
        context.perform {
            let mo = SketchMO(context: context)
            mo.apply(dto)
            CoreDataService.shared.save(context: context, completion: completion)
        }
    }
    
    func update(dto: Sketch,
                completion: ((Bool) -> Void)? = nil) {
        let context = CoreDataService.shared.mainContext
        context.perform { [weak self] in
            if let mo = self?.fetchMO(predicate: NSPredicate(format: "id == %@", dto.id), context: context).first {
                mo.apply(dto)
            } else {
                let mo = SketchMO(context: context)
                mo.apply(dto)
            }
            CoreDataService.shared.save(context: context, completion: completion)
        }
    }
    
    private func fetchMO(predicate: NSPredicate? = nil,
                         sortDescriptors: [NSSortDescriptor] = [],
                         context: NSManagedObjectContext) -> [SketchMO] {
        let request = SketchMO.fetchRequest()
        request.predicate = predicate
        request.sortDescriptors = sortDescriptors
        let results = try? context.fetch(request)
        return results ?? []
    }
    
    func loadFavorites(completion: (([String: Bool]) -> Void)? = nil) {
        let context = CoreDataService.shared.mainContext
        let request = SketchMO.fetchRequest()
        let results = (try? context.fetch(request)) ?? []
        completion?(Dictionary(uniqueKeysWithValues: results.map { ($0.id ?? "", $0.isFavorite) }))
    }
    
}
