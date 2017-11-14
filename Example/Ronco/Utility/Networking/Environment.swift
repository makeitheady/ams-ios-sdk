//
//  Environment.swift
//  ProlificAMSPrototype
//
//  Created by Scott Mehus on 7/7/16.
//  Copyright © 2016 Prolific Interactive. All rights reserved.
//

import Foundation

// "http://static.cms.prolific.io/"

/// Environment State
internal enum EnvironmentState: String {
    case Production = "http://static.cms.prolific.io/"
    #if INTERNAL
    case Development = "http://qa.cms.prolific.io/"
    #else
    case Development = "http://staging.cms.prolific.io/"
    #endif
    
    var urlValue: URL {
        
        guard let url = URL(string: self.rawValue) else {
            fatalError("Failed to create url from base string")
        }
        
        return url
    }
}

/// Current environment
final class Environment {
    
    static let defaultEnvironment = Environment()
    
    var currentEnvironment: EnvironmentState = .Production
    private var currentSelectedDate: Date = Date()
    
    func currentBaseURL() ->  URL {
        return currentEnvironment.urlValue
    }
    
    func setEnvironmentToProduction() {
        currentEnvironment = .Production
    }
    
    func setEnvironmentToDevelop() {
        currentEnvironment = .Development
    }
    
    func setDate(date: Date) {
        currentSelectedDate = date
    }
    
    func currentFormattedDate() -> String {
        return currentSelectedDate.sha1HashForDate().date
    }
    
    func currentHashedDate() -> String {
        return currentSelectedDate.sha1HashForDate().hash
    }
}
