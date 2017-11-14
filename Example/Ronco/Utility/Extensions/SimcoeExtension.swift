//
//  SimcoeExtension.swift
//  ProlificAMSPrototype
//
//  Created by Claire Lynch on 1/27/17.
//  Copyright © 2017 Prolific Interactive. All rights reserved.
//

import Foundation
import Simcoe

extension Simcoe {

// MARK: Analytics Helper Functions
    
    static func trackFeatureViewedEvent(content: String) {
        trackContentViewedEvent(location: "Featured", content: content)
    }
    
    static func trackCategoryViewedEvent(content: String) {
        trackContentViewedEvent(location: "Categories", content: content)
    }
    
    private static func trackContentViewedEvent(location: String,
                                                content: String) {
        
        let properties = ["Location": location,
                          "Content": content]
        
        Simcoe.track(event: "Content Viewed Event", withAdditionalProperties: properties)
    }
}
