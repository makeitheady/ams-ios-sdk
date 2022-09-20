//
//  AmsSDK.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation
import Alamofire

public final class AmsSDK {
    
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
    public static func configure<T>(environmentProvider: EnvironmentProvider<T>,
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
            AmsSDK.debugMenuBuilder = debugMenuBuilder
        }
        
        if let networkProvider = networkProvider { 
            AmsSDK.network = networkProvider
        }
    }
}

// MARK: - Kill Switch
extension AmsSDK {

    /// Asynchronously checks app status by hitting the app status endpoint.
    /// If the kill switch is enabled via API response, then kill switch view will be displayed.
    /// Note: - Only call this method if kill switch is enabled
    public static func checkAppStatus(userAgents: [String] = [], errorHandler: ErrorClosure? = nil) {
        killSwitchManager?.checkAppStatus(userAgents: userAgents, errorHandler: errorHandler)
    }
}

private extension AmsSDK {
    
    static func setupDebugMenu<T>(debugMenuConfiguration: DebugMenuConfiguration?,
                                                     environmentProvider: EnvironmentProvider<T>) {
        if let configuration = debugMenuConfiguration {
            debugMenuBuilder.build(configuration: configuration,
                                   environmentProvider: environmentProvider,
                                   delegate: environmentProvider)
        }
    }
    
    static func setupKillSwitch<T>(killSwitchConfiguration: KillSwitchConfiguration?,
                                                       environmentProvider: EnvironmentProvider<T>) {
        if let configuration = killSwitchConfiguration {
            let manager = AMSKillSwitchManager(killSwitchConfiguration: configuration,
                                                     currentEnvironment: environmentProvider.currentEnvironment)
            environmentProvider.delegate = manager
            killSwitchManager = manager
        }
    }
}
