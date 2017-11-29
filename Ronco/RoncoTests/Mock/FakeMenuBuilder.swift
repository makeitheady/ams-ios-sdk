//
//  FakeMenuBuilder.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import Foundation

@testable import Ronco
final class FakeMenuBuilder: MenuBuilder {
    
    var buildWasCalled = false
    
    func build(configuration: DebugMenuConfiguration,
               environmentProvider: EnvironmentProvider,
               delegate: DebugMenuDelegate?) {
        buildWasCalled = true
    }
}
