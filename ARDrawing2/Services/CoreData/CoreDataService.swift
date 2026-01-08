//
//  CoreDataService.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import Foundation
import CoreData

final class CoreDataService {
    
    static let shared = CoreDataService()
    private init() {}
    
    lazy var mainContext: NSManagedObjectContext = {
        let context = persistentContainer.viewContext
        context.automaticallyMergesChangesFromParent = true
        return context
    }()
    
    var backgroundContext: NSManagedObjectContext {
        return persistentContainer.newBackgroundContext()
    }
    
    private var persistentContainer: NSPersistentContainer = {
        let modelName = "ARDrawing2"
        let bundle = Bundle(for: CoreDataService.self)
        
        guard
            let modelURL = bundle.url(forResource: modelName, withExtension: "momd"),
            let managedObjectModel = NSManagedObjectModel(contentsOf: modelURL)
        else {
            fatalError("[CoreDataService] Cannot find data model")
        }
        
        let container = NSPersistentContainer(
            name: modelName,
            managedObjectModel: managedObjectModel
        )
        container.loadPersistentStores { storeDesk, error in
            if let error {
                fatalError("[CoreDataService] loading persistent stores failed: \(error.localizedDescription)")
            }
        }
        return container
    }()
    
    func save(context: NSManagedObjectContext = CoreDataService.shared.mainContext,
                     completion: ((Bool)-> Void)? = nil) {
        if context.hasChanges {
            do {
                try context.save()
                print("CoreDataService saved")
                completion?(true)
            } catch {
                let nserror = error as NSError
                print("[\(Self.self)] Error: \(error.localizedDescription)")
                completion?(false)
                fatalError("Unresolved error \(nserror), \(nserror.userInfo)")
            }
        } else {
            print("[\(Self.self)] Error: context has no changes")
            completion?(false)
        }
    }
}
