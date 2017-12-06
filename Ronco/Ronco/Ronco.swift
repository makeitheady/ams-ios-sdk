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
    public static var network: NetworkProvider?
    
    /// Manages Kill Switch for SDK
    public static var killSwitchManager: KillSwitchManager?

    /// Builder for the debug menu.
    fileprivate static var debugMenuBuilder: MenuBuilder = DebugMenuBuilder()
    
    /// Configures the Ronco SDK with the given parameters.
    ///
    /// - Parameters:
    ///   - environmentProvider: Contains the applications environments.
    ///   - debugMenuConfiguration: Yoshi menu configuration.
    ///   - killSwitchConfiguration: Kill Switch configuration (also handles force update).
    public static func configure<T: AmsAPIEnvironment>(environmentProvider: EnvironmentProvider<T>,
                                                       debugMenuConfiguration: DebugMenuConfiguration? = nil,
                                                       killSwitchConfiguration: KillSwitchConfiguration? = nil) {
        
        network = AlamofireNetworkProvider<T>(environmentProvider: environmentProvider)
        setupDebugMenu(debugMenuConfiguration: debugMenuConfiguration, environmentProvider: environmentProvider)
        setupKillSwitch(killSwitchConfiguration: killSwitchConfiguration, environmentProvider: environmentProvider)
    }
    
    /// Injectable dependencies for testing.
    ///
    /// - Parameters:
    ///   - debugMenuBuilder: Builder for the debug menu.
    ///   - networkProvider: Network provider for requests.
    static func injectDependencies(debugMenuBuilder: MenuBuilder? = nil, networkProvider: NetworkProvider? = nil) {
        if let debugMenuBuilder = debugMenuBuilder {
            Ronco.debugMenuBuilder = debugMenuBuilder
        }
        
        if let networkProvider = networkProvider {
            Ronco.network = networkProvider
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

private extension Ronco {
    
    static func setupDebugMenu<T: AmsAPIEnvironment>(debugMenuConfiguration: DebugMenuConfiguration?,
                                                     environmentProvider: EnvironmentProvider<T>) {
        if let configuration = debugMenuConfiguration {
            debugMenuBuilder.build(configuration: configuration,
                                   environmentProvider: environmentProvider,
                                   delegate: environmentProvider)
        }
    }
    
    static func setupKillSwitch<T: AmsAPIEnvironment >(killSwitchConfiguration: KillSwitchConfiguration?,
                                                       environmentProvider: EnvironmentProvider<T>) {
        if let configuration = killSwitchConfiguration {
            let manager = AMSKillSwitchManager(killSwitchConfiguration: configuration,
                                                     currentEnvironment: environmentProvider.currentEnvironment)
            environmentProvider.delegate = manager
            killSwitchManager = manager
        }
    }
}
