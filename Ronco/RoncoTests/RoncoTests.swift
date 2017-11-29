//
//  RoncoTests.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import XCTest
@testable import Ronco

class RoncoTests: XCTestCase {
    
    var environment: APIEnvironment!
    var provider: EnvironmentProvider!
    
    override func setUp() {
        super.setUp()
        
        environment = APIEnvironment(name: "Environment", secret: "", baseURL: URL(string: "www.something.com")!)
        provider = EnvironmentProvider(currentEnvironment: environment, availableEnvironments: [environment])
    }
    
    func testConfigure_DebugMenuEnabled() {
        let menuBuilder = FakeMenuBuilder()
        Ronco.injectDependencies(debugMenuBuilder: menuBuilder)

        let menuConfiguration = DebugMenuConfiguration(enableDateSelector: true,
                                                       enableEnvironmentSwitcher: false,
                                                       additionalMenuItems: [],
                                                       invocations: [])
        
        Ronco.configure(environmentProvider: provider, debugMenuConfiguration: menuConfiguration)
        
        XCTAssertTrue(menuBuilder.buildWasCalled)
    }
    
    func testConfigure_DebugMenuDisabled() {
        let menuBuilder = FakeMenuBuilder()
        Ronco.injectDependencies(debugMenuBuilder: menuBuilder)
        
        Ronco.configure(environmentProvider: provider, debugMenuConfiguration: nil)
        
        XCTAssertFalse(menuBuilder.buildWasCalled)
    }
}
