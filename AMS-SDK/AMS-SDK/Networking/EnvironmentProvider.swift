//
//  EnvironmentProvider.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/14/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Alamofire
import YoshiInternal

/// Contains applications environments.
public final class EnvironmentProvider<T: AmsAPIEnvironment> {
    
    /// Current environment of the application.
    public var currentEnvironment: T {
        get {
            return environmentManager.currentEnvironment
        } set {
            environmentManager.currentEnvironment = newValue
        }
    }
    
    /// Collection of all of the available environments.
    public var availableEnvironments: [T] {
        return environmentManager.environments
    }
    
    /// Date of the current api environment.
    var date = Date()
    
    /// Base params of the application, used to bundle encryption.
    var baseParams: Parameters {
        return ["date": date.sha1HashForDate(secret: currentEnvironment.secret).date,
                "hash": date.sha1HashForDate(secret: currentEnvironment.secret).hash]
    }
    
    /// Yoshi environment manager.
    var environmentManager: YoshiEnvironmentManager<T>
    
    /// Delegate for selecting environments.
    weak var delegate: EnvironmentProviderDelegate?
    
    public init(environments: [T]) {
        environmentManager = YoshiEnvironmentManager(environments: environments)
        environmentManager.onEnvironmentChange = { (newEnvironment) in
            self.currentEnvironment = newEnvironment
            self.delegate?.didSelect(environment: newEnvironment)
        }
    }
}

extension EnvironmentProvider: DebugMenuDelegate {
    
    func didSelect(date: Date) {
        self.date = date
    }
}

