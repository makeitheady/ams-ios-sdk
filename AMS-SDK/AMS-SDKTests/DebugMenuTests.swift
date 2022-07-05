//
//  DebugMenuTests.swift
//  RoncoTests
//
//  Created by Jonathan Samudio on 11/29/17.
//  Copyright © 2017 Jonathan Samudio. All rights reserved.
//

import XCTest
import YoshiInternal

@testable import Ronco
class DebugMenuTests: XCTestCase {
    
    var sut: DebugMenuBuilder!
    var debugMenu: FakeDebugMenu!
    var environment: APIEnvironment!
    var provider: EnvironmentProvider!
    
    override func setUp() {
        super.setUp()
        
        environment = APIEnvironment(name: "Environment", secret: "", baseURL: URL(string: "www.something.com")!)
        provider = EnvironmentProvider(currentEnvironment: environment, availableEnvironments: [environment])

        debugMenu = FakeDebugMenu()
        sut = DebugMenuBuilder(debugMenu: debugMenu)
    }
    
    func testBuild_NoDebugItemsEnabled() {
        let configuration = DebugMenuConfiguration(enableDateSelector: false,
                                                   enableEnvironmentSwitcher: false,
                                                   additionalMenuItems: [],
                                                   invocations: [.shakeMotionGesture])
        
        sut.build(configuration: configuration, environmentProvider: provider, delegate: nil)
        
        XCTAssertTrue(debugMenu.setupMenuWasCalled)
        XCTAssertTrue(debugMenu.menuItems.isEmpty)
        XCTAssertEqual(debugMenu.invocations, [.shakeMotionGesture])
    }
    
    func testBuild_DateSelectorEnabled() {
        let configuration = DebugMenuConfiguration(enableDateSelector: true,
                                                   enableEnvironmentSwitcher: false,
                                                   additionalMenuItems: [],
                                                   invocations: [.shakeMotionGesture])
        
        sut.build(configuration: configuration, environmentProvider: provider, delegate: nil)
        
        XCTAssertTrue(debugMenu.setupMenuWasCalled)
        XCTAssertTrue(debugMenu.menuItems.first is YoshiDateSelectorMenu)
        XCTAssertEqual(debugMenu.menuItems.count, 1)
        XCTAssertEqual(debugMenu.invocations, [.shakeMotionGesture])
    }
    
    func testBuild_EnvironmentSwitcherEnabled() {
        let configuration = DebugMenuConfiguration(enableDateSelector: false,
                                                   enableEnvironmentSwitcher: true,
                                                   additionalMenuItems: [],
                                                   invocations: [.shakeMotionGesture])
        
        sut.build(configuration: configuration, environmentProvider: provider, delegate: nil)
        
        XCTAssertTrue(debugMenu.setupMenuWasCalled)
        XCTAssertTrue(debugMenu.menuItems.first is YoshiEnvironmentMenu<APIEnvironment>)
        XCTAssertEqual(debugMenu.menuItems.count, 1)
        XCTAssertEqual(debugMenu.invocations, [.shakeMotionGesture])
    }
    
    func testBuild_AdditionalMenuItems() {
        let title = "Testing"
        let additionalMenuItems = [YoshiSingleSelectionMenu(title: title, options: [], selectedIndex: 0, didSelect: nil)]
        let configuration = DebugMenuConfiguration(enableDateSelector: false,
                                                   enableEnvironmentSwitcher: false,
                                                   additionalMenuItems: additionalMenuItems,
                                                   invocations: [.shakeMotionGesture])
        
        sut.build(configuration: configuration, environmentProvider: provider, delegate: nil)
        
        XCTAssertTrue(debugMenu.setupMenuWasCalled)
        XCTAssertEqual((debugMenu.menuItems.first as? YoshiSingleSelectionMenu)?.title, title)
        XCTAssertEqual(debugMenu.menuItems.count, 1)
        XCTAssertEqual(debugMenu.invocations, [.shakeMotionGesture])
    }
}
