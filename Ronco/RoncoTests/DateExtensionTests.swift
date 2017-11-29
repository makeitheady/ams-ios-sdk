//
//  DateExtensionTests.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import XCTest

@testable import Ronco
class DateExtensionTests: XCTestCase {
    
    override func setUp() {
        super.setUp()
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    func testSha1Hash() {
        let date = Date(timeIntervalSinceReferenceDate: 0)
        
        let info = date.sha1HashForDate(secret: "5787f3c473c2985438d0d4687085c4403c2d1cbe")
        
        XCTAssertEqual(info.date, "2000-12-31 19:00")
        XCTAssertEqual(info.hash, "a7fc37cb2215f5e96786c98aa5ca580cd2ebea28")
    }
}
