//
//  EnvironmentProviderDelegate.swift
//  Alamofire
//
//  Created by Jonathan Samudio on 11/15/17.
//

import Foundation

public protocol EnvironmentProviderDelegate: class {
    
    /// Called when the date is selected.
    ///
    /// - Parameter date: Date selected by the user.
    func didSelect(date: Date)
    
    /// Called when an environment is selected.
    ///
    /// - Parameter environment: Selected environment.
    func didSelect(environment: AmsAPIEnvironment)
}
