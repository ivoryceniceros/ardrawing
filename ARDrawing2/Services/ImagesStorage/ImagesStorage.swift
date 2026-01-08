//
//  ImagesStorage.swift
//  ARDrawing2
//
//  Created on 3.04.25.
//

import UIKit

final class ImagesStorage {
    private var memoryCache = NSCache<NSString, NSArray>()
    private var manager: FileManager { FileManager.default }
    private var directory: URL? {
        manager.urls(for: .documentDirectory, in: .userDomainMask).first
    }
    private let queue = DispatchQueue(label: "com.ardrawing2.imageStorage",
                                      qos: .utility,
                                      attributes: .concurrent)

    func saveImages(
        id: String,
        images: [UIImage?],
        completion: ((Bool) -> Void)? = nil
    ) {
        guard let fileURL = directory?.appendingPathComponent(id) else {
            print("[\(Self.self)] error: cannot get directory")
            completion?(false)
            return
        }

        queue.async { [weak self] in
            self?.memoryCache.removeObject(forKey: id as NSString)
            
            guard !images.isEmpty else {
                print("[\(Self.self)] error: cannot save images")
                completion?(false)
                return
            }

            let imageDataArray = images.compactMap { $0?.pngData() }
            do {
                let combinedData = try NSKeyedArchiver.archivedData(withRootObject: imageDataArray, requiringSecureCoding: false)
                try combinedData.write(to: fileURL)

                DispatchQueue.main.async {
                    self?.memoryCache.setObject(images as NSArray, forKey: id as NSString)
                }
                print("[\(Self.self)] images saved for \(id)")
                completion?(true)
            } catch {
                print("[\(Self.self)] error: \(error.localizedDescription)")
                completion?(false)
            }
        }
    }

    func loadImages(
        id: String,
        completion: @escaping ([UIImage]) -> Void
    ) {
        queue.async { [weak self] in
            self?.memoryCache.removeObject(forKey: id as NSString)

            guard
                let directory = self?.directory,
                let data = try? Data(contentsOf: directory.appendingPathComponent(id)),
                let imageDataArray = try? NSKeyedUnarchiver.unarchivedObject(
                    ofClasses: [NSArray.self, NSData.self],
                    from: data
                ) as? [Data]
            else {
                print("[\(Self.self)] error: Failed to load images for \(id)")
                DispatchQueue.main.async { completion([]) }
                return
            }

            let images = imageDataArray.compactMap { UIImage(data: $0) }
            
            DispatchQueue.main.async {
                self?.memoryCache.setObject(images as NSArray, forKey: id as NSString)
                completion(images)
            }
        }
    }
    
}
