//
//  Ronco.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

public final class Ronco {
    
    public static var amsNetworkProvider: NetworkProvider!
    public static var environmentProvider: EnvironmentProvider!
    
    public static func configure(environmentProvider: EnvironmentProvider,
                                 debugMenuConfiguration: DebugMenuConfiguration? = nil) {
        
        self.environmentProvider = environmentProvider
        amsNetworkProvider = AlamofireNetworkProvider(environment: environmentProvider.currentEnvironment)
        
        if let configuration = debugMenuConfiguration {
            DebugMenuBuilder.build(configuration: configuration, delegate: environmentProvider)
        }
    }
}
