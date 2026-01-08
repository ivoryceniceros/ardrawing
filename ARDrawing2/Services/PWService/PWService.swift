//
//  PWService.swift
//  ARDrawing2
//
//  Created on 6.04.25.
//

import Foundation
import ApphudSDK
import StoreKit

enum PaywallType: String {
    case inapp_paywall
    case onboarding_paywall
}


final class PWService {
    static let shared = PWService()
    private init() {
        ParametrsKeeper.set(.isPremium, value: Apphud.hasPremiumAccess())
    }
    
    private var cache: [String: (products: [ApphudProduct], remoteConfig: RemoteConfig)] = [:]
    
    var isPremium: Bool { Apphud.hasPremiumAccess() }
    
    func fetch(for paywallId: PaywallType, completion: ((_ products: [ApphudProduct], _ remoteConfig: RemoteConfig) -> Void)? = nil) {
        Task { @MainActor in
            if let cachedData = cache[paywallId.rawValue] {
                completion?(cachedData.products, cachedData.remoteConfig)
                return
            }
            
            do {
                let paywalls: [ApphudPaywall] = try await withCheckedThrowingContinuation { continuation in
                    Apphud.paywallsDidLoadCallback { paywalls, error in
                        continuation.resume(returning: paywalls)
                    }
                }
                
                guard let targetPaywall = paywalls.first(where: { $0.identifier == paywallId.rawValue }) else {
                    print( "[\(Self.self)] error: Paywall not found for the given placement ID")
                    completion?([], .init())
                    return
                }
                
                let remoteConfig = self.parseRemoteConfigure(from: targetPaywall.json)
                let products = targetPaywall.products
                
                cache[paywallId.rawValue] = (products, remoteConfig ?? .init())
                
                completion?(products, remoteConfig ?? .init())
            } catch {
                print("[\(Self.self)] error: \(error.localizedDescription)")
                completion?([], .init())
            }
        }
    }
    
    func purchase(product: ApphudProduct, completion: @escaping (Result<Void, Error>) -> Void) {
        print("--> product", product.productId)
        Task {
            await Apphud.purchase(product) { result in
                ParametrsKeeper.set(.isPremium, value: Apphud.hasPremiumAccess())
                if let subscription = result.subscription, subscription.isActive() {
                    DispatchQueue.main.async {
                        completion(.success(())) // Active subscription
                    }
                } else if let purchase = result.nonRenewingPurchase, purchase.isActive() {
                    DispatchQueue.main.async {
                        completion(.success(())) // Active non-renewing purchase
                    }
                } else if let error = result.error {
                    print("[\(Self.self)] error: \(error.localizedDescription)")
                    DispatchQueue.main.async {
                        completion(.failure(error)) // Purchase failed
                    }
                } else {
                    let error = NSError(domain: "purchase", code: -1, userInfo: [
                        NSLocalizedDescriptionKey: "An unknown error occurred during the purchase process."
                    ])
                    print( "[\(Self.self)] error: \(error)")
                    DispatchQueue.main.async {
                        completion(.failure(error)) // Unknown error
                    }
                }
            }
        }
    }
    
    func restore(completion: @escaping (Error?) -> Void) {
        Task {
            let error = await Apphud.restorePurchases()
            if let error {
                print( "[\(Self.self)] error: \(error.localizedDescription)")
                ParametrsKeeper.set(.isPremium, value: Apphud.hasPremiumAccess())
                DispatchQueue.main.async {
                    completion(error)
                }
            } else {
                ParametrsKeeper.set(.isPremium, value: Apphud.hasPremiumAccess())
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
        }
    }
    
    func parseRemoteConfigure(from json: [String: Any]?) -> RemoteConfig? {
        guard let json else { return nil }
        
        do {
            let data = try JSONSerialization.data(withJSONObject: json, options: [])
            let decoder = JSONDecoder()
            return try decoder.decode(RemoteConfig.self, from: data)
        } catch {
            print("Failed to decode RemoteConfigure: \(error)")
            return nil
        }
    }
}
