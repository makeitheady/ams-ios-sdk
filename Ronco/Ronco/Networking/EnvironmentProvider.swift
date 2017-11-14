//
//  EnvironmentProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

public final class EnvironmentProvider {
    
    var currentEnvironment: APIEnvironment
    var availableEnvironments: [APIEnvironment]
    
    public init(currentEnvironment: APIEnvironment,
         availableEnvironments: [APIEnvironment]) {
        self.currentEnvironment = currentEnvironment
        self.availableEnvironments = availableEnvironments
    }
}

extension EnvironmentProvider: DebugMenuDelegate {
    
    func didSelect(date: Date) {
        currentEnvironment.date = date
    }
}
