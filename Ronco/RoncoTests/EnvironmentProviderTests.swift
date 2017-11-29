//
//  EnvironmentProviderTests.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import XCTest

@testable import Ronco
class EnvironmentProviderTests: XCTestCase {
    
    var sut: EnvironmentProvider!
    
    override func setUp() {
        super.setUp()
        
        let environment = APIEnvironment(name: "Environment", secret: "", baseURL: URL(string: "www.something.com")!)
        sut = EnvironmentProvider(currentEnvironment: environment, availableEnvironments: [environment])
    }
    
    func testDidSelect_Date() {
        let date = Date()
        
        sut.didSelect(date: date)
        
        XCTAssertEqual(sut.date, date)
    }
    
    func testDidSelect_Environment() {
        let name = "New Environment"
        let environment = APIEnvironment(name: name, secret: "", baseURL: URL(string: "www.something.com")!)

        sut.didSelect(environment: environment)
        
        XCTAssertEqual(sut.currentEnvironment.name, name)
    }
}
