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
    
    /// Application environment provider. Contains environments of the application.
    public static var environmentProvider: EnvironmentProvider!
    
    /// Configures the Ronco SDK with the given parameters.
    ///
    /// - Parameters:
    ///   - environmentProvider: Contains the applications environments.
    ///   - debugMenuConfiguration: Yoshi menu configuration.
    public static func configure(environmentProvider: EnvironmentProvider,
                                 debugMenuConfiguration: DebugMenuConfiguration? = nil) {
        
        self.environmentProvider = environmentProvider
        networkProvider = AlamofireNetworkProvider(environment: environmentProvider.currentEnvironment)
        
        if let configuration = debugMenuConfiguration {
            DebugMenuBuilder.build(configuration: configuration,
                                   environmentProvider: environmentProvider,
                                   delegate: environmentProvider)
        }
    }
}
