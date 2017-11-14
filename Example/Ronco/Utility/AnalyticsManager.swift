//
//  AnalyticsManager.swift
//  ProlificAMSPrototype
//
//  Created by Claire Lynch on 1/27/17.
//  Copyright © 2017 Prolific Interactive. All rights reserved.
//

import Foundation
import Simcoe

/// Analytics Manager handles the providers for the analytics and Simcoe use.
final class AnalyticsManager {
    
    /// mParticle Provider for Simcoe.
    let mParticleProvider = MParticleProvider()

    func startSimcoe() {
        Simcoe.run(with: [mParticleProvider])
        #if RELEASE
            Simcoe.engine.tracker.outputOption = .None
        #endif
    }
}
