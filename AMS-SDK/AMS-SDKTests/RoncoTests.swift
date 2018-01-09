//
//  RoncoTests.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/8/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import XCTest
import Alamofire
@testable import Ronco

class RoncoTests: XCTestCase {
    
    var menuBuilder: FakeMenuBuilder!
    var environment: APIEnvironment!
    var provider: EnvironmentProvider!
    var networkProvider: FakeNetworkProvider!
    
    override func setUp() {
        super.setUp()
        
        environment = APIEnvironment(name: "Environment", secret: "", baseURL: URL(string: "www.something.com")!)
        provider = EnvironmentProvider(currentEnvironment: environment, availableEnvironments: [environment])
        networkProvider = FakeNetworkProvider()
        
        menuBuilder = FakeMenuBuilder()
        Ronco.injectDependencies(debugMenuBuilder: menuBuilder)
    }
    
    func testConfigure_DebugMenuEnabled() {
        let menuConfiguration = DebugMenuConfiguration(enableDateSelector: true,
                                                       enableEnvironmentSwitcher: false,
                                                       additionalMenuItems: [],
                                                       invocations: [])
        
        Ronco.configure(environmentProvider: provider, debugMenuConfiguration: menuConfiguration)
        
        XCTAssertTrue(menuBuilder.buildWasCalled)
    }
    
    func testConfigure_DebugMenuDisabled() {
        Ronco.configure(environmentProvider: provider, debugMenuConfiguration: nil)
        
        XCTAssertFalse(menuBuilder.buildWasCalled)
    }
    
    func testRequest() {
        Ronco.injectDependencies(networkProvider: networkProvider)
        let endpoint = KillSwitchEndpoint(path: "www.somepath.com")
        
        Ronco.request(endpoint: endpoint) { (result: Result<KillSwitch>) in }
        
        XCTAssertTrue(networkProvider.requestWasCalled)
    }
}
