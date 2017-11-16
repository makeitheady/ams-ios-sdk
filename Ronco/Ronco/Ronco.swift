//
//  Ronco.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

public final class Ronco {
    
    /// Network provider of the SDK, handles AMS requests.
    public static var networkProvider: NetworkProvider!
    
    /// Manages Kill Switch for SDK
    public static var killSwitchManager: KillSwitchManager?

    /// Application environment provider. Contains environments of the application.
    public static var environmentProvider: EnvironmentProvider!
    
    /// Configures the Ronco SDK with the given parameters.
    ///
    /// - Parameters:
    ///   - environmentProvider: Contains the applications environments.
    ///   - debugMenuConfiguration: Yoshi menu configuration.
    ///   - killSwitchConfiguration: Kill Switch configuration.
    public static func configure(environmentProvider: EnvironmentProvider,
                                 debugMenuConfiguration: DebugMenuConfiguration? = nil,
                                 killSwitchConfiguration: KillSwitchConfiguration? = nil) {
        
        self.environmentProvider = environmentProvider
        networkProvider = AlamofireNetworkProvider(environmentProvider: environmentProvider)
        
        if let configuration = debugMenuConfiguration {
            DebugMenuBuilder.build(configuration: configuration,
                                   environmentProvider: environmentProvider,
                                   delegate: environmentProvider)
        }

        if let configuration = killSwitchConfiguration {
            killSwitchManager = KillSwitchManager(window: configuration.window,
                                                  delegate: configuration.delegate,
                                                  killSwitchViewConfiguration: configuration.killSwitchViewConfiguration)
        }
    }

}

// MARK: - Kill Switch
extension Ronco {

    /// Asynchronously checks app status by hitting the app status endpoint.
    /// If the kill switch is enabled via API response, then kill switch view will be displayed.
    /// Note: - Only call this method if kill switch is enabled
    public static func checkAppStatus(endpoint: String, errorHandler: ErrorClosure? = nil) {
        killSwitchManager?.checkAppStatus(endpoint: endpoint, errorHandler: errorHandler)
    }

}
