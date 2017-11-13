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
    
    public static func configure(baseURL: URL, amsSecret: String, debugMenuConfiguration: DebugMenuConfiguration? = nil) {
        amsNetworkProvider = AlamofireNetworkProvider(baseUrl: baseURL, amsSecret: amsSecret)
        
        if let configuration = debugMenuConfiguration {
            DebugMenuBuilder.build(configuration: configuration)
        }
    }
}
