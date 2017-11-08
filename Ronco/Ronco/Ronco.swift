//
//  Ronco.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

public final class Ronco {
    
    public static func  configure(networkProvider: NetworkProvider, debugMenuConfiguration: DebugMenuConfiguration? = nil) {
        if let configuration = debugMenuConfiguration {
            DebugMenuBuilder.build(configuration: configuration)
        }
    }
}
