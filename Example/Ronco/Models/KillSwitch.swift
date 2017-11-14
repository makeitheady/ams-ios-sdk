//
//  KillSwitch.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/12/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation
import UIKit

enum AppState: Equatable {
    case NeedsUpdate(message: String, retry: Int)
    case Inactive(message: String, retry: Int)
    case Active
    
    var stringValue: String {
        switch self {
        case .NeedsUpdate:
            return "NeedsUpdate"
        case .Inactive:
            return "Inactive"
        case .Active:
            return "Active"
        }
    }
    
    var retryInterval: Int {
        switch self {
        case .NeedsUpdate(_, let retry):
            return retry
        case .Inactive(_, let retry):
            return retry
        default:
            return 10
        }
    }
}

func ==(a: AppState, b: AppState) -> Bool {
    return a.stringValue == b.stringValue
}

/**
 *  Kill switch model
 */
struct KillSwitch: Codable {
    
    let apiInactive: Bool
    let apiInactiveUserMessage: String
    let badVersions: [String]
    let forceUpdateUserMessage: String
    let minVersion: String
    let retryInterval: Int
    let userAgentWhiteList: [String]
    
    
    func state() -> AppState {
        if needsUpdate() {
            return .NeedsUpdate(message: forceUpdateUserMessage, retry: retryInterval)
        } else if apiInactive {
            return .Inactive(message: apiInactiveUserMessage, retry: retryInterval)
        } else {
            return .Active
        }
    }
    
    /**
     Checks whether or not the app needs an udpate
     
     - returns: Boolean
     */
    func needsUpdate() -> Bool {
        guard let info = Bundle.main.infoDictionary,
            let version = info["CFBundleShortVersionString"] as? String else {
            return false
        }
        
        return version < minVersion
    }
}
