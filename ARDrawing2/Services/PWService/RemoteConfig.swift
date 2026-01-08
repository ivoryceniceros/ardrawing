//
//  RemoteConfig.swift
//  ARDrawing2
//
//  Created on 6.04.25.
//

import Foundation

struct RemoteConfig: Decodable {

    var onboardingCloseDelay: Double = 0.0
    var paywallCloseDelay: Double = 0.0
    var onboardingButtonTitle: String? = nil
    var paywallButtonTitle: String? = nil
    var onboardingSubtitleAlpha: Double = 1.0
    var isPagingEnabled: Bool = false
    var isReviewEnabled: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case onboardingCloseDelay = "onboarding_close_delay"
        case paywallCloseDelay = "paywall_close_delay"
        case onboardingButtonTitle = "onboarding_button_title"
        case paywallButtonTitle = "paywall_button_title"
        case onboardingSubtitleAlpha = "onboarding_subtitle_alpha"
        case isPagingEnabled = "is_paging_enabled"
        case isReviewEnabled = "is_review_enabled"
    }
}
