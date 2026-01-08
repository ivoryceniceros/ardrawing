//
//  SettingsItem.swift
//  ARDrawing2
//
//  Created on 5.04.25.
//

import UIKit

enum SettingsItem: CaseIterable {
    case contactUs, rate, share, camera, terms, privacy
    
    var image: UIImage? {
        switch self {
        case .contactUs:
                .sContact
        case .share:
                .sShare
        case .rate:
                .sRate
        case .camera:
                .sCamera
        case .terms:
                .sTerms
        case .privacy:
                .sPrivacy
        }
    }
    
    var title: String {
        switch self {
        case .contactUs:
                .Settings.contact_us
        case .share:
                .Settings.share_app
        case .rate:
                .Settings.rate_this_app
        case .camera:
                .Settings.camera_access
        case .terms:
                .Settings.terms_of_use
        case .privacy:
                .Settings.privacy_policy
        }
    }
}
