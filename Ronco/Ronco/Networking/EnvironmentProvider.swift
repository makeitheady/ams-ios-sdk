//
//  EnvironmentProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

/// Contains applications environments.
public final class EnvironmentProvider {
    
    /// Current environment of the application.
    var currentEnvironment: APIEnvironment
    
    /// Collection of all of the available environments.
    var availableEnvironments: [APIEnvironment]
    
    /// Delegate of the provider.
    weak var delegate: EnvironmentProviderDelegate?
    
    public init(currentEnvironment: APIEnvironment,
         availableEnvironments: [APIEnvironment],
         delegate: EnvironmentProviderDelegate? = nil) {
        
        self.currentEnvironment = currentEnvironment
        self.availableEnvironments = availableEnvironments
        self.delegate = delegate
    }
}

extension EnvironmentProvider: DebugMenuDelegate {
    
    func didSelect(date: Date) {
        currentEnvironment.date = date
        delegate?.didSelect(date: date)
    }
    
    func didSelect(environment: APIEnvironment) {
        currentEnvironment = environment
        delegate?.didSelect(environment: environment)
    }
}
