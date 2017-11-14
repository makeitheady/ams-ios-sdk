//
//  mParticleProvider.swift
//  ProlificAMSPrototype
//
//  Created by Claire Lynch on 1/27/17.
//  Copyright © 2017 Prolific Interactive. All rights reserved.
//

import Foundation
import Simcoe
import mParticle_Apple_SDK

/// mParticle provider sets up mixpanel and Simcoe for analytics usage.
final class MParticleProvider {
    
    /// Provider name for integration with Simcoe.
    var name = "mParticle"
    
    var contentViewedEventName = "Content Viewed Event"
    
    /// Flag to determine if mParticle is enabled.
    var isMParticleEnabled = false
    
    func logContentViewedEvent(name: String, properties: Properties) {
    
        // Create the event object
        let contentViewedEvent = MPEvent(name: contentViewedEventName, type: .navigation)
        
        // Add attributes to the event
        contentViewedEvent?.info = properties
    
        // Log the event
        if let contentViewedEvent = contentViewedEvent {
            MParticle.sharedInstance().logEvent(contentViewedEvent)
        }
    }
}

extension MParticleProvider: AnalyticsTracking {

    func start() {
        let mParticleKey = "0efa11b9135d8c44a032acd68406ab02"
        let mParticleSecret = "X5d42yjR3xkKvB5iqfBZTESESGi3M2_6J06R_l3A-8SVol3btNp7kAOqlTgMDp_6"
        
        MParticle.sharedInstance().start(withKey: mParticleKey, secret: mParticleSecret)
        
        isMParticleEnabled = true
    }
}

extension MParticleProvider: EventTracking {

    func track(event: String, withAdditionalProperties properties: Properties?) -> TrackingResult {
        guard let properties = properties, isMParticleEnabled == true else {
            return .error(message: "mParticle Error")
        }
        
        logContentViewedEvent(name: contentViewedEventName, properties: properties)

        return TrackingResult.success
    }
}
