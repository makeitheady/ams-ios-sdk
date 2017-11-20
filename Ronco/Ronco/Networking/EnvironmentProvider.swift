//
//  EnvironmentProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire

/// Contains applications environments.
public final class EnvironmentProvider {
    
    /// Current environment of the application.
    var currentEnvironment: APIEnvironment
    
    /// Collection of all of the available environments.
    var availableEnvironments: [APIEnvironment]
    
    /// Date of the current api environment.
    var date = Date()
    
    /// Base params of the application, used to bundle encryption.
    var baseParams: Parameters {
        return ["date": date.sha1HashForDate(secret: currentEnvironment.secret).date,
                "hash": date.sha1HashForDate(secret: currentEnvironment.secret).hash]
    }
    
    /// Delegate of the provider.
    weak var delegate: EnvironmentProviderDelegate?
    
    /// Initializer for the Environment Provider.
    ///
    /// - Parameters:
    ///   - currentEnvironment: Sets the initial environment on launch.
    ///   - availableEnvironments: Collection of all of the available environments. Should include the current Environment.
    ///   - delegate: Environment provider delegate.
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
        self.date = date
        delegate?.didSelect(date: date)
    }
    
    func didSelect(environment: APIEnvironment) {
        currentEnvironment = environment
        delegate?.didSelect(environment: environment)
    }
}
