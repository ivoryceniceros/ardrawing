//
//  UplodedWorker.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit

final class SketchesWorker {
    private let storage = SketchesStorage()
    private let imagesStorage = ImagesStorage()
    
    func create(dto: Sketch, completion: ((Bool) -> Void)? = nil) {
        imagesStorage.saveImages(id: dto.id, images: [dto.image]) { [weak self] isSuccess in
            self?.storage.create(dto: dto, completion: completion)
        }
    }

    
    func fetch(completion: @escaping ([Sketch]) -> Void) {
        let dto = storage.fetch()
        let filtered = dto.filter { $0.type == .uploaded }
        fetchImages(for: filtered, completion: completion)
    }

    
    private func fetchImages(for dto: [Sketch], completion: @escaping ([Sketch]) -> Void) {
        let group = DispatchGroup()
        var updatedDTO = [String: Sketch]()
        
        dto.forEach { dto in
            group.enter()
            imagesStorage.loadImages(id: dto.id) { images in
                DispatchQueue.main.async {
                    updatedDTO[dto.id] = Sketch(
                        id: dto.id,
                        image: images.first,
                        isFavorite: dto.isFavorite,
                        date: dto.date,
                        type: dto.type
                    )
                    group.leave()
                }
            }
        }
        
        group.notify(queue: .main) {
            let sorted = dto.compactMap { updatedDTO[$0.id] }
            completion(sorted)
        }
    }
    
        func loadFavorites(completion: (([String: Bool]) -> Void)? = nil) {
            storage.loadFavorites(completion: completion)
        }
    
    func update(dto: Sketch, completion: ((Bool) -> Void)? = nil) {
        storage.update(dto: dto, completion: completion)
    }
}
