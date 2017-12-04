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
    
    /// Manages Kill Switch for SDK
    public static var killSwitchManager: KillSwitchManager?

    /// Application environment provider. Contains environments of the application.
    public static var environmentProvider: EnvironmentProvider!
    
    /// Network provider of the SDK, handles AMS requests.
    private static var network: NetworkProvider!
    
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
    public static func configure(environmentProvider: EnvironmentProvider,
                                 debugMenuConfiguration: DebugMenuConfiguration? = nil,
                                 killSwitchConfiguration: KillSwitchConfiguration? = nil) {
        
        self.environmentProvider = environmentProvider
        network = AlamofireNetworkProvider(environmentProvider: environmentProvider)
        
        if let configuration = debugMenuConfiguration {
            debugMenuBuilder.build(configuration: configuration,
                                   environmentProvider: environmentProvider,
                                   delegate: environmentProvider)
        }

        if let configuration = killSwitchConfiguration {
            killSwitchManager = KillSwitchManager(killSwitchConfiguration: configuration)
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

// MARK: - Network Provider
extension Ronco {
    
    /// Network request with the given parameters.
    ///
    /// - Parameters:
    ///   - endpoint: Request information model.
    ///   - completion: Block to handle the end of the request.
    public static func request<T: Decodable>(endpoint: Endpoint, completion: @escaping (Result<T>) -> ()) {
        Ronco.network.request(endpoint: endpoint.path,
                              method: endpoint.method,
                              parameters: endpoint.requestParameters(environmentProvider: environmentProvider),
                              headers: endpoint.headers,
                              completion: completion)
    }
    
}
