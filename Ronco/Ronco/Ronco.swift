//
//  Ronco.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation
import Alamofire

public final class Ronco {
    
    /// Network provider of the SDK, handles AMS requests.
    public static var network: NetworkProvider!
    
    /// Manages Kill Switch for SDK
    static var killSwitchManager: KillSwitchManager?

    private static var debugMenuBuilder: MenuBuilder = DebugMenuBuilder()
    
    static func injectDependencies(debugMenuBuilder: MenuBuilder? = nil, networkProvider: NetworkProvider? = nil) {
        if let debugMenuBuilder = debugMenuBuilder {
            Ronco.debugMenuBuilder = debugMenuBuilder
        }
        
        if let networkProvider = networkProvider {
            Ronco.network = networkProvider
        }
    }
    
    /// Configures the Ronco SDK with the given parameters.
    ///
    /// - Parameters:
    ///   - environmentProvider: Contains the applications environments.
    ///   - debugMenuConfiguration: Yoshi menu configuration.
    ///   - killSwitchConfiguration: Kill Switch configuration (also handles force update).
    public static func configure<T: AmsAPIEnvironment>(environmentProvider: EnvironmentProvider<T>,
                                                       debugMenuConfiguration: DebugMenuConfiguration? = nil,
                                                       killSwitchConfiguration: KillSwitchConfiguration? = nil,
                                                       apiClient: NetworkProvider? = nil) {
        
        network = apiClient ?? AlamofireNetworkProvider<T>(environmentProvider: environmentProvider)
        
        if let configuration = debugMenuConfiguration {
            debugMenuBuilder.build(configuration: configuration,
                                   environmentProvider: environmentProvider,
                                   delegate: environmentProvider)
        }

        if let configuration = killSwitchConfiguration {
            killSwitchManager = KillSwitchManager(killSwitchConfiguration: configuration,
                                                  currentEnvironment: environmentProvider.currentEnvironment)
            environmentProvider.delegate = killSwitchManager
        }
    }
}

// MARK: - Kill Switch
extension Ronco {

    /// Asynchronously checks app status by hitting the app status endpoint.
    /// If the kill switch is enabled via API response, then kill switch view will be displayed.
    /// Note: - Only call this method if kill switch is enabled
    public static func checkAppStatus(errorHandler: ErrorClosure? = nil) {
        killSwitchManager?.checkAppStatus(errorHandler: errorHandler)
    }
}
