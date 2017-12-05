//
//  MenuBuilder.swift
//  Ronco
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

protocol MenuBuilder {
    
    /// Builds the Yoshi menu with the given parameters.
    ///
    /// - Parameters:
    ///   - configuration: Debug menu configuration to setup the Yoshi menu.
    ///   - environmentProvider: Contains the environments of the application and handles when the environment is switched.
    ///   - delegate: Optional delegate for selecting the date.
    func build<T: AmsAPIEnvironment>(configuration: DebugMenuConfiguration,
                                     environmentProvider: EnvironmentProvider<T>,
                                     delegate: DebugMenuDelegate?)
}
